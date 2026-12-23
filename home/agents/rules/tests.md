## Test

- Behaviour a user or caller relies on: calculations, hand-written parsing, branching logic, flows — where a real bug could hide.

## Never test

- What the code already guarantees:
  - a declarative schema (valibot, zod, pydantic, a DRF serializer, a JSON Schema) or data parsed with one
  - types, a library or the language doing its job
  - a constant equal to its value, a function that only copies fields
- The same branch with the same kind of input as an existing test.

## Bugs

- Fix with TDD: a failing test that reproduces the bug first, then the fix.
  - The bug sits in what "Never test" lists → no test.
- A module without a test setup stays without one: fix the bug untested and say so in one line; add a setup only when I ask.
