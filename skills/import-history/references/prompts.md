# Prompts the user pastes into their other tools

Hand these over in a single copy-paste block each, in the user's language (translate the
prompt; keep the structure). Tell the user: "Paste this in, copy the whole answer, and
paste it back here."

## ChatGPT: history and memory, in one go

```
Search everything you know about me: your memory and all our past conversations.
List, verbatim and without summarizing, in one code block, everything you find about:
- my jobs: companies, titles, start and end dates, locations
- outcomes and numbers I mentioned about my work
- stories I told about work: what happened, what I did, what came of it
- drafts you wrote for me, in full: resumes, cover letters, LinkedIn text, emails, bios
- my preferences and decisions about my career: what I want, what I ruled out, pay
- advice you gave me that I accepted or acted on
- my hobbies, interests, volunteering and personal projects
For each item add the date of the conversation when you can, and mark anything you
are not sure I actually said. Do not add anything you are unsure about.
```

If the answer is short, follow with: "Keep going. List everything else you have, in the
same format." ChatGPT's memory summary page is high level; the prompt gets more.

## Claude: memory, verbatim

```
Write out your memories of me verbatim, in one code block, with nothing left out.
```

## Claude: past chats (when the plan allows chat search)

```
Search my past chats for anything about my career and my hobbies: jobs, titles, dates,
outcomes, stories, drafts you wrote for me, decisions, advice, interests. List what you
find verbatim in one code block, with the date of each chat. Mark anything uncertain.
```

This is best effort: Claude searches, it does not export. Say so.

## What to tell the user about memory import

Claude has its own memory import for text pasted from another assistant. It is
experimental and may drop items, so the coach reads the pasted text itself and files it
through the inbox. Nothing is lost that way, and the user says yes or no to each piece.
