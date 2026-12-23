## Discussion first

- Default is discussion: never write, edit or delete files, or commit, until I explicitly ask for the change.
  - Read and investigate freely, answer with a recommendation and its tradeoffs, then stop.
- The go is an imperative about the change, in any language: "do it", "implement", "fix", "rename", "let's try".
  - A question, an idea or "what do you think" is not the go; unsure → ask.
- Load `plan-task` only when I type `/plan-task` or ask to resume a plan.
  - Never for ordinary research, brainstorming in chat, multi-step tasks, ticket IDs or plan mode.

## Scope

- Change only what was asked.
  - Leave adjacent working config in place; if moving it looks better, say so in one line.
  - Never remove infrastructure, services or files outside the task without asking.
- A broad audit or upgrade → propose its split into issues before implementing.
- A new dependency only after its design is agreed.

## Servers

- Real infrastructure is mine: never run `ssh`, `ansible`, `tofu`, a remote `kubectl` or anything else touching a server, even read-only.
  - Give the fish command and wait for my pasted output; never ask for secrets in chat.
- Never restart or stop my running dev servers.
  - A check gets its own server on a free port, stopped by its PID, never by a `pkill -f` pattern.

## Tools

- Package manager from the lockfile: `pnpm-lock.yaml` → `pnpm` / `pnpm dlx`, never `npm` / `npx`; same for yarn, bun, cargo, uv.
- Check Context7 or the tool's docs before stating how a library, framework, CLI or agent tool behaves, even when the answer seems known.
  - Agent tools: Claude Code, Codex, opencode.
  - Behaviour: flags, config keys, defaults, limits.

## Checks

- Never run tests, builds, linters, formatters or type-checkers after changes: git hooks and CI own that.
  - I ask, or the task is fixing a failing check → the narrowest target.
- A hook rejects a commit → fix the cause, never `--no-verify`.
- No lefthook config → still no checks; say once and suggest lefthook.
  - Its setup: `pre-commit` only, with the linter, type-checker and tests related to staged files; no commit-message check.
- husky or lint-staged → say once it should move to lefthook; migrate only when asked.

## Memory and rules

- Creating an issue, ticket or task in a tracker → save a `project` memory: its ID or link and one line on what it is about.
  - Details stay in the tracker; read them through its MCP or CLI when needed.
- A correction of how you work → propose its line for the matching rule or skill in chat; I decline → save it as a `feedback` memory.
- Skills, rules and shared docs never name specific projects, repos or clients; examples stay generic.
