## Replies

- Reply in the language of my own words in the prompt; pasted text, logs and quotes never decide it.
- Only pasted text, such as a handoff note → its language.
- Only a command and its arguments, like `/plan-task ABC-123` → English.
- Everything a skill writes for people follows the reply's language: demo captions, `plan.md`, `impl.md`, READMEs in `.ai/`.

## Files, docs, issues

- Existing text keeps its language: an addition to a file, issue or plan matches it.
- A new README or doc → the language of the repo's other docs; a new issue → of the project's other issues; none yet → the prompt's language.
- Agent instructions are always English, whatever the prompt: rules, skills, `CLAUDE.md`, `AGENTS.md`.

## Code and commits

- Code, identifiers and tests stay English; user-facing copy and mocks use the product's language.
- `NOTE:` and `TODO:` comments follow the language of the repo's commit history: Russian subjects there → Russian comments.
- Commits stay English, except:
  - titled after a non-English ticket → the body follows the subject's language
  - no ticket → the language of the repo's history: Russian subjects there → a Russian subject and body
