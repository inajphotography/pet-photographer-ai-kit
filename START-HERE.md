# Start here: the map of your business folder

Read this first, every time you're lost. It says what every folder is for and what to open when. Your own, more detailed file map is in `business/context.md` once you've done step 9.

## Open only when you need it

| File | Open it when |
|---|---|
| `business/context.md` | Always. Claude reads it for you at the start of every chat. |
| `brand/voice.md` | Writing anything in your name. |
| `offer/offer.md` | Anything with a price in it. |
| `ideal-client/ideal-client.md` | Writing for your clients, or testing a caption or reply. |
| `brand/brand.md` | Designing anything: a page, a PDF, a graphic. |
| `decisions.md` | You've made a business decision, or you want to see what's waiting on your yes. |
| `TODO.md` | You want to see which steps are done and what's left. |

## The folders

| Folder | What it is for | Made by |
|---|---|---|
| `business/` | Your business in one file: who you are, how clients buy, your goals, your rules | Step 1, added to by step 9 |
| `ideal-client/` | Who you're for, in detail | Step 2 |
| `offer/` | Your real price list and how booking works | Step 3 |
| `brand/` | How you sound and how you look | Steps 4 and 5 |
| `content/` | Your posts | Step 6 |
| `enquiries/` | Draft replies to the enquiries you get most | Step 7 |
| `tools/` | Things you build for yourself, like your in-person sales ordering app | Step 10 (optional) |
| `outputs/` | Finished drafts for you to check, with the date first | Any chat |
| `.claude/agents/` | Your helpers, one file each: `enquiry-desk`, `content-lead` and `checker`. Hand a job to the right one. | The kit |
| `scripts/` | A helper that checks your computer is ready. Leave it alone | The kit |

Files in the top of the folder: `CLAUDE.md` and `AGENTS.md` (the rules Claude and Codex follow), `README.md` (setup), `TODO.md` (your steps), `decisions.md` (your decisions and what's waiting on you), `SECURITY-CHECKLIST.md`.

## What Claude may do, and what it asks first

Every folder follows the same ladder, so you only need to learn it once.

| Level | What it means |
|---|---|
| **Does on its own** | Reads your files. Drafts. Organises. Saves to the file a step names. |
| **Asks first** | Deleting, moving or renaming a file. Changing something you've already confirmed. Anything with a price in it. Anything a client will see. |
| **Never** | Sends, posts, publishes, books, charges or pushes anything. Everything is a draft for you to check, even if you ask. |

## Your helpers

Three helpers each have their own file in `.claude/agents/`. Each file says what the helper reads, what it makes, what it may do alone, when it stops to ask you, and how it learns from your feedback.

- **enquiry-desk:** drafts replies to enquiries and follow-ups.
- **content-lead:** plans a full week of content. It asks about a session and your week, can research what's working (with your yes), drafts posts, carousels, reels, stories and behind the scenes, then tests them as your ideal client before you see them.

Skills the content lead (or you) can run any time: `/hooks` for first lines, `/repurpose` to turn one piece into several posts, `/carousel` to write and design a carousel with your photos and colours.
- **checker:** reviews a draft before you see it as final: prices, claims, your voice, privacy. It never edits.

Say "use the enquiry desk for this" or "ask the checker to look at that". When you give feedback on what a helper made, it will propose a rule and ask for your yes before it changes its own instructions.

## A weekly rhythm

You don't need to do all of this. Pick what fits.

- **When something changes:** say "fix that and save it to my files". The file that owns it gets updated, not only the chat.
- **When you make a decision:** say "log that decision". Claude adds it to `decisions.md` with the date and your reason.
- **Once a week:** open a new chat in this folder and say "weekly check-in". Claude tells you what's waiting on your yes, what has stalled, and one next move.
- **Once a month:** check "What's live right now" in `business/context.md` and update anything that has changed.
- **When your prices change:** run `/offer-pricing`, then `/build-a-tool` again if you built your ordering app.

## If you get stuck

- Type `/setup-check` to check your computer.
- Check the chat says your kit folder under the message box. If it says "no folder", click **Choose folder** and pick it.
- Ask Claude "what now?" and it will suggest ideas that fit your files.
