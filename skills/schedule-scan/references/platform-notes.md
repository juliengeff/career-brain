# What scheduled tasks can and cannot do

Verified 2026-12-14 from the platforms' own documentation. Plans change: when the tool you
are using says something different, believe the tool and say what it said. Never promise
more than this page says, and never state a limit as a fact about the user's plan unless the
tool has just told you.

## Creating the task

- Neither platform documents a way to ask what it can do. You find out by trying: look for
  a way to create and list scheduled tasks in this session; try it; when it fails or is not
  there, say so plainly and take the fallback in SKILL.md.
- ChatGPT: a task is created from the Scheduled page or by asking in chat, and a skill may
  create or update one. Each plan has a limit on active tasks (Free and Go 3, Plus 5,
  Business and Edu 10, Pro and Enterprise 15). On Free and Go a recurring task runs at most
  once a day and only in a morning or a night window. Plus offers exact times. A standalone
  task starts a new chat for each run and reports on the Scheduled page, with a push or email
  notice. A task made inside a Project cannot read that project's files. A step that needs
  the user's approval pauses the run.
- Claude: scheduled tasks exist on every paid plan. Cloud mode runs with the computer off;
  a task tied to a local folder requires the computer to be on. Each run starts fresh. A
  connector tool set to "always ask" stalls the run. The notes say nothing about exact times
  or limits on the number of tasks: do not state any.

## Where results can go

- A run in the cloud, or on the web with the computer off, cannot reach the user's folder.
  Its results come to the chat or to the task's own page. Say that.
- A run on the user's computer can write to the Career Brain folder, but only while the
  computer is on and the app is open.

## Browsers

- Nothing documents a scheduled task driving a browser, on either platform. Never promise
  that a scheduled run can open a page in the user's browser, use their sign-in, or click
  anything. The scheduled scan uses web search and public job boards only.
- Claude in Chrome: an extension for Chrome, on paid plans. It has its own scheduled browser
  tasks, which run only while Chrome is open. Whether a scheduled task can drive it is not
  documented.
- ChatGPT: the browser it had before is retired. The current path is the Chrome extension,
  turned on in the desktop app under Settings, then Computer Use, then choosing the browser
  and adding the extension. It uses the user's own signed-in profile and asks permission per
  site. Whether it is offered depends on the plan and the computer. Other options exist (a
  built-in browser that cannot upload files, a cloud browser on paid plans); do not
  recommend them for this skill.

## LinkedIn

LinkedIn's terms prohibit automated access outside its approved interfaces. Unattended or
high-volume automation is where restrictions happen. A person using their own session, with
the coach reading along, is lower risk, and LinkedIn has not approved it. So: LinkedIn is
looked at only together with the user, in their own browser, in a live session. Never in a
scheduled task, never in a loop, never with a crawl.
