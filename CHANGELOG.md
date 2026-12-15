# Changelog

All notable changes to Scoping Studio. Newest first. Each release is tagged `vX.Y.Z` in git; the artifact version published with it is noted where known.

## [Unreleased]

- Presentation tab: Build Deck and Download Package moved into an Actions menu at the top right, matching the other tabs. The Build the Deck card now shows only after a build is requested.
- Presentation tab: removed the intro paragraph under Build the Deck.
- Presentation tab: the "Proposal Brief" heading is now "Presentation Settings".
- Presentation brief: removed the note under the intro about the estimator-fed fields.
- Presentation brief: removed Why Now, Customer Quotes and Goals With Numbers. The page now holds only Deck Style, Prepared By, Date and Customer Logo. The proposal package and the Build Deck line now send the inputs (notes and documents), the full solution design and the staffing estimate, and the builder takes the customer facts from them. Previously saved values are kept and still sent. The Claude pre-fill step on this tab is no longer run.
- Presentation brief: removed the Audience and Decision Makers field. The builder collects decision makers and criteria itself. Previously saved values are kept and still sent.
- Presentation brief: "Success Measures" is now "Goals With Numbers" with plainer help text, and the generated text follows one format per line ("Goal: current state → target"), with questions instead of invented numbers.
### Changed
- Presentation brief: Timeline is now built from the Staffing Estimator and hidden from the user, like Proposed Team and Investment.
- Presentation brief: Proposed Team is now built from the Staffing Estimator (workstream and roles) and hidden from the user; it goes to the deck builder automatically.

### Removed
- Presentation brief: the Competitors field (optional, only framed one slide). The builder asks if it matters. Previously saved values are kept and still sent.
- Presentation brief: the Pricing Model and Licensing field. Pricing and investment now come only from the Staffing Estimator. Previously saved values are kept and still sent.

### Changed
- Presentation brief: the Investment Summary is built from the live estimate and sent to the deck builder without being shown (the tab only notes that pricing is pulled from the Staffing Estimator) (total cost, hours and weeks, blended rate, cost by phase group, team, key assumptions, open items). It updates when the estimate changes. The deck builder is told not to ask for pricing.

### Changed
- Presentation brief Timeline now comes from the Staffing Estimator's timeline (each phase with its weeks and start date, planned start, total duration and go-live) instead of being written by Claude. It stays in step with the estimate until you edit it. Governance details (steering cadence, sponsors) move to the proposal builder.

### Changed
- Presentation tab brief reduced to customer facts Claude can ground in your notes (audience, why now, customer quotes, success measures, competitors, timeline, team roles, pricing model, investment). Each field has a status (Ready, Review, Needs Your Answer, Optional) and a ? help popover with what it is for, a good answer, the format and where Claude drew it from. Claude now fills each field in a defined format and reports source and confidence. Signers, overview and proof, delivery model, appendix and brand cues move to the proposal builder; previously saved values are kept. Open questions are kept in a separate list under each field (dismissable) instead of [GAP] markers inside the text, and per-field rules keep the answers on purpose (audience limited to decision makers, success quotes about outcomes, timeline upcoming only, pricing only). Prompt change: output shape (text, questions, source, confidence), the gap-marker rule for this brief only, and the delivery model rule removed; the grounding rules (notes authoritative, no invention) are unchanged.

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
