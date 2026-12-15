# Changelog

All notable changes to Scoping Studio. Newest first. Each release is tagged `vX.Y.Z` in git; the artifact version published with it is noted where known.

## [Unreleased]

### Added
- Presentation tab builds the proposal plan in the Proposal Builder skill's format: brief pre-filled from tabs 1 to 3, win themes, five title options, executive letter, contents headlines, Executive Summary (five slides) and a text plan for sections 4 to 7. A proposal package is handed to Claude to build the decks.
- New prompts (copied from the skill's structure; re-sync if the skill changes) and a stored `proposal` field on the draft (additive, no migration).
- Progress bars on the Presentation tab: one for the in-app draft, one that follows the deck build from a status document Claude updates (collection `decks`, additive).
- Load Sample Project button (fictional data) for previewing the tabs.

## [1.1.0] - 2026-12-14

Artifact version `1797268499-5210`.

### Added
- Placeholder "4 · Presentation" tab after Staffing Estimator for a future customer-facing presentation builder. Stub only, no functionality yet.

## [1.0.0] - 2026-12-14

First tagged release. Matches the live artifact `123b0260-312c-469f-b610-7bab3d49d088`, version `1797017101-7fd0` (runtime contract 0.2.109, `index.html` sha256 `419f1841...0b9d3`).


### Added
- GitHub Action (`.github/workflows/check.yml`) that syntax-checks the script inside `index.html` on every pull request and push to `main`.
- `scripts/check-script.sh` to run the same check locally.
- This changelog and a release process section in `CLAUDE.md`.

## Before tagged releases

### Added
- `CLAUDE.md`: guidance on code layout, conventions, publishing to the artifact, testing and known gotchas.

### Changed
- `README.md` rewritten to cover current features, runtime and the staffing estimator.

### Earlier history
- Scope Confidence gauge (staffing coverage vs work items) and work-item categories (D&D, Development, Integration, Data Migration, Testing, Training, Deployment, Support, PM). See `git log` for details.
