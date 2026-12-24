---
name: ground-rules
description: Step 9. Run after the other steps. Reads the photographer's existing files, then asks only what they haven't already told us, their own "check with me first" rules and where finished work is saved, and adds a file map and those rules to business/context.md. Use when the person types /ground-rules, says "step 9", "set my rules", "finish setup", or "what lives where".
---

**First, run step 0 of "How each step works" in the root `CLAUDE.md`: get to the business folder.** Then follow the rest of those steps.

# Step 9: your ground rules

The last setup step. It asks almost nothing, because the other steps already hold the answers. It adds two sections to `business/context.md`: a map of the files, and the rules Claude follows before it does anything for the business.

**Never ask what a file already answers.** Spelling, words to avoid, "draft only", what's live right now and who they say no to are already in `business/context.md`. Don't ask them again.

## Read

- `business/context.md` (the whole file, so you know what's already answered)
- `TODO.md` (which steps are done)
- A list of which step files exist: `ideal-client/ideal-client.md`, `ideal-client/persona-prompt.md`, `offer/offer.md`, `brand/voice.md`, `brand/brand.md`, `content/week-1.md`, `enquiries/replies.md`, and `tools/ordering-app/index.html`
- On a rerun: the existing **My rules** section, and the numbered rules under **How Claude writes and behaves**

If `business/context.md` doesn't exist, stop and say: "Run `/context-file` first, this step adds to it."

## Ask

One at a time. Play each answer back before the next.

1. **Check with me first.** If rules already exist, read them back and ask only: "Anything to add, change or drop?" Otherwise ask: "Is there anything Claude should always check with you before doing, even when it's only a draft? For example mentioning prices to clients, offering a discount or a date, writing about a client's dog by name, or anything about refunds. Say 'nothing extra' if the draft-only rule covers it." Write their answer as rules in their own words. Never suggest rules for them. "Nothing extra" means keep what's there, never delete existing rules unless they say to drop one.
2. **Where finished work goes.** Tell them, don't ask: "Finished drafts go in the `outputs/` folder with the date first, like `2026-03-14-march-email.md`." This is fixed for the whole kit, so don't offer a different folder.
3. **Right now.** Only if "What's live right now" in `context.md` is empty or says `To be confirmed`: "What are you focused on this month?" Otherwise skip it and say in one line what's already there.

If they say "you pick" or "skip", write `To be confirmed`. Never invent a rule.

## Write

Update **`business/context.md`** only. Add or update these two sections (on a rerun, update them, don't add copies), keeping every existing rule. If they answered question 3, also fill in **What's live right now** (leave **Parked** as it is). Don't change any other section.

**Line cap.** Before saving, count the lines the file will have. If it would reach 200, don't save. Say so, and offer to shorten named sections (keeping every fact and rule) to make room. Save only after they say yes.

```markdown
## My rules (check with me first)
1. Ask me before you delete, move or rename any file.
2. {their rule from question 1, in their words}
3. {another, or leave out}
4. If something doesn't fit a folder, ask me where it goes.

## Where things live
| File | What's in it | Read it for |
|---|---|---|
| `business/context.md` | This file | Everything, every session |
| `ideal-client/ideal-client.md` | {only if it exists} | {the jobs it helps with} |
| `offer/offer.md` | {…} | Any price, package or booking question |
| `brand/voice.md` | {…} | Anything written as me |
| `brand/brand.md` | {…} | Anything visual |
| `content/week-1.md` | {…} | Post ideas and captions |
| `enquiries/replies.md` | {…} | Replying to an enquiry |
| `outputs/` | Finished drafts, dated | {where to find the latest work} |
| `tools/` | {only if it exists: my in-person sales ordering app, and what's in it so far} | Using or changing my ordering app |

Also list `ideal-client/persona-prompt.md` (test captions on your ideal client) and `TODO.md` (what's left to do). If a step hasn't been done, write `Not made yet` in the "What's in it" column and the real command in "Read it for", for example `run /voice`. For `tools/`, if there's none yet, write `Not made yet` and `optional, run /build-a-tool`.
```

Create `outputs/` if it's missing. Tick step 9 in `TODO.md`. In the finish message, name any section you changed besides the two new ones.

## Finish

Use the finish format from the root `CLAUDE.md`. Under **What I saved**, write out the two new sections in full.

**Your question:** "Read the rules and the map. Is anything missing or wrong? Tell me and I'll fix it, or say 'looks good'."
**Next step:** `/security-check` if you haven't run it yet. Otherwise you're done: open a new chat in this folder and ask for what you need. If you'd like your own in-person sales ordering app, type `/build-a-tool`.
