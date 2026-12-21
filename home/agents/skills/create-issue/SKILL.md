---
name: create-issue
description: Use when the user asks to create an issue, task or ticket in a tracker — GitLab, GitHub, YouTrack. Defines the title and body format and how to pick the tracker. Do not load for local TODOs or task plans.
---

# Create issue

## Pick the tracker

Never infer the tracker from the repo or its remote. The user names it.

- a tool named (`glab`, `gh`, an MCP server) → that tool
- only a tracker named (GitLab, GitHub, YouTrack, …) → its MCP or CLI, whichever is available
- nothing named → ask where to create it
- tool missing or not authenticated → stop and say which

## Pick the project

- named by the user → that project
- `glab` or `gh` → the current repo's remote
- otherwise → ask

## Title

- imperative, no trailing period: `Add CSV export to reports`
- the change, not the symptom
- plain words a product manager understands: no code identifiers or jargon such as `token`, `cookie`, `endpoint`
- no ticket prefixes, tags, emoji or area suffixes like `(backend)`: the area goes into a tag
- given by the user → use verbatim

## Body

```markdown
## Context
Why this is needed.

## Goal
What is true when it is done.

## Acceptance
- [ ] checkable criterion
- [ ] checkable criterion

## Notes
- constraint, decision or open question
```

Written for everyone who reads the tracker, product managers first: plain words, short, no filler. How to build it lives in the plan and the code, never in the issue. A rewrite comes out shorter than the version it replaces.

### Context and Goal

- 1–2 sentences each; the reader knows why and what changes without reading further
- the general problem and its effect on users or the business, never the change in progress that prompted it, its fields or migrations

### Acceptance

- 2–3 criteria a product manager or QA checks without reading code: what a user sees, can or cannot do
- a list of findings gets one plain criterion per finding
- a technical term only when no plain one exists and the check depends on it, such as `HttpOnly`
- in a technical or refactoring issue, a criterion names the mechanism it changes, glossed in plain words

### Notes

- as many lines as needed, each one short fact that fits on one screen line
- only what the work or its release goes wrong without
- a dependency on another issue, a release order, the source such as a review or an incident
- a trap the developer would miss, in plain words
- omit when empty

### Always cut

- file names, paths, functions, fields, code snippets, per-repo or per-file lists
- implementation steps and how-to
- explanations of general knowledge
- a fact repeated in another section
- state snapshots, history of earlier approaches, rejected options, out-of-scope lists
- commit hashes and commit lists: history gets rewritten

### Also

- section headings follow the issue's language
- given by the user → use verbatim, fill only the sections they left out

## Epics

- the description never lists the children: the tracker shows them
- the epic keeps what spans the children: principles, deferred work, approach options
- a fact a child needs to get done stays in that child
- a new issue joins its epic directly, never as a subtask of another child: no sub-epics

## Images

Every image in an issue or comment is 300px wide.

- GitLab, YouTrack → `![alt](<url>){width=300}`
- GitHub → `<img src="<url>" alt="alt" width="300">`

## Fields

- labels, priority included — the project has a label set → pick from it yourself
- a priority word in the request, such as "serious" or "critical", sets the matching priority value
- the area — repo, frontend, backend — goes into the project's existing tag or label; never create a new one
- a related issue → a tracker link (depends on, relates to), not only a mention in Notes
- assignee — a specific person whenever the user names one or the conversation makes it clear; otherwise ask before creating
- milestone — only when the user gives it
- a field the tracker requires and the user did not give → ask

## Reply

- the issue URL, one per line when several were created
