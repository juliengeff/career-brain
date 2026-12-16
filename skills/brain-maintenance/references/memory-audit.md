# Quarterly memory audit

Claude keeps its own memory about the user, separate from the Brain files. It is useful
and it drifts. This audit, once a quarter, puts the file back in charge. Budget: about
ten minutes. Run it only when the user agrees.

## Steps

1. **Dump.** Ask Claude's own memory, in the current chat:
   "Write out your memories of me verbatim." Keep the result as a list.
   If this session has no memory (some local sessions do not), say so and ask the user
   to run that sentence in a normal Claude chat and paste the answer back.
2. **Tag.** For each remembered item, tag it:
   - HIGH: matches the Brain exactly, or is a stable fact (name, lane, file location).
   - MED: close to the Brain but older, vaguer or slightly off (an old title, a rounded number).
   - LOW: not in the Brain at all, or contradicts it, or is a draft remembered as a fact.
3. **Compare.** Put the MED and LOW items next to what the Brain says. Show the user the
   list in plain words: "Claude remembers X; your file says Y."
4. **Interview.** One item at a time, MED and LOW only: "Which is right?" The user's answer
   updates the Brain where needed (verified facts, positioning, guardrails) and marks the
   memory item keep or forget. Anything unclear goes to the open questions.
5. **Prune.** A skill cannot edit Claude's memory. Give the user the exact sentences to say
   in the chat, in one copy block: "Forget that I …" for each item marked forget, and
   "Remember that …" for each correction worth keeping (the five stable lines first). Also
   point to the memory settings of the app, where memory can be viewed, edited and deleted by
   hand; the menu names change, so say where to look and let the user find the exact entry.
6. **Lessons.** When `Career Brain/Lessons.md` exists, read it whole. Merge two rules that say
   the same thing into one. Recount each rule's evidence from the log lines that back it, and
   correct the number. A rule with no new evidence in six months goes to `Archive.md` with
   its date and the reason; the log lines stay where they are. Say in two lines what changed.
7. **Log.** Write today's date on the "Last memory audit" line of the housekeeping block,
   and one decisions-log line: what was pruned, how many items.

## Standing rule, every skill

The Brain file wins over memory. When Claude's memory offers a fact that is not in the
file, the coach says so and asks before using it. Deleting a chat does not delete its
memory, so the audit is the only place where old beliefs get cleaned out.
