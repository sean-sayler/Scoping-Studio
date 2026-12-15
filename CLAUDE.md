# CLAUDE.md

Guidance for anyone (human or Claude) continuing to build Scoping Studio. Read `README.md` for the product description and `Staffing_Guidelines.md` for the estimator rules. This file covers how the code is organised and how to change and ship it. Everything here was taken from `index.html` as it stands; line numbers are approximate and will drift, so search by function name.

## What this is

A single-file (`index.html`, ~2,900 lines, HTML + CSS + vanilla JS, no build step, no framework, no npm) workbench for Torrent Consulting. It runs as a **Claude artifact** and turns scoping notes and client documents into proposal scoping sections, then into a staffing/cost estimate.

- Repo: `sean-sayler/Scoping-Studio`. `index.html` is the whole app.
- Live artifact: slug `123b0260-312c-469f-b610-7bab3d49d088` (https://claude.ai/artifact/3FZyKsxFrHrDLKBsNRwKVR), private to the owner. Single file `index.html`, runtime contract `0.2.109`.
- As of this file's writing, the repo's `index.html` is byte-identical to the live artifact (sha256 `419f1841...0b9d3`, 318,126 bytes). Re-check this before editing (see Publishing).

## Architecture of `index.html`

Order in the file: `<head>` (title, `claude:search` meta, Montserrat from Google Fonts) → `<style>` app CSS (CSS variables in `:root`) → `<style id="doc-css">` CSS for the exported/standalone document → body shell (`#side`, `#top`, `#page`, `#modal-root`, `#toast-root`) → one `<script>` ending with `init();`.

Script sections, in order (marked by `/* ===== ... ===== */` comments):

| Area | Key symbols |
|---|---|
| Utilities | `h(tag, attrs, ...kids)` DOM builder (the only way UI is built; no templates), `$`, `uid`, `S_/A_/T_` safe coercers, `clone`, `toast`, `modal`, `askConfirm`, `loadScript`, `copyText`, `saveDownload` |
| Storage | `DbStore` (artifact `db`, per-user path `data/users/<id>/lists/{projects,files,versions,mocks,drafts}`) and `LocalStore` (browser `localStorage`, keys prefixed `ss:`). `initStore()` picks one: DbStore if `claude.use('db')` and `claude.use('user')` resolve within 15 s, else LocalStore |
| State | One global `S` (current project `S.cur`, files, draft `S.draft`, tab, generation state `S.gen`, estimate state `S.est`, etc.). Saves go through a debounced queue: `queue(key, fn)` then `flush()`; use `touchProject()` / `queueDraft()` after mutating |
| Rendering | Imperative: `render()` = `renderSide()` + `renderTop()` + `renderPage()`. Tabs: inputs, draft, staffing. `rerender()` re-renders the page. No virtual DOM; after state changes call the right refresh function |
| Inputs and sources | `inputsView`, Granola card (`gCall`, `granSearch`, `granToggle`), file ingestion (`addFiles`, `extractFile`, `rtfToText`), `buildSources` (assembles `<scoping_notes>` and `<client_documents>`). Limits: `MAX_DOC_CHARS = 180000`, `CTX_BUDGET = 120000` |
| Drafting pipeline | `promptS1..S4` build prompts; `norm1..norm4` normalise model JSON; `askJson` calls the sampler (`modelTier: 'complex'`, 2 attempts, JSON parsed by `parseJson`); `STAGES` (s1 Solution Overview, s2 Engagement Pillars, s3 Assumptions and Out of Scope, s4 review); `runStage`, `generate(mode)`, `reviseSection`. `SRC_RULES` / `common()` hold the grounding rules (notes authoritative, no invention, `[GAP: question]` markers) |
| Draft editing | `ed()` inline editable fields, `onEdit()` (marks QA dirty, saves, undo history via `S.hist`), version history (`snapshotVersion`, `MAX_VERSIONS = 100`), section order/hide/custom sections and subsections (`topOrder`, `subOrder`, `insertCustom`, `insertSub`, `addMenu`), approve/revert (`approveDraft`, `revertDraft`). `LK()` = locked (approved) and `S.static` = rendering the exported document; both disable editing UI |
| Staffing estimator | Constants `RC_SHEET`, `DROLES`, `PH` (phases), `PDEF`, `DEF_TEAM`, `WS`, `ICATS`, `BAND`; `estCalc` (pure calculation of hours/cost/schedule), `confCore`/`estConf` (Scope Confidence), `estAlts` (alternatives), prompts `promptItems`/`promptPlan`/`promptGap` with `EST_RULES`, `runEstimate`, `replanStaffing`, UI `staffingView`/`estResults`/`teamCard`/`sheetCard` |
| Sheet integration | `loadRates` (Rate Card from template sheet), `exportCore`/`sheetFill` (copy template via Drive, write via Sheets), `sheetRead`/`sheetCheck`/`sheetSync` (read edits back; the sheet becomes the authority) |
| Process diagrams | `ensureProc`, `routeProc`, `procSvg` (in-app swim-lane SVG), `lucidSpec`/`lucidCreate`/`lucidSync` (optional Lucidchart copy), `genProcess`, `suggestProcesses` |
| Review and export | `collectGaps`, `gapRow`/`resolveGap`/`fitAnswer` (answer a gap, Claude rewrites the text), `wrapup`, `buildDoc` (standalone HTML), `downloadHtml`, `toMarkdown`, `copyFormatted`, `exportGuard`, backup `exportBackup`/`importBackup` |

Data model notes: a project is `{id, customer, impl, notes, noteFiles, website, style, updated, hasDraft, tab, ...}`; its draft is stored as a JSON string in the `drafts` collection (`{pid, json, prev, updated}`); files hold extracted text only (originals are never stored). The estimate lives in `S.draft.est`. Legacy work-item category names are migrated by `catNorm` / `LEGACY_CAT`, and `fixS1Label` migrates an old label; keep these migrations when changing names so saved projects still load.

## Presentation tab (proposal)

Search `Presentation tab (proposal brief)` in `index.html`. The app only collects and pre-fills a short brief of customer facts (`PROP_FIELDS`: audience, why now, customer quotes, success measures, timeline, (investment, team and timeline come from the estimator and are hidden); plus Deck Style, Prepared By, Date and Customer Logo), stored in `S.draft.proposal.intake`, with per-field Claude `source`/`confidence` in `proposal.meta`, status chips and `?` help popovers, and the investment field built from the staffing estimate by `propEstText`. Signers, Torrent overview and proof, delivery model, appendix choices, brand cues and competitors are no longer app fields: the builder session collects them. Pricing, investment, the proposed team and the timeline are never typed in: the hidden Investment Summary (`propInvestmentText`, from `estCalc`) and Proposed Team (`propTeamText`) and the Timeline (`propTimelineText`) are rebuilt from the Staffing Estimator by `propAutoSync`, and the builder must not ask the user for pricing. Values saved earlier under those keys stay in `intake` and are still sent. It does not write slides. A Claude session reads the saved brief from the app's db, builds the deck with the Proposal Builder skill (`anthropic-skills:proposal-builder`) as its own private artifact (slide layout options are chosen visually there, edits are made through artifact comments), and writes progress to the `decks/<projectId>` document (`status`, `pct`, `steps`, `link`) that the tab polls to show the progress bar. The artifact runtime cannot publish artifacts, which is why the build runs in a Claude session.

## Artifact capabilities and connectors

The artifact's declared capabilities (read with `read_declaration`; must match what the code calls, otherwise calls fail with `not_granted` or `not_in_manifest`):

- `sample` (Claude calls), `db` and `user` (private per-user storage), `downloads`, `mcp`.
- MCP servers and the only tools the code uses:
  - **Granola**: `search_meetings`, `get_meetings`, `get_meeting_transcript`
  - **Google Sheets**: `get_values`, `get_spreadsheet`, `update_values`, `update_spreadsheet`
  - **Google Drive**: `copy_file`
  - **Lucid**: `lucid_create_diagram_from_specification`, `lucid_export_document_as_PNG`, `fetch`
  - **Salesforce-docs-76258744c9d7 MCP**: `salesforce_docs_search`

If you add a connector tool call, add it to the artifact declaration in the same publish (`declare_capabilities`), and note it here and in the README. Server names in code must match the declared names exactly, including the odd `Salesforce-docs-76258744c9d7 MCP` string (`SFDOCS`).

Hard-coded external dependencies: `RC_SHEET` (Google Sheet ID of the template; its Rate Card tab is read by `loadRates`, and the estimate sheet is created by copying a template in the user's chosen Drive folder, and the estimate tab is named from `TAB0 = 'Rate Card RA'`, with ` v2`, ` v3` appended for later versions), pdf.js 3.11.174, SheetJS 0.18.5 and JSZip 3.10.1 from cdnjs (loaded on demand by `extractFile`), Google Fonts.

## Publishing to the artifact

The page is a normal single-file artifact. Use the artifact tools (`mcp__claude-artifacts__*`):

1. `get_artifact` (or `list_files`) for the live `version` and the sha256 of `index.html`. Compare with `sha256sum index.html` in the repo. If they differ, work out which is newer before overwriting anything. The owner may edit the artifact directly in Claude.
2. Edit `index.html` in the repo, test (below), commit.
3. Publish with `publish_files` (`slug` = `123b0260-312c-469f-b610-7bab3d49d088`, `files: [{as: "index.html", path: <abs path>}]`, `base_version` = live version, `shared_live` = the artifact's `read` value if not `owner`). For small changes `edit_version` with exact-text replacements also works. Omit `title`/`icon` to keep them.
4. Call `guide` (topic `pages`) before the first publish in a session; it holds the rules a page must meet.
5. Do not change who can see the artifact from here; sharing is controlled by the owner in the Claude UI. Never remove `db`/`user`/`mcp` capabilities; user data is stored under them.

Keep repo and artifact in sync: whenever the artifact is republished, the same `index.html` should be committed (and vice versa).

## Checks and releases

**Automatic check.** `.github/workflows/check.yml` runs on every pull request and every push to `main`. It syntax-checks the script inside `index.html` (the same check as in Testing). Run it locally with `./scripts/check-script.sh`. It catches typos and broken code, not behaviour; still test in the artifact.

**Branch protection.** `main` should require a pull request and a passing `Syntax check` before merging.

**Release process.** When you publish a meaningful change to the artifact:

1. Add the change under `[Unreleased]` in `CHANGELOG.md` as you work.
2. Merge the pull request, then publish `index.html` to the artifact (see Publishing).
3. In `CHANGELOG.md`, rename `[Unreleased]` to the new version and date, add the artifact version (from `get_artifact`) on the line below it, and start a fresh `[Unreleased]`. Commit that to `main` through a pull request.
4. Tag the merge commit `vX.Y.Z` (`git tag vX.Y.Z && git push origin vX.Y.Z`) and optionally create a GitHub release from the tag with the changelog notes and the artifact version.

Versioning: bump the patch (`0.1.1`) for fixes and small tweaks, the minor (`0.2.0`) for new features or estimator rule changes, the major only for a breaking change to saved data. Skip tagging for typo or docs-only changes.

## Conventions

- **Single file, no build step, no dependencies to install.** Do not split into modules or add a bundler. Add libraries only as on-demand `loadScript` from cdnjs.
- Vanilla JS, `'use strict'`, UI built with `h()`. Coerce model output with `S_/A_/T_` and normalise it (`norm*`, `normItems`, `normPlan`) before storing; never trust model JSON shape.
- Persist through `queue()`/`queueDraft()`/`touchProject()`, not direct store calls, so the save indicator stays correct.
- Prompts are plain template strings in the code. Grounding rules (notes authoritative, no invented systems, volumes, integrations, timelines or licences; thin areas become `[GAP: specific question]`; plain outcome-led language) must be preserved when editing prompts.
- Estimator behaviour changes must update `Staffing_Guidelines.md` in the same commit; it is the source of truth for the rules and describes what the app does today. Hours are whole multiples of 5; no contingency; Claude never adds, removes or renames team members.
- Saved data compatibility: old projects live in users' storage. Do not rename stored fields or categories without a migration like `catNorm`.
- Commits are short imperative sentences describing the behaviour change (see `git log`).

## Brand theme (Torrent Consulting)

- Colours (CSS variables in `:root`): navy `#13294B` (`--navy`, dominant backgrounds and headers), soft blue `#77B0CC` (`--soft`, accents), orange `#DC6732` (`--orange`, calls to action and highlights only, sparingly, **never as a background**), white `#FFFFFF`; secondary `#32556C` (`--slate`), `#568CA8` (`--mid`), `#C5CFD7` (`--mist`), `#F0F3F6` (`--bg`).
- Font: Montserrat; heavy weights for headings, medium for subheads, regular for body.
- Tone: clean, professional, trust-forward. No decorative or playful styling. Tagline "Build Something Greater." where appropriate in branded output.
- Both stylesheets (`app` and `doc-css`) use the palette; keep the exported document on-brand too.

## Known gotchas

- **Most features only work inside the artifact runtime.** `claude.use('sample' | 'db' | 'user' | 'mcp' | 'downloads')` is undefined elsewhere. Outside Claude the app falls back to `LocalStore` (browser `localStorage`, limited by quota, error "Browser storage is full or unavailable"), and drafting, Granola, estimator and Lucid are unavailable.
- Output can be truncated: `askJson` throws a fatal error when `out.truncated`; the user is told to use Outline mode or split notes.
- Granola and sheet calls use `cache: { refresh: true, staleTime: 0 }` on purpose; keep that for anything that must reflect current data. Salesforce docs searches are cached for an hour.
- MCP errors are mapped to user-facing text by `gErr`/`estErrMsg`/`lucidErr` using codes like `not_granted`, `server_not_connected`, `needs_reauth`, `approval_required`, `not_in_manifest`, `consent_required`. Reuse these helpers for new connector calls.
- MCP responses arrive in several shapes (`payload` string or object, or `content[].text`); use `gx`/`gText` style parsing rather than assuming one.
- `S.static` is toggled while building the standalone HTML (`downloadHtml`); `buildDoc` must be run inside that flag and the flag reset in `finally`.
- Once a staffing sheet exists the sheet is the authority; do not overwrite sheet edits from app state without the user's action (`Sync Sheet`, `exportRetry`).
- Rates and roles come from the Rate Card: every role and location in the team must exist there or the estimate is blocked.
- The file is large (~318 KB); prefer targeted `edit_version`/`Edit` changes over regenerating it, and avoid reading the whole file when a function search will do.

## Testing

There is no automated test suite. Verify changes by:

1. `node --check` is not directly usable on HTML; extract the script and syntax-check it, for example: `sed -n '/^<script>$/,/^<\/script>$/p' index.html | sed '1d;$d' > /tmp/app.js && node --check /tmp/app.js`.
2. Publish to the artifact (or a scratch copy: publish with no `slug` to create a private test artifact) and exercise the flow in Claude: create a project, add notes, generate (full and outline), answer a gap, edit inline, approve, run an estimate, sync the sheet, export (Markdown, HTML, backup/import round trip).
3. Open the artifact's console for errors (the `artifact-emulator` skill can load a page and read console errors with Playwright; it cannot exercise Claude, DB or connector calls).
4. For storage changes, test with an existing project loaded, not only a new one.

## Open items spotted

No `TODO`/`FIXME` markers exist in the code. Things worth knowing:

- `legacyNewProjectModal()` (old new-project modal) is still defined next to `newProjectModal()`, which now just calls `createProject('', '')`; likely dead code.
- `deleteProject` and storage still reference a `mocks` collection (`listMocks`/`deleteMock`) that no UI creates; it is legacy cleanup only.
- There is no automated testing or CI.
- Staffing guidance references `Staffing_Guidelines_v3`, which is not in the repo.
