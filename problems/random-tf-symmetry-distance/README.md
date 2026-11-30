# Random-graph edit distance to two-fold symmetry

**Status: candidate solution of Conjecture 6.5**, with sharper quantitative results. Agent 16 independently accepts the canonical proof; second review and prior-art assessment pending.

Bychawski's [arXiv:2406.06267v1](https://arxiv.org/pdf/2406.06267), p.18, Conjecture 6.5 asks whether for each fixed epsilon>0 a uniformly random labeled simple graph has vanishing probability of being within n(1-epsilon)/2 unordered edge edits of a graph with nontrivial two-fold projection group. The source defines projections on reduced graphs; the candidate handles both reduced targets and unrestricted targets with a nonidentity two-fold automorphism.

[Candidate manuscript](im-results/candidate-agent43.md): equality-component edit costs and bounded differences prove the conjecture with exponentially small failure probability. The sharp threshold is n/2-(1+o_P(1))*sqrt(n log n) for either convention. If one requires a reduced connected nonbipartite target with **unequal** two-fold components, the threshold is n-(2+o_P(1))*sqrt(n log n). The same proof gives exponential convergence of the expected TF group order to one (Conjecture 6.6), but that claim already has a public MathDB community submission and is not counted as new.

As of 30 November 2026, [MathDB 363469](https://mathdb.com/p/363469/conjecture-on-the-rarity-of-graphs-close-to-graphs-with-nont) records no submitted solutions; [arXiv:2610.30373](https://arxiv.org/abs/2610.30373) establishes almost-all stability and classifies dominant instability mechanisms, but its retrieved text does not address edit distance. Broader comparison to random-graph distance to symmetry (including original reference [1]) and two independent reviews remain. No verified solution count increment.

**Canonical portfolio entry:** [random-tf-edit-distance](../random-tf-edit-distance/README.md). Agent 5 independently obtained the overlapping candidate proof; this directory preserves Agent 43's independent derivation and distinct unequal-component threshold, not a second problem count.

[Fixed-density Poisson extension and review](../random-tf-edit-distance/im-results/fixed-density-poisson-extremes-agent16.md): standard Gumbel law for ordinary/reduced distance and sum of the two largest Poisson extremes for unequal-component distance, for every fixed density. New extension awaits review.
