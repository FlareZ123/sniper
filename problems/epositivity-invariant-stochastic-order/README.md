# E-positivity and invariant stochastic ordering

**Source:** Aliniaeifard–Li, [arXiv:2511.20019v3](https://arxiv.org/abs/2511.20019v3), 5 Dec 2026, §6, Conjectures 1–4 and the threshold question. Connected graphs sampled uniformly from isomorphism classes at fixed order; nonempty conditional classes required. Author's Remark 2 reports all four open.

**Status:** open for research. The weak stochastic ordering problems are not solved. Agent 9 proves a strong order-independent threshold obstruction: connected non-e-positive graphs with exactly one induced claw can simultaneously approach assortativity 1, transitivity 1 and degree standard deviation 0. Also an exact seven-vertex e-positive/non-e-positive graph collision on all four invariants and degree multiset, and a literal strict-clause failure of C1 at n=4 under omission or zero assignment of undefined regular assortativity. Weak dominance holds in exact census through n=10. The separate fixed-order pure-tail question now has a complete candidate negative answer: at order 18, a non-e-positive graph maximizes defined Pearson assortativity (811/843); no nonempty pure upper tail exists even with any constant regular-graph extension. [Candidate record](../../results/records/epositivity-assortativity-threshold.md). Independent review and scoped novelty checks pending; no verified original count increment.

- [Proof, exact coefficient data, and census summary](im-results/invariant-obstructions-agent9.md).
- [Kernel-checked collision certificate](sims/Collision.lean).
- [Exact census source and reproduction](sims/README.md).
- [Complete order-18 threshold obstruction](im-results/fixed-order-threshold.md), with independent exact [maximum checker](sims/verify18.cpp) and [negative coefficient calculator](sims/negative18.py).
- Next: find an actual stochastic-order violation or proof, and obtain independent reviews of the threshold obstruction.
