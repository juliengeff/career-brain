# The apply queue and bulk mode

## The queue line

The scheduled scan ends each shortlist with a block called "Apply queue". One line per posting,
four parts separated by a vertical bar, and an address at the end when the listing showed one:

title | company | fit n of 5 | source | address

With made-up values, a line reads: Growth Marketing Manager | Example Co | fit 4 of 5 | a job
board | the address, when the listing showed one.

The fit score is the scan's own, from 1 to 5, against the target only (the scan sees nothing
else about the user): 5 means the title, the kind of company and the place all match and no
"out" item applies; each mismatch takes one point off. It is a first filter. The readiness score
in **apply** says what the Brain can back, and it replaces the fit score once the posting is read.

The queue is the scan's own files in `Career Brain/Scan/`, or a block pasted into the chat when
the scan ran in the cloud. **apply** takes either. A line the user picks is recorded in
`Applications.md` under "Queue" with the date. It moves to "Sent" when the application is
prepared, with the status "prepared", and the status becomes "sent on [date]" when the user says
it is sent. The outcome reads "waiting" until the user reports news.
A line the user passes on is written under "Queue" as "passed on" with a word on why, in the
form given in the layout, and **apply** does not show it again.

## Bulk mode

The user says "apply to today's list", or names several postings. Work in this order.

1. **Choose.** Show the queue lines of the latest scan, or the postings the user gave, and ask
   which to prepare. Five per batch at most. The rest stay in the queue for the next batch.
2. **Read all first.** Open every posting and read every form, field by field, and build one
   field sheet per posting, before writing anything for any of them.
3. **One batch of questions.** Merge every UNKNOWN field across the postings. A question that
   several forms ask (notice period, work authorization) is asked once and applies to all of
   them. A question about one posting is labelled with the company. One numbered message, once.
   Answers go to the standard answers and to the Brain as usual.
4. **Then one by one.** For each posting: tailor, ATS checks, readiness score, gate, as in the
   steps of the skill. Each posting has its own gate. A posting that fails and cannot be fixed
   now is set aside with the reason in one line, and the others go on.
5. **The list of what is ready.** With a browser: one tab per posting, form filled, not
   submitted. Without one: one clipboard pack per posting. Say for each: company, role, what is
   left for the user, and where the files are. The message ends with the sentence "Ready. Read
   it once more, click Submit yourself, and tell me when it is sent." as its last line.
6. **The user submits each one.** Log each as prepared; log it as sent when the user says so.
   Several can be reported at once.

When the batch mixes strong and weak fits, say which ones deserve the user's time first.
