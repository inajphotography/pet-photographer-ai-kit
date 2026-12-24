---
name: build-a-tool
description: Step 10 (optional, after the other steps). Builds the photographer's own in-person sales ordering app as a single file they open in their browser. It lets them go through a session's photos with a client (Yes, No, Maybe, slideshow, side by side), then take the order with their real price list. Uses their prices, brand look and voice from the kit files. Never takes payment or sends anything. Use when the person types /build-a-tool, says "step 10", "build my ordering app", "in-person sales app", "IPS", "ordering appointment app", "slideshow and order screen", or "build my own app".
---

**First, run step 0 of "How each step works" in the root `CLAUDE.md`: get to the business folder.** Then follow the rest of those steps.

# Step 10: your in-person sales ordering app

This is the step where the folder pays off. Claude already knows their prices, brand and voice, so a working ordering app takes one chat, not a course. They describe how their ordering appointment runs, Claude builds it, they try it, they say what to change.

**What it is:** one app for the ordering appointment, on their own screen with the client beside them. They go through the session's photos together, the client picks favourites, and then they work out the order using the real price list. It all happens in one place, so nothing is retyped between the slideshow and the price list.

**One file, on their computer.** The app is a single page (`index.html`) they open in their browser. It isn't a website, it isn't online, and clients can't open it. Putting it online is a separate job and not part of this step.

**Never** make it take payment, send an email or message, post anything, or book anything. Everything it produces is for them to copy and use themselves. **Never invent a price.**

## Read

- `offer/offer.md` (every price, how booking works, **How clients see prices**). If it's missing, say "Run `/offer-pricing` first, the app takes its numbers from there" and stop.
- `brand/brand.md` (colours, fonts, logo). If it's missing, say once that the app will look plain until step 5 (`/brand-look`), and carry on.
- `brand/voice.md` (the words on the screen)
- `business/context.md` (spelling, who they are, how clients buy)
- `tools/CLAUDE.md`, and `tools/ordering-app/` if it already exists (on a rerun, update it, don't start again)

## Ask

> This step builds your in-person sales ordering app. It opens in your browser, uses your real prices and brand look, and lives on your computer only.

1. **What does your ordering appointment look like?** "Walk me through it: what do you show the client, in what order, and what do they end up choosing?" Use `How booking works` in `offer/offer.md` to check what they say. Their answer decides what goes in the first version.
2. **Which parts first?** Offer these, and suggest the first two to start with:
   - **Going through the photos.** They choose a folder of photos on their computer. The page lets them go through them, mark each one Yes, No or Maybe with the keyboard, show only the Yes ones, compare two side by side, see a grid, and play a slideshow (dog's name, music if they have a file, seconds per photo, fade).
   - **The order screen.** Their price list as a page: pick products and sizes, see the running total, and copy the order as text to paste into their booking system.
   - **Wall art on a room.** The client's chosen photo shown on a wall in a room picture, with their sizes and frames.
   - **Albums.** Spread layouts for their album sizes.

   The last two take more than one round. Say so: "Build the first two and use them. Then we add wall art and albums one at a time. Showing me examples of your own past designs and room pictures helps."
3. **First version.** "Anything it must have, or must not show? Three things at most, we'll add more after you've tried it."
4. **When is it on screen?** Check **How clients see prices** in `offer/offer.md` first. If it says prices aren't shown until the consult or ordering appointment, ask: "Will the order screen only be shown at that point?" If they say no, tell them it goes against how their own offer file says clients see prices, and ask which is right. Don't decide for them.

If it needs a login, a database, payments, emailing people, or the client using it from home, say plainly that this step can't build that and offer the closest thing it can.

Number every question ("Question 2 of 4") and don't wait for a "yes" between them. If they say "you pick" or "skip", choose the plainest option and say what you chose.

## Build

Make **one file**: `tools/ordering-app/index.html`. Create the `tools/` folder if it's missing. A rerun updates this file. No copies like `-v2`.

Rules for the file:

- **Everything inside it.** The styles and script are in the same file. No links to outside websites, fonts, scripts, images, analytics or sign-ins. It has to work with no internet, and nothing it does may leave the computer.
- **Prices from one table.** Put every price in a single clearly labelled price table at the top of the script, copied only from `offer/offer.md`, with a comment saying where it came from and the month. The page adds up totals by running the script, never by typing a total in. If a price isn't in `offer/offer.md`, leave that item out and list it later under "Not in the app yet". If they have a payment plan, use it only if `offer/offer.md` states it, and word it exactly the way the file does.
- **Their look.** Only the colours and fonts in `brand/brand.md`, using the hex codes as written. Use their font names with a plain fallback, and never load a font from the web. If a colour or font is `To be confirmed`, use a plain neutral and say so.
- **Their words.** Headings and buttons use their own words from `brand/voice.md` and the spelling in `business/context.md`.
- **Photos stay put.** The app never copies, uploads or moves photos. The page asks them to choose the folder each time they open it, and shows the photos straight from there. If a browser won't let it, tell them to try Chrome.
- **No client details in the file.** No client names, emails, phone numbers or addresses are saved in the file. The client's name and the dog's name are typed in when they use it. Choices they make live in the browser on that computer only, and the page has a clear "Start again" button. The "Copy order" button copies plain text for them to paste into their own booking system.
- **Plain on screen.** Big buttons, nothing crowded, nothing that needs explaining. They'll have a client looking at it, so nothing internal (their average sale, their costs) ever shows.

## Check, before showing anything

1. **No outside links.** Search the file for `http://`, `https://`, `src=`, `fetch(`, `XMLHttpRequest` and `@import`. There should be none (a `src=` for a photo from the chosen folder is fine). Fix anything found.
2. **Every number.** Compare each price in the app's table with `offer/offer.md`, line by line. Fix any difference. In the finish message, list the table so they can check it too.
3. **One worked total.** Pick one product from the table, work out its total by hand from `offer/offer.md`, and check the page's code would give the same answer.
4. **Read the script through** once for mistakes, as nothing here is installed or run for them.

Then ask: "Shall I open it for you?" On yes, open the file in their browser (`open` on a Mac, `start` on Windows). Otherwise tell them how: open the kit folder, then **tools**, then **ordering-app**, then double-click **index.html**.

## Change it

Expect two or three rounds. Each time they ask for a change ("move the order list to the left", "make the buttons bigger", "add wall art"), change the same file, check numbers again if prices were touched, and say what you changed in one line. Their corrections go into the file, not just the chat. If the change is a new price or product, send them to `/offer-pricing` first so `offer/offer.md` stays the one source of truth.

## Write

- `tools/ordering-app/index.html`
- `tools/CLAUDE.md`: add one line under **Files** for the app (what's in it so far, and the month its prices were taken from `offer/offer.md`), replacing the "None yet" line the first time. On a rerun, update the line.
- Tick step 10 in `TODO.md`. If `TODO.md` has no step 10 line yet (an older copy), add this line first: `- [ ] Step 10 (optional): /build-a-tool → tools/ordering-app/index.html`. If anything was left out, add "Not in the app yet: …" under it.

## Finish

Use the finish format from the root `CLAUDE.md`, with two differences:

- **What I saved:** don't paste the file. Write three to five plain lines on what the app does so far, and the full price table it holds. Add one line for `tools/CLAUDE.md` and one for `TODO.md`.
- **Where it lives:** the full path to `index.html` on their computer, how to open it, and "It's on your computer only. Clients can't open it and nothing is sent anywhere. If you change a price, run `/offer-pricing`, then this step, so the app matches."

**Your question:** "Open it and run through one real ordering appointment. Does the total match your price list? Tell me one thing to change and I'll update the same file, or say 'looks good'."
**Next step:** `/security-check` before you share or upload this folder, because the app holds your price list. Otherwise you're done: open a new chat in this folder and ask for the next piece you want added, like wall art or albums.
