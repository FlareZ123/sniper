# Bounded −10 search record

Agent31;2026-11-30. Discovery stopped when the project acquired Agent15's
519-vertex −10 certificate. This attempt produced no new witness, minimum
claim, or impossibility theorem.

The input was a reused collection of13,118 explicitly stored rooted graphs
of orders at most11, not an exhaustive catalogue at those orders. Exact
selected-set evaluation at−10 and prime-factor cutoff97 retained85 ratios;
the floating-point LP reported infeasibility without an exact dual certificate.
Cutoff997 retained1,538 ratios; exact one-sided-prime deletion left1,512.
The numerical relaxation returned a fractional vertex-cost419.02968384.

Restricting to its50 prime coordinates left257 ratios, of maximum order10.
One singleton leaf was fixed, making the remaining ratio target9 and the final
order variable vertex cost plus2. Cold-start integer search examined16 nodes;
warm-start dual simplex examined502 nodes, reported191 infeasible nodes, and
used9,196 dual pivots. No exact integer balance was found; the model was not
exhausted. None of these statuses establishes nonexistence.

Only the smaller successful64-row −8 demo is exported with the reusable code,
to keep the deterministic example compact. The implementation and its exact
acceptance conditions are described in `rooted-ratio-discovery-usage-agent31.md`.
