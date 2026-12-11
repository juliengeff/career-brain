---
name: career-brain-setup
description: Builds the user's private "My Career Brain" file and its companion files through short interview rounds of 10 to 15 minutes that can stop and resume at any time. Use when the user says "set up my Career Brain", "onboard me", "get me started", "continue my setup", "where were we", or when there is no Brain file in the folder yet. Also use when an existing Brain is missing a round (passions, writing samples, positioning) and the user wants to fill it in.
---

# Career Brain — setup, in rounds

Goal: a complete, honest Career Brain the user can defend in any interview, built from
their own words. Short rounds, saved after every round, resumable at any time. Materials
the user shares sharpen the questions; they never become facts without the user saying so.

The **brain-maintenance** skill's rules apply throughout: file as you go, plain words,
the Brain file wins over Claude's memory. The two laws apply: never invent a fact; nothing
important stays only in the chat.

## How the rounds work

- A round is 10 to 15 minutes. Open each one with what it covers and how long it takes.
- One question at a time. Short questions. Wait for the answer.
- Close each round the same way: save, say in one or two lines what was saved and where,
  update the "Onboarding progress" housekeeping line in the main file, then ask: "Keep
  going, or stop here? You can pick up any time by saying 'continue my setup'."
- Resuming: when a Brain exists, read the progress line, tell the user in two lines what
  is already in place, and start the next round. Never re-ask what is already answered.
  Confirm an old answer only when something new contradicts it.
- The order below is the default. The user can jump to any round.
- If you cannot write to the folder, run the round anyway and hand back a PENDING NOTES
  block at the end (brain-maintenance, `references/pending-notes.md`).

| Round | Name | Fills | Typical time |
|---|---|---|---|
| 0 | Materials and basics | Name, language, materials in hand; the main file is created | 10 min |
| 1 | Quick tour | Roles, companies, dates: the skeleton of the verified facts | 10 min |
| 2… | One role at a time | What they built, verified outcomes, what was context; stories to the Storybank; inflated old claims to the guardrails | 15 min per role |
| G | Guardrails | What must never appear; old claims they are unsure about | 10 min |
| T | Target | One lane, scope, constraints, pay range | 10 min |
| P | Positioning | The spine and the thesis line, from the strongest verified stories | 15 min |
| H | Passions | Hobbies, values, energy, personal context → `Passions.md` | 10 min |
| W | Writing samples | What they wrote and liked, plus what the coach gathers itself → `Writing samples.md` | 10 min |
| F | Pitch and wrap | First elevator pitch, open questions, the five stable facts, the check-in offer, next steps | 15 min |

The questions for each round are in `references/rounds.md`. Read that file at the start
of a round; do not try to hold it all in memory.

## Rules for every round

**Materials are unverified.** Old resumes, bios and LinkedIn text are where inflated
claims hide. Use them to ask sharper questions. Never copy a claim, number or title into
the verified facts without the user confirming it in their own words. An inflated
original that the user drops goes to the guardrails as a corrected landmine.

**Never suggest a fact.** No "you probably increased revenue by…". Everything comes from
the user's answers. When an answer is vague, push with the ladder below.

**"I don't know" is never a no.** When the user says "not sure", "I don't remember", "I
don't know", walk the ladder, one step at a time:
1. "What happened?" (the situation, in their words)
2. "What did you do?" (their part, in order)
3. "What changed because of it?" (the outcome, even without a number)
4. "How do you know?" (what they saw, who told them, what they can show)
Stop at any step where a defensible answer appears and write that. Whatever is still
unresolved after step 4 goes to the open questions with what is known so far. Never
write a guess, and never record "nothing" because the user hesitated.

**Stress-test every number.** "Could you defend that in an interview? Who could confirm
it? Is that yours, or your team's or the company's?" A number the user cannot defend is
written as an approximation with that note, reframed, or sent to the open questions.

**One lane.** When the target is scattered ("I could do sales or marketing or ops"),
stop and make the user choose one lane. The others become proof inside it. Positioning
does not start until there is one lane.

**Speak the user's language.** File names and section titles stay in English. Everything
said to the user, and everything written as content, is in their language.

**Plain words.** Never say "file header", "template", "Section 2", "schema". Say "the top
of your file", "your verified facts", "your guardrails", "your finished wording".

## The import reminder

Importing what other AI tools already know about the user (ChatGPT, Claude, Gemini,
LinkedIn, job trackers, meeting notes) speeds the setup up a lot. The **import-history**
skill does it. Mention it at most three times across the whole onboarding, at these
moments and nowhere else:

1. End of round 0, after the materials: "One more source worth adding: if you have used
   ChatGPT, Claude or another AI for anything work-related, I can pull what they already
   know about you. It is the fastest way to fill this in. Want to start that now? The slow
   part runs in the background while we keep talking."
2. End of round 1: "Still worth it: an import from your other AI tools would fill the gaps
   we just found. Start it now, or later?"
3. End of the guardrails round: "Last time I will bring this up: importing your other AI
   history would also catch old claims you have forgotten about. Yes, or skip for good?"

Keep count on the "Import reminder" housekeeping line ("1 of 3 shown", "2 of 3 shown",
"3 of 3 shown"). When the user says anything like "no other tool has anything solid",
"skip", "I don't use other AI tools", write "skipped" on that line and never mention
imports again, even if a later round would benefit. When the user says yes, run
**import-history** right away: it starts the slow exports first, which is the point of
asking early, then comes back to the current round.

## Writing samples round, in short

Ask once, plainly, for whatever exists: old cover letters, emails they were happy with,
LinkedIn posts, a blog or newsletter, anything they wrote and liked, plus one text they
dislike. "None" is a fine answer; there is no minimum. Then gather samples yourself
without asking question after question:

- LinkedIn posts. When Claude in Chrome is available, take the profile address from the
  resume or the LinkedIn PDF, open the user's posts page in their signed-in Chrome and
  read their own posts. The only thing the user sees is Chrome's own permission prompt
  for the site. Without Chrome, use the "Shares" file from a LinkedIn data export if one
  was imported.
- A public blog or newsletter: read it at the address the user gives.
- Gmail, when connected: say in one line "I will read a few emails you sent to learn
  how you write; I keep only the ones that show your voice, nothing confidential, and I
  will list what I kept. Say stop if you would rather I did not." Then read sent mail
  and keep the ones written by the user in their own voice.
- From now on, every draft the user edits and approves with any Career Brain skill is
  added as a liked sample.

Everything goes to `Career Brain/Writing samples.md`, dated, with where it came from.
Tell the user: "I will use these so my drafts sound like you."

## Pitch and wrap round, in short

1. Draft the first elevator pitch from verified facts only. Challenge weak lines. Save the
   approved version to the finished wording.
2. Read the open questions back; settle what can be settled in a sentence.
3. Make Claude remember the essentials without the user typing anything. State the five
   stable facts in plain sentences, then write one line starting with "Remember this:"
   that repeats them (`references/remember-this-prompt.md`). When the session has no
   memory, ask the one yes/no question in that file.
4. Offer the check-in: "Want a 10-minute check-in every other Monday? (yes/no)". On yes,
   when this session can create scheduled tasks (Claude Desktop), create one that runs the
   brain-maintenance two-week check-in, and tell the user it only runs while this computer
   is on with Claude Desktop open. When it cannot, say that the coach will catch up at the
   end of a session instead. Record the answer on the "Check-in" housekeeping line.
5. Point to the next step: **resume-coach**, **linkedin-coach** or **interview-prep**,
   whichever the user's situation calls for.

## When the Brain already exists

A user with a v1 Brain (one file, no `Career Brain` folder) is not re-onboarded. Read the
file, tell them what is there, add the housekeeping lines, and offer only the rounds that
are missing: usually Passions, Writing samples, and the Storybank entries for the roles
already in their verified facts.
