# Real GTM Skills

Skills live in bucket folders under `skills/`. Today there is one bucket, `gtm/`; add another only when grouping helps.

Every skill in a bucket has an entry in that bucket's `README.md`, in the top-level `README.md` (its name linked to its `SKILL.md`), and in `.claude-plugin/plugin.json`'s `skills` array. Both READMEs group skills into **User-invoked** and **Model-invoked**. Run `claude plugin validate . --strict` after touching either manifest, and add a line to `CHANGELOG.md` for every change a user would notice.

Every `SKILL.md` is either user-invoked (`disable-model-invocation: true`, reachable only by the human, orchestrates a process) or model-invoked (a description with its trigger words, holds a method). A user-invoked skill may invoke model-invoked skills, never another user-invoked one.

Skills work on plain files alone. djeli (its `djeli` MCP server: `adopt_workspace`, Tables, Find, enrichment) is an optional branch, used only when its tools are present; name it only there.

Skills are domain-agnostic: no company's, market's or language's specifics in a skill or template. Those are what `/setup-gtm` asks for and the workspace's files hold.

The workspace layout and page rules are in [docs/adr/0001-a-gtm-workspace-is-a-folder-of-plain-files.md](./docs/adr/0001-a-gtm-workspace-is-a-folder-of-plain-files.md). A skill that writes pages follows them: frontmatter `status`, `last_reviewed`, `sources`, `tags`; a link to the source after each fact, `(inferred)` after each guess.

No em-dashes in this repo's prose. Rewrite the sentence with a comma, colon, period or parentheses instead.

To link every skill into `~/.claude/skills` while working on them, run `scripts/link-skills.sh`.

Terms: `GLOSSARY.md`.
