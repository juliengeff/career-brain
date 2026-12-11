# Builds dist/career-brain-<version>.zip for ChatGPT/Codex submission.
# plugin.json sits at the zip root; entries use forward slashes.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path -Parent $PSScriptRoot
$version = (Get-Content (Join-Path $root 'plugin.json') -Raw | ConvertFrom-Json).version
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zipPath = Join-Path $dist "career-brain-$version.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

$include = @('.claude-plugin', 'plugin.json', 'assets', 'skills', 'reference', 'README.md', 'LICENSE')
$files = foreach ($item in $include) {
    $p = Join-Path $root $item
    if (Test-Path $p -PathType Container) { Get-ChildItem $p -Recurse -File } else { Get-Item $p }
}
# Exclude skills/*/scripts/tests
$files = $files | Where-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') -notmatch '^skills/[^/]+/scripts/tests/' }

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
    foreach ($f in $files) {
        $entry = $f.FullName.Substring($root.Length + 1).Replace('\', '/')
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $entry, 'Optimal')
    }
} finally { $zip.Dispose() }
Write-Output $zipPath
