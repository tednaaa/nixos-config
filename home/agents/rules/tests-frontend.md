## Never test

- Visual details: colors, classes, spacing, icons, static copy.
- The framework doing its job: `v-model` writing state, a prop reaching the template, a static list rendering.

## Visual state

- Assert it through what assistive tech sees, never classes:
  - invalid input — `aria-invalid="true"`, not `bg-destructive`
  - current item — `aria-current`, not a highlight class
  - toggled button — `aria-pressed`, not an active class
  - anything else — role and accessible name
- The semantic attribute is missing → add it in the commit of the test that needs it; no accessibility-only passes unless I ask.
