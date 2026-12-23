#!/usr/bin/env bash
# Render the fixtures. Check that `enabled: false` leaves the page unchanged,
# and that a call with an empty result leaves no placeholder.
set -euo pipefail

cd "$(dirname "$0")"
rsync -a --delete ../_extensions/ _extensions/
quarto render . >/dev/null

fail=0
for marker in 'modal-dialog' 'data-bs-toggle="modal"' 'Inline opener' 'Block opener'; do
  if ! grep -q -- "${marker}" _enabled-fixture.html; then
    echo "FAIL: the enabled page has no '${marker}'." >&2
    fail=1
  fi
  if grep -q -- "${marker}" _disabled-fixture.html; then
    echo "FAIL: the disabled page still has '${marker}'." >&2
    fail=1
  fi
done
for marker in '?modal' 'class="modal'; do
  if grep -q -- "${marker}" _disabled-fixture.html; then
    echo "FAIL: the disabled page still has '${marker}'." >&2
    fail=1
  fi
done
if ! grep -q 'Demo body text' _disabled-fixture.html; then
  echo "FAIL: the disabled page lost its div content." >&2
  fail=1
fi
# A call with an empty result leaves no placeholder and keeps the sentence.
if grep -q '?modal' empty-result.html; then
  echo "FAIL: the empty-result page has a placeholder." >&2
  fail=1
fi
if ! grep -q 'before  *after' empty-result.html; then
  echo "FAIL: the empty-result page lost the sentence around the call." >&2
  fail=1
fi
if [ "${fail}" -eq 0 ]; then
  echo "OK: the enabled switch and the empty result work."
fi
exit "${fail}"
