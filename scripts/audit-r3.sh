#!/usr/bin/env bash
set -euo pipefail

ERRORS=0
fail() {
  echo "[FAIL] $1"
  ERRORS=$((ERRORS + 1))
}
pass() {
  echo "[PASS] $1"
}

echo "TaskFlow Swift SDET Sandbox - R3 Hygiene Audit (Pathway A non-certifying)"
echo "-----------------------------------------------------------------------"

# 1. Verify #if DEBUG guards around -ui-testing and -reset-state in app code
APP_FILE="TaskFlowMobile/TaskFlowMobileApp.swift"
if python3 - "$APP_FILE" << 'PY'
import pathlib, re, sys
src = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
# Track simple #if DEBUG / #else / #endif nesting
depth = 0
in_debug = []
bad = []
for i, line in enumerate(src.splitlines(), 1):
    s = line.strip()
    if re.match(r"^#if\s+DEBUG\b", s):
        in_debug.append(True)
    elif s.startswith("#if "):
        in_debug.append(False)
    elif s.startswith("#else") and in_debug:
        in_debug[-1] = not in_debug[-1]
    elif s.startswith("#endif") and in_debug:
        in_debug.pop()
    for token in ("-ui-testing", "-reset-state", "TASKFLOW_BUG_MODES", "BugModeSheet"):
        if token in s and "struct BugModeSheet" in s or token in s:
            if not any(in_debug):
                bad.append((i, token, s))
if bad:
    for row in bad:
        print(f"Unguarded at line {row[0]} ({row[1]}): {row[2]}")
    sys.exit(1)
PY
then
  pass "All test-only flags and BugModeSheet are guarded inside #if DEBUG"
else
  fail "Found unguarded test-only hook outside #if DEBUG in $APP_FILE"
fi

# 2. Forbid sleep() in UI tests
if grep -rnE '\bsleep\s*\(|Thread\.sleep' TaskFlowMobileUITests/ >/dev/null 2>&1; then
  grep -rnE '\bsleep\s*\(|Thread\.sleep' TaskFlowMobileUITests/
  fail "Found sleep()/Thread.sleep in TaskFlowMobileUITests/"
else
  pass "Zero sleep()/Thread.sleep calls in TaskFlowMobileUITests/"
fi

# 3. Validate Test Plan JSON syntax
for plan in Smoke.xctestplan Regression.xctestplan; do
  if python3 -m json.tool "$plan" >/dev/null 2>&1; then
    pass "Valid JSON test plan: $plan"
  else
    fail "Invalid JSON test plan: $plan"
  fi
done

# 4. Ensure CI workflow does not mask failing UI checks with continue-on-error: true
if [ -d ".github/workflows" ] && grep -rnE 'continue-on-error:\s*true' .github/workflows/ >/dev/null 2>&1; then
  grep -rnE 'continue-on-error:\s*true' .github/workflows/
  fail "CI workflow contains continue-on-error: true"
else
  pass "No continue-on-error: true masking failures in .github/workflows/"
fi

echo "-----------------------------------------------------------------------"
if [ "$ERRORS" -ne 0 ]; then
  echo "R3 hygiene audit failed with $ERRORS issue(s)."
  exit 1
fi
echo "R3 hygiene audit passed (0 automated critical-error flags; non-certifying self-check)."
