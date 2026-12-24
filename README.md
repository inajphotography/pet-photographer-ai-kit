# Pet Photographer AI Kit

*Working name.* Your pet photography business in one folder, so Claude or Codex knows your business, your client, your prices and your voice before you type a word.

Built by Ina Jalil (Ina J Education) for pet photographers. Run it in a live workshop, or step by step on your own.

## How it works

Every part of your business gets a folder. Every decision gets written into a file. Each step asks you questions one at a time, writes one file, and shows you what it saved. Each step reads the files from the steps before it, so the more you build, the less you re-explain.

## Before you start

- **Talk, don't type.** Click the microphone in the message box and talk your answers. You'll give it far more detail, far faster.
- **Give it an hour or two.** Steps 0 to 9 take most people one to two hours. Breaks are fine. Each step tells you where you're up to. Step 10, building your own tool, is optional and takes about another hour.
- **Always start in your kit folder.** Every new chat, check it says your kit folder under the message box. If it says "no folder", click **Choose folder** and pick it.

## What to gather first

You don't need everything, but the more you bring, the less Claude will ask you. Don't spend ages tidying anything. Rough is fine.

- **A price list or product guide.** Any format. Claude uses it to get every number right.
- **Real words from your clients.** Three to five of any of these: an enquiry email, a DM, a text from a client, a Google review. Your own replies are optional, and they help me see how the conversation went. Claude takes out surnames and contact details.
- **A transcript of you talking.** A client Zoom, a voice memo about a favourite session, or a video of you talking with its captions. This is how Claude hears your voice.
- **Two or three things you've written** that sound like you, and one that didn't.
- **Your brand details.** Colour codes, fonts and your logo file, if you have them.
- **Anything you've already written about your business.** An about page, notes, a business plan. Claude reads it first and only asks about the gaps.

## What's happening on your computer

Your kit folder is a copy of Ina's kit, saved on your computer. Git is a small helper program that keeps the copy tidy and lets you get Ina's updates. GitHub is the website where Ina's original lives.

Everything you write in this folder stays on your computer. Once the setup check has locked your copy, nothing can be sent back to Ina or added to the shared kit. You can rename the folder or move it, just choose it again when you start a chat. If you'd like a backup, you can make your own **private** copy on GitHub that only you can see. The setup check walks you through it.

On a Mac, a pop-up may ask to install "command line developer tools". That's Git. Click **Install** and wait 5 to 10 minutes. It can hide behind other windows.

## Start here

1. Install the Claude desktop app from [claude.ai/download](https://claude.ai/download). Sign in and open the **Code** tab.
2. Start a new session. Under the message box, check it says **This computer**, click **Choose folder** and pick **Documents**. Paste: "Clone https://github.com/inajphotography/pet-photographer-ai-kit into my Documents folder, then open that folder so we can work in it."
3. With the folder open, type `/setup-check` (in Codex, say "run the setup check step"). Green ticks mean you're ready.
4. Type `/context-file` (in Codex, "run the context file step"). This is step 1, and the most important one.

## The steps

| Step | Type | You end up with |
|---|---|---|
| 0 | `/setup-check` | A computer that's ready |
| 1 | `/context-file` | The file Claude reads first, every session |
| 2 | `/ideal-client` | Who you're for, in detail |
| 3 | `/offer-pricing` | Your real price list, and how booking works |
| 4 | `/voice` | How you sound, from a recording of you talking |
| 5 | `/brand-look` | Your colours, fonts and logo, written down |
| 6 | `/content-week` | Your first week of posts |
| 7 | `/enquiry-replies` | Draft replies to the enquiries you get most |
| 8 | `/security-check` | A check for leaked passwords and client details |
| 9 | `/ground-rules` | Your own "check with me first" rules, and a map of your files |
| 10 | `/build-a-tool` | Optional. Your own in-person sales ordering app, opened in your browser: go through the photos with your client, then take the order with your real prices |

## Your helpers

The kit comes with three helpers, one file each in `.claude/agents/`: an enquiry desk, a content lead and a checker. They draft and check. They never send or post anything.

## Where to look

Open `START-HERE.md` for a map of every folder, what Claude does alone and what it asks first, and a simple weekly rhythm. `decisions.md` is where your decisions and the things waiting on your yes are kept.

## After the steps: now use it

The folder is your business brain. Open a new chat in your kit folder and ask for what you need. A few to try:

- "Plan a themed session day for March. Use my prices, give me a to-do list with tick boxes, and draft the emails."
- "Make me a page I can open in my browser with everything I need to do for this campaign."
- "Here's an enquiry I just got. Draft my reply." (paste it in)
- "Give me 10 post ideas from the questions my ideal client asks before they book."
- "Check my website for Google and AI search, and give me a fix list with how long each fix takes."
- "I don't understand this. Explain it simply." (paste the number or report)

When it gets something wrong, say **"fix that and save it to my files"** so it remembers next time.

## The rules the kit follows

- It never invents a price, a client story or a testimonial. If it doesn't know, it asks.
- It drafts. It never sends, posts, books or charges anything.
- Passwords and keys never go in these files.

## Credit

The folder-per-department layout, the step format and the setup check are adapted from Freya Stockman's DISCOTECH kit ([github.com/creativefreya/DISCOTECH](https://github.com/creativefreya/DISCOTECH)), with her permission, given at DISCOTECH in November 2026.
