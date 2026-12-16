# The browser, the form and the field sheet

## Which route

Find out by trying, and say the result in one line. Never promise more than the tool did.

1. **A browser the user is signed into.** On Claude, the Claude in Chrome extension. On ChatGPT,
   the Chrome extension turned on under Computer Use. Try one harmless read of the posting page,
   then one harmless entry in a field that is not part of the application, when the page has
   one. Nothing documents whether these extensions can fill a form, so find out by trying. When
   it works, fill the form there and show the user what you filled. When it does not, take the
   paste route and say so in one line.
2. **No browser.** When the user pasted the posting with its questions and gave no address, go
   straight to the pack. Otherwise, before the paste route, offer to turn a browser on and say
   why in one line: "With a browser I can read the form and fill it while you watch." Walk the
   user through it the way **schedule-scan** does, which describes the steps for each
   assistant. When they say no, or it will not work, take the paste route.
3. **The paste route.** The user pastes the posting. When the questions are not in it, you ask
   them to paste the form's questions one by one, since you cannot see them. The answers come
   back as a clipboard pack.

## LinkedIn

Read only, in a live session, with the user present and the browser path working. Read the
posting. Do not fill anything, do not click Apply, do not message or connect, do not scroll
through pages in a loop, and stop at once if LinkedIn shows a warning, a check or a sign-in
prompt. The answers go in a pack for the user to paste. LinkedIn's terms prohibit automated
access, and this has not been approved by LinkedIn; say that plainly when asked. When the
application leaves LinkedIn for the employer's own form, the browser route applies to that form.

## Forms with a bot check

When the form shows a check that asks the user to prove they are human, or a puzzle, stop
filling. Give the pack instead, one copy block per field, and let the user do the check
and the typing. Never try to get past one.

## The field sheet

Build it before any writing, from the posting and every step of the form. One line per field:

- the label as the form shows it, and the step it is on;
- required or optional, the limit in characters or words, the accepted file types;
- the kind: short text, long text, choice, yes or no, date, upload, checkbox;
- the source of the answer once you have mapped it: Brain fact, resume, story, standard answer,
  the user this session, or UNKNOWN;
- whether it is the user's own to answer (below).

A form in several steps: read each step. When a step cannot be seen until the one before is
filled, say so, read it when the user moves on, and ask the questions it raises in a second
short batch. Use Next only to read ahead on a form that allows it. Never press Submit, Send or
the last confirm button.

## The user's own fields

Hand these over in one line each and never answer them:
- gender, ethnicity, race, age, disability, veteran status, religion, any other demographic
  question;
- criminal record, health, drug tests, references' personal details;
- any checkbox that accepts terms, gives consent or says "I certify that the information is true";
- a signature and a date of signature;
- account creation, a password, a code sent by email or text;
- anything that gives a payment detail or an identity number.

## Standard answers

Some fields come back on every form: the name as it should be written, email, phone, city, the
profile address, work authorization, notice period, earliest start date, relocation, languages,
how the user heard about the job. The main file already holds the name (its top line), the
city and the languages. The rest is not in it, so the first time one is asked, it is unknown
until the user answers. A question about motivation ("why do you
want to join us?") is never a standard answer: it needs the user's own reason each time. Save the answer in `Applications.md` under the standard answers,
with the date, and use it on the next form. Ask again when the user says it changed, or when the
answer is more than six months old.

A field that asks what the user earns now or earned before is the user's own: hand it over, and
never write the figure in a file or a pack. A field that asks what pay they expect gets the
user's say-so first, and the target from the positioning is the most you offer.
