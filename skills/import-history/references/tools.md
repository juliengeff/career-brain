# Tools: the instant path and the export path

The checklist shown to the user, in this order: ChatGPT, Claude, Gemini, Jack & Jill or
another AI recruiter, LinkedIn, a job tracker, call recordings or meeting notes.

For every tool the user names. "Instant" means the user has something to paste within
minutes. "Export" means a file arrives later; start it at minute one. Two warnings go
with every export: the download link works for 24 hours, and some exports take days.

| Tool | Instant path | Export path | How long | What arrives | Notes |
|---|---|---|---|---|---|
| ChatGPT | The history-and-memory prompt (`prompts.md`) | Settings → Data controls → Export data. Available on Free, Go, Plus and Pro; not on Business or Enterprise. | Minutes to several days; can take up to 7 days. Link valid 24 h. | A ZIP holding the conversations file (and an HTML copy) | When the session can run code, convert it with the script in `import-script.md` (the ZIP can stay zipped); otherwise the user unzips it (say so in plain words) and puts the folder in their Career Brain folder, and you read the conversations file with the keyword route in the skill. Whether memory is in the export is unconfirmed. |
| Claude | The memory prompt; on plans with chat search, the past-chats prompt | Settings → Privacy → Export data. Free to Ultra; on Team and Enterprise only if the owner enables it. | Email link valid 24 h; may work once; may come as several ZIPs | Chat history and voice chats as text. Uploaded files are not included. | Copy conversation files into `imported/claude/` and read in parts. |
| Gemini | Copy and paste the chats that matter | Google Takeout → select only Gemini Apps | Hours to days | Chat history files | Copy into `imported/gemini/`, read in parts. |
| LinkedIn | On the profile, More → Save to PDF, drop it in the folder | Settings → Data privacy → Get a copy of your data. Choose the full archive. | A fast first file in minutes, the full archive within about a day | A ZIP of CSV files: Positions, Education, Skills, Messages, Shares | Best source for exact titles and dates. Shares holds the user's posts: writing samples. Still candidates until confirmed. |
| Job tracker (for example Huntr) | Copy and paste the board | The account's download-my-data option | Minutes | A ZIP of CSV files | Applications, stages, contacts, dates. |
| Call recordings and meeting notes (for example Granola, or a phone transcript) | Copy a meeting's notes, or drop the transcript file in the folder (see the capture-conversation skill for permission and consent) | Settings → Generate CSV | One export per 24 hours | A CSV with title, summary and transcript per meeting | Work meetings only. Basic plan covers the last 30 days. |
| Jack & Jill, or another AI recruiter | Copy what the recruiter AI knows about the user from the app and paste it | None known | Immediate | Pasted text | Rich and unvetted: every line is a candidate. |
| Other tools | Copy and paste the threads or transcripts that matter | Whatever the tool offers | Varies | Text | Same treatment: inbox first. |

## How to say it

"Start the export now; it arrives by email and the link only lasts a day, so download it
as soon as it comes. ChatGPT's can take up to a week. While we wait, run this prompt and
paste me the answer."

## Where the files go

Every raw file the user drops in, and every note made from one, lives under
`Career Brain/imported/<tool>/`. These files are never edited, never read as facts, and
mined once. After mining, say: "I have what I need from the export. The ZIP stays where it
is; delete it yourself whenever you like." The coach deletes no file.
