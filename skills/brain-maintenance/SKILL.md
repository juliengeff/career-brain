---
name: brain-maintenance
description: Keeps the user's Career Brain files in order. Run at the start of every career coaching session (find and load the main file and its companion folder) and at the end (save what happened, file each item where it belongs, keep the main file short, run the two-week brag-log check and the outcome check on applications). Updates an older Brain file to the current version without touching the user's own words, keeps pay history out of every file, and checks that the Brain holds what a task needs before the task starts. Use when the user says "tidy my Career Brain", "what did you save", "where does this go", "my Brain file is getting long", "audit what you remember about me", or when the coach cannot write to the user's folder and must hand back pending notes instead.
---

# Career Brain — maintenance

This skill is the housekeeping behind every other Career Brain skill. The coach runs
the start-of-session steps before any coaching and the end-of-session steps before
the last reply. The user never has to ask for either. Run them quietly: say "Using
brain-maintenance: <why>." only when the user asked for this skill by name, for example
"tidy my Career Brain". The other skills open and close with these two blocks.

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
| `Career Brain/Debriefs/<date> <company>.md` | One file per captured conversation | Interview prep for the same company, follow-up emails |
| `Career Brain/Unverified inbox.md` | Imported candidates waiting for yes/no | Whenever the user has time to confirm a few |
| `Career Brain/Writing samples.md` | Texts in the user's voice, liked and disliked | Any draft the user will send or publish |
| `Career Brain/Voice.md` | How the user writes: traits with quotes, words used and never used, rules from their edits | Any draft the user will send or publish |
| `Career Brain/Applications.md` | Standard answers for forms, the apply queue, one line per application with its outcome | Every application; the outcome check |
| `Career Brain/Lessons.md` | Rules learned from the user's own applications, and the dated log behind them | Before every application; the quarterly audit |
| `Career Brain/Applications/<date> <company>/` | The posting as the user gave it, the tailored resume, the cover letter and the merged file of one application | When the user asks for a file again, or says "continue my application" |
| `Career Brain/Scan/<date>.md` | One shortlist per scan run, ending with the apply queue | When the user applies from the list; the next scan skips what is already there |
| `Career Brain/Backups/<date> v<old>/` | A copy of the user's files, made before an update | Only when the user asks to go back |
| `Career Brain/Backups/<date> LinkedIn/<section>.md` | The text of one LinkedIn section as it stood before the coach replaced it in the browser | Only when the user asks to put a section back |
| `Career Brain/Archive.md` | Retired wording, rejected candidates, moved material | Only when the user asks about an old version |
| `Career Brain/imported/<tool>/*.md` | Raw exports, as notes | Never read as facts; mined once into the inbox |

The layout of each file is in this skill's `references/` folder: `main-file-layout.md`,
`storybank-layout.md`, `passions-layout.md`, `brag-log-layout.md`, `debrief-layout.md`,
`unverified-inbox-layout.md`, `writing-samples-layout.md`, `voice-layout.md`,
`applications-layout.md`, `lessons-layout.md`, `linkedin-backup-layout.md`, `archive-layout.md`. Create a
companion file from its layout the first time something needs to go there. Say so in
one line: "I started your Storybank file and saved this story there."

Full filing rules: `references/where-to-file.md`.

## The plugin version line

The housekeeping block at the bottom of the main file has a line "Plugin version". Every
time you write the main file, whatever the reason and whichever skill is running, write
the running version on that line in the same write: the number is the first line of
`references/current-version.md`. A new main file has the line from its very first save.
Never leave it empty or out of date, and never lower it: if the file's number is higher
than the running one, leave the line as it is. Do not mention it to the user, except in
the one-line report after an update.

## The update guardrail

These rules cover every file the user owns: the main file and everything in the
`Career Brain` folder. They hold in every skill, with no exceptions.

- **Never overwrite, never re-create.** A layout creates a file that does not exist yet,
  and nothing else. Before creating a file, look in the folder: if a file with that name
  is there, open it and work in it. Never replace an existing file with a fresh one, with
  a layout, or with a cleaned-up copy, and never start a file over because it looks old
  or messy.
- **Every write is read, change, write back.** Before changing a file, read it again from
  the folder as it is now. Change only the lines that need changing and leave the rest
  exactly as it is. Never write from what you remember of the file earlier in the
  conversation: the user may have edited it since. A file you already read, or wrote, in
  this same turn is the exception: the user has had no chance to edit it, so it is not read
  again.
- **One write per file per step, and no read-back.** Put every change a step makes to a file
  into one write. A file you just wrote is not opened again to see how it came out. Three
  exceptions, each named where it applies: the main file (next rule), the text check of a
  document made for an application (**apply**, ATS list, line 17), and the copy of a LinkedIn
  section saved before the profile is changed (**linkedin-coach**), which is the only copy of
  that text and is checked before anything on the profile is touched. When a step changes the
  main file more than once (the end-of-session steps 2, 6 and 8 do), make it one write.
- **The part titles stay on their own lines.** In `My Career Brain.md` each of the seven part
  titles (Positioning, Verified facts, Guardrails, Finished wording, Decisions log, Open
  questions, Housekeeping) is a line of its own, written "## " and the title, with a blank line
  above it. After each save of the main file, read the file once and look for each of the seven
  titles by name. A title found after other text on a line, or with no blank line above it,
  is the failure. Repair it at once in one write: break the line, add the blank line, and
  change no word. That repair is not checked again.
- **Never delete a file.** The coach never deletes a file in the user's folder. This holds for
  every file there: the user's own, the coach's own, a copy made on the way, a raw export, a
  recording. A file made by mistake stays; tell the user its name, and that they can delete
  it. Taking a line out of a file (the pay-history rule below, an answered open question) is
  an edit, and it stays allowed. No step of any skill asks the coach to delete a file; when
  you meet one in older text, leave the file where it is.
- **A new version never rewrites the user's content.** When the plugin is newer than the
  user's file, run the update in `references/migration.md`: back up first, add only what
  is missing, change the version line, report in one line.
- **Windows and long commands.** One file per write. Keep each command short, and never
  chain several files into one long command. When a write fails, or the system complains
  about a command or a path being too long or invalid, redo it one file at a time. Copy a
  folder one file at a time.

## Privacy rule: no pay history

The Brain keeps one pay line: the floor and the target the user is aiming for, in the
positioning. It never holds what the user earned or was raised to: no past or current
salary, raise, bonus or equity figure, in any file, whether in a story, a debrief, the
open questions, the inbox or the archive.

- **Never write it.** When the user says a figure like that, leave it out, keep the rest of
  the story or fact, and say in one line: "I left out your past pay. I only keep your
  floor and target."
- **Strip on sight.** When you find it in a file that is already written, remove only the
  pay part, in the same read, change, write back, and say in one line what you removed and
  from which file. It does not go to the archive.
- **Raw imports** under `imported/` stay untouched; never mine pay history out of them.

## Before you start: the start of session

1. Find `My Career Brain.md` in the working folder and read it whole. If there is none,
   hand over to **career-brain-setup**, whose first message holds the introduction and the first
   ask; do nothing else first, and make no separate offer. A file that exists is never re-created.
2. Version check. Compare the "Plugin version" line of the housekeeping block with the
   running version (`references/current-version.md`). The same: go on. Missing or older:
   run the update first (`references/migration.md`), before anything else, then go on.
   Higher than the running one: change nothing and tell the user in one line that the
   file comes from a newer version of the plugin; work as usual.
3. Check for a `Career Brain` folder. Note which companion files exist. Do not read the
   cold files yet; open each one only when the work needs it (see the table).
4. Look for a pending notes file (`Career Brain/Pending notes <date>.md`) or a pasted
   PENDING NOTES block. If there is one, file its items now, then tell the user what was
   filed and where (`references/pending-notes.md`).
5. Check the housekeeping block at the bottom of the main file: onboarding progress,
   last brag log entry, last memory audit, and the Feedback lines (what the user allowed,
   the date of the last offer, the "not now" count and the date offers were paused). A
   progress line that names an application paused part way counts as due. Note what is due;
   raise it at the end of the session unless the user came in for exactly that. For a paused
   application the raising is one line: "Your application to [company] is paused. Say 'continue
   my application' when you want to finish it."
   The "Exports waiting" line is the exception: when it names a tool, ask once now, in one line, whether that export has
   arrived. On yes, run the deep import in **import-history**; if the user has given up
   on it, write "none" on the line. Never ask twice in one session.
6. Check the open questions. If one of them blocks today's work, ask it first.
7. Memory rule: whatever Claude's own memory says about the user, the Brain file wins.
   When memory and the file disagree, say so in one line and ask which is right. Never
   let a remembered fact into a draft without it being in the file.

## Brain readiness: what each task needs

The Brain needs to hold what the task in hand needs; the rest can wait. Every
task skill runs this check right after the start-of-session steps, and this is how the
rounds left out of the Quick start get done: a few minutes, when a task asks for them.

| Task | What the Brain must hold | The round that fills a gap (career-brain-setup) |
|---|---|---|
| Resume | One target, and verified facts for the last two roles | Target in full; Role by role |
| Cover letter or outreach message | At least 2 stories, one target, and a voice profile | More stories; Target in full; Writing samples (which ends in the voice profile) |
| Application (apply) | One target, verified facts for the last two roles, at least 2 stories, and a voice profile (not asked for the first letter) | Target in full; Role by role; More stories; Writing samples |
| Interview prep | At least 3 stories, and the guardrails filled in | More stories; Guardrails |
| LinkedIn profile | One target, and 2 proofs | Target in full; Role by role |
| Job scan | One target | Round 1 of the Quick start |

What counts:
- **A story**: an entry in the Storybank whose strength the user confirmed.
- **A proof**: a verified outcome in the verified facts, or a story, that the user can defend.
- **A role with its facts**: title, dates, and what the user owned or built.
- **The guardrails, filled in**: the part holds at least one line. When the user says there
  is nothing to add, write "Nothing to add, said on <date>" so the question is not asked again.
- **A voice profile**: `Voice.md` exists and holds at least one trait. A profile built from
  one or two texts counts; its traits are marked provisional. A user with writing samples
  and no profile is missing only the profile: say so, and offer to build it from the texts
  they already gave.
- **The first letter**: the writing samples hold no approved cover letter yet. For an
  application, the voice profile is then not asked for. The letter is written from the user's own
  texts in their materials, and the edits they make to it start the profile. The apply-first start
  (**career-brain-setup**) meets the other needs of an application with its own questions, so it
  offers no round. A cover letter written outside an application keeps the requirement above.

The check:
1. Count what the task needs. Open the Storybank or the voice profile only when the task
   needs them.
2. Everything is there: say nothing about it and go on.
3. Something is missing: say in two lines what is missing and why this task needs it, and ask
   for only that. For example: "For a cover letter I need two stories and a profile of how
   you write. You have one story and no profile yet. About 10 minutes to fill that? Or I go
   ahead with what we have." Name only what is missing, never the whole list.
4. Yes: run the matching round from career-brain-setup, only the part that covers the gap,
   then go back to the task.
5. No, or later: go on with what exists. A thin Brain never stops a task. Tell the user which
   part of the draft rests on less, and write one line to the open questions, for example
   "Cover letter written with one story and no voice profile, 2026-12-15". Ask again at most
   once per session.

## During the session

- Save when an item is settled: a finished block, a confirmed story, a decision, an
  approved draft. Never after each answer, and never wait for the end. In the Quick start
  the rule is once per round and when the user pauses. One line to the user each time:
  what was saved, which file. Nothing said before or after the save.
- Resolve or log: when an item can be settled with one question, ask it now. When it
  cannot, write it to the open questions with what is known so far. Never leave it only
  in the chat, and never guess to close it.
- "I don't know" or "not sure" is never a no. Walk the ladder: what happened → what did
  you do → what changed → how do you know. Whatever is still unresolved goes to the open
  questions.
- Every draft the user edits and approves is appended to `Writing samples.md` under
  "Liked", dated, with the type of text.

## Before you finish: the end of session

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
   onboarding finished 14 or more days ago, so the session that finishes it asks nothing), ask the
   four questions, one at a time, then write the dated
   block (`references/where-to-file.md`, "Brag log"). Skip when the user is clearly short
   of time; say when you will ask again.
4. **Outcome check.** Open `Applications.md` when it exists. For each application sent more
   than 7 days ago whose outcome still reads "waiting", ask once per session, in one line,
   whether there is news.
   Skip it when the **apply** skill already asked this session. Three weeks
   with no news: ask whether to write it down as silence. Write each answer as the **apply**
   skill's outcomes step says (`apply/references/lessons-loop.md`). Skip when the user is
   clearly short of time.
5. **Memory audit check.** If the last memory audit is 90 or more days old, or "never"
   and onboarding was more than 90 days ago, offer the quarterly audit
   (`references/memory-audit.md`). Do not run it unasked; it takes ten minutes.
6. **Open questions.** Add anything new. Remove what was answered today and say where
   the answer went.
7. **Feedback.** Last, so that no offer lands in the middle of the routine. Skip this step
   when a feedback report was just made, or when the user is short of time. Otherwise read the
   Feedback lines of the housekeeping block and take the first case that fits:
   - The line named "Feedback" says "not asked yet" or is missing, and "Feedback last offered"
     is 14 or more days ago or never: ask the consent question once, in the user's language,
     in the words of the feedback question of the Quick start close (**career-brain-setup**,
     `references/quick-start.md`). Write today's date on "Feedback last offered" the moment you
     ask, and the answer on the Feedback line as the close says. No offer follows it in this
     session. A user who said no is never asked again.
   - The line says "paused", "Feedback paused on" is 30 or more days ago and has no "reminded"
     after the date, and step 3 wrote a brag log block (the two-week check): say once, in one
     sentence, that the feedback offers are paused and can come back whenever the user says
     so. Then write "reminded" after the date on "Feedback paused on". Do not mention it again.
     A new pause writes a new date, and allows one new mention. When the user says they want
     the offers back, do what the Offers section of **send-feedback** says for that case. When
     the line says "paused" and "Feedback paused on" is "none" or missing, write today's date
     there and say nothing.
   - The line says "offer" and step 3 wrote a brag log block or step 4 wrote an outcome: run
     the Offers section of **send-feedback**.
8. **Update the "last updated" date** on the first line of the main file and the
   housekeeping lines, including "Plugin version".
9. **Report**, in plain words, three to six lines: what was saved and where, what moved,
   what is due next. No section numbers, no file jargon beyond the file names.

If you have no write access to the folder, do the same steps on paper: output one
PENDING NOTES block and ask the user to drop it in the folder (`references/pending-notes.md`).

## The two-week check-in

When the user accepted a scheduled check-in during onboarding (every other Monday, ten
minutes), that session runs: the brag log questions, the outcome check on applications, the
open questions that can be settled in a sentence, the main-file length check, and the
feedback step (step 7 of the end-of-session steps). Nothing else. The scheduled task
runs only when the user's computer is on with Claude Desktop open; when it did not run,
the end-of-session check above catches up.

## Quarterly memory audit

Claude's own memory drifts: it keeps old titles, remembers a draft as a fact, loses a
constraint. Once a quarter, compare what Claude believes with what the Brain says, prune
the memory, and log the date. The same audit tidies `Lessons.md`: merge rules that say the
same thing, recount the evidence from the log, and move a rule with no new evidence in six
months to the archive. Step by step in `references/memory-audit.md`.

## Wording rules

- Speak the user's language. File and folder names and the section titles stay in English.
- Plain words only. Never say "file header", "template", "Section 2", "schema", "frontmatter".
  Say "the top line of your file", "your verified facts", "your guardrails", "your
  finished wording", "your decisions", "your open questions".
- Short, concrete sentences with one real detail where an adjective would go. No praise
  for the sake of it.
