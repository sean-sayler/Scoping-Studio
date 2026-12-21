# Staffing Guidelines (as applied by Scoping Studio)

This is the rule set the Staffing Estimator applies today, written out from the app's prompts and checks. It reflects the rules agreed in this project, including the changes after `Staffing_Guidelines_v3`. Where this file and v3 differ, this file is what the app does.

## 1. Principles

1. **Accuracy over speed.** There is no target length. The schedule is whatever the work realistically needs. Never add people to shorten it. A bigger build means longer sprints, not a bigger team.
2. **Lean by default.** The estimate is always built with the fewest people who can reasonably deliver the work. Ways to shorten it are shown as separate alternatives (section 7), and nothing changes unless you adopt one.
3. **Proportional.** Staffed hours should track work-item hours, within about 15%. Get there by choosing headcount and allocation, never by padding.
4. **Consistent.** Everyone starts in Week 1 at one allocation and stays at it until the last week. No ramp-ups, step-downs or early roll-offs. A person can be changed later in the sheet.
5. **The staffing sheet is the authority.** Work items only help build the first sheet. Once a sheet exists, edits to the sheet win, and the app syncs from it.

## 2. Work items

- Break the approved Solution Design into work items, sized bottom-up.
- Categories: D&D, Development (configuration and custom build together), Integration, Data Migration, Testing, Training, Deployment, Support, PM (project management, governance and change management together). Estimates saved with earlier category names are mapped onto these automatically (Configuration to Development, Training/Change to Training, Deployment & Support to Deployment, PM/Governance to PM).
- Items must cover **all** engagement effort, not only the build, because staffing is checked against their total.
- Each item has a size (S, M or L), hours and a one-line reason. **Hours are whole multiples of 5.**
- Sizing is grounded first in Salesforce Help excerpts retrieved live. Decide out-of-the-box vs configuration vs custom build, use the standard data model, and watch for platform limits, licensing and pitfalls the documentation states. Where the docs are silent, use platform knowledge.
- **Revenue Cloud Foundations.** When Revenue Cloud is in play (the notes, implementation, clouds in scope or design mention Revenue Cloud, RLM, CPQ, Salesforce Billing or Subscription Management), the estimator sizes Revenue Cloud work as separate work items per area the Solution Design commits to: product catalog, pricing, configuration rules, quoting, approvals, quote-to-order and fulfillment, contracts and renewals, asset changes (amend, swap, cancel, renew), billing, usage and rating, and APIs. Hours come from the same bottom-up method and documentation grounding as all other items; there is no fixed hours table. Areas the design leaves open go to TBDs. The team, roles and rates are unchanged.
- Complexity drivers come from the supporting documents (data volumes, number of integrations and systems, personas, markets, languages, compliance).
- Something a supporting document mentions that the Solution Design does not goes to **scope gaps**, not into the items. Source disagreements go to **conflicts**, with the source followed.
- Anything unconfirmed is a **TBD**. Assumptions are listed. No contingency is added. Never invent rates, client facts, volumes or dates.

## 3. Roles

**The team is an input.** Before an estimate is created, the Team Structure table starts with the default team below. You can change any workstream, role or location, and add or remove people. The estimate is built from that team: Claude does not add, remove or rename anyone. It only sets each person's allocation (20 or 40), the phase durations and optional parallel builders, and notes when the scope seems to need a role the team lacks. Each role and location must be on the Rate Card, and the team needs at least one hands-on build role. Workstream is one of five standard labels when the sheet is first created: Cross-Workstream, Configuration, Integration, Data Migration, QA and Testing. You can rename them in the sheet afterwards. After the estimate exists, the team comes from the staffing sheet.

**Baseline team (every project):** Delivery Director, Consulting Manager, Project Manager, Business Analyst, Solution Architect, Developer, QA / Tester. One of each.

**Added only when the scope calls for it:**

| Role | Added when |
|---|---|
| Technical Architect + Integration Developer | There are integrations that need them |
| Developer (data migration workstream) | Migration is in scope |
| Change Management Lead | Optional, at the user's discretion; worth considering with multiple markets, many personas (more than 3) or high adoption risk |
| DevOps Engineer | Complex release management (multiple orgs or sandboxes, CI/CD) |
| Practice Lead | Only if the user asks |

Everyone on the project contributes to SIT, UAT, training and change management (QA / Tester carries the most of it, so the confidence score weights QA hours fully and everyone else's at half), so a dedicated Change Management Lead is never required. The app only notes that one is worth considering.

Anyone beyond the baseline must have a stated **purpose**: a distinct skill, a separate workstream, or work the existing people cannot absorb. The app flags people without one.

**Hands-on build roles:** Solution Architect, Technical Architect, Developer and Integration Developer all do configuration and build work.

## 4. Allocation

- Allocations are **20 or 40 hrs/wk**. Delivery Director is fixed at **5**, Consulting Manager at **10**.
- Prefer one person at 40 over two at 20 when the work is full-time. Use 20 only for roles that are not full-time on this project.
- Everyone starts in Week 1 and stays to the end of Support.

**Ratios**

- Project Manager: 20 hrs/wk for one build workstream with up to 4 developers. 40 for two or more workstreams or more than 4 developers.
- QA / Tester: 1 per 2 to 3 developers, at least 1.
- Business Analyst: 1 per functional workstream.

## 5. Schedule

| Phase | Default | Notes |
|---|---|---|
| Mobilization | 1 wk | |
| Discovery & Design | 4 wks | |
| Sprinting | computed | 2-week sprints |
| E2E Testing | 2 wks | |
| User Acceptance Testing | 2 wks | Grows with personas and markets |
| Training | 1 wk | |
| Deployment | 2 wks | |
| Support (hypercare) | 2 wks | |

- Scale the non-sprint phases up, with the reason noted, for multiple countries or markets, multiple personas, several integrations or a large data migration.
- **Integration work always runs in parallel** with the rest of the build. Builders on the Integration workstream work only the Integration hours, and everyone else builds the rest. If there are Integration hours and nobody is on the Integration workstream, the app does not add anyone. It shows a note at the top of the Team Structure card and a check warning, and the sprint count falls back to pooling all builders. Integrations are sized only when the Solution Design commits to them. Ones marked as open questions, GAPs, future or "no integration at launch" go to TBDs instead.
- **Sprint count** = the longer of two streams, each as hours ÷ (that stream's weekly build hours × 2), rounded up: the core build (Configuration + Development + Data Migration) and the integration stream. With no separate integration stream, it is all build hours ÷ (build team weekly hours × 2). After a sheet sync, the sheet's sprint count is used instead.
- Every week is a working week. Week columns run consecutively from the start date.

## 6. Rates and role mapping

Rates come from the Rate Card tab of the template, read at exact values, one per Role and Location pair. Delivery roles map to rate roles like this:

| Delivery role | Rate role | Location |
|---|---|---|
| Delivery Director | Delivery Director | US (Torrent) |
| Consulting Manager | Consulting Manager | US (Torrent) |
| Project Manager | Project Manager | US (Torrent) |
| Business Analyst | Business Analyst | US (Torrent) |
| Solution Architect | Solution Architect | US (Torrent) |
| Technical Architect | Technical Architect | US (Torrent) |
| Developer | Developer | US (Torrent) |
| Integration Developer | Technical Developer | US (Torrent) |
| QA / Tester | Developer | GUA (Torrent) |
| DevOps Engineer | Developer | GUA (Torrent) |
| Change Management Lead | Business Analyst | US (Torrent) |
| Practice Lead | Practice Lead | US (Torrent) |

A Role and Location pair that is not on the Rate Card is refused on sync.

## 7. Sprint range and parallel staffing alternatives

The app judges whether the lean plan's sprint count is reasonable for the project's complexity. Claude rates complexity as low, medium or high while sizing the work items.

| Complexity | Usual sprints | Typical profile |
|---|---|---|
| Low | 3 to 4 | One cloud or a few capabilities, at most one simple integration, one market, no migration |
| Medium | 5 to 7 | Several capabilities, 2 to 3 integrations or a migration, a few personas |
| High | 7 or more | Multiple clouds or markets, 4 or more integrations, complex migration, heavy compliance or adoption risk |

- The range is a prompt to look for parallel work, not a cap. If the lean plan runs past the top of the range, Claude's parallel options are evaluated. If it is within or below the range, nothing is shown. High has no upper limit.
- Claude proposes up to 3 optional builders (Developer or Integration Developer), in the order to add them. Each needs a distinct build stream that is independent of the others, large enough to keep the person busy for several sprints, and not blocked by work the lean team must finish first. If there is none, the app says the longer timeline reflects sequential work.
- The app adds the options one at a time and recomputes sprints, weeks, hours and cost against the lean plan, stopping once the sprint count is back in range. It also raises the Project Manager to 40 hrs/wk and adds a QA / Tester when the ratios require it.
- **Adopt** applies an alternative to the plan and rewrites the current tab of the staffing sheet from it, replacing any edits made in the sheet (you confirm first).
- Once the sheet has been synced, the sheet is the authority and alternatives are no longer offered. Add parallel builders in the sheet instead.

## 8. Calibration pass

After the first plan, if staffed hours differ from work-item hours by more than 15%, the app runs one corrective pass and keeps whichever plan is closer.

## 9. Checks shown on the estimate

1. Allocations are 20 or 40 (Delivery Director 5, Consulting Manager 10), with no step-downs.
2. Every Role and Location pair is on the Rate Card.
3. Required and scope-triggered roles are present.
4. A Change Management Lead is considered when markets, personas or adoption risk are high (informational; the whole team covers training and change otherwise).
5. Everyone is staffed from Week 1 to the end at one allocation.
6. Everyone beyond the baseline has a stated purpose.
7. Project Manager allocation meets the ratio.
8. QA coverage meets the ratio.
9. Weeks run consecutively and phase labels match.
10. Work-item hours are within 15% of staffed hours (variances are listed otherwise).
11. (Removed: TBDs, assumptions, scope gaps and conflicts are still captured when sizing but are no longer shown on the estimate.)
12. Salesforce Help was consulted (articles and searches counted).
13. Supporting documents were read.
14. Sprint count against the range for the project's complexity.
15. Scope confidence is at least 70% (section 11).

Target-date and budget gaps are reported separately. The app describes options (add resources, defer scope, move the date or budget) with plain-number impacts, and does not change the plan.

## 10. Staffing sheet behavior

- Creating an estimate also creates the Google Sheet from the template, in the folder you give, named `Client – Implementation – Estimate – v1 – date`.
- Totals are read back and compared with the app (hours equal, cost within $1).
- **Sync Sheet** pulls the sheet's rows into the plan: the team (workstream, role, location, weekly hours), the phase lengths from the sheet's phase labels (sprints, UAT, training and so on), and the totals. The summary, team structure and timeline all update. A warning shows when the sheet no longer matches the estimate.
- **Delete** renames the sheet to `DEPRECATED – …`, unlinks it and clears the estimate. **New** works only when no estimate exists.

## 11. Scope confidence

A 0 to 100% gauge for the risk of being under-staffed. It is computed, not judged by Claude, and recalculates when work items change, an alternative is adopted, or the sheet is synced (the sheet's weekly hours are what is tested).

Each area compares staffed hours of the relevant roles in the relevant phases with the work-item hours that need them:

| Area | Work items | Staffed hours counted | Weight |
|---|---|---|---|
| Core Build | Development, Data Migration | Developers and architects in Sprinting (not the Integration workstream when integration work exists) | 30 |
| Integration Build | Integration | Builders on the Integration workstream in Sprinting | 10 |
| Discovery & Design | D&D | BA, architects, developers in Mobilization and Discovery | 15 |
| Testing & Training | Testing, Training | QA / Tester hours in Sprinting (SIT), E2E, UAT and Training count in full; every other resource's hours in E2E, UAT and Training count at half | 20 |
| Deployment & Support | Deployment, Support | Developers, architects and QA in Deployment and Support | 10 |
| Project Management | PM | PM, Consulting Manager, Delivery Director and any Change Management Lead, whole project | 10 |
| Target Date | All build work | Build hours deliverable in the weeks before the target go-live (only when a target is set) | 5 |

Areas with no work are dropped and the weights renormalized. Area score from coverage r (staffed / needed): 100 at r of 1.10 or more, 85 at exactly 1.00 (no contingency is added, so an exact fit is good, not certain), 0 at 0.70 or less, linear in between. The overall score is the weighted average minus structure penalties: PM below the ratio (4), QA below the ratio (3). Roles that are not on the team are never penalized: the user decides who is in scope (for example no Technical Architect or Integration Developer when there is no integration work), and a missing role shows up only through the coverage areas. Bands: 85 and above High, 70 to 84 Moderate, below 70 Low.

Suggestions are resourcing moves only: raise a person from 20 to 40 hrs/wk, or add a role for the weak area. A Change Management Lead is never suggested; if the user has one, it counts like any other resource. Each is simulated on its own (the plan is cloned and recalculated), kept when it gains at least 1 point, and shown with its point gain, cost change and duration change, ranked by gain. They are advisory: with a sheet, make the change in the sheet and Sync.
