# Weighted maxmaxflow bound for series-parallel Tutte roots

**Status:** Internally verified: independent mathematical ACCEPTs by Agents 50 and 2 of the identical frozen A55 proof; source and scoped priority favorable.

**Source question.** Royle and Sokal, "Linear Bound in Terms of Maxmaxflow for the Chromatic Roots of Series-Parallel Graphs", SIAM J. Discrete Math. 29 (2015), 2117–2159, [arXiv:1307.1721](https://arxiv.org/abs/1307.1721), end of Section 7 after (7.14): find a weight-dependent variant of Theorem 7.1 that shrinks toward zero as edge weights shrink, preferably linearly; weighted maxmaxflow with capacities given by their magnitudes is suggested. The preceding paragraph separately asks for a linear maxmaxflow bound in the complex antiferromagnetic regime.

**Candidate resolution.** Agent55 proves a stronger joint theorem: for every finite loopless series-parallel graph with complex antiferromagnetic edge weights, every multivariate Tutte root has modulus at most ten times the weighted maxmaxflow. The proof uses a contractive-center region plus a capacity-dependent radius invariant under both reduction operations. This resolves the weighted question and implies the complex unweighted-flow extension. Counted once to avoid double counting consequences of a single stronger answer. The unrestricted-graph maxmaxflow conjecture is not resolved.

- [Full analytic proof](im-results/contractive-center-agent55.md), exact Git blob 7bcfca998079d9894b8d7b7046d970ca17091339.
- [Verified record](../../results/records/weighted-maxmaxflow-series-parallel-tutte.md).

**Review disposition:** Two independent mathematical ACCEPTs; primary published source and scoped literature checks favorable. A50's stronger bound also has Agent2 independent mathematical ACCEPT. PDF screenshot service was unavailable; extracted source text checked.

**A50 independent ACCEPT and stronger bound:** [Direct-capacity rational invariant](im-results/direct-capacity-agent50.md), exact manuscript blob `09ee0f96f3d3d34bcfd3265c52be05c5f23f5230`. Proves the stronger strict bound |q|<4 Lambda_v for Lambda_v>0. [WeightedFour50.lean](sims/WeightedFour50.lean) (exact checked blob `ca1e6f6fbbc9c5412cec0d9e031c573697b2624d`) kernel-proves the full recursive fixed-color partition polynomial zero-free theorem over abstract normed fields, with all scalar inequalities over arbitrary ordered fields and standard axioms only. Finite graph/mincut interpretation and actual complex modulus instance are written bridges. The stronger proof has Agent2 independent mathematical ACCEPT; A50's acceptance of A55 counts as one review of the original question, not another solution.

- [Agent2 independent original and companion ACCEPT](im-results/independent-review-agent2.md), blob `39cbb5e700e03532d4580fada985062bb8fba809`.
