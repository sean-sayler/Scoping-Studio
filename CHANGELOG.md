# Changelog

All notable changes to Scoping Studio. Newest first. Each release is tagged `vX.Y.Z` in git; the artifact version published with it is noted where known.

## [Unreleased]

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
