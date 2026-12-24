# For Codex and other AI coding tools

This folder works the same way in Codex as in Claude Code.

1. Read `CLAUDE.md` in this folder and follow it exactly. It holds the rules and the step format.
2. Then read `business/context.md`, the photographer's context file, if it exists. Codex doesn't load the `@business/context.md` line in `CLAUDE.md` automatically, so read it yourself at the start of every session. If it doesn't exist, the setup and security steps still work. For anything else, suggest the context file step first.
3. Once the steps are done, also follow the "After the steps" section of `CLAUDE.md`: the file map and "My rules" in `business/context.md`, `outputs/` for finished work, ask before delete, move or rename.
4. Also read `START-HERE.md` for the folder map, and follow the ladder, the decisions list and the weekly check-in in `CLAUDE.md`. Everything in `decisions.md` is the person's own record, so add to it and never rewrite old entries.
5. Codex doesn't run Claude's helpers on their own. When a job matches one in the "Your helpers (agents)" section of `CLAUDE.md` (enquiries, content, or checking a draft), open its file in `.claude/agents/` and follow it as instructions.
6. Codex doesn't have slash commands for these steps. When the person types a step name or number (`/context-file`, "step 1", "run the context file step"), open the matching file below and follow it.

| Step | Say | File |
|---|---|---|
| 0 | setup check | `.claude/skills/setup-check/SKILL.md` |
| 1 | context file | `.claude/skills/context-file/SKILL.md` |
| 2 | ideal client | `.claude/skills/ideal-client/SKILL.md` |
| 3 | offer and pricing | `.claude/skills/offer-pricing/SKILL.md` |
| 4 | voice | `.claude/skills/voice/SKILL.md` |
| 5 | brand look | `.claude/skills/brand-look/SKILL.md` |
| 6 | content week | `.claude/skills/content-week/SKILL.md` |
| 7 | enquiry replies | `.claude/skills/enquiry-replies/SKILL.md` |
| 8 | security check | `.claude/skills/security-check/SKILL.md` |
| 9 | ground rules | `.claude/skills/ground-rules/SKILL.md` |
| 10 | ordering app, build a tool (optional) | `.claude/skills/build-a-tool/SKILL.md` |
| Extra | hooks (first lines for a reel, carousel or caption) | `.claude/skills/hooks/SKILL.md` |
| Extra | repurpose (one piece into several posts) | `.claude/skills/repurpose/SKILL.md` |
| Extra | carousel (write and design one) | `.claude/skills/carousel/SKILL.md` |
| Any time | sound human (scan writing for machine-made patterns) | `.claude/skills/sound-human/SKILL.md` |
