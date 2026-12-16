# ChatGPT export converter (reference copy)

Filters a ChatGPT export (the conversations file) down to career- and hobby-related conversations and writes one note per conversation, plus an index.
Input: the export ZIP or the conversations file; output: an imported/chatgpt folder inside the folder it is pointed at, nothing deleted or changed.
This is a reference copy; it is not executed by the directory.

```python
"""Convert a ChatGPT data export into one Markdown file per career or hobby conversation.
Raw output for a career-coaching plugin: nothing written here is a verified fact.
Usage: run this file with SOURCE [--out DIR] [--keywords FILE] [--keep-all] [--force]
SOURCE is the export .zip or a conversations.json. Files go to DIR/imported/chatgpt/.
Only the active branch of each conversation is kept (edited messages leave side branches).
Standard library only; no network; input files are never modified or deleted.
"""
import argparse
import datetime
import json
import re
import sys
import unicodedata
import zipfile
from pathlib import Path

DEFAULT_KEYWORDS = [
    # EN
    "job", "jobs", "career", "resume", "cv", "interview", "interviews", "linkedin",
    "recruiter", "hiring", "salary", "promotion", "manager", "boss", "position",
    "job offer", "application", "cover letter", "portfolio", "freelance", "startup",
    "layoff", "laid off", "fired", "resign", "resigned", "networking", "mentor",
    "skills", "certification", "degree", "mba", "hobby", "hobbies", "passion",
    "volunteer", "volunteering", "marathon", "running", "cycling", "climbing",
    "chess", "guitar", "piano", "photography", "cooking", "gardening", "side project",
    # FR
    "emploi", "carrière", "entretien", "recruteur", "embauche", "salaire", "poste",
    "offre d'emploi", "candidature", "lettre de motivation", "licenciement",
    "licencié", "démission", "réseau", "compétences", "formation", "diplôme",
    "loisir", "loisirs", "bénévole", "bénévolat", "randonnée", "escalade", "échecs",
    "guitare", "photographie", "cuisine", "jardinage", "projet perso",
    # PT
    "emprego", "carreira", "currículo", "entrevista", "recrutador", "contratação",
    "salário", "promoção", "gerente", "chefe", "cargo", "vaga", "proposta",
    "candidatura", "carta de apresentação", "freelancer", "demissão", "demitido",
    "habilidades", "competências", "certificação", "formação", "diploma",
    "passatempo", "paixão", "voluntário", "voluntariado", "corrida", "maratona",
    "ciclismo", "xadrez", "violão", "fotografia", "culinária", "jardinagem",
    "projeto pessoal",
]


class InputError(Exception):
    pass


def normalize(text):
    """Lowercase, NFKD-decompose and drop combining marks."""
    decomposed = unicodedata.normalize("NFKD", text.lower())
    return "".join(c for c in decomposed if not unicodedata.combining(c))


def load_conversations(source):
    path = Path(source)
    if not path.is_file():
        raise InputError("source not found: %s" % source)
    try:
        if path.suffix.lower() == ".zip" or zipfile.is_zipfile(path):
            with zipfile.ZipFile(path) as zf:
                names = [n for n in zf.namelist()
                         if n.split("/")[-1] == "conversations.json"]
                if not names:
                    raise InputError("no conversations.json in %s" % source)
                raw = zf.read(names[0])
        else:
            raw = path.read_bytes()
    except zipfile.BadZipFile:
        raise InputError("not a valid zip file: %s" % source)
    try:
        data = json.loads(raw.decode("utf-8-sig"))
    except (ValueError, UnicodeDecodeError):
        raise InputError("invalid JSON in conversations.json")
    if not isinstance(data, list):
        raise InputError("conversations.json is not a list of conversations")
    return [c for c in data if isinstance(c, dict)]


def active_branch(conv):
    """Return the nodes of the active branch, root first."""
    mapping = conv.get("mapping") or {}
    cur = conv.get("current_node")
    chain = []
    if cur in mapping:
        seen = set()
        while cur is not None and cur in mapping and cur not in seen:
            seen.add(cur)
            chain.append(mapping[cur])
            cur = mapping[cur].get("parent")
        chain.reverse()
    else:
        roots = [n for n in mapping.values() if n.get("parent") is None]
        node = roots[0] if roots else None
        seen = set()
        while node is not None and node.get("id") not in seen:
            seen.add(node.get("id"))
            chain.append(node)
            kids = [k for k in (node.get("children") or []) if k in mapping]
            node = mapping[kids[-1]] if kids else None
    return chain


def message_text(content):
    if not isinstance(content, dict):
        return ""
    if content.get("content_type") == "code":
        t = content.get("text")
        return t if isinstance(t, str) else ""
    parts = content.get("parts")
    if not isinstance(parts, list):
        return ""
    return "\n".join(p for p in parts if isinstance(p, str))


def extract_messages(nodes):
    out = []
    for node in nodes:
        msg = node.get("message")
        if not isinstance(msg, dict):
            continue
        role = (msg.get("author") or {}).get("role")
        if role not in ("user", "assistant"):
            continue
        text = message_text(msg.get("content"))
        if not text.strip():
            continue
        out.append({"role": role, "text": text, "time": msg.get("create_time")})
    return out


def matches(text, keyword):
    """True if keyword occurs in text (case and accent insensitive)."""
    t, k = normalize(text), normalize(keyword)
    if not k:
        return False
    if " " in k:
        return k in t
    return re.search(r"\b" + re.escape(k) + r"\b", t) is not None


def matched_keywords(title, messages, keywords):
    haystack = "\n".join([title or ""] + [m["text"] for m in messages])
    found = []
    for kw in keywords:
        if kw not in found and matches(haystack, kw):
            found.append(kw)
    return found


def fmt_date(ts):
    if not isinstance(ts, (int, float)):
        return None
    return datetime.datetime.fromtimestamp(ts).strftime("%Y-%m-%d")


def fmt_time(ts):
    if not isinstance(ts, (int, float)):
        return "no time"
    return datetime.datetime.fromtimestamp(ts).strftime("%Y-%m-%d %H:%M")


def conv_date(conv, messages):
    d = fmt_date(conv.get("create_time"))
    if d:
        return d
    for m in messages:
        d = fmt_date(m["time"])
        if d:
            return d
    return "undated"


def slugify(title):
    s = re.sub(r"[^a-z0-9]+", "-", normalize(title or ""))
    s = s.strip("-")[:60].strip("-")
    return s or "untitled"


def unique_name(date, title, used):
    base = "%s_%s" % (date, slugify(title))
    name, n = base + ".md", 1
    while name in used:
        n += 1
        name = "%s-%d.md" % (base, n)
    used.add(name)
    return name


def render(title, date, messages, matched):
    shown = title if title else "Untitled conversation"
    times = [m["time"] for m in messages if isinstance(m["time"], (int, float))]
    last = fmt_date(max(times)) if times else None
    lines = [
        "# %s" % shown,
        "",
        '- Source: ChatGPT export, conversation "%s"' % (title or ""),
        "- Date: %s · last message %s" % (date, last or "unknown"),
        "- Messages: %d" % len(messages),
        "- Matched: %s" % (", ".join(matched) if matched else "all (filter off)"),
        "- Status: raw import. Nothing in this file is a verified fact.",
        "",
        "---",
        "",
    ]
    for m in messages:
        who = "You" if m["role"] == "user" else "ChatGPT"
        lines.append("**%s · %s**" % (who, fmt_time(m["time"])))
        lines.append("")
        lines.append(m["text"])
        lines.append("")
    return "\n".join(lines)


def write_index(folder, rows, summary):
    rows = sorted(rows, key=lambda r: r["date"], reverse=True)
    lines = ["# ChatGPT import — %s" % datetime.date.today().strftime("%Y-%m-%d"),
             "", summary, "", "| Date | Title | Matched | File |", "| --- | --- | --- | --- |"]
    for r in rows:
        cells = [r["date"], r["title"] or "Untitled conversation", r["matched"], r["file"]]
        lines.append("| " + " | ".join(c.replace("|", "\\|").replace("\n", " ") for c in cells) + " |")
    (folder / "_index.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def read_keywords(path):
    p = Path(path)
    if not p.is_file():
        raise InputError("keywords file not found: %s" % path)
    out = []
    for line in p.read_text(encoding="utf-8-sig").splitlines():
        line = line.strip()
        if line and not line.startswith("#"):
            out.append(line)
    return out


def main(argv=None):
    ap = argparse.ArgumentParser(description="Convert a ChatGPT export to Markdown files.")
    ap.add_argument("source")
    ap.add_argument("--out", default="Career Brain")
    ap.add_argument("--keywords")
    ap.add_argument("--keep-all", action="store_true")
    ap.add_argument("--force", action="store_true")
    args = ap.parse_args(argv)
    try:
        convs = load_conversations(args.source)
        keywords = list(DEFAULT_KEYWORDS)
        if args.keywords:
            keywords += read_keywords(args.keywords)
    except InputError as e:
        print("error: %s" % e, file=sys.stderr)
        return 1

    folder = Path(args.out) / "imported" / "chatgpt"
    folder.mkdir(parents=True, exist_ok=True)
    used, rows = set(), []
    skipped = present = 0
    for conv in convs:
        title = conv.get("title") or ""
        messages = extract_messages(active_branch(conv))
        if args.keep_all:
            found = []
        else:
            found = matched_keywords(title, messages, keywords)
            if not found:
                skipped += 1
                continue
        date = conv_date(conv, messages)
        name = unique_name(date, title, used)
        target = folder / name
        if target.exists() and not args.force:
            present += 1
        else:
            target.write_text(render(title, date, messages, found), encoding="utf-8", newline="\n")
        rows.append({"date": date, "title": title,
                     "matched": ", ".join(found) if found else "all (filter off)", "file": name})
    summary = "%d conversations kept, %d skipped as unrelated, %d already present, %d in the export." % (
        len(rows), skipped, present, len(convs))
    write_index(folder, rows, summary)
    print(summary)
    print("Output folder: %s" % folder)
    print("Raw ZIP left untouched; delete it yourself when you are done.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
```
