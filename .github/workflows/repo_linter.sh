#!/bin/bash
set -eo pipefail

# Extract newly-added awesome-list repo URLs (added lines ending in
# `#readme`) from a unified diff of readme.md, one per line, deduplicated.
# Reads the diff on stdin.
#
# Prints nothing (and exits 0) when there are no matches, e.g. a PR that
# only fixes a typo in an existing entry rather than adding a new one.
extract_repo_urls() {
	grep '^+' |
		grep -Eo 'https://[^[:space:]()]+#readme' |
		sed 's/#readme$//' |
		sort -u || true
}

# Clone a single repo and run awesome-lint against it.
lint_repo() {
	local repo_url="$1"
	local dir
	dir=$(mktemp -d)

	echo "Cloning $repo_url"
	if ! git clone "$repo_url" "$dir"; then
		echo "::error::Failed to clone $repo_url — check the URL is correct and the repository is public." >&2
		return 1
	fi

	(cd "$dir" && npx awesome-lint)
}

main() {
	local urls
	urls=$(git diff origin/main -- readme.md | extract_repo_urls)

	if [ -z "$urls" ]; then
		echo "No new link found in the format:  https://....#readme"
		return 0
	fi

	local status=0
	while IFS= read -r url; do
		lint_repo "$url" || status=1
	done <<<"$urls"

	return "$status"
}

# Allow this file to be sourced (e.g. by tests) without running main.
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
	main
fi
