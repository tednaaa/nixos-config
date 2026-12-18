## Location

- Skills that save files keep them in one task workspace: `<repo root>/.ai/<nnn>__<slug>/`, root from `git rev-parse --show-toplevel`.
- Git ignores `.ai/` globally; never create a `.gitignore` there.
- Each skill owns its subfolders and touches nothing else in the workspace.

## Name

- `<nnn>`: three digits counting down — the first is `999`, each next is the lowest existing minus one. A reused workspace keeps its number.
- `<slug>`: lowercase ASCII snake_case, at most five words; a non-English title is translated.
  - A ticket → its ID first: `ab_1234_limit_validation`; none → the summary: `token_refresh_race`.
  - Several tickets → every ID: `ab_1234_1235_status_filter`.

## Pick

- One created or named earlier in the session → it.
- A slug with the same ticket ID or subject → it.
- None → create it and name its path in chat.
- A task spanning repos → one workspace in the repo it started in; other repos' paths are `~/`-prefixed.
- Several tickets in one task → one workspace and one plan in the repo the tickets belong to, not the session's.
