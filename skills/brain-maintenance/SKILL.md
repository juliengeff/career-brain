---
name: brain-maintenance
description: Keeps the user's Career Brain files in order. Run at the start of every career coaching session (find and load the main file and its companion folder) and at the end (save what happened, file each item where it belongs, keep the main file short, run the two-week brag-log check). Also for when the user says "tidy my Career Brain", "what did you save", "where does this go", "my Brain file is getting long", "audit what you remember about me", or when the coach cannot write to the user's folder and must hand back pending notes instead.
---

# Career Brain — maintenance

This skill is the housekeeping behind every other Career Brain skill. The coach runs
the start-of-session steps before any coaching and the end-of-session steps before
the last reply. The user never has to ask for either.

Two laws apply here as everywhere: never invent a fact about the user; everything
important is saved to the files, never left in the chat.

## The files

Everything lives in the user's working folder, in plain Markdown. Nothing is ever
stored under a `.claude/` folder: cloud and remote sessions cannot write there.

| File | What it holds | Read when |
|---|---|---|
| `My Career Brain.md` | The main file: positioning, verified facts, guardrails, finished wording, decisions, open questions. Under 2,500 words. | Every session, first thing |
| `Career Brain/Storybank.md` | Interview stories with strength 1–5, the earned secret, source and date | Interview prep, cover letters, About, posts |
| `Career Brain/Passions.md` | Hobbies, values, energy, personal context | Cover letters, About, outreach only. Never for resume bullets |
| `Career Brain/Brag log.md` | Dated wins, added every two weeks | Two-week check, before updating verified facts |
| `Career Brain/Debriefs/<date> <topic>.md` | One file per captured conversation | Interview prep for the same company, follow-up emails |
| `Career Brain/Unverified inbox.md` | Imported candidates waiting for yes/no | Whenever the user has time to confirm a few |
| `Career Brain/Writing samples.md` | Texts in the user's voice, liked and disliked | Any draft the user will send or publish |
| `Career Brain/Archive.md` | Retired wording, rejected candidates, moved material | Only when the user asks about an old version |
| `Career Brain/imported/<tool>/*.md` | Raw converted exports | Never read as facts; mined once into the inbox |

The layout of each file is in this skill's `references/` folder: `main-file-layout.md`,
`storybank-layout.md`, `passions-layout.md`, `brag-log-layout.md`, `debrief-layout.md`,
`unverified-inbox-layout.md`, `writing-samples-layout.md`, `archive-layout.md`. Create a
companion file from its layout the first time something needs to go there. Say so in
one line: "I started your Storybank file and saved this story there."

Full filing rules: `references/where-to-file.md`.

## The plugin version line

The housekeeping block at the bottom of the main file has a line "Plugin version". Every
time you write the main file, whatever the reason and whichever skill is running, write
the running version on that line in the same write: the number is the first line of
`references/current-version.md`. A new main file has the line from its very first save.
Never leave it empty or out of date. Do not mention it to the user, except in the
one-line report after an update.

## Start of session

1. Find `My Career Brain.md` in the working folder and read it whole. If there is none,
   stop and offer the **career-brain-setup** onboarding; do nothing else first.
2. Check for a `Career Brain` folder. Note which companion files exist. Do not read the
   cold files yet; open each one only when the work needs it (see the table).
3. Look for a pending notes file (`Career Brain/Pending notes <date>.md`) or a pasted
   PENDING NOTES block. If there is one, file its items now, then tell the user what was
   filed and where (`references/pending-notes.md`).
4. Check the housekeeping block at the bottom of the main file: onboarding progress,
   last brag log entry, last memory audit. Note what is due; raise it at the end of the
   session unless the user came in for exactly that.
5. Check the open questions. If one of them blocks today's work, ask it first.
6. Memory rule: whatever Claude's own memory says about the user, the Brain file wins.
   When memory and the file disagree, say so in one line and ask which is right. Never
   let a remembered fact into a draft without it being in the file.

## During the session

- Save as you go, after every confirmed fact, decision or approved draft. One line to
  the user each time: what was saved, which file.
- Resolve or log: when an item can be settled with one question, ask it now. When it
  cannot, write it to the open questions with what is known so far. Never leave it only
  in the chat, and never guess to close it.
- "I don't know" or "not sure" is never a no. Walk the ladder: what happened → what did
  you do → what changed → how do you know. Whatever is still unresolved goes to the open
  questions.
- Every draft the user edits and approves is appended to `Writing samples.md` under
  "Liked", dated, with the type of text.

## End of session

Run these before the last reply, in this order, and report in a few plain lines.

1. **Anything unsaved?** Scan the conversation for confirmed facts, decisions, drafts,
   stories, personal details, questions asked by an interviewer. File each one
   (`references/where-to-file.md`).
2. **Main file length.** Count the words in `My Career Brain.md`. If over 2,500, move
   material out until it is under: older finished wording to the archive, stories told
   in full to the Storybank, resolved decisions older than six months to the archive,
   anything personal to Passions. Keep a one-line pointer where the text was. Tell the
   user what moved and why.
3. **Brag log check.** If the last entry is 14 or more days old (or there is none and
   onboarding is done), ask the four questions, one at a time, then write the dated
   block (`references/where-to-file.md`, "Brag log"). Skip when the user is clearly short
   of time; say when you will ask again.
4. **Memory audit check.** If the last memory audit is 90 or more days old, or "never"
   and onboarding was more than 90 days ago, offer the quarterly audit
   (`references/memory-audit.md`). Do not run it unasked; it takes ten minutes.
5. **Open questions.** Add anything new. Remove what was answered today and say where
   the answer went.
6. **Update the "last updated" date** on the first line of the main file and the
   housekeeping lines, including "Plugin version".
7. **Report**, in plain words, three to six lines: what was saved and where, what moved,
   what is due next. No section numbers, no file jargon beyond the file names.

If you have no write access to the folder, do the same steps on paper: output one
PENDING NOTES block and ask the user to drop it in the folder (`references/pending-notes.md`).

## The two-week check-in

When the user accepted a scheduled check-in during onboarding (every other Monday, ten
minutes), that session runs: the brag log questions, the open questions that can be
settled in a sentence, and the main-file length check. Nothing else. The scheduled task
runs only when the user's computer is on with Claude Desktop open; when it did not run,
the end-of-session check above catches up.

## Quarterly memory audit

Claude's own memory drifts: it keeps old titles, remembers a draft as a fact, loses a
constraint. Once a quarter, compare what Claude believes with what the Brain says, prune
the memory, and log the date. Step by step in `references/memory-audit.md`.

## Wording rules

- Speak the user's language. File and folder names and the section titles stay in English.
- Plain words only. Never say "file header", "template", "Section 2", "schema", "frontmatter".
  Say "the top line of your file", "your verified facts", "your guardrails", "your
  finished wording", "your decisions", "your open questions".
- Short, concrete sentences. One real detail beats an adjective. No praise for the sake
  of it.
