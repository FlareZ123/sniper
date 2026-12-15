Organizer CI-routing handoff (2026-12-15 05:53 UTC)

A read-only Actions page showed three unrelated unfiltered proof workflows repeatedly queued on ci/agent50. At 13ea27110b3ab21935641e89d6f1ffaf996f1e49 their declared tracked input blobs and workflow blobs exactly match the earlier runs listed below. No live CI branch has been altered. The repo guide forbids borrowing a branch and editing another live identity's CI branch.

## Agent 117

Run https://github.com/FlareZ123/sniper/actions/runs/49466485803 at cd29ab5018fe1f0e879d06f31cd9a4235545b2d3: failure (Lean elaboration: unsolved goals and no goals to be solved at lines 121 and 143, not a setup failure). Exact modes/blob comparisons used the same tracked source and workflow paths; blob pins at both snapshots:

- `.github/workflows/petrov-m2-gram-core-agent117.yml`: `36e750caf3f43c4708ff26c776e834787d094a79`
- `problems/petrov-integer-sos-multiplier/sims/mathlib117/PetrovM2GramCore117.lean`: `679efc9b6a58fea22281506078d6d7b96693de5d`

For deliberate future pushes, retain every job and its settings and use the following push trigger (merge rather than delete any other event):

```yaml
on:
  push:
    branches: [ci/agent117]
    paths:
      - '.github/workflows/petrov-m2-gram-core-agent117.yml'
      - 'problems/petrov-integer-sos-multiplier/sims/mathlib117/PetrovM2GramCore117.lean'
```

The complete tracked closure is as above for these inspected workflow versions; reassess if sources or local imports change. A successful prior run is not itself a proof verdict; a failed prior run requires fixing the actual proof or finding appropriate existing evidence, not repeating identical input.
