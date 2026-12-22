#!/usr/bin/env bash
set -euo pipefail

PASS=0
WARN=0
FAIL=0

check_req() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "[PASS] (required) $label"
    PASS=$((PASS + 1))
  else
    echo "[FAIL] (required) $label"
    FAIL=$((FAIL + 1))
  fi
}

check_opt() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "[PASS] (optional) $label"
    PASS=$((PASS + 1))
  else
    echo "[WARN] (optional) $label not found"
    WARN=$((WARN + 1))
  fi
}

echo "TaskFlow Swift SDET Sandbox - Workstation Doctor"
echo "--------------------------------------------------"
check_req "macOS host" test "$(uname -s)" = "Darwin"
check_req "xcodebuild available" command -v xcodebuild
check_req "xcrun simctl available" command -v xcrun
check_req "TaskFlowMobile.xcodeproj present" test -d "TaskFlowMobile.xcodeproj"
check_req "Smoke.xctestplan present" test -f "Smoke.xctestplan"
check_req "At least one iOS Simulator runtime available" bash -c "xcrun simctl list devices available | grep -q 'iPhone'"

check_opt "xcbeautify log formatter" command -v xcbeautify
check_opt "GitHub CLI (gh)" command -v gh

echo "--------------------------------------------------"
echo "Summary: pass=$PASS optional_warnings=$WARN required_failures=$FAIL"
if [ "$FAIL" -ne 0 ]; then
  echo "Required checks failed. See README.md (or use GitHub Actions macOS CI PR fallback on Windows/Linux)."
  exit 1
fi
echo "Note: On Xcode 27+, open simulated devices via Xcode > Open Developer Tool > Device Hub (earlier Xcode: Simulator)."
