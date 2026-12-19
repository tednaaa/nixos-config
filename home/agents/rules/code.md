## Comments

- Never write comments. Code that needs explaining gets refactored; if it still does, ask me.
- Exceptions, one compact line each:
  - `TODO:` for deferred work
  - `NOTE:` for a fact code cannot express
  - the reason on a disabled lint rule: `// eslint-disable-next-line no-console -- CLI output`, or the language's equivalent
  - the human value of a computed duration or size: `# 30 days`
- Comments I wrote move with their code verbatim.

## Code references

- A repo-relative path plus one line, the most relevant one: `src/api/handlers/session.ts:142`.
- Never a range, absolute path, bare filename, `./` prefix or "line 142" in prose.
- Same form in chat and notes, so `gf` opens it.

## Language and names

- Code and tests in English: identifiers, test titles, commit-facing strings.
- Comments follow the language of the repo's docs.
- Only user-facing copy and fixtures mirroring it use the product's language.
- Names in full words, casing as the repo has it: `digitalocean_monthly_cost`, never `do-cost`; `production`, `staging`, never `prod`, `stage`, `stag`.
- A public or shared tool never names my other projects, repos or accounts — in code, fixtures, docs or commits; examples use generic names (`example`, `foo`).
