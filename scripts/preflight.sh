#!/usr/bin/env bash
# Setup check for the pet photographer AI kit.
# Adapted from Freya Stockman's DISCOTECH preflight (github.com/creativefreya/DISCOTECH).
# Works on Mac, Linux and Windows (Git Bash). Prints PASS / WARN / FAIL per check. Exits 1 if anything FAILs.

fails=0
warns=0

pass() { echo "PASS  $1"; }
warn() { echo "WARN  $1"; echo "      fix: $2"; warns=$((warns + 1)); }
fail() { echo "FAIL  $1"; echo "      fix: $2"; fails=$((fails + 1)); }

echo "Pet photographer AI kit: setup check"
echo "------------------------------------"

# 0. Running on your own computer, not in the cloud
if [ "$(uname -s)" = "Linux" ] && case "$(pwd)" in /home/user*|/workspace*|/tmp*) true;; *) false;; esac; then
  fail "This chat is running in the cloud, not on your computer" "Close it. Open the Claude app, click Code, and choose your kit folder from Documents"
fi

# 1. Git installed (optional: only needed for kit updates and backups)
if command -v git >/dev/null 2>&1; then
  pass "Git installed"
else
  warn "Git isn't installed (optional)" "Only needed for kit updates and backups. Mac: run 'xcode-select --install'"
fi

# 3. Inside the kit folder
repo_root=$(git rev-parse --show-toplevel 2>/dev/null)
if [ -n "$repo_root" ] && [ -f "$repo_root/CLAUDE.md" ] && [ -f "$repo_root/scripts/preflight.sh" ]; then
  pass "You're inside your business folder"
  cd "$repo_root" || exit 1
elif [ -f "./CLAUDE.md" ] && [ -f "./scripts/preflight.sh" ]; then
  repo_root=$(pwd)
  pass "You're inside your business folder"
else
  fail "Not inside your business folder" "Open your kit folder (the one you named after your business) in Claude Code"
fi

# 4. All the department folders are there
if [ -n "$repo_root" ]; then
  missing=""
  for d in business ideal-client offer brand content enquiries; do
    [ -d "$d" ] || missing="$missing $d"
  done
  if [ -z "$missing" ]; then
    pass "All business folders present"
  else
    fail "Some folders are missing:$missing" "Ask Claude to restore the missing folders"
  fi
fi

# 2b. Git knows who you are (only matters if this folder saves versions with Git;
#     the downloaded zip doesn't, so the check is skipped there)
if command -v git >/dev/null 2>&1 && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if [ -n "$(git config user.name)" ] && [ -n "$(git config user.email)" ]; then
    pass "Git knows who you are ($(git config user.name))"
  else
    warn "Git doesn't know your name and email yet (optional)" "Only needed to save versions of your folder. git config --global user.name \"Your Name\" then git config --global user.email \"you@example.com\""
  fi
fi

# 5. Your own copy, not Ina's shared one
if [ -n "$repo_root" ] && origin_url=$(git remote get-url origin 2>/dev/null); then
  case "$origin_url" in
    *inajphotography/pet-photographer-ai-kit*)
      warn "Your work is saved on this computer only" "Want a private backup? Ask Claude to 'help me make my own private copy on GitHub'. You can keep going without it" ;;
    *) pass "This is your own copy" ;;
  esac
fi

# 5b. A member's copy of Ina's kit can't send changes back to it
if [ -n "$repo_root" ] && origin_url=$(git remote get-url origin 2>/dev/null); then
  case "$origin_url" in
    *inajphotography/pet-photographer-ai-kit*)
      push_url=$(git remote get-url --push origin 2>/dev/null)
      if [ "$push_url" = "no_push" ]; then
        pass "Your copy is locked to receive Ina's updates only"
      else
        warn "Quick tidy-up: lock your copy so it only receives Ina's updates (nothing has been sent anywhere)" "git remote set-url --push origin no_push"
      fi ;;
  esac
fi

# 6. Connected and up to date
if [ -n "$repo_root" ] && git remote get-url origin >/dev/null 2>&1; then
  if GIT_TERMINAL_PROMPT=0 git fetch --quiet origin 2>/dev/null; then
    upstream=$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null)
    if [ -n "$upstream" ]; then
      behind=$(git rev-list --count HEAD.."$upstream" 2>/dev/null || echo 0)
      if [ "$behind" -gt 0 ]; then
        warn "There are $behind new update(s) to the kit" "Run 'git pull' (or ask Claude to get the latest)"
      else
        pass "Up to date"
      fi
    else
      pass "Connected"
    fi
  else
    warn "Couldn't check for updates (offline?)" "Check your internet, then run /setup-check again"
  fi
fi

echo "------------------------------------"
if [ "$fails" -gt 0 ]; then
  echo "RESULT: NOT READY ($fails to fix, $warns to check)"
  exit 1
elif [ "$warns" -gt 0 ]; then
  echo "RESULT: READY, with $warns thing(s) worth fixing"
else
  echo "RESULT: READY"
fi
