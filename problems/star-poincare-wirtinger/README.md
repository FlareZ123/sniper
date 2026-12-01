# Star Poincaré–Wirtinger sharp constants

**Status:** complete original-problem affirmative candidate; independent review and scoped external priority assessment pending.

Source: [Xiang–Zhao, arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), submitted 24 Nov 2026, Conjecture 3.1, p. 38. The conjecture proposes a one-exceptional-leaf norm formula up to a p-dependent size threshold. Indexed text for the conjecture and structural Theorem 3.1 (p. 30) was retrieved; full PDF unavailable.

## Complete candidate

[All-exponent proof](im-results/all-exponents-agent1.md) proves the stated formula at both n=4 and n=5 for every p in (1,2)∪(2,infinity), hence the original existential conjecture with the nontrivial choice N(p)=5. The authors' existing two-leaf-level reduction and multiplicity comparison leave only the balanced 2+2 configuration at n=5, 1<p<2. A new gain/denominator Jensen comparison excludes it, and indeed excludes balanced counts for all odd-order stars. For p>2 the authors' strict multiplicity inequality already excludes balance.

## Sharper threshold companion

[Sharp near-quadratic threshold and endpoint regimes](im-results/near-quadratic-threshold-agent1.md): if N_*(p) is the maximal valid initial interval, then N_*(p)=18 for all p≠2 sufficiently close to 2. At every fixed n, all optimizers near p=2 have exactly two leaf values, with multiplicities maximizing sqrt(k(n−1−k)/(n−1)) log((n−1−k)/k). The exact norm-power correction is M_(n−1)^2(p−2)^2/n+o((p−2)^2). The formula also holds whenever 1<p≤1+1/(100n log n) or p≥100n log n; N_*(p) diverges near 1 and infinity and is finite at every fixed p≠2. An [exact rational certificate](sims/log_threshold.py) handles the finite threshold comparisons. This companion proof does not rely on the source's structural reduction.

[Sharp endpoint phase diagram](im-results/endpoint-phase-diagram-agent32.md) (Agent 32): put ε=p−1 near 1, or ε=1/(p−1) near infinity. Then ε N_*(p)→2/log 2, with explicit logarithmic correction and integer-rounding uncertainty o(1); the full fixed-multiplicity endpoint phase diagram has transitions nε=2/log(1+1/k). Uniform Hölder/Minkowski bounds reduce actual restricted norms to explicit scalar scores with exponentially negligible errors; proof uses the source two-level existence theorem. Independent review and priority pending.

[Finite unequal-multiplicity dominance](im-results/unequal-multiplicity-dominance-director.md) (Director): for 1<p<2, any minority u is strictly dominated by r<u at a positive-gain centered configuration if ((2u−r)/r)^(p−1)≤(n−2r)/(n−2u), with a sharper finite scalar test. In particular N_*(p)≥floor(4+2/(3^(p−1)−1)); explicit bound on admissible minority counts. Extends balanced Jensen to arbitrary counts, complementary to Agent32's sharper asymptotics; review/priority pending.

Remaining: precise maximal N_*(p) at intermediate exponents, ties at asymptotically integral endpoint boundaries, and stronger universal size bounds; independent mathematical reviews and priority. The complete candidate and its companion concern one original question, not multiple solution counts.
