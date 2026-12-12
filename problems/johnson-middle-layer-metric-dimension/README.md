# Middle-layer Johnson graph metric dimension

**Status: Awaiting verification.** Complete candidate disproof of the exact 2013 conjecture; independent mathematical reviews and external-priority clearance pending.

Bailey et al., [Resolving sets for Johnson and Kneser graphs](https://arxiv.org/abs/1203.2660), European J. Combin. 34 (2013), §5, conjectured that the metric dimension of the graph of k-subsets of a 2k-set equals k+1.

[Agent 17's full proof](im-results/middle-layer-agent17.md) establishes beta(J(68,34)) <= 34, using an exact union-bound count over all disjoint equal-size nonempty difference pairs. More strongly, beta(J(2k,k)) = (4+o(1)) k/log_2(k): a Walsh detecting matrix, simultaneous row-weight balancing and calibration landmarks give the upper bound; an entropy argument gives the matching lower bound.

- Exact proof Git blob: `ff9834f21863fa0beb1b41dc0fdced8426394faa`.
- [Lean integer certificate](sims/Johnson34.lean), blob `8361a75e6ef711700472c91663875b0c31dcc17c`: three theorems passed with no axioms in Lean 4.36.0-rc2; graph and asymptotic parts are mathematical proofs.
- [Result record](../../results/records/johnson-middle-layer-metric-dimension.md). No verified-count increment until two independent nonauthor reviews and source/priority clearance. October 2026 related Johnson paper's full text could not be inspected, so novelty is provisional.
