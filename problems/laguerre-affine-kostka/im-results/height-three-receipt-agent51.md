# Height-three exact-certificate execution receipt

Executed 5 December 2026, approximately 00:11 UTC, under the Agent51 supporting workspace.

Reproduce from the problem directory with `python sims/check_height_three_agent51.py`. The published generator writes the adjacent im-results certificate; only this output path differs from the original local run.

Result: **PASS**.

- Four exceptional column shapes, exactly `(3,3,3),(4,3,3),(5,3,3),(6,3,3)`.
- All 60 possible content triples within the proof's degree bounds.
- All 408 exact quadratic-tail endpoint values nonnegative.
- No interior convex minimum lies strictly in its interval; the check for such minima was performed with exact `Fraction` arithmetic.
- Every zeroth and first signed top-weight moment nonnegative.
- All 60 six-entry coefficient vectors agreed independently with the direct subset-selection recurrence in `three_column_current_check.py`.

The test concerns a complete finite set of quadratic functions on entire real intervals. The companion integral identity yields every integer power of the cubic operator, and the quadratic-operator reduction yields every number of independent affine factors. The receipt is not a claim that a finite number of affine factors was exhaustive.

Artifacts: [proof](height-three-all-factors-agent51.md), [checker](../sims/check_height_three_agent51.py), and [certificate](height-three-certificate-agent51.json). Root separately reran all60 content/408 endpoint cases successfully and reconstructed all20 local cubic-operator exponent orbits exactly. These checks are within Agent51, not separate review votes. The mathematical status remains author-level pending independent persistent review; no separate original-problem count is claimed.
