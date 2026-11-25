# Real GTM Skills

Agent skills that set up and grow a GTM workspace: a folder of plain files that an agent reads before doing go-to-market work.

## Language

**Workspace**:
One company's GTM folder: its Brain, its records' location and its skills. One company you do go-to-market for is one Workspace.
_Avoid_: Project, repo, account

**Operator**:
The person running the Workspace and agreeing to what agents write.
_Avoid_: User, admin

**Brain**:
The Workspace's knowledge, kept as its files: company, competitors, ICP, messaging, plays, account research and decisions.
_Avoid_: Knowledge base, context, memory

**Page**:
One file of the Brain, about one topic, with its `status` (`draft` or `active`), `last_reviewed`, `sources` and `tags`.
_Avoid_: Doc, note

**Source**:
Raw input kept as it arrived (call notes, a transcript, a deck) that pages cite. Never agreed knowledge itself.
_Avoid_: Raw data, attachment, evidence

**Persona**:
One kind of person at the companies the Workspace sells to (buyer, user, blocker), with their goals, pains, objections and own words.
_Avoid_: Buyer profile, avatar

**Signal**:
An event that makes a company or person worth contacting now, with how long it stays fresh.
_Avoid_: Trigger event, intent

**Play**:
One repeatable way of going after a group of prospects: who, the Signal that starts it, the angle and the steps.
_Avoid_: Campaign, sequence, playbook

**Record**:
A company or person the Workspace tracks, kept in a table (djeli Tables or a CRM), never in the Brain.
_Avoid_: Lead, contact (except when quoting a tool)

## Relationships

- A **Page** cites **Sources**; a fact without one is marked `(inferred)`
- A **Play** targets **Personas** and starts on a **Signal**
- **Records** live outside the **Brain**; a page in `research/accounts/` may describe one named account at length
