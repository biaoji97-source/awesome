# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

This is [`sindresorhus/awesome`](https://github.com/sindresorhus/awesome) — the original "Awesome list of awesome lists." It is a pure-Markdown curation project with no source code, no build step, and no package manager. The entire deliverable is `readme.md`: a single large Markdown file organized into categories, each containing links to other curated "awesome-*" lists on GitHub.

## Repository layout

- `readme.md` — The list itself. A `## Contents` section (anchor links to every category) followed by `## <Category>` sections, each a flat bullet list of entries. This is the only file most changes touch.
- `awesome.md` — The "Awesome manifesto": defines what qualifies as awesome, the Awesome/Mentioned-in-Awesome badges, and general list-authoring principles (referenced by, but distinct from, the PR checklist).
- `pull_request_template.md` — The authoritative, exhaustive checklist a submitted list and its PR must satisfy (title format, description format, licensing, table of contents rules, formatting rules, etc.). GitHub auto-populates this into new PRs; it is also the de facto style guide for `readme.md` entries.
- `contributing.md` — Short pointers for the three ways to contribute: add a new awesome list, create your own list, add an item to an existing (linked) list.
- `create-list.md` — Guidance for someone starting a brand-new awesome list before submitting it here (e.g. the 30-day maturity rule).
- `code-of-conduct.md` — Standard Contributor Covenant.
- `license` — CC0.
- `media/` — Logo/badge assets (SVG/PNG/AI/Sketch) referenced by `readme.md` and by downstream lists that embed the Awesome badge.
- `.github/workflows/main.yml` + `.github/workflows/repo_linter.sh` — CI (see below).

## CI / linting

There is no lint or test suite for this repository's own content. The single CI job (`.github/workflows/main.yml`) runs only on pull requests that modify `readme.md`:

1. It diffs the PR against `origin/main` and extracts any newly added `https://...#readme` URL from `readme.md`.
2. If found, it clones **that external repository** (the submitted awesome list, not this repo) and runs `npx awesome-lint` against it.
3. If no new list link is found in the diff, the job exits quietly.

So when editing `readme.md` to add an entry, the thing that gets linted is the linked repository, not this file — but the entry's formatting in `readme.md` itself is still manually checked against `pull_request_template.md` by maintainers/reviewers.

There are no local build, test, or lint commands to run in this repo.

## Formatting conventions

From `.editorconfig` / `.gitattributes`, applied repo-wide:
- Indent with tabs.
- LF line endings, UTF-8, final newline required, trailing whitespace trimmed.
- `readme.md` uses `merge=union` in `.gitattributes` (list-file-friendly merges — concurrent additions from different PRs merge without conflict).

Entry format inside `readme.md` (enforced via the PR checklist in `pull_request_template.md`):
- `- [Title](https://github.com/<owner>/<repo>#readme) - Description.`
- The list title/name is **title-cased**, must not contain the word "Awesome", and the URL must end in `#readme`.
- The description: starts with an uppercase letter, ends with a period, is an objective one-line description of the *subject* (not a description of the list itself, not a marketing tagline, and must not repeat the list's name).
  - ✅ `- [iOS](…) - Mobile operating system for Apple phones and tablets.`
  - ❌ `- [iOS](…) - Resources and tools for iOS development.`
- New entries are appended to the **bottom** of the appropriate existing `##` category section (not alphabetized, not inserted mid-list).
- Sub-lists (nested under a top-level entry, e.g. `Node.js` → `Cross-Platform`) are used sparingly and only one level deep.
- No hard-wrapped lines.

## Working on this repo

The overwhelmingly common change is: **add one new list entry to `readme.md`**, or review/triage a PR proposing one. When doing either:

1. Confirm the target category section in `readme.md` and match existing entry formatting exactly (title case, dash separator, punctuation).
2. Cross-check the submission against `pull_request_template.md`'s two checklists — "Requirements for your pull request" (about the PR itself: title format `Add <Name>`, no `Awesome` in the title, reviewed-4-other-PRs requirement, etc.) and "Requirements for your Awesome list" (about the linked repo: 30-day minimum age, `main` default branch, CC0/Creative-Commons license only — not MIT/BSD/GPL/Unlicense/WTFPL, `awesome-list`/`awesome` GitHub topics, table of contents named "Contents", no blockchain lists, not AI-generated, passes `awesome-lint`, etc.).
3. Do not add a `Licence`/`License` section or badge instructions to `readme.md` itself — those rules govern the *linked* lists' own readmes, not this repository's.
4. Avoid inserting anything under `## Related` or `## Contents` casually — those are curated meta-sections, not regular categories.

When the change is to `awesome.md`, `contributing.md`, `create-list.md`, or `pull_request_template.md` instead, treat them as prose policy documents: keep the tone and structure (checklists, ✅/❌ examples) consistent with the existing text.
