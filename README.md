# Scoping Studio

**Torrent Consulting's drafting workbench for Salesforce scoping.** Scoping Studio turns raw discovery notes and client documents into the scoping sections of a client-facing proposal, then into a staffing and cost estimate that is built from the approved design.

It is a single HTML file with no build step. It runs as a Claude artifact and calls Claude for drafting, so every draft is grounded in the sources you provide and flags what is missing instead of guessing.

> *Build Something Greater.*

---

## What it produces

**1. Scoping draft** (client-facing)

| Section | Contents |
|---|---|
| **Solution Design** | Solution overview, capabilities, data model, integration landscape and data flows, key design points, glossary, and optional process diagrams |
| **Engagement Pillars** | 4 to 6 numbered pillars, each with a 30 to 50 word outcome description and a set of capability tiles |
| **Assumptions and Out of Scope** | Grouped assumptions (`[PROPOSED]`) and exclusions (`[CONFIRM]`) |

**2. "Before this goes out" review** (internal)

- **Open Gaps:** every `[GAP: question]` the sources could not answer. Answer one and Claude rewrites the affected text to match. Answers are kept as a record because they can change level of effort.
- **Identified Conflicts** between notes, client documents and the draft.
- **Assumptions with Delivery or Pricing Risk.**
- **Consistency Checks** across sections.

**3. Staffing estimate** (internal, unlocked once the draft is approved)

Work items, a staffed team and schedule, cost from the Torrent rate card, a Scope Confidence gauge, and a linked Google Sheet. See [Staffing Estimator](#staffing-estimator).

---

## How it works

1. **Create a project per client.** Add the customer name, website (reference only), and the Salesforce implementation in scope (clouds, products, scope).
2. **Add sources.**
   - Paste scoping notes, or attach note files.
   - Optionally pull meeting notes and transcripts from **Granola**.
   - Upload client documents (PDF, PowerPoint, Word, Excel/CSV, text, RTF, Markdown, JSON). Text is extracted in the browser and saved with the project. Original files are not stored.
   - Optionally paste one example pillar so new drafts match your cadence.
   - A readiness checklist shows what is still thin before you draft.
3. **Generate.** Choose a full draft or an outline. Claude drafts each section in stages, then runs a review pass for conflicts, risks and consistency.
4. **Refine.** Edit any text inline, revise a section with an instruction, answer gaps, add custom sections or subsections, and reorder sections. Undo and redo are available, and **Version History** keeps snapshots you can restore.
5. **Approve.** Approving marks the Solution Design as final, locks editing, and unlocks the Staffing tab. You can revert to draft at any time.
6. **Estimate** staffing from the approved design.
7. **Export** the draft.

### Source rules the drafting enforces

- Scoping notes (including Granola content) are authoritative. Client documents are supporting context, cited inline (for example, "per RFP.pdf"), and the notes win on conflict.
- Nothing is invented. No systems, volumes, integrations, timelines or licences appear unless a source states them.
- Thin or ambiguous areas become `[GAP: specific, answerable question]`.
- Plain, outcome-led language. Hype words are avoided.

### Process diagrams

Within the Solution Design you can add process diagrams. Claude proposes processes from the notes or you describe one, and the app draws a swim-lane diagram in-app (click a step to see its description). Optionally, a diagram can be created in **Lucidchart** and kept in sync.

---

## Staffing Estimator

Available on the **Staffing** tab after the draft is approved.

- **Work items** are sized bottom-up from the approved design (categories: D&D, Development, Integration, Data Migration, Testing, Training, Deployment, Support, PM). Sizing is grounded in live **Salesforce Help** search results.
- **Team** starts from a default baseline that you can edit. Claude sets allocations, phase durations and optional parallel builders, but does not add or rename people.
- **Rates** are read from the Rate Card tab of a template Google Sheet.
- **Google Sheet** is created from the template in the Drive folder you choose. Totals are read back and compared with the app. **Sync Sheet** pulls your sheet edits (team, weekly hours, phase lengths) back into the plan, and from then on the sheet is the authority.
- **Scope Confidence** is a computed 0 to 100% gauge of under-staffing risk, with resourcing suggestions.
- **Alternatives** show optional parallel-staffing plans when the lean plan runs long. Nothing changes unless you adopt one.
- Target-date and budget gaps are reported with plain-number options.

The full rule set (principles, roles, allocation ratios, schedule defaults, rate mapping, checks and confidence weighting) is in [`Staffing_Guidelines.md`](Staffing_Guidelines.md). That file documents what the app does today.

---

## Running it

There is nothing to install or build.

**As a Claude artifact (full functionality).** Publish or open `index.html` as an artifact. The app uses these artifact capabilities:

| Capability | Used for |
|---|---|
| `sample` | Drafting, revising, reviewing and sizing with Claude |
| `db`, `user` | Private per-user storage of projects, files, drafts and versions |
| `downloads` | Saving exports and backups |
| `mcp` | Connectors (below) |

**Connectors** are optional and used only for the features named:

| Connector | Feature |
|---|---|
| Granola | Add meeting notes and transcripts as sources |
| Salesforce Help (docs) | Grounding work-item sizing |
| Google Sheets / Drive | Rate Card and the staffing estimate sheet |
| Lucid | Process diagrams in Lucidchart |

**Outside Claude (limited).** Open `index.html` in a browser. Projects save to browser `localStorage` only, and drafting and the connector features are unavailable, so this is only useful for viewing and editing existing work. Use **Export backup** regularly in this mode.

**Browser libraries** are loaded on demand from cdnjs: pdf.js 3.11.174, SheetJS 0.18.5 and JSZip 3.10.1. Network access to cdnjs is needed to attach PDFs, spreadsheets and Office files. Montserrat loads from Google Fonts.

---

## Exporting and backups

- **Copy** the draft as Markdown or formatted text, **download** it as `.md`, or **download a standalone HTML** document.
- Export prompts you first if gaps or open review items remain.
- **Export backup / Import** in the sidebar save and restore a whole project (inputs, extracted file text, draft and versions) as JSON.

## Storage and privacy

- In Claude, work is saved privately to your account and autosaves per project.
- Without Claude's storage, work is saved in the browser only.
- Uploaded files are reduced to extracted text. The originals are never stored.

---

## Repository layout

| File | Purpose |
|---|---|
| `index.html` | The whole app: HTML, CSS and JavaScript in one file |
| `Staffing_Guidelines.md` | Rules the Staffing Estimator applies |
| `README.md` | This file |

## Contributing

- Keep it a single file with no build step.
- Edit `index.html` directly and test inside the artifact runtime, since drafting and connectors need it.
- If you change estimator behaviour, update `Staffing_Guidelines.md` in the same commit. It is the source of truth for the rules.
- Branding follows Torrent Consulting's theme: Montserrat, navy `#13294B`, soft blue `#77B0CC`, and orange `#DC6732` for calls to action only.
