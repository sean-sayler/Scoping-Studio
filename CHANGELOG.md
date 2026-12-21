# Changelog

All notable changes to Scoping Studio. Newest first. Each release is tagged `vX.Y.Z` in git; the artifact version published with it is noted where known.

## [Unreleased]

- Revenue Cloud Foundations: whenever Revenue Cloud is in play, the Solution Design prompt addresses the Revenue Cloud areas (catalog, pricing, rules, quoting, approvals, orders, billing, usage, asset changes, APIs) with GAP markers for anything the sources leave open, the Salesforce Help searches cover them, and the estimator sizes them as separate work items with the usual sizing method. No stored data or team rule changes.
- Presentation tab: deck progress now shows three steps (Request Received, Building Deck, Complete) with the Open the Proposal Deck link inside the progress block.
- Presentation tab: added a "How to start the build" checklist, and a Cancel Request action that clears a pending deck request.

## [1.4.0] - 2026-12-15

Artifact version `1797371924-b602`.

### Changed
- Presentation tab is now "Presentation Settings": Deck Style, Prepared By, Date and Customer Logo only. The earlier customer-fact fields (Audience and Decision Makers, Why Now, Customer Quotes, Goals With Numbers, Competitors, Pricing Model and Licensing) were removed because the deck builder takes those facts from the project itself. Previously saved values are kept and still sent.
- The package sent to the deck builder now includes the inputs (notes and documents), the full solution design and the staffing estimate, plus the settings. The Build Deck line tells the builder to use them first and ask only for what they do not state.
- Timeline, Proposed Team and Investment Summary are built from the Staffing Estimator and hidden; they go to the builder automatically.
- Build Deck and Download JSON moved into an Actions menu at the top right, matching the other tabs. The Build the Deck card shows only after a build is requested.
- Claude pre-fill is no longer run on the Presentation tab (the prompt remains in the code, unused).

## [1.3.0] - 2026-12-15

Artifact version `1797364528-58ba`.

### Added
- Presentation tab: "Prepared by" (Torrent Consulting or ZS), proposal date (defaults to today) and customer logo upload on the proposal brief. When the deck is requested, the customer website and the Assumptions and Out of Scope text are copied into the saved brief too. All additive fields on `draft.proposal.intake`, no migration.

### Fixed
- Process diagrams from Lucidchart now load on an approved draft (they stayed on "Loading the diagram"). On an approved draft only the picture is fetched; steps are never changed.

### Changed
- Proposal Brief text boxes now size to fit their text automatically.

## [1.2.2] - 2026-12-15

Artifact version `1797363916-4dd3`.

### Fixed
- Engagement Pillars: the Capabilities collapse/expand toggle now stays available after the draft is approved (it was hidden once locked). The exported document is unchanged.

## [1.2.1] - 2026-12-15

Artifact version `1797363404-64bd`.

### Added
- Bulleted-list icon button (and Ctrl/Cmd+Shift+8, Enter to continue) on every Proposal Brief field of the Presentation tab.

## [1.2.0] - 2026-12-15

Artifact version `1797363124-85b8`.

### Added
- Bulleted lists in the Solution Design text editor: a bulleted-list icon button, Ctrl/Cmd+Shift+8, and Enter continues a bullet (Enter on an empty bullet ends the list). Stored as plain "- " lines, so no data change.

### Fixed
- Dropdown arrows now have consistent spacing from the right edge of select fields.

### Added
- Presentation tab collects a proposal brief pre-filled by Claude from notes, documents and tabs 1 to 3 (audience, why now, success and baselines, differentiators and proof, signers, overview facts, team, delivery model and AI tools, timeline and governance, pricing model and licensing, appendix, brand cues, investment summary from the staffing estimate, deck style). "Build Deck" hands the saved brief to Claude, who builds the deck as its own artifact with the Proposal Builder skill.
- New pre-fill prompt (grounding rules carried over) and a stored `proposal` field on the draft (additive, no migration).
- Progress bars on the Presentation tab: one for the in-app draft, one that follows the deck build from a status document Claude updates (collection `decks`, additive).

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
