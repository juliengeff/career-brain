# Making Claude remember the essentials

Claude's own memory picks up stable facts the user and the coach state plainly. The user
never has to type "remember this". At the end of the Quick start the coach does three things.

## 1. Say the five stable facts out loud

In the user's language, as plain sentences, with the real values filled in:

1. "Your Career Brain is the file `My Career Brain.md` in [folder]. I read it before any
   career advice."
2. "Your name is [full name]."
3. "Your one target lane is [lane, as written in the positioning]."
4. "When my memory and your file disagree, the file wins, and I tell you."
5. "I never invent a fact about you. When something is missing, I ask."

## 2. Write the "Remember this:" line

Right after, one line in the reply, in the user's language, that repeats the five facts:

> Remember this: [name]'s Career Brain is `My Career Brain.md` in [folder]; read it before
> any career advice. Target lane: [lane]. The file wins over memory; flag conflicts. Never
> invent a fact about [name]; ask.

## 3. Fallback when the session has no memory

Some sessions do not keep memory (the session says so, or a memory tool is absent). Then
the closing block of the Quick start holds one more question, line 1: "Want me to make sure
Claude remembers where your file is? (yes/no)" (`quick-start.md`, The close). On yes, give
the user the five lines above as one block to paste into a normal Claude chat, and say that
Claude will keep them from there.

Never ask this question when memory is available: the two steps above already did the job.

## Keep the lines stable

These five lines should not change from session to session; memory works best with
facts that stay put. When the lane changes, the coach says the new lane once in a plain
sentence and writes the "Remember this:" line again.
