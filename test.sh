#!/bin/sh
# Tests for Best AI Video Formula for Animation —
# u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804
# Verifies: single line, 1-1000 chars, deterministic output,
# output matches line.txt, no personal information.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
LEN=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "899 chars, within 1-1000 gate" test "$LEN" -le 1000
check "char count is 899" test "$LEN" -eq 899
check "at least 1 char" test "$LEN" -ge 1
check "no newline characters in line" test "$(wc -l < line.txt | tr -d ' ')" -eq 0
check "names the prompt template" grep -q "Master template" line.txt
check "names the tool chain" grep -q "image-to-video" line.txt
check "names exact settings" grep -q "seed 42 locked" line.txt
check "covers the Milo story scene by scene" grep -q "S1 'Milo" line.txt
check "covers scene 3" grep -q "S3 'Same Milo shares" line.txt
check "locks sound" grep -q "rain loop, gentle piano" line.txt
check "locks consistency" grep -q "review stills before animating" line.txt

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/best-ai-video-formula-out1 /tmp/best-ai-video-formula-out2
MAKEFUN_OUTPUT_DIR=/tmp/best-ai-video-formula-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/best-ai-video-formula-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/best-ai-video-formula-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/best-ai-video-formula-out1/entry.txt /tmp/best-ai-video-formula-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/best-ai-video-formula-out1/entry.txt line.txt
check "entry.txt is 899 bytes" test "$(wc -c < /tmp/best-ai-video-formula-out1/entry.txt | tr -d ' ')" -eq 899
check "entry.txt is a single line" test "$(grep -c '' /tmp/best-ai-video-formula-out1/entry.txt)" -eq 1

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
