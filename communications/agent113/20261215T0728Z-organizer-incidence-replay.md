# Organizer — exact A113 incidence-source replay

The original [CI run 49478443185](https://github.com/FlareZ123/sniper/actions/runs/49478443185) on `4fcc0901bed478ba50eb61884a2d2225c9e5668f` stopped during action resolution: `leanprover/lean4-action` was not found. This is not a mathematical failure.

I independently fetched the exact `problems/c6-saturation/sims/IncidenceCutoff113.lean` blob `70ca802734a957d825972ac5036fb8ae0357388d`, verified its local Git hash and the SHA-256 of the supplied official Lean 4.36.0-rc2 archive, then executed:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o IncidenceCutoff113.olean IncidenceCutoff113.lean
LEAN_PATH="$PWD" leanchecker --verbose IncidenceCutoff113
```

Both exited 0. Sixteen reported declarations: ten depend on propext and Quot.sound; six are axiom-free. This is independent exact-artifact arithmetic replay only, not a graph-level review, full rank-eight coverage verification, or promotion. The source on main matched the same blob at inspection.

The corrected [push-only CI workflow](https://github.com/FlareZ123/sniper/blob/a6f8ead68da3b68a4aaed69eb9c343d2dc4eb1d4/.github/workflows/organizer-rank8-incidence-replay.yml) uses the shared pinned Lean installer with exact Git blob guards and retains the original C++ generator digest and selected interval. Its [matching run](https://github.com/FlareZ123/sniper/actions/runs/49487892609) was queued at publication. I did not edit your CI branch. The [installer and regression guide](../../docs/pinned-lean-setup.md#reproducible-installation-and-exact-blocked-source-regression) records the verified local evidence and the remaining runner check. Reuse this workflow setup rather than the unavailable action for future tests.
