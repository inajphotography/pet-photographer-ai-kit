# Security ship checklist: Pet Photographer AI Kit

Ina's standard (`~/InaHQ/brain/SECURITY-SHIP-CHECKLIST.md`), run 23 Nov 2026 before pushing Allira's feedback changes and the Mastermind `/reel` extra.

The kit is a folder of instructions and two helper scripts that run on the member's own computer. No server, no database, no web pages served, no logins. That makes most of sections 2 and 5 N/A.

## 1. Secrets
- [x] No keys or tokens in any tracked file. Full git history scanned for key shapes (OpenAI, Stripe, AWS, Google, GitHub, Slack, Resend, private keys): the only match is the search pattern inside `security-check/SKILL.md`.
- [x] `.env` and `.env.*` gitignored; Claude is told never to read them.
- [x] Only browser-facing variables reach a browser: N/A, nothing is served.
- [x] Least-privilege tokens: N/A, the kit uses none.
- [ ] Automated secret scan on push: N/A, no CI pipeline. Members run `/security-check` before sharing their folder.

## 2. Authentication and authorisation
- [x] N/A: no server or accounts. Access to the Mastermind version is GitHub's private-repo permission. Member copies can't push back to Ina's kit (push URL locked to `no_push`, checked by `/setup-check`).

## 3. Input validation and injection
- [x] `reelmaker.py` runs ffmpeg with argument lists, never through a shell, so file names with spaces or quotes can't inject commands. The concat list holds only names the script generates.
- [x] The storyboard HTML escapes every file name, description and text line.
- [x] It refuses to write over an original clip or photo, and never deletes or moves the photographer's files.
- [x] File types limited to MP4/MOV/M4V and JPG/PNG; RAW and HEIC files are skipped with a message.
- [x] Clips, photos and finished reels stay out of Git (`reels/*` ignored, only `reels/CLAUDE.md` and `reels/settings.md` kept), so client photos can't be committed or pushed by accident.

## 4. Dependencies
- [x] `static-ffmpeg` (PyPI, by Zach Vorhies, github.com/zackees/static_ffmpeg) and `pillow` (PyPI, the official Python imaging library). Names checked exactly; no lookalikes.
- [x] `pip-audit` on static-ffmpeg 3.0 + pillow 13.0.0: no known vulnerabilities.
- [x] Versions pinned to a range in the install line (`static-ffmpeg>=3.0,<4`, `pillow>=10.1,<14`), installed into a private `reels/.venv`, not the system Python.
- [x] Note: static-ffmpeg downloads its ffmpeg build from github.com/zackees/ffmpeg_bins on first run. Same tool the free reel-editor guide already uses.
- [x] Tested on Python 3.14 and on the Mac's built-in Python 3.9.6. Windows not tested.

## 5. Headers, transport, rate limiting
- [x] N/A: nothing is hosted. The setup guide page is a static Claude artifact with no forms.

## Review
- [x] Codex read-only review, 23 Nov 2026: 2 high, 5 medium, 2 low. All fixed: skill header YAML, copy (never move) originals into `reels/to-use`, tools checked every run, one frame-based timeline, text lines on exclusive frame windows with overlap check, Adobe RGB/Display P3 photos converted to sRGB, a QC still per shot and per text change, "you pick" exception, defined next step. Re-tested: 12.25s case renders 368 frames, text swaps cleanly on frame 74/75.
