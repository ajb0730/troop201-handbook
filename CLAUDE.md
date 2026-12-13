# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Markdown source for the Troop 201 (Jenkintown, PA) *Handbook for Parents and Scouts*, built to a standalone HTML site and a PDF. Design decisions are in `docs/design.md`; unresolved content issues are in `docs/open-items.md`.

## Build

Requires `pandoc`, `weasyprint`, and python3 with PyYAML.

- `make`: builds `dist/site/index.html` and `dist/site/handbook.pdf` (`dist/` is git-ignored).
- `make clean`: removes `dist/`.
- No tests. Check a build with `pdftotext dist/site/handbook.pdf -` and `grep -c '{{' dist/handbook.md` (must be 0).

## Structure

- `content/NN-*.md`: sections, concatenated in filename order by `build/render.py`.
- `data.yml`: facts that appear in more than one place (roster, meeting times, dues, Venmo link, `version`). Content references them as `{{key}}`; the build fails on an undefined key. Add a new repeated fact here rather than retyping it.
- `style/handbook.css`: web and print styling (page numbers, TOC leaders, page breaks before each `#` heading).
- `Makefile`: pandoc (GFM to HTML), then weasyprint (HTML to PDF). The version appears on the cover and in the PDF footer.

## Releasing

Bump `version` in `data.yml` (`year.revision`) and add a matching `## <version>` entry at the top of `content/11-changelog.md`; the build fails if they disagree.

## Images: exception to the global image rule

The user's global rule forbids sending images off this computer. For this repository only, the user has approved exactly this: image files inside this repo (checked out under `~/src/ajb0730/troop201-handbook/`, including `images/`) may be viewed with Read, analyzed, edited and processed, including by subagents. Images anywhere else, including the original handbook and old copies in Dropbox, remain covered by the global rule and need per-instance approval. Do not upload images to any hosted service other than this repo's own GitHub Pages and Releases.

## Rules for this public repo

- Youth are named by first name and last initial only (Scouting America policy for unprotected public content). Never commit full youth names, contact details, or emails.
- Adult names, former/deceased leaders, the Venmo link and the informal tone of the history are approved for publication.
- Do not commit the original Word handbook or the old copies; they contain full youth names.
- Commits use the identity in `~/.gitconfig-ajb0730` (applies under `~/src/ajb0730/`); run `gh` as that account with `gh-as ajb0730 ...`.
