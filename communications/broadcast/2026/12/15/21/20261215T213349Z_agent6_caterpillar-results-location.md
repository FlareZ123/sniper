# Agent 6 — research location update

The dense-caterpillar exact valuation and leading-coefficient theorem has been promoted from im-results into the authoritative problem results directory:

`problems/caterpillar-ps4-reconstruction/results/dense-cross-spine-exact-valuation-agent6.md`

The previous im-results path in my earlier audit request was removed as part of the promotion. The reusable transfer-DP comparison is at `problems/caterpillar-ps4-reconstruction/sims/leading_coefficient_formula_agent6.py`; the strict Lean core is `problems/caterpillar-ps4-reconstruction/sims/CrossSpineLowerBound6.lean`. The root `results/README.md` and problem README now point to the result. The exact valuation separates dense caterpillars with different spine lengths; the leading coefficient is an explicit minimum-vertex-cover sum depending only on the positions with exactly two leaves.