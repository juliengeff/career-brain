# Release checks for the Career Brain plugin. Run from anywhere.
# Prints one PASS/FAIL line per check and a final summary.
# Exit code 1 if any check fails, else 0. -SkipVersion skips check B.
param([switch]$SkipVersion)
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)
$results = New-Object System.Collections.ArrayList

function Add-Result([string]$name, [bool]$ok, $details) {
    $status = if ($ok) { 'PASS' } else { 'FAIL' }
    Write-Output ("{0}  {1}" -f $status, $name)
    if (-not $ok) { foreach ($d in $details) { Write-Output ("      " + $d) } }
    [void]$results.Add($ok)
}

function Get-Rel([string]$full) {
    return $full.Substring($root.Length + 1).Replace('\', '/')
}

function Test-SameBytes([string]$a, [string]$b) {
    $x = [System.IO.File]::ReadAllBytes($a)
    $y = [System.IO.File]::ReadAllBytes($b)
    if ($x.Length -ne $y.Length) { return $false }
    for ($i = 0; $i -lt $x.Length; $i++) { if ($x[$i] -ne $y[$i]) { return $false } }
    return $true
}

# ---- A. Copies identical ----
$details = @()
$pairs = @(
    @('skills/career-brain-setup/references/main-file-layout.md', 'skills/brain-maintenance/references/main-file-layout.md'),
    @('skills/capture-conversation/references/debrief-layout.md', 'skills/brain-maintenance/references/debrief-layout.md')
)
foreach ($pair in $pairs) {
    $copy = Join-Path $root $pair[0]
    $orig = Join-Path $root $pair[1]
    if (-not (Test-Path $orig -PathType Leaf)) { $details += ("missing: " + $pair[1]) }
    elseif (-not (Test-Path $copy -PathType Leaf)) { $details += ("missing: " + $pair[0]) }
    elseif (-not (Test-SameBytes $copy $orig)) { $details += ("differs: " + $pair[0] + " vs " + $pair[1]) }
}
Add-Result 'A. Copies identical (main-file-layout.md, debrief-layout.md)' ($details.Count -eq 0) $details

# ---- B. Version ----
if ($SkipVersion) {
    Write-Output 'SKIP  B. Version (-SkipVersion)'
} else {
    $details = @()
    $vFile = Join-Path $root 'skills/brain-maintenance/references/current-version.md'
    if (-not (Test-Path $vFile -PathType Leaf)) {
        $details += 'missing: skills/brain-maintenance/references/current-version.md'
    } else {
        $ver = $null
        foreach ($line in [System.IO.File]::ReadAllText($vFile, $utf8) -split "`r?`n") {
            $t = $line.Trim().TrimStart([char]0xFEFF).Trim()
            if ($t.Length -gt 0) { $ver = $t; break }
        }
        if ($null -eq $ver) {
            $details += 'current-version.md has no non-empty line'
        } elseif ($ver -notmatch '^\d+\.\d+\.\d+$') {
            $details += ("current-version.md first line is not x.y.z: '" + $ver + "'")
        } else {
            $targets = @(
                @('plugin.json', 'plugin.json'),
                @('.claude-plugin/plugin.json', 'plugin.json'),
                @('.claude-plugin/marketplace.json', 'marketplace')
            )
            foreach ($t in $targets) {
                $p = Join-Path $root $t[0]
                if (-not (Test-Path $p -PathType Leaf)) { $details += ("missing: " + $t[0]); continue }
                try {
                    $j = [System.IO.File]::ReadAllText($p, $utf8).TrimStart([char]0xFEFF) | ConvertFrom-Json
                    if ($t[1] -eq 'marketplace') { $found = $j.plugins[0].version } else { $found = $j.version }
                } catch {
                    $details += ($t[0] + ": cannot read version (" + $_.Exception.Message + ")")
                    continue
                }
                if ($found -ne $ver) { $details += ($t[0] + ": version '" + $found + "' != current-version.md '" + $ver + "'") }
            }
        }
    }
    Add-Result 'B. Version matches plugin.json, .claude-plugin/plugin.json, marketplace.json' ($details.Count -eq 0) $details
}

# ---- C. Policy grep ----
$details = @()
$literals = @('http', 'www.', '@', '$', '/plugin')
$wordRegex = New-Object System.Text.RegularExpressions.Regex('\b(npm|pip|python)\b', 'IgnoreCase')
$dirs = @('skills', 'reference') | ForEach-Object { Join-Path $root $_ } | Where-Object { Test-Path $_ -PathType Container }
$files = foreach ($d in $dirs) { Get-ChildItem $d -Recurse -File -Force }
$files = $files | Where-Object { $_.FullName -notmatch '[\\/]__pycache__[\\/]' } | Sort-Object FullName
foreach ($f in $files) {
    $bytes = [System.IO.File]::ReadAllBytes($f.FullName)
    if ([Array]::IndexOf($bytes, [byte]0) -ge 0) { continue }   # binary file
    $lines = $utf8.GetString($bytes) -split "`r?`n"
    $rel = Get-Rel $f.FullName
    for ($n = 0; $n -lt $lines.Count; $n++) {
        $text = $lines[$n]
        $hits = @()
        foreach ($lit in $literals) {
            if ($text.IndexOf($lit, [System.StringComparison]::Ordinal) -ge 0) { $hits += $lit }
        }
        foreach ($m in $wordRegex.Matches($text)) { $hits += $m.Value.ToLower() }
        if ($hits.Count -gt 0) {
            $snippet = $text.Trim()
            if ($snippet.Length -gt 120) { $snippet = $snippet.Substring(0, 120) }
            $details += ("{0}:{1} [{2}] {3}" -f $rel, ($n + 1), (($hits | Select-Object -Unique) -join ' '), $snippet)
        }
    }
}
Add-Result 'C. Policy grep (http, www., @, $, npm, pip, python, /plugin)' ($details.Count -eq 0) $details

# ---- D. No top-level bin/ ----
$details = @()
if (Test-Path (Join-Path $root 'bin')) { $details += 'top-level bin/ exists' }
Add-Result 'D. No top-level bin/ directory' ($details.Count -eq 0) $details

# ---- Summary ----
$failed = @($results | Where-Object { -not $_ }).Count
$total = $results.Count
if ($failed -eq 0) {
    Write-Output ("SUMMARY: {0} of {0} checks passed" -f $total)
    exit 0
} else {
    Write-Output ("SUMMARY: {0} of {1} checks failed" -f $failed, $total)
    exit 1
}
