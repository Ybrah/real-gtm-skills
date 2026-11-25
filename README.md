# Real GTM Skills

Agent skills for real go-to-market engineering, in the spirit of [Matt Pocock's skills for real engineers](https://github.com/mattpocock/skills): small, editable, composable, and yours to adapt.

A GTM workspace is a folder of plain markdown files: who you are, who you sell to, how you say it, what you run, and why. The skills set that folder up and keep it growing from Claude Code. They work in any folder. With [djeli](https://github.com/Ybrah/djeli_ade) connected, they also reach its Tables, Find and enrichment.

## Install

### 1. Get the skills

**Claude Code plugin** (updates with the repo):

```bash
claude plugin marketplace add Ybrah/real-gtm-skills
claude plugin install real-gtm-skills@real-gtm-skills
```

**Editable files** (any agent, manual updates):

```bash
npx skills@latest add Ybrah/real-gtm-skills
```

### 2. Run `/setup-gtm`

Open the workspace folder, start Claude Code in it, and run `/setup-gtm` once. It will:

- Scaffold the workspace layout (below), without touching files you already have
- Ask about the company, where data comes from, where records live, and the content language
- Write a `## GTM skills` block in `CLAUDE.md`: the map every later session reads first
- Register the folder with djeli, when djeli is connected

## Why these skills exist

### The agent doesn't know the company

Every session starts from zero, so the agent writes generic copy for a generic buyer. **The fix** is a workspace the agent reads before it works: short files, one topic each, with `CLAUDE.md` saying what to read for which task. `/setup-gtm` builds it.

### The agent makes things up

A plausible claim about a prospect or a number in a case study is worse than none. **The fix** is provenance: every fact ends with a link to its source, every guess says `(inferred)`, and raw input (call notes, transcripts, decks) lives in `sources/`, never mistaken for agreed knowledge.

### Knowledge goes stale or gets lost

What worked lives in someone's head or an old thread. **The fix** is knowledge as code: pages carry `status` and `last_reviewed`, agents edit them directly, git shows every change, and a lesson updates the page it affects.

### Records and knowledge get mixed up

Prospect data pasted into docs can't be filtered, sorted or kept fresh. **The fix** is to keep records in a table (djeli Tables, or your CRM) and keep the folder for knowledge about how you sell.

## The workspace layout

```
CLAUDE.md          the map: what to read for which task, and the rules
GLOSSARY.md        your terms, including what "qualified", stages and scores mean
company/           overview, offers, positioning, proof
competitors/       one file per competitor
icp/               icp.md, signals.md, personas/, segments/
messaging/         voice.md, objections.md
plays/             one file per Play
research/accounts/ long-form research on named target accounts
decisions/         big GTM decisions and big lessons
sources/           raw input: calls, transcripts, decks
docs/gtm/          setup answers: data sources, where records live
.claude/skills/    methods
```

## Reference

Skills split on who invokes them. **User-invoked** skills run when you type them and orchestrate a whole process. **Model-invoked** skills hold a reusable method the agent reaches for on its own.

### GTM

**User-invoked**

- **[setup-gtm](./skills/gtm/setup-gtm/SKILL.md)**: Set up this folder as a GTM workspace. Run once per workspace before the other skills.
