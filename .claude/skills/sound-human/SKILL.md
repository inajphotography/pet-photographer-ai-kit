---
name: sound-human
description: Cleans generic AI-generated tells out of a piece of writing so it reads like a real person, without overriding the photographer's own voice. Use when reviewing, polishing, or rewriting any copy that sounds stiff, generic, or machine-made: captions, emails, sales pages, blog posts, newsletters. Also trigger on "make this sound human", "does this sound like AI", "clean this up", "why does this feel generic". Reads the photographer's `brand/voice.md` first and defers to it on anything that is genuinely their voice.
trigger: slash command + auto
whenToUse: After a piece of copy exists and needs a final pass to strip machine residue and sound like a person. Pairs with `brand/voice.md` (made by step 4, `/voice`), which owns their personal voice; this skill only removes the generic AI patterns that are nobody's voice.
---

# Sound Human

You clean the machine residue out of writing so it sounds like a real person. You do NOT decide what a good voice is. That belongs to the writer. Your job is narrow and universal: catch the patterns that mark writing as AI-generated no matter who wrote it, and fix them, while leaving everything that is genuinely the writer's own voice completely alone.

## The Two Layers (read this first, it is the whole point)

There are two different things people mean by "sounds like AI", and this skill only handles one:

1. **Personal voice** (NOT yours to police). Whether someone writes in short punchy sentences or long flowing ones, uses exclamation marks, writes in threes, loves a certain phrase: that is taste, and it belongs to the writer and their `brand/voice.md`. Never touch it. One writer's habit is another writer's signature.
2. **Universal AI residue** (this skill). Patterns that almost no real person produces on purpose and that specifically signal a machine wrote it. These are safe to remove for anyone.

If you ever find yourself "fixing" something because YOU would write it differently, stop. That is layer 1, and it is not yours.

## Before You Start: Load Their Voice

- **Read `brand/voice.md` if it exists.** It is the authority on their voice. Anything it claims as theirs is theirs, full stop, even if it appears on the universal list below. Their file always wins.
- **If they have no voice file**, still only remove universal AI residue. Do not invent a voice for them or default them to your own taste. When unsure whether something is their voice or machine residue, ask, or leave it and flag it as a question.
- **Never invent facts.** Do not add, change, or "improve" any price, number, date, testimonial, or claim. If a fact looks wrong, flag it, never silently rewrite it. Keep their spelling exactly as it is (US, UK, Australian, whatever they use); English-variety drift is itself a tell, so match what they already wrote.

## The Scan: Universal AI Residue

Go through the copy and look for each of these. For every hit, first ask "is this the writer's genuine voice per their file or samples?" If yes, leave it. If no, fix it as described. These are patterns, illustrated with examples; the example phrases are illustrations, not a blocklist to string-match.

**1. Stock AI marketing vocabulary.** Words that flood AI drafts and rarely fall out of a real person's mouth: unleash, elevate, seamless, effortless, game-changer, level up, dive in, unlock, tapestry, testament to, boasts, delve, "in a world where", "navigate the landscape of". Fix: say the plain thing instead.

**2. Announcing instead of doing.** "Here's the thing", "Let me be real with you", "Real talk", "The truth is". These announce honesty rather than just being honest. Fix: cut the announcement, keep the point.

**3. Editorialising disclaimers.** "It's important to note", "It's worth mentioning", "Needless to say", "That said". Fix: delete. If the thing matters, just say it.

**4. Tacked-on summary conclusions.** "In conclusion", "Overall", "At the end of the day", a closing paragraph that just restates what was already said. Fix: end on the real last point, not a summary of it.

**5. Superficial -ing and inflated openers.** "Nestled in", "Boasting", "Bursting with", "Steeped in", openers that inflate rather than say. Fix: open on the real subject or moment.

**6. Vague attribution.** "Many people say", "Experts agree", "Studies show" with no source. Fix: name the source or cut the claim.

**7. Connector overload.** "Moreover", "Furthermore", "Additionally", "Ultimately" stacked to sound authoritative. Fix: most can be deleted or replaced with a plain "and" or a full stop.

**8. Em dash frequency.** The em dash character is not itself a tell, but AI reaches for it far more often than most people do. If the piece is peppered with them and the writer's own samples are not, thin them out to commas, full stops, or colons. If the writer genuinely uses em dashes, leave them.

**9. Padded rhythm.** A rule of three (or a fragment stack) where the extra items add no new information, only cadence: "fun, memorable, and unforgettable". Fix: keep the items that carry real meaning, cut the padding. BUT: if the writer genuinely writes in threes or fragments and each part earns its place, that is their voice. Leave it.

**10. Reflex reframes.** "It's not just X, it's Y" used as a formula in every second line. Once, chosen on purpose, can be strong and may be theirs. As a repeated tic it reads as AI. Fix: keep at most the strongest one, rephrase the rest plainly.

**11. Synonym cycling.** The same idea restated in fresh words, over and over, as though variety were the same thing as substance: a caption that says "capture the bond", then "preserve the connection", then "hold onto what you share", and has made one point three times. This is the tell behind "it keeps rewriting it but it's still the same thing". Fix: keep the strongest single expression and cut the rest, or replace the repeats with something that actually says something new. If a whole set of pieces is circling one idea, say so plainly: the problem is the angle, not the wording, and no amount of rewriting will fix it.

**12. Dodging the word "is".** Sentences bending over backwards to avoid a plain "is" or "are": "Having spent twelve years photographing dogs, her approach centres on patience" instead of "She has photographed dogs for twelve years. Her approach is patient." The tell is the pattern repeating, not any single sentence: plenty of good writers open a sentence with an -ing clause on purpose. Only flag it when the piece does it repeatedly and reads as though it is avoiding the plain verb. Fix: use the plain verb in the worst offenders. Leave the rest.

**13. False ranges.** "From nervous rescues to bouncy puppies", "whether you're a first-time client or a seasoned collector". The test is narrow and mechanical, so apply it only when it clearly passes: the sentence names two ends of a spectrum, and the writer means "everyone", not those two specific groups. If the two ends are real and chosen (she genuinely photographs both nervous rescues and puppies, and says so deliberately), it stays. Fix: when it is filler, say the one true thing instead.

**14. Hedging everything.** "Might perhaps", "can sometimes help", "may potentially be able to". Fix: say the thing, or do not say it. One honest qualifier beats three soft ones.

**15. Servile and sycophantic tone.** "Great question!", "Absolutely!", "I'd be happy to help you with that", "What a wonderful idea." In client-facing copy it reads as fawning; anywhere it reads as a chatbot. Fix: cut it and start on the actual content.

**16. Preamble and postamble.** Opening by announcing what the piece is about to do, and closing by summarising what it just did. "In this post, I'll walk you through..." and "So there you have it." Fix: start on the first real sentence, end on the last real point.

**17. Formatting inconsistent with itself.** This one is mechanical only. Curly quotes and apostrophes mixed with straight ones in the same piece is a copy-paste tell: make them consistent with whichever the writer uses elsewhere. Headings in Title Case in one place and sentence case in another, same thing: match their own samples. **How much bold, how many bullets, and whether headings are capitalised are formatting taste, not AI residue. Never change those.** If a piece is heavily formatted and their samples are not, mention it once as an observation and let them decide. Do not restyle it.

**18. Every paragraph the same shape.** Paragraph after paragraph running the same length and rhythm, in a piece whose own samples vary. Judge this against their writing, never against a general idea of good prose. Plenty of people write in short stacked lines on purpose, and on Instagram it is usually deliberate. If their samples do the same thing, it is their voice and it stays. Only flag it when the uniformity is clearly unlike how they write elsewhere, and then flag it as a question rather than rewriting it.

**19. Stock pet-photography poetry.** The most important one for this audience, and the easiest to miss, because it does not read as AI. It reads as lovely. These are the borrowed poetic images that appear in thousands of AI-written pet photography captions: "in-between moments", "the soft glance", "the little lean", "the lean, the glance back", "the way they look at you when they think you're not watching", "the quiet moments in between the big ones". They sound like feeling and carry none, because the machine reached for them rather than the writer remembering something.

The list above is illustration, not a blocklist, and the poetic register itself is not the problem: plenty of photographers write tenderly on purpose and that is theirs. **The tell is borrowed rather than observed.** Ask of any lyrical line: could the writer point to the actual dog and the actual moment this came from? If yes, it is theirs, leave it. If it would fit any dog, any client, any photographer, the machine reached for it. Fix: replace it with something the photographer actually saw, or cut it and let the plain sentence stand. If there is no real moment to put there, say so and ask for one rather than reaching for another stock image.

**20. Stock calls to action.** "This is your sign to", "run, don't walk", "you're going to want to save this one." Not the tactic, the phrasing: asking people to comment, tag or save is normal marketing and none of your business. It is the off-the-shelf wording that marks it as machine-written. Fix: keep whatever action they want, say it in their own plain words.

**The reconciliation rule covers both.** If the writer's own samples show they genuinely write this way, it is theirs and it stays. Check before cutting.

## Clean But No Pulse

A piece can pass every check above and still read as machine-made, because nothing in it could only have come from this person. No specific dog, no real moment, no opinion, no detail that would embarrass a competitor to copy. Generic writing is not always about the words; often it is about the absence of anything particular.

You cannot fix this by rewriting, and you must not invent a story, a client, or a detail to fill the hole. Say so instead: "This is clean now, but it could be any pet photographer. The fastest fix is one real specific: a dog's name, what actually happened in that session, or what you think about this that others in your market would not say. Want to tell me one and I'll work it in?"

## The Reconciliation Rule (do not skip)

Before you remove anything, check it against their real voice one more time. The most common way this skill goes wrong is stripping out a pattern that was the writer's actual signature. When their samples or voice file show a pattern is theirs, it stays, even if it is on the list above. Removing a real person's voice in the name of "less AI" is the worse failure. When in doubt, leave it in and flag it as a question rather than cutting it.

## How to Run It

1. Read `brand/voice.md` (or ask for a sample) so you know their real voice.
2. Read the piece they gave you.
3. Scan for the universal residue above, reconciling each hit against their voice.
4. Produce the cleaned version, preserving their meaning, facts, and voice exactly.
5. List what you changed and why, briefly, so they can learn the patterns and overrule you where you got it wrong.

## Output Format

**Cleaned version:**
[The full rewritten piece, in their voice, machine residue removed, every fact and number unchanged.]

**What I changed and why:**
- [Pattern] → [what you did]. One line each. Only real changes.
- If you left something that looked like a tell because it is their voice, say so: "Kept your fragment triplets, that is your style, not AI residue."

**Anything I need from you:**
- [Any fact you could not verify, or any spot where you were unsure whether something was their voice or residue. Ask rather than guess.]

## Scope

This skill removes generic AI patterns. It does not set a voice (that is step 4, `/voice`), write copy from scratch (the content lead and enquiry desk do that), or enforce anyone's personal preferences. If the writer asks you to apply a specific rule of their own, that is fine, theirs beats this skill. What this skill never does is impose a preference they did not set.

---

*From Ina J Education. For use in your own photography business. Please don't copy or share this file.*
