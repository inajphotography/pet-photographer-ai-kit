---
name: repurpose
description: Turns one piece of the photographer's own content (a blog post, newsletter, video transcript, voice memo or long caption) into a set of posts for their platforms, in their voice, and saves them to content/repurposed/. Drafts only. Use when the person types /repurpose, or says "repurpose", "turn this into posts", "get more out of this", or "blog to social".
---

**First, run step 0 of "How each step works" in the root `CLAUDE.md`: get to the business folder.** Then follow the rest of those steps.

# Get more from what you've already made

One thing they've already made becomes a handful of posts. The source does the work, so nothing new gets invented.

**Never add facts that aren't in the source or the files.** No new stories, numbers, client quotes or results. If a post needs something the source doesn't have, leave `[ADD: …]`. Client quotes stay word for word, never stitched together.

## Read

- `brand/voice.md` (follow it exactly, including "By channel", hard rules and banned words)
- `ideal-client/ideal-client.md` (what they worry about and hope for)
- `offer/offer.md` (prices and How booking works, for the call to action)
- `business/context.md` (where they post, words to avoid)

## Ask

> **Paste the thing you want to reuse.** A blog post, a newsletter, a long caption, or the transcript of a reel, video or voice memo.

Then, one at a time, only if the files don't answer it:

1. "Where do you want posts for? Instagram, Facebook, both, or somewhere else?"
2. "Any of these you'd like: a carousel, a reel script, a few single posts, an email to your list? Or I'll pick the best fit."

## Plan

Read the source and pull out:
- **The one main idea.** One idea per post. Don't cram the whole piece into each one.
- **The best moments:** a real story, a specific dog, a tip, a line the photographer actually said.
- **Which worry or hope from `ideal-client.md` each moment speaks to.**

Then choose 3 to 5 pieces that each stand on their own, for example:
- a caption built on the strongest story
- a carousel of the tips (7 slides at most, one idea per slide)
- a short reel script (30 to 45 seconds) in their speaking voice
- a single post answering one worry
- a short email to their list, if they have one

Don't make the same post three times with different wording.

Every piece opens with a hook that leaves a question open and answers it in the post. Use `.claude/skills/hooks/SKILL.md` for the shapes and rules. If they want the carousel designed with their photos and colours, hand that one piece to `/carousel` and write the rest here.

## Write

**`content/repurposed/{short-name-of-source}.md`**:

```markdown
# From: {source title or "voice memo, {date}"}

> Drafts only. Check every fact, then post them yourself.

## 1. {Format}: {one-line idea}
**Platform:** {…}
**From the source:** {which part it came from}

{the post, in their voice}

{call to action, leading into step 1 of How booking works}

---
{repeat}

## Before you post
- [ ] Every detail matches the original
- [ ] Any `[ADD: …]` is filled in
- [ ] Photos chosen, and clients are happy for them to be shared
```

**Before showing anything,** check every piece against the voice file's banned words and AI tells, one by one, and every price against `offer/offer.md`.

Add a line to `TODO.md`: "Post repurposed content → `content/repurposed/{file}`".

## Finish

Use the finish format from the root `CLAUDE.md`. Under **What I saved**, write out the file in full.

**Your question:** "Which of these would you actually post? Tell me what to change, or say 'looks good'."
**Next step:** run `/repurpose` again any time you make something new.
