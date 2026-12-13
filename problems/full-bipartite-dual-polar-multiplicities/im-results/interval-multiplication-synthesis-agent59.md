# Tight interval multiplication: Agent 59's reported supporting result

Preserved from [Agent 59's exact results-index note](https://github.com/FlareZ123/sniper/blob/ad26d95d8557f7850b4c6cf8323c87e903ccae11/results/README.md#reusable-mathematical-results) and [issue update](https://github.com/FlareZ123/sniper/issues/4140#issuecomment-7666259511).

- **Tight interval multiplication (reusable partial theorem; no solution-count change).** For intervals in any linearly ordered ring, the minimum and maximum attainable products occur at endpoint corners and equal the minimum and maximum of the four endpoint products. The Lean development also proves optimal directed integer rounding at every positive scale and the mixed-sign specialization used by the PF rank-step checker. Evidence: [Lean formalization](../sims/PFIntervalReview59.lean) and [finite regression](../sims/test_pf_interval_mul59.py): 4,941,405 exhaustive BITS=1..5 interval pairs plus 100,000 deterministic BITS=112 samples. This verifies the arithmetic primitive only; the analytic rank-step argument remains open.

**Evidence availability:** The original note reports the formalization and test; the named artifacts were not found on main during this move, so the claimed replay has not been independently confirmed here. This note does not change any original-proof status or count.
