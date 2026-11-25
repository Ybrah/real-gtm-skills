# A GTM workspace is a folder of plain files

These skills keep a Workspace's knowledge as short markdown files in a fixed layout, one topic per file, in git, with `CLAUDE.md` as the map an agent reads first. Plain files work in any editor and any agent, need no service, and let git be the review; at the size of one company's GTM knowledge they beat a search index. The layout and rules were settled on 2026-11-25 from research on GTM knowledge bases (Cargo Context, OneGTM, GTM Operator's "knowledge-as-code").

## Decisions

- **Fixed layout**, scaffolded by `/setup-gtm` without asking: `company/`, `competitors/`, `icp/` (with `signals.md`, `personas/`, `segments/`), `messaging/`, `plays/`, `research/accounts/`, `decisions/`, `sources/`, `docs/gtm/`, plus `GLOSSARY.md` and `CLAUDE.md`. Every skill relies on where things are. Each folder has a `README.md` saying what belongs in it.
- **`CLAUDE.md` is the map.** Its `## GTM skills` block says what to read for which task; there is no separate index to drift from it.
- **Pages carry `status`, `last_reviewed`, `sources` and `tags`.** `active` is agreed by the Operator; `draft` is a guess. An agent that changes an active page sets it back to `draft`.
- **Provenance inline.** A fact ends with a link to its source, a guess with `(inferred)`.
- **Sources are kept apart.** Raw input goes in `sources/` as it arrived (text in git, recordings git-ignored) and is never agreed knowledge.
- **Agents edit directly; git is the review.** A lesson changes the page it affects; a big one also gets a file in `decisions/`.
- **Records stay out.** Companies and people live in a table (djeli Tables or a CRM); `research/accounts/` holds only long-form research on named target accounts.
- **djeli is optional.** Every skill works on plain files; djeli's tools are used only when connected.

## Considered options

- **Everything under one `brain/` folder.** Rejected: the prefix adds nothing when the folder itself is the workspace.
- **An `index.md`.** Rejected: it repeats `CLAUDE.md`, which agents load anyway.
- **A lessons file.** Rejected: one place per topic is easier to keep right.
