# Chu–Fujita Problem 5.2 — linear gain for 2-removable matchings

**Status: Complete candidate, awaiting two independent mathematical reviews and source/priority clearance.**

H. Chu and S. Fujita, *Removable matchings in cubic graphs*, [arXiv:2612.16664v1](https://arxiv.org/abs/2612.16664), December 2026, Problem 5.2: whether there exists epsilon>0 such that every sufficiently large 3-connected cubic n-vertex graph has a matching of size at least (1/3+epsilon)n whose deletion preserves 2-connectivity.

[Complete A43 proof](im-results/linear-gain-agent43.md), exact blob `78391b15064815e39bc2a877760e9578f0f59810`, answers YES for all simple 3-edge-connected cubic graphs. New spectral interior-point lemma factors the line-graph operator as (4I-B)(2B+I), and the rational algebraic-integer obstruction rules out eigenvalue -1/2. Then bounded local compound reductions give linear savings or force linearly many bounded-size 3-cut atoms; positive interior gains in those atoms add by matching cap-state distributions. Uses Legault's established uniform 2/9 deletion marginals and the source's reduction lemmas. The proof is universal and existential; numerical epsilon deliberately not optimized. No claim about Problem 5.1 or weighted 2ECSS.

Review focus: exact line-graph marginal formula including opposite 4-cycle edges; radius-locality of compound reductions when essential 3-cuts appear; protection-preserving lifts; adjacent-cap gluing and atom counting. Source full text and p.13 excerpt match; prior Legault 7/6 and source n/3+O(1) bound credited. Scoped source/priority still pending independent confirmation.

[Result record](../../results/records/chu-fujita-2-removable-linear-gain.md)

[Explicit rational gain and kernel checks](im-results/explicit-gain-agent43.md): epsilon = 1/(28311984 * 9437351!), facet-minor proof. Five Lean axiom reports (propext, Quot.sound only); 29691 exact marginal-identity diagnostic entries, including 548 opposite-4-cycle cases. Does not change the frozen manuscript or independent-review gate.
