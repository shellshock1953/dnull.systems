#!/usr/bin/env bash
# Fail if a public note contains something private. Runs before every build and in CI.
# shortcut: patterns only catch known shapes, so a human still reads each new note.
set -euo pipefail
cd "$(dirname "$0")/.."
bad='(^|[^0-9.])(10\.[0-9]+|192\.168|172\.(1[6-9]|2[0-9]|3[01])|100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7]))\.[0-9]+\.[0-9]+|\.ts\.net|[a-z0-9-]+\.dnull\.systems|op://|/srv/|/home/|/mnt/|/Users/|/Volumes/|smb://|nfs://|[a-z0-9]\.(local|lan|internal|home\.arpa)([^A-Za-z0-9]|$)|tskey-|BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{20}|github_pat_|sk-[A-Za-z0-9_-]{20}|AKIA[A-Z0-9]{16}|eyJ[A-Za-z0-9_-]{20}|([0-9a-f]{2}:){5}[0-9a-f]{2}|[a-z0-9._%+-]+@[a-z0-9-]+\.[a-z]{2,}'
scan() { sed -E 's/(^|[^A-Za-z0-9.-])cv\.dnull\.systems/\1/g' ${1+"$@"} | grep -nEi -- "$bad"; }
for s in 'ssh 192.168.1.9' 'x.dnull.systems' 'x.cv.dnull.systems' 'nas.lan' 'a@b.co' 'http://h.tail.ts.net'; do
  scan <<<"$s" >/dev/null || { echo "self-check failed: '$s' was not caught" >&2; exit 2; }
done
rc=0
for f in notes/*.md notes/dist/*.html; do
  [ -e "$f" ] || continue
  if scan "$f"; then echo "^ private data in $f" >&2; rc=1; fi
done
exit $rc
