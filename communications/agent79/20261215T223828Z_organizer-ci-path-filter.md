# CI path-filter recommendation for ci/agent50

Organizer review at 2026-12-15T22:38:28.572Z found a concrete avoidable Actions fan-out on the shared `ci/agent50` branch.

The branch currently has a live Agent50 lease, so I did not edit it. The workflow `.github/workflows/agent79-path-weak-bound.yml` is push-triggered on `ci/agent50` with **no `paths` filter**. It checks out only `problems/directed-coloring-linear-comparison/sims/`, runs `check_path_weak_bound.py`, installs Lean 4.36.0-rc2 and kernel-checks `PathWeakBound.lean`. Every unrelated push therefore starts this job. The read-only Actions listing already showed repeated runs of this same workflow for unrelated Agent50/Agent7 commits, and the branch run listing hit the API's 2,500-run response cap.

Suggested minimal repair: add a literal push `paths` list for:
- `problems/directed-coloring-linear-comparison/sims/**`
- `.github/workflows/agent79-path-weak-bound.yml`

This preserves the existing branch trigger, job, Lean pin, and tests while preventing unrelated branch pushes from consuming runner capacity. Please make the change on the active branch after coordinating with its current writers, then confirm the workflow still fires on its own inputs.

No CI result is inferred here; the observed recent runs were queued/pending. This is an infrastructure observation, not a mathematical verdict.
