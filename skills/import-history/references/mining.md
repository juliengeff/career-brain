# Mining: from raw text to the inbox

Read the pasted answer or the converted files and sort every usable piece into one of
six buckets. Each piece becomes one inbox entry with its source and date. Keep the
original wording; do not summarize a number or a claim into something sharper.

## The six buckets

| Bucket | What goes in | On "yes", moves to |
|---|---|---|
| Fact candidate | A company, title, date, location, outcome, number, education line | Main file, verified facts (numbers only if the user can defend them today) |
| Story | A situation the user described: what happened, what they did, what came of it | `Storybank.md`, with strength and the earned secret asked for |
| Past draft, verbatim | A resume summary, cover letter, LinkedIn text, email, bio the tool wrote or the user wrote | `Writing samples.md` if the user wrote it or still likes it; `Archive.md` otherwise, as material |
| Decision or preference | What the user wanted, ruled out, chose; the pay floor and target; constraints | Main file, positioning or decisions log, dated |
| Advice received | Advice the user accepted or acted on | Main file, decisions log, as "advice taken, [date]" |
| Contradiction | Two sources that disagree: two titles for one role, two dates, two numbers | Main file, open questions, both versions shown; or guardrails as a corrected landmine once settled |

Hobbies, interests and personal projects are fact candidates that move to `Passions.md`
on a yes.

## The inbox entry

```
## [bucket] — [one-line summary]
- **Detail:** [the candidate, kept close to the original wording]
- **Source / date:** [ChatGPT chat "Rewrite my resume summary", 2025-03-12]
- **Conflicts with:** [what the Brain says now, if anything]
- **Status:** waiting
```

Write entries newest first. When the same claim shows up in several places, one entry
with all sources listed.

## What not to import

- Anything the other tool invented on its own: a number the user never said, a title
  the tool "improved". When unsure whether the user said it, mark the entry "tool's
  wording, not confirmed as the user's".
- Pay history: what the user earned, was raised to or got as a bonus or equity. Skip it
  and say so in one line. Only the pay floor and target are kept.
- Private matters that have nothing to do with work or the user's interests. Say they
  were skipped; do not list them.
- Other people's confidential information from meeting transcripts.

## Review wording

"Here is one from your ChatGPT, March 2025: 'Led a team of 12 and cut churn by 30%.'
Your file says the team was 8. Which is right, and can you defend the 30% today?"

On yes: "Saved to your verified facts with the 8." On no: "Archived with your note."
On not sure: walk the ladder, then "I will leave it in your open questions with what
we know."
