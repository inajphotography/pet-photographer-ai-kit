# Business

**Filled in by:** step 1 (`/context-file`)

| Reads from | Feeds into |
|---|---|
| The photographer's answers, and their price list if they share it | Every other step, and every chat |

## Files

- `context.md`: the file Claude reads first, every session. Who you are, how clients buy, your goals, who you say yes and no to, your team, your tools, and the rules for how Claude writes and behaves. Under 200 lines.

## In this folder

- **Does on its own:** Reads and updates `context.md`, and adds the file map and rules at step 9.
- **Asks first:** Changing who you say yes or no to, your goals, or anything under **Parked**. Deleting or renaming `context.md`.
- **Rhythm:** Check **What's live right now** once a month. Update it whenever your focus changes.
- **Records:** decisions about this folder go in `decisions.md`.
