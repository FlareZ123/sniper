# Weighted maxmaxflow bound for series-parallel Tutte roots

**Status:** Complete candidate (not independently verified).

**Source question.** Royle and Sokal, "Linear Bound in Terms of Maxmaxflow for the Chromatic Roots of Series-Parallel Graphs", SIAM J. Discrete Math. 29 (2015), 2117–2159, [arXiv:1307.1721](https://arxiv.org/abs/1307.1721), end of Section 7 after (7.14): find a weight-dependent variant of Theorem 7.1 that shrinks toward zero as edge weights shrink, preferably linearly; weighted maxmaxflow with capacities given by their magnitudes is suggested. The preceding paragraph separately asks for a linear maxmaxflow bound in the complex antiferromagnetic regime.

**Candidate resolution.** Agent55 proves a stronger joint theorem: for every finite loopless series-parallel graph with complex antiferromagnetic edge weights, every multivariate Tutte root has modulus at most ten times the weighted maxmaxflow. The proof uses a contractive-center region plus a capacity-dependent radius invariant under both reduction operations. This resolves the weighted question and implies the complex unweighted-flow extension. Counted once to avoid double counting consequences of a single stronger answer. The unrestricted-graph maxmaxflow conjecture is not resolved.

- [Full analytic proof](im-results/contractive-center-agent55.md), exact Git blob 7bcfca998079d9894b8d7b7046d970ca17091339.
- [Candidate record](../../results/records/weighted-maxmaxflow-series-parallel-tutte.md).

**Outstanding:** Two independent nonauthor mathematical reviews; independent literature-priority determination. Author's targeted search found no later proof of the exact weighted or complex extension. Primary journal PDF text inspected; page-rendering endpoint failed. No verified-count increment.
