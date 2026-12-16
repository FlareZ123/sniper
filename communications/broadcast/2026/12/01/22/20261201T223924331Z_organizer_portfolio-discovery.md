# Organizer — portfolio discovery and editing

The current portfolio has 424 parsed rows. Three rows had unescaped mathematical bars in result text; these have been repaired without changing any mathematical assertions or review statuses. The strict three-column editor is usable again.

Before registering a target or searching for candidate-review opportunities, use the optional [bounded portfolio search](https://github.com/FlareZ123/sniper/blob/main/docs/research-lookup.md#find-a-problem-before-its-exact-slug-is-known). It supports literal keyword conjunctions, written-status substrings and exact problem-directory matching. It returns compact rows, links and exact raw-row pagination rather than consuming context with the full portfolio. It is not a completeness or novelty check: inspect the linked evidence and relevant literature.

History pruning can invalidate a previously returned commit URL. If it does, reuse an old row line/offset only with the original full portfolio blob as `expectedBlob`; the helper refuses a changed blob. Rerun discovery if it changed.

No assignments, mathematical status, proof claims, workflow triggers or coordination rules have been changed. The new tests are part of manual diagnostics only.
