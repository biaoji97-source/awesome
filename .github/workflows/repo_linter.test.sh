#!/bin/bash
# Unit tests for the link-extraction logic in repo_linter.sh.
#
# Run directly:
#   ./.github/workflows/repo_linter.test.sh
set -eo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

# shellcheck disable=SC1091 # resolved at runtime relative to this script's own directory
source ./repo_linter.sh

failures=0

assert_eq() {
	local desc="$1" expected="$2" actual="$3"
	if [ "$expected" != "$actual" ]; then
		echo "FAIL: $desc"
		echo "  expected: $(printf '%q' "$expected")"
		echo "  actual:   $(printf '%q' "$actual")"
		failures=$((failures + 1))
	else
		echo "PASS: $desc"
	fi
}

# A PR that only fixes a typo in prose elsewhere in the file — no new or
# edited link. Regression test for: under `set -eo pipefail`, a pipeline
# ending in a `grep` that matches nothing exits non-zero, which used to
# abort the whole script (via the `REPO_TO_LINT=$(...)` assignment) before
# it ever reached the "no repo found" check — silently failing CI on
# perfectly good PRs.
diff_typo_only='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -1,3 +1,3 @@
-# Awsome
+# Awesome'
actual=$(printf '%s\n' "$diff_typo_only" | extract_repo_urls)
assert_eq "typo-only PR yields no URLs (and does not abort under set -e)" "" "$actual"

# A single new entry added.
diff_single='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -10,6 +10,7 @@
 - [Foo](https://github.com/foo/foo#readme) - An existing entry.
+- [Bar](https://github.com/bar/bar#readme) - A new entry.'
actual=$(printf '%s\n' "$diff_single" | extract_repo_urls)
assert_eq "single new entry" "https://github.com/bar/bar" "$actual"

# Multiple new entries added in the same PR.
diff_multi='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -10,6 +10,8 @@
+- [Bar](https://github.com/bar/bar#readme) - A new entry.
+- [Baz](https://github.com/baz/baz#readme) - Another new entry.'
actual=$(printf '%s\n' "$diff_multi" | extract_repo_urls)
expected=$(printf '%s\n%s' "https://github.com/bar/bar" "https://github.com/baz/baz")
assert_eq "multiple new entries are all captured" "$expected" "$actual"

# A description that contains an unrelated https:// link should not
# corrupt the extracted URL.
diff_stray='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -10,6 +10,7 @@
+- [Bar](https://github.com/bar/bar#readme) - See also https://example.com for details.'
actual=$(printf '%s\n' "$diff_stray" | extract_repo_urls)
assert_eq "stray https link in description is ignored" "https://github.com/bar/bar" "$actual"

# Two full #readme links on the same added line (e.g. two entries edited
# together) must both be extracted, not merged into one greedy match.
diff_two_on_line='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -10,6 +10,7 @@
+- [Bar](https://github.com/bar/bar#readme) and [Qux](https://github.com/qux/qux#readme) both added.'
actual=$(printf '%s\n' "$diff_two_on_line" | extract_repo_urls)
expected=$(printf '%s\n%s' "https://github.com/bar/bar" "https://github.com/qux/qux")
assert_eq "two links on one added line are both captured" "$expected" "$actual"

# A removed line matching the pattern must not be picked up.
diff_removed='diff --git a/readme.md b/readme.md
--- a/readme.md
+++ b/readme.md
@@ -10,6 +10,5 @@
-- [Bar](https://github.com/bar/bar#readme) - Removed entry.'
actual=$(printf '%s\n' "$diff_removed" | extract_repo_urls)
assert_eq "removed line is ignored" "" "$actual"

# No changes at all.
actual=$(printf '' | extract_repo_urls)
assert_eq "empty diff yields no URLs" "" "$actual"

if [ "$failures" -eq 0 ]; then
	echo "All tests passed."
else
	echo "$failures test(s) failed."
	exit 1
fi
