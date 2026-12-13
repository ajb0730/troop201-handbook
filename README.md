# Troop 201 Handbook

Source for the *Handbook for Parents and Scouts* of ScoutsBSA Troop 201 (Jenkintown, PA).

**Status:** design phase. The handbook text has not been imported yet; see [docs/design.md](docs/design.md) for the plan and open decisions.

Goal: plain-text (Markdown) source that builds to a PDF and to web HTML, published automatically.

## Making a change

1. Edit files under `content/` (or `data.yml` for repeated facts) on a branch and open a pull request. `main` is protected: changes land only through a PR whose `build` check passes.
2. To publish, include a version bump in the PR: change `version` in `data.yml` and add a matching `## <version>` entry at the top of `content/11-changelog.md`.
3. When a PR that bumps the version is merged, the workflow creates the `v<version>` tag, a GitHub Release with the PDF attached, and deploys the site to GitHub Pages. Merges that don't change the version publish nothing.

See `CLAUDE.md` for build details.
