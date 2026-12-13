# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Markdown source for the Troop 201 (Jenkintown, PA) *Handbook for Parents and Scouts*, built to a standalone HTML site and a PDF. Design decisions are in `docs/design.md`. Outstanding content work is tracked as GitHub issues (labels: priority `P0-critical` to `P3-low`, plus `content`, `policy-check`, `typo`, `decision`, `assets`, `publishing`); `docs/open-items.md` is the original list the issues were made from, kept for reference. The original Word handbook and old copies stay in Dropbox (`~/Library/CloudStorage/Dropbox/Scouts/Troop Committee/Handbook`), where `CLAUDE.md` describes them.

## Build

Requires `pandoc`, `weasyprint`, and python3 with PyYAML.

- `make`: builds `dist/site/index.html` and `dist/site/handbook.pdf` (`dist/` is git-ignored).
- `make clean`: removes `dist/`.
- No tests. Check a build with `pdftotext dist/site/handbook.pdf -` and `grep -c '{{' dist/handbook.md` (must be 0). Also check the cover logo is embedded: `grep -c 'images/jenkintown' dist/site/index.html` must be 0 and `grep -c 'src="data:image/png' dist/site/index.html` at least 1. Run `make` from the repo root.

## Structure

- `content/NN-*.md`: sections, concatenated in filename order by `build/render.py`.
- `data.yml`: facts that appear in more than one place (roster, meeting times, dues, Venmo link, `version`). Content references them as `{{key}}`; the build fails on an undefined key. Add a new repeated fact here rather than retyping it.
- `style/handbook.css`: web and print styling (page numbers, TOC leaders, page breaks before each `#` heading).
- `build/cover.html`: cover logo, inserted before the body by the Makefile (`-B`); the logo file is `images/jenkintown-scouting-logo.png`.
- `images/`: logo assets (`jenkintown-scouting-logo.png` for the cover; the `-navy` copy is the README banner, since the yellow lettering is unreadable on white), embedded into the HTML at build time; see the image exception below for what may be done with them.
- `Makefile`: pandoc (GFM to HTML), then weasyprint (HTML to PDF). The version appears on the cover and in the PDF footer.

## Releasing

Bump `version` in `data.yml` (`year.revision`) and add a matching `## <version>` entry at the top of `content/11-changelog.md`; the build fails if they disagree.

## Workflow and publishing

- `main` is protected by rulesets (`protect-main`, `protect-release-tags`): no direct pushes, force-pushes or deletion; changes land by PR with the `build` check passing and one approval from a code owner (`.github/CODEOWNERS`: `@ajb0730` and `@andrew-barnett`; `andrew-barnett` has Write access, since GitHub does not allow admin collaborators on a personal-account repo). The owner can bypass the approval requirement on their own PRs only (not direct pushes). `v*` tags can't be moved or deleted.
- Work on a branch, open a PR with `gh-as ajb0730 pr create`, and never push to `main`. The owner (`ajb0730`) is the sole author, approver and merger, and cannot approve their own PRs, so every PR is merged with the admin override: once `build` passes and any requested review loop is clean, merge with `gh-as ajb0730 pr merge <n> --merge --delete-branch --admin`. Only regular merge commits are allowed on the repo (squash and rebase are disabled). A blocked-by-approval message is expected, not a reason to stop and ask; the only prerequisite is that the user has authorized merging that PR.
- `.github/workflows/ci.yml`: `build` runs on every PR and push; `release` runs on push to `main` only when repository variable `PUBLISH` is `true`. It always deploys GitHub Pages at `handbook.jenkintowntroop201.org` (DNS CNAME `handbook` to `ajb0730.github.io`, set in Squarespace). It also tags `v<version>` (from `data.yml`) and creates a GitHub Release with the PDF and the changelog notes when that tag does not exist yet. `PUBLISH` is `true`, so every merge to `main` updates the live site, and a merge with a new version also publishes a release.
- Shell: this machine runs the Bash tool under Homebrew bash (`CLAUDE_CODE_SHELL` in `~/.claude/settings.json`).

## Images: exception to the global image rule

The user's global rule forbids sending images off this computer. For this repository only, the user has approved exactly this: image files inside this repo (checked out under `~/src/ajb0730/troop201-handbook/`, including `images/`) may be viewed with Read, analyzed, edited and processed, including by subagents. Images anywhere else, including the original handbook and old copies in Dropbox, remain covered by the global rule and need per-instance approval. Committing images to this repo and pushing them to its GitHub remote is approved, as is publishing them via this repo's own GitHub Pages and Releases. Do not upload images to any other hosted service.

## Rules for this public repo

- Youth are named by first name and last initial only (Scouting America policy for unprotected public content). Never commit full youth names, contact details, or emails.
- Adult names, former/deceased leaders, the Venmo link and the informal tone of the history are approved for publication.
- Do not commit the original Word handbook or the old copies; they contain full youth names.
- Commits use the identity in `~/.gitconfig-ajb0730` (applies under `~/src/ajb0730/`); run `gh` as that account with `gh-as ajb0730 ...`.

## Keeping this file current

CLAUDE.md is part of the repo. Whenever a change alters what is documented here (build commands, structure, workflow, rulesets, labels, approved rules, accounts, deployment), update CLAUDE.md in the same PR, and update the Dropbox `CLAUDE.md` pointer if the repo location, owner or purpose changes. Do not leave it stale; a PR that changes behavior without updating this file is incomplete.
