# Updating a Career Brain from an older version

Run this once, at the start of a session, when the version check finds a main file written
by an older version of the plugin, or a main file with no "Plugin version" line. Files from
version 2.0 and earlier have no such line: treat them as version 2.0. Do nothing else
before this is finished. Never skip the backup. Never rewrite the user's own words.

Versions are compared number by number: 2.0.6 is older than 2.1.0, which is older than
2.1.1 and than 2.10.0.

## 1. Back up first

- The folder is `Career Brain/Backups/<date> v<old>/`: the date as year-month-day, then
  the version found on the file ("v2.0" when the file has no version line). If that
  folder already exists, add " (2)", " (3)" and so on to the name. Never write into a
  backup that exists.
- Copy `My Career Brain.md` and every file in the `Career Brain` folder into the backup,
  keeping the subfolders, one file at a time. Skip the `Backups` folder itself and the
  `imported` folder: raw exports are large and the user can convert them again.
- A one-file Brain with no `Career Brain` folder: the backup holds only the main file.
- Then compare: the number of files in the backup must equal the number you listed. If any
  copy failed, stop. Change nothing, tell the user in one line that the update waits for
  the next session, and carry on with the session as usual.
- If you cannot write to the folder at all, skip the update, say so in one line, and treat
  every file as read-only for this session.

## 2. Add only what is missing

Read the main file again from the folder. Two naming styles are both valid and mean the
same thing. Older files use the numbered titles. Never rename a title, move a part,
reorder, reformat or "tidy" anything.

| Older title (version 2.0 and earlier) | Current title |
|---|---|
| SECTION 1 — Positioning & Target | Positioning |
| SECTION 2 — Verified Career Facts | Verified facts |
| SECTION 3 — Integrity Guardrails | Guardrails |
| SECTION 4 — Finished Assets | Finished wording |
| SECTION 5 — Strategy & Decisions Log | Decisions log |
| SECTION 6 — Open Questions | Open questions |

In an older file the line "Compensation" is the current "Pay" line, and the housekeeping
lines sit as a bullet list under the decisions part. In a current file they are their own
block at the end. Work in whichever style the file has.

Then make these changes and no others:

1. **The version line.** Write the running version (`references/current-version.md`) on the
   "Plugin version" line. If the file has a housekeeping list, add the line inside it. If it
   has none at all, add the Housekeeping block from `references/main-file-layout.md` at the
   end of the file.
2. **Missing housekeeping lines.** Add each one that is not there, with these starting
   values: Introduction: shown on, with today's date (section 3 below shows it in this same message).
   Import step: pending. Exports waiting: none. Scan: not offered. Feedback: not
   asked yet. Feedback last offered: never offered. Feedback not now: 0. Feedback paused on:
   none. Leave every line that exists exactly as it is, including an old "Import reminder"
   line and an old "Feedback offers" line, which the plugin no longer reads. Ask the consent
   question behind the Feedback line once, at the end of this session (step 7 of the
   end-of-session steps). A Brain whose line named "Feedback" already says "offer", "never"
   or "paused" keeps that answer.
3. **A missing part.** If a part of the main file is not there under either title, add it,
   empty, in its place in the order, with the current title and the one placeholder line
   from the layout.
4. **Companion files.** Do not create any in advance. Each is created from its layout the
   first time something needs to go in it.
5. **Pay history.** If you meet any while reading, follow the privacy rule in SKILL.md.
6. **A target that names a company (a Brain at version 2.2.3 only).** Version 2.2.3 could save
   the target of a first application as one company: "[title] at [company]". When the version found
   on the file before this update was 2.2.3 and the "Target role" line holds the name of a
   company that is also on a line of `Applications.md` or in the name of a folder in
   `Career Brain/Applications/`, change nothing on that line now. After the report (section 3), in the same message, ask once: "Your target says
   [company]. Keep it as a role type: [title] at [kind of company]?" Take [title] from the target
   line, and [kind of company] from the `Posting.md` of that application, in plain words (stage,
   size, industry); when that file is missing, ask for the kind of company in the same question.
   When the old line holds a place, the place stays on the line after the new wording. On yes: replace the line, with the old
   one going to the archive with the date (`where-to-file.md`), in one read, change, write back,
   and add one line to the decisions log: "[date] — target reworded from one company to a role
   type — on the user's yes". When the user answers with their own wording, write theirs and the
   same log line. On "later" or no answer: add one line to the open questions and do not ask
   again. Brains from any other version, and targets that already name a kind of company, get
   no question.

Write the main file once, as one read, change, write back. The change in item 6 is a later,
separate write, after the user's answer.

## 3. Report, in one line

Say, in the user's language and plain words: the file now matches the new version, where
the copy of their files is, what you added, and that nothing else changed. For example:
"Your Career Brain is updated. I saved a copy of your files first, in the Backups folder
inside Career Brain (named 2026-12-15 v2.0), and added only the version line and two
housekeeping lines. Nothing else changed."

When the "Introduction" line was missing (every Brain from version 2.2.2 or older), show the
introduction once, in the same message and right after the report: the text for a Brain that
exists, from `career-brain-setup/references/introduction.md`, in the user's language. Never show it
this way again; the user can ask for it any time with "how do I use you?".

Then carry on with the session, in the same reply when the user came with a task. Never repeat the
report in later sessions.
