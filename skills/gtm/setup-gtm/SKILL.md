---
name: setup-gtm
description: "Set up this folder as a GTM workspace: scaffold the Brain's layout, record the company, data sources and where records live, and register it with djeli when djeli is connected. Run once per workspace before the other GTM skills."
disable-model-invocation: true
---

# Set up a GTM workspace

Turn the current folder into a GTM workspace the other GTM skills can rely on. This is a prompt-driven skill, not a script: explore, scaffold, ask, then write.

The folder is the one Claude Code was started in. Everything this skill writes goes inside it.

## 1. Explore

Read what is already there; assume nothing:

- `CLAUDE.md`: is there a `## GTM skills` block (setup ran before) or a djeli block (`<!-- djeli:begin`: the folder is already a djeli Workspace)?
- `.djeli/workspace.json`: the Workspace's id and name, if djeli registered it.
- Each path of the layout in step 3: which exist, which are missing.
- `brain/`: pages from djeli's older layout.
- Whether djeli is connected in this session: a tool named `adopt_workspace` from the `djeli` server (`mcp__djeli__adopt_workspace`).

Done when you can say, for every layout path, whether it exists, and whether the folder is a djeli Workspace.

## 2. Register with djeli

Skip when the folder is already a djeli Workspace, or when djeli isn't connected (then say in one line that the workspace will be plain files, and that connecting djeli and re-running `/setup-gtm` registers it later).

Otherwise tell the Operator you'll register the folder with djeli, then call `adopt_workspace`: it registers the folder this session runs in, named after the folder unless the Operator gives a `name`. Done when `.djeli/workspace.json` exists.

## 3. Scaffold the layout

Copy each file under [`templates/`](templates/) to the same path in the folder, **only where that path doesn't exist yet**; never overwrite or merge into an existing file. `templates/gitignore` is the exception: append its lines to the folder's `.gitignore` (create it if missing), skipping lines already there.

```
GLOSSARY.md
company/           overview.md, offers.md, positioning.md, proof.md
competitors/
icp/               icp.md, signals.md, personas/, segments/
messaging/         voice.md, objections.md
plays/
research/accounts/
decisions/
sources/
docs/gtm/          data-sources.md, records.md
tables/            (djeli's; leave as it is)
.claude/skills/    (skills; leave as it is)
```

If `brain/` holds pages, offer to move them into the layout with `git mv`, in place of the template: `brain/icp.md` to `icp/icp.md`, `brain/offers.md` to `company/offers.md`, `brain/voice.md` to `messaging/voice.md`; ask where any other page goes. Give each moved page the four frontmatter fields (step 5). Move only what the Operator agrees to, then remove `brain/` if it is empty.

Done when every layout path exists.

## 4. Ask

One section at a time: ask, wait for the answer, then the next. Lead each with a recommended answer the Operator can accept in a word. Skip a section the folder already answers (a filled-in file, not a template).

**A. The company.** Its name, what it sells, and its website. If a web or scraping tool is connected (Firecrawl or similar), offer to read the website and draft `company/overview.md` and `company/offers.md` from it; show the draft before writing.

**B. Data sources.** Which tools find and enrich companies and people, in order of preference. Recommend the ones connected in this session (djeli's Find and enrichment, Firecrawl, others), and say that paid ones run only after the Operator's approval.

**C. Where records live.** Recommend djeli's Tables (People and Companies are built in) when djeli is connected; otherwise ask where companies and people are kept today (a CRM, a spreadsheet).

**D. Content language.** The language messages and documents are written in. Recommend the one the Operator is writing in.

Done when each section is answered or skipped for a reason.

## 5. Write

Every page you write or draft follows the page rules, the same ones the `## GTM skills` block below states:

- Frontmatter `status` (`draft` until the Operator agrees), `last_reviewed` (the date the Operator last agreed), `sources` (files in `sources/` or URLs) and `tags`.
- A fact ends with a link to its source; a guess ends with `(inferred)`.

Show the Operator a draft of each change, let them edit, then write:

- `docs/gtm/data-sources.md` and `docs/gtm/records.md` from B and C, replacing the template comment.
- `company/overview.md` (and `company/offers.md` if drafted) from A. A page the Operator approves as written gets `status: active` and today's `last_reviewed`.
- The `## GTM skills` block in `CLAUDE.md`. Create `CLAUDE.md` if missing; update the block in place if it exists; leave everything outside it (djeli's block included) as it is:

  ```markdown
  ## GTM skills

  [Company]: [one line: what it sells, to whom]. Content language: [language].

  This folder is the Brain. Read what the task needs:

  - Who we are, what we sell, how we position, our proof: `company/`. Competitors: `competitors/` (one file each).
  - Who we sell to: `icp/icp.md`, then `icp/personas/`, `icp/segments/`, and `icp/signals.md` for when to reach out.
  - How we say it: `messaging/voice.md` before writing anything; `messaging/objections.md` for pushback.
  - What we run: `plays/` (one file per Play). Research on a named account: `research/accounts/`.
  - Why things are as they are: `decisions/`. Our terms: `GLOSSARY.md`; use them.
  - Data sources: `docs/gtm/data-sources.md`. Where records live: `docs/gtm/records.md`; records never go in these files.

  Rules:

  - A page's `status: active` is agreed knowledge; `draft` is a guess. When you change an active page, set it to `draft` so the Operator reviews the change.
  - End a fact with a link to its source (a file in `sources/` or a URL), a guess with `(inferred)`, and list the page's sources in its frontmatter.
  - Raw input (call notes, transcripts, decks) goes in `sources/` as it arrived; turn it into pages, never treat it as agreed.
  - A lesson changes the page it affects; a big one also gets a file in `decisions/`.
  ```

- Commit the setup if the folder is a git repo: `Set up GTM workspace`.

## 6. Done

Tell the Operator what was created, what is still a blank template (usually `icp/icp.md`, `icp/personas/` and `messaging/voice.md`), and that filling the ICP is the best next step.
