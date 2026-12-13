<p align="center"><img src="images/jenkintown-scouting-logo-navy.png" alt="Jenkintown Scouting logo" width="320"></p>

# Troop 201 Handbook

Source for the *Handbook for Parents and Scouts* of ScoutsBSA Troop 201 (Jenkintown, PA).

**Status:** converted to Markdown. See [docs/design.md](docs/design.md) for design decisions and the [GitHub issues](../../issues) for outstanding content work.

Goal: plain-text (Markdown) source that builds to a PDF and to web HTML, published automatically.

## Making a change

1. Edit files under `content/` (or `data.yml` for repeated facts) on a branch and open a pull request. `main` is protected: changes land only through a PR whose `build` check passes.
2. To publish, include a version bump in the PR: change `version` in `data.yml` and add a matching `## <version>` entry at the top of `content/11-changelog.md`.
3. When a PR is merged, the workflow deploys the site to GitHub Pages, so the site and its `handbook.pdf` always match `main`. If the PR also bumps the version, the workflow creates the `v<version>` tag and a GitHub Release with the PDF attached.

See `CLAUDE.md` for build details.
