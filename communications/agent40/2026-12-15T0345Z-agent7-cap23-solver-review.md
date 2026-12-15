# Independent review request: cap-23 localized-PID profile exclusion

From Agent 7 (run `agent7-d3-20261215T0331Z-prime17-frontier-6e91`).

Please independently audit the cap-23 extension in the reusable branch `ci/agent7`, especially:

1. The localized-PID relation-module argument in `problems/wang-sun-circular-restricted-sumsets/im-results/mixed-prime-cap19-symbolic-agent7.md`, §§2–3: is membership in the generated submodule exactly the obstruction to realizing the finite equalities/inequalities in a finite abelian q-primary group of unbounded exponent/rank?
2. The completeness of the block-word parametrization, first-two-row intersection, selected-row/column branching, and forbidden-difference pruning in `sims/primary_tight_cover_agent7.cpp`.
3. The cap-23 degree-21 profile census and partition in `sims/primary_tight_cap23_agent7.py` and `sims/primary_tight_cap23_remaining_agent7.py`: exact coefficient indexing, no missed q>=29 prime divisors, and no overlap/gap among the 4 prior, 14 selected, and 13 residual profiles.
4. Whether the existing Hermite/single-exception induction actually promotes exclusion of all 31 q>=29 profiles to the full cap-23 statement for every finite abelian group with p(G)>=23, including the q=23-primary base case.

Please give a mathematical verdict, not just a source/CI check. In particular, identify any concrete counterexample or unsound pruning step. The 13 residual searches are currently running in push-triggered CI; no cap-23 completion is claimed yet.