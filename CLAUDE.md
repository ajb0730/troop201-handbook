# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## State

Design phase. No handbook content or build tooling yet; `docs/design.md` holds the plan and open decisions. Update it as decisions are made.

## Rules for this public repo

- Do not commit the Word handbook, old copies, or extracts of them until the privacy decision in `docs/design.md` is resolved.
- Do not commit youth names, Venmo handles, contact details or emails. Commits use the identity from `~/.gitconfig-ajb0730` (applies to everything under `~/src/ajb0730/`); run `gh` as that account with `gh-as ajb0730 ...`.
- Keep the source Markdown; build outputs go in `dist/` (git-ignored).
