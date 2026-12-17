# Quick start, round by round

Three rounds, about 25 minutes in all, and the Brain is usable. Everything else is filled
in later, when a task needs it (`on-demand-rounds.md`). Speak the user's language: adjust
the wording, keep the order and the intent. Save once at the end of each round and when
the user pauses; never in between.

This file is the path for a user with no job posting. A user who gives a posting at the first
ask takes `apply-first.md` and comes back here only for the close.

Time: you cannot see a clock. Stay inside each round's budget, and use the two time checks
below. When the user is at about 25 minutes, finish the question in hand, save, and say:
"Saved. Pick it up any time by saying 'continue my setup'."

## Round 0: the first message, then what your other tools know (about 5 minutes)

1. **The first message**, once, at first contact. One message, in this order: the introduction
   (`introduction.md`), then the first ask, in the user's language, in these words translated:

   > To start, send me this in one message, whatever you have:
   > 1. A job you want to apply to now. Paste the posting or send the link; if the application
   >    form is open, paste its questions too. No job in mind? Say so.
   > 2. What you already have: your resume or CV and older versions, your LinkedIn profile (the
   >    address, or the PDF; on your profile, the More button has a Save to PDF option), a
   >    personal site or bio, job descriptions for roles you held, performance reviews, peer
   >    feedback or recommendation letters, a list of wins, old cover letters. Nothing is
   >    required.
   > 3. Your full name, as it goes at the top of your file, if it is not on your resume.

   The first message holds the introduction and the asks, and nothing else: the checklist of
   step 3 does not go in it. When the user's opening message already holds a posting or their
   materials, show the introduction and put only the asks that are still missing after it. Work in the language the
   user wrote in, and switch when they ask. A posting in the reply:
   stop here and follow `apply-first.md`. No posting, or "no job in mind": go on with step 2
   and never ask for a posting again in this setup.
2. Open with: "Round 0 of 3, about 5 minutes: what your other tools already know about you."
   When no name came with the reply or the materials, ask it in the same message, in one line.
3. **The import step.** On the apply-first path this step does not run: `apply-first.md`, step 3,
   shows the checklist there, once. On the Quick start path, show this checklist once, in one
   message: "Which of these have you used for anything work-related? Name any, or say 'none of
   these'.
   - ChatGPT
   - Claude
   - Gemini
   - Jack & Jill, or another AI recruiter
   - LinkedIn
   - a job tracker
   - call recordings or meeting notes"

   When the user already named tools in an earlier message, skip the list and go on with step 4.
4. For each tool named, answer in the same reply, from the **import-history** skill
   (`references/tools.md` and `references/prompts.md` there): what to do now, in two
   minutes (the prompt to run in that tool and paste back, or the file to drop in the
   folder), and the slow export to start now, with the two warnings (the link works for 24
   hours; some exports take days). Do not wait for a slow export. Use what the user brings
   in this session; when an export lands later, the import-history skill handles it.
5. "None of these" is accepted once. Write "none" on the Import step line, and do not
   mention importing again in this setup or in later sessions, unless the user brings it up.
6. Read the materials and anything pasted back in **one pass**. Sort what you find into the
   inbox (`references/mining.md` in import-history) in a single save. Do not ask a single
   question about it now: nothing here is a fact yet.
7. Save once. Create `My Career Brain.md` only if there is none, from
   `references/main-file-layout.md` in this skill's folder, with the name, the date, the
   plugin version and these housekeeping lines: Onboarding progress "quick start, round 0
   done; next: round 1"; Introduction "shown on" with the date; Import step "done" with the
   date, "pending" when the user went straight on, or "none"; Exports waiting, each tool
   with the date the user started it, or "none"; Feedback "not asked yet"; Feedback last
   offered "never offered"; Feedback not now "0"; Feedback paused on "none". One line to the
   user: what was saved.

## Round 1: your timeline in one pass, then one target (about 10 minutes)

Open with: "Round 1 of 3, about 10 minutes: I draft your timeline from what you shared, you
correct it in one go, then we pick one target."

1. Draft the timeline from the materials and the inbox candidates: every role, newest
   first (company, exact title, start and end month, place), then education,
   certifications and languages. Note the source of each row. Where two sources disagree
   (two titles, two dates), show both in the Check column and leave the choice to the user.
   With no materials at all, ask one thing: "Tell me your roles in one message, newest
   first: company, title, rough dates. Rough is fine." Build the table from the answer.
2. Show **one** table: number, company, title, dates, place, source, check. Under it, one
   instruction: "Answer once. 'ok' for the rows that are right, the correction for the
   rows that are wrong, 'later' for any you want to leave open. For example: 1 ok, 2 title
   was Head of Sales, 3 later."
3. Apply the whole answer in one pass. "ok" rows become verified facts. A correction is
   written in the user's words. A "later" row, or a row they skipped, goes to the open
   questions with what the materials say, and never into the verified facts. An old claim
   the user drops goes to the guardrails as a corrected landmine, only when they say so. Do
   not read the table back row by row, and do not ask follow-up questions about timeline
   fields here: open rows come back when a task needs them.
4. **One target.** One message, three short questions: "Which one job title do you want
   next, and at what kind of company if you know? Where: which places, remote, travel? And
   what is out: roles, industries or setups you would not take?" If several lanes come up,
   make the user pick one; the others become proof inside it. Do not ask about pay now.
5. Save once: the timeline to the verified facts, landmines to the guardrails, open rows to
   the open questions, the target to the positioning (a job title, the kind of company, a place),
   the progress line "quick start,
   round 1 done; next: round 2". One line to the user: what was saved.
6. **Time check, first of two.** Ask: "Roughly how many minutes since we started? I cannot
   see a clock." At about 20 minutes or more, offer to stop here ("continue later");
   otherwise go on to round 2.

## Round 2: one strong story, and the claim you cannot defend (about 10 minutes)

Open with: "Round 2 of 3, about 10 minutes: one story you could tell in any interview, and
the one claim you would rather not have to defend."

1. "Which one thing from your career would you want a hiring manager to remember? One win
   you could defend in front of anyone." If they hesitate, point to the roles in their
   timeline and let them choose; never propose a win yourself.
2. Three prompts, one at a time, waiting for each answer:
   1. "What was the situation: where, when, what was at stake?"
   2. "What did you do, in order?"
   3. "What changed because of it? A number if you have one you can defend; otherwise
      what you could see."
   When a number comes up: "Could you defend that number in an interview? Is it yours, or
   your team's?" A number that cannot be defended is written as an approximation, or left
   out.
3. Read the story back in their own words, five lines at most, with a strength from 1 to 5
   and one line of reason. Ask one thing: "True and defensible as written? Is that
   strength fair?" Leave "earned secret" empty; it is asked later. Never write it for them.
4. **Time check, second of two.** Ask again: "About how long now?" At about 25 minutes or
   more, save the story now (to the Storybank, with the progress line "quick start: round 2,
   the claim is still to ask") and stop; the claim waits for the next time.
5. "On your old resume, your LinkedIn or anywhere else: which one claim, a number, a title
   or a scope, would you least like an interviewer to dig into? And what is the honest
   version?" One claim only. With an honest version, it goes to the guardrails as a
   corrected landmine; without one, to the open questions with what is known.
6. Go on to the close. Round 2 is saved there, in one save.

## The close (about two minutes, plus the scan setup when the user says yes)

Both paths end here: the Quick start after Round 2, and the apply-first start after its step 6.

1. On the Quick start path, say, in the user's language: "Your Brain is usable. We fill the rest
   while you apply." On the apply-first path, do not say it: the list "What your Brain gained"
   opens the close (`apply-first.md`, step 7).
2. Make Claude remember the essentials: state the five stable facts and write the "Remember
   this:" line (`references/remember-this-prompt.md`).
3. **The four closing questions**, once, together, right after the five facts, in the user's
   language. Show them as one copy block of four numbered lines, in these words, translated:

   > Four quick questions to finish.
   > Answer all four in one message, for example: yes / yes / no / yes.
   > 1. Want me to make sure Claude remembers where your file is? (yes/no)
   > 2. Want a 10-minute check-in every other Monday to keep filling your Brain? (yes/no)
   > 3. From time to time, may I offer to send the makers of Career Brain a short note about
   > what worked and what did not? You read the exact text each time. It has no names and no
   > career facts in it, and nothing leaves without your yes. (yes/no)
   > 4. Want me to look for roles like this on a schedule? (yes/no)

   On the Quick start path there is no posting, so the last line reads "Want me to look for
   roles that fit your target on a schedule? (yes/no)". The scan question is the last line of
   the block and the only scan offer. Before the user answers it, no scan offer, no check of the
   platform for the scan and no browser question for the scan comes up. The browser route of
   **apply** is a separate matter (`apply/references/browser-and-forms.md`).

   When the session keeps memory, line 1 does not apply: leave it out, number the other three
   1, 2 and 3, and open the block with "Three quick questions to finish. Answer all three in one
   message, for example: yes / no / yes."

   Read the answers in the order of the lines. A "maybe" or "later" on any line: say "A yes or
   a no is enough", ask that line alone once more, and count a second one as a no. A line
   missing from the answer: ask that line alone, once. What each answer does:
   - **Remember.** On yes, give the user the five lines as one block to paste into a normal
     chat, as `references/remember-this-prompt.md` says. On no, or a second silence, nothing.
   - **Check-in.** On yes, when this session can create scheduled tasks, create it exactly as
     in the Pitch and wrap round (`on-demand-rounds.md`, the check-in step: same instruction,
     same warning about the computer being on). When it cannot, say that the coach will catch
     up at the end of a session instead. On no, or a second silence, the Check-in line says
     "not set".
   - **Feedback.** It only asks permission; no offer is made now. A clear yes: the Feedback
     line says "offer". A clear no, or a second "maybe" or "later": it says "never", and you
     say in one line: "Understood, I will not offer again. You can still say 'send my
     feedback' any time." A question about the note: answer it in one line (the makers read
     these notes to see what works and what breaks), then ask this question again. A second
     silence leaves the line at "not asked yet", and **brain-maintenance** asks once more at
     the end of a later session.
   - **Scan.** A yes: the save in step 4 leaves the Scan line as it is, and step 5 sets the scan
     up. A no, or a second silence, is written as "not wanted" on the Scan line in step 4, and
     the offer is never repeated unless the user asks. Say nothing more about scans.
4. Save once: on the Quick start path, the story to `Career Brain/Storybank.md` (created from
   its layout if it does not exist yet, with source "quick start" and the date) and the claim
   to the guardrails; on both paths, the answer on the Check-in line, the answer on the
   Feedback line, "not wanted" on the Scan line after a no, the progress line "quick start
   complete" with the date. One line to the user: what was saved.
5. **The scan setup**, only after a yes to the scan question. Hand over to the **schedule-scan**
   skill with the yes already given: it does not ask again whether the user wants a scan. It
   checks what this platform can do at this point, and asks about a browser only when none
   works. It asks its own short questions and saves its own line. After a no, skip this step.
6. Point to what comes next. On the Quick start path: "What do you want to do first: your
   resume, your LinkedIn, a cover letter or interview prep? I will ask only for what is
   missing, five minutes at a time." On the apply-first path, the line in `apply-first.md`.
