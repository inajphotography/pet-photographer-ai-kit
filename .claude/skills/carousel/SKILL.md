---
name: carousel
description: Writes and designs an Instagram carousel (8 slides, 1080 x 1350) in the photographer's own colours, fonts and voice. Asks first for their photos, the designs they like, what it's about and what they want people to do, then writes the slides for approval, shows a preview of the design, builds the carousel, saves each slide as an image, and drafts the caption. Drafts only, never posts. Use when the person types /carousel, or says "make a carousel", "design a carousel", "turn this into a carousel", or "carousel for this session".
---

**First, run step 0 of "How each step works" in the root `CLAUDE.md`: get to the business folder.** Then follow the rest of those steps, with these differences: it may open a browser page and save image files, it may use the photographer's own photos, and it never builds anything until it has asked every question below and they've approved the words.

# Extra: a carousel, written and designed

A carousel is a post people swipe through. Each slide makes one point, in a few short sentences, in the photographer's own voice. The design is a page that opens in their browser, built from their own colours and fonts, and saved as image files they can post.

**Never invent.** Every slide comes from their real material: a session, their words, their files. If you write a line yourself, label it "my draft, not your words" and get their OK. If the material isn't there, ask for it.

## Read

- `brand/voice.md` (follow it exactly)
- `brand/brand.md` (colours, fonts and logo, and nothing else, for the design)
- `ideal-client/ideal-client.md` (what their clients care about and doubt)
- `offer/offer.md` (the booking steps, for the last slide)
- `business/context.md` (where they post, words to avoid, what's live and parked)
- the latest `content/week-N.md`, if there is one (it may already plan this carousel)
- `content/carousels/settings.md`, if it exists (the designs they like, saved from last time)

If `brand/brand.md` doesn't exist, say step 5 (`/brand-look`) makes it, and ask for their main colour and font so you can carry on.

## Ask first, build nothing yet

Ask these one at a time, numbered ("Question 2 of 7"), and never repeat one they've answered. Don't write a word of copy or build a page until you've asked them all.

1. **What's it about?** Offer: the carousel planned in the latest `content/week-N.md`, a session they want to tell, or "you pick" (then give three topics from the doubts and questions in `ideal-client/ideal-client.md`, in their clients' words, as suggestions to choose from, never as facts). If it's a session story, ask for the real details one at a time: the dog's name, breed and age, the owner's first name, where it was, how the dog behaved, the funny or emotional moment, and what they'd tell a friend over coffee. If it isn't a session, ask for the points they want to make, in their own words. A voice memo or notes pasted in is fine.
2. **Which photos?** Ask for them first: "Which photos do you want in it? Drag the folder or the photos into this chat. A cover photo and 3 to 6 more is plenty. You don't need a photo on every slide." Make a folder `content/carousels/<short-name>/photos/` and **copy** the photos into it (never move them). Confirm the originals are still where they were. Look at each photo and say in one line what's in it. Then ask: "Do the people in these photos agree to being shared online?" Flag any photo with a person's face in it, and never use a photo of a client who hasn't agreed. Suggest which photo goes on which slide, with the strongest as the cover, and let them change it. If they want the "tweet" design, ask for a small logo or portrait for the round profile picture, and a name and handle for it.
3. **What designs do you like?** Ask: "Show me carousels you love. Drop in 2 to 5 screenshots, or name accounts whose carousels you like." Look at what they send. Say in two lines what you notice (layout, how big the text is, how busy or plain, light or dark, where the photo sits) and ask if that's right. Then offer these three, and "like my examples":
   - **Photo story:** a photo fills the slide and the words sit over it. Best for telling a session story.
   - **Tweet:** a clean card that reads like a post, words only. Best for an opinion or a point.
   - **Tweet plus photo:** the same card with a photo under the words.
   Take the layout idea from their examples, never their words or photos. Save what they like to `content/carousels/settings.md` so you don't ask again.
4. **Colours and fonts.** Say in one line what you'll use from `brand/brand.md` ("your terracotta for the accents, Quicksand for the words, Alice for the headlines") and ask if that's right. Don't use a colour or font that isn't in their brand file.
5. **What should the last slide ask people to do?** Suggest the next step from the booking steps in `offer/offer.md`, such as "book a consult, link in my bio". Ask: "Do you have an automation that replies when someone comments a word, like AUDIT?" Only if yes, ask for the word and use "Comment WORD". If no, never use a comment word.
6. **How many slides?** Suggest 8. 8 to 10 is fine. Never more than 10.
7. **Anything I must leave out or include?** A word to avoid, a point they need to make, a photo they don't want used.

## Write the words first, then stop

Write the copy for every slide and show it as a table (slide, headline, text, photo). Rules:

- **Slide 1 is the hook.** A headline of up to 10 words that is specific and stands on its own: the unexpected moment, the specific dog, or the contrast. No emojis, no "POV:" unless it's very strong, no vague question.
- **Every other slide:** a headline of up to 10 words, then two to four short sentences. 25 to 50 words in all. Never a block of paragraphs.
- **First person**, in their voice, from the material they gave you. One point per slide.
- **The shape:** the hook, the setup, the turn, the detail or proof, what it means, then the invitation. The photos carry the feeling, so the words stay short.
- **The last slide** carries the call to action from question 5.
- Don't use stock phrases like "capturing memories", "cherish forever", "furry family member", "precious moments" or "amazing, incredible, stunning, magical", unless they use those words themselves. Lead with joy, the bond and the story. No pressure, guilt or false urgency.
- Run `.claude/skills/sound-human/SKILL.md` on the copy. Their voice always wins.

Then say: "Tell me what to change before I design it." **Stop and wait** for their OK. Change only what they ask, show it again, wait again.

## Show the design, then stop

Build `content/carousels/<short-name>/preview.html` from `.claude/skills/carousel/template.html`. Put **slide 1 only**, with their real headline and cover photo, in each design they were choosing between (or in the one they chose, plus one alternative). Use their colours and fonts. Open it for them (`open` on a Mac, `start` on Windows) and ask which they want. **Stop and wait.**

## Build the carousel

1. Copy `.claude/skills/carousel/template.html` to `content/carousels/<short-name>/carousel.html` and fill it in. The template's comments say what goes where.
   - One design for the whole carousel. The last slide may use the colour call-to-action slide.
   - Use their colours and fonts from `brand/brand.md` only. If a font is a Google Font, add the one font link the template mentions. Nothing else may load from the internet.
   - Photos only from the `photos/` folder you copied them into. Use the slide numbers "1/8".
   - Every word must match the copy they approved. Change nothing.
2. Open it in their browser (`open "<path>"` on a Mac, `start "" "<path>"` on Windows) and say: "Your carousel is open. Scroll down to see every slide."
3. **Check it yourself.** Count the slides. Check every headline and line against the approved copy. Check that no text runs off a slide or sits on a face, and that the text is readable over the photo. Fix anything wrong before showing it.

## Save each slide as an image

Ask: "Want me to save each slide as a picture file you can post? It uses your browser in the background and takes a few seconds." On a yes, if Chrome or Edge is installed, make one PNG per slide in `content/carousels/<short-name>/slides/`:

- **Mac:** `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --hide-scrollbars --screenshot="<slides folder>/slide-N.png" --window-size=1080,1350 "file://<full path to carousel.html>?slide=N"`, once for each N.
- **Windows:** the same with `"C:\Program Files\Google\Chrome\Application\chrome.exe"` or `"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"`.

Always quote paths, because photo names have spaces. Look at each PNG. If a slide looks wrong, fix the page and make it again. Each file should be 1080 x 1350. If neither browser is installed, tell them: "Open the carousel page and screenshot each slide (Mac: Shift, Command and 4. Windows: Windows key, Shift and S)." Never show them code or commands unless they ask.

## Caption

Draft the caption in their voice, following `brand/voice.md` and any length rules in `business/context.md`. The first line is a hook that stands alone before "more". Two to four short lines of the story. Then the call to action from question 5. Save it to `content/carousels/<short-name>/caption.md` with the slide copy at the top. Run `.claude/skills/sound-human/SKILL.md` on it. If anything has a price, a promise or a client story in it, hand it to the `checker` agent before showing it as final.

## Finish

Use the finish format from the root `CLAUDE.md`. "What I saved" is the caption. Then add:

"Your carousel is in `content/carousels/<short-name>`. Open `carousel.html` to see it, and the pictures are in the `slides` folder. Post the slides in order, in the same order as the file names. Watch them once on your phone before you post. Your original photos weren't touched, and nothing has been posted."

**Your question:** "Want a second carousel from the same material, or a change to this one?"

**Next step:** `/carousel` again, any time you've got a new session story or point to make.

## Never

- Never build before they've answered the questions and approved the words.
- Never post, upload or share anything, even as an Instagram draft.
- Never move, change or delete their original photos.
- Never use a photo of a client who hasn't agreed to sharing.
- Never invent a story, result, number or quote.
- Never use a colour or font that isn't in `brand/brand.md`.
- Never use a comment keyword unless they have an automation for it.
