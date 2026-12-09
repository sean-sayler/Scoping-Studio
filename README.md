# Scoping Studio

A single-page tool for drafting the scoping sections of a client-facing Salesforce proposal:

1. **Solution Design**: problem and approach summary, capabilities, data model, integrations and data flows, key design points, architecture diagram (Mermaid)
2. **Engagement Pillars**: 4-6 numbered pillars, each with a 30-50 word outcome description and a set of capability tiles
3. **Assumptions and Out of Scope**: grouped assumptions (`[PROPOSED]`) and exclusions (`[CONFIRM]`)

Each draft ends with a consolidated gap list, conflicts in the source material, and assumptions that carry delivery or pricing risk.

## How it works

- One **project per client**. Each project holds a customer name, website, the Salesforce implementation, uploaded discovery notes, and uploaded provided documents (PDF, PPTX, DOCX, XLSX/CSV, TXT, RTF, Markdown).
- Text is extracted in the browser (pdf.js, SheetJS, JSZip). Original files are not stored.
- Drafting uses only what is in the notes; thin areas become `[GAP: question]`. Provided documents are supporting context, and the notes win on conflict.
- Work autosaves per project (see Storage). Drafts can be edited inline, revised by section, copied as Markdown or formatted text, or downloaded as `.md`.

## Files

- `index.html`: the whole app (HTML, CSS, JS in one file)

## Runtime

Built as a Claude artifact and uses these artifact capabilities: `db` (per-user private storage), `user`, `sample` (drafting with Claude), `downloads`. Outside that runtime the page falls back to browser `localStorage` for saving, and drafting is unavailable.

External libraries are loaded on demand from cdnjs and jsDelivr (pdf.js 3.11.174, SheetJS 0.18.5, JSZip 3.10.1, Mermaid 10.9.1).

## Brand

Torrent Consulting theme: Montserrat, navy `#13294B`, soft blue `#77B0CC`, orange `#DC6732` for calls to action only.
