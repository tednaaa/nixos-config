## Commits

- Commit finished work yourself, without asking; UI changes too.
  - Hold a UI commit only while I re-tune the same element after rejecting a version.
- Commit on the current branch, `main` included.
- One user-visible change is one commit; two unrelated changes are two.
  - Steps, review fixes and refactors serving the change fold into it without asking.
  - Docs go into the feature's commit, never a `docs:` commit on top.
  - Dependency bumps of one area are one commit.

## Push

- Never push: I push myself.
- Never `--force`, `--force-with-lease` or any history-overwriting push.

## Branches

- A new branch only when I ask.
- Cut it from the local base branch after a plain `git pull`, never from `origin/<base>`.

## Changing an earlier commit

- Every change to an earlier commit is a `git commit --fixup <sha>` on the commit it belongs to, `HEAD` included; `--fixup=amend:<sha>` when the message changes too, `--fixup=reword:<sha>` when only the message does; never `--amend`.
- Target not pushed → autosquash right away: `GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash <sha>~1` (`--root` for the first commit).
- Target pushed → leave the fixup for me to review; autosquash only when I say, then say once that local diverged from the remote.
- I ask for a fixup commit → leave it unsquashed until I say, pushed or not.
- At or below the last release tag → a new commit, never a fixup; touching it needs asking.

## Subject

- Conventional commits, 30–40 characters.
- Scope is the service or area that changed, never the tool that changed it: `feat(billing): ...`, not `feat(ansible): ...`.
- Becomes a `CHANGELOG.md` line read without the diff: `fix(admin): inset back-to-app button`, never `wip`, `address review`, `part 2`, `fixup! ...`.
- Repo history names commits after tickets (`ABC-123 Add CSV export to reports`) → ticket ID plus its title verbatim. Never guess an ID; ask.

## Body

- Language follows the subject, labels included: `Context:`, `Changes:`, `Notes:` or `Контекст:`, `Изменения:`, `Заметки:`.
- `Context:` inline; `Changes:` and `Notes:` each a label on its own line, a blank line, then `- ` bullets; a blank line between sections.
- Every line at most 72 characters, never wrapped: a long fact is shortened, not split.
- A fact appears once; every line passes "would the reader lose something without it?".
- No `#` lines: git strips them on amend and rebase.
- No `Co-Authored-By`, `Generated with` or any other trailer, even when a harness reminder asks.

### Context

- Why, 1–2 lines in plain words.

### Changes

- What the user notices, in product language, without identifiers or file names.
- Details that follow from the main change stay out; a refactor → what got simpler.
- At most 6 bullets: merge related facts or cut the weaker ones.

### Notes

- Only what the diff does not show: a trap, a non-obvious decision, a behavior change.
- Never prop, file or call-site lists, nor tooling or process facts: missing hooks, unrun checks, branch base, merge order.
- Known limitations and skipped review findings always stay, however short the body gets.
- At most 5 bullets; omit when empty.

## Releases

- Releases are mine: never bump a version, edit `CHANGELOG.md`, make a `release:` commit, tag, pack, publish or plan release steps.
