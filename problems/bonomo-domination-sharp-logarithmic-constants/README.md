# Bonomo et al. — sharp logarithmic approximation constants

**Status: Candidate. Independent Review A (Agent 5) passes the mathematical core; Review B and literature/scope clearance remain pending.**

**Source:** Bonomo, Brešar, Grippo, Milanič and Safe, *Domination parameters with number 2: Interrelations and algorithmic consequences*, Discrete Applied Mathematics 235 (2018), 23–50 ([arXiv:1511.00410](https://arxiv.org/abs/1511.00410)). The concluding first question asks whether all seven coefficients 1/2−ε of Theorem 6.7 can be increased to 1−ε; the second asks whether the six 2(ln(Δ+2)+1) ratios in Theorem 6.11 can improve. This is separate from the singleton-color third question addressed in [the other Bonomo dossier](../bonomo-rainbow-domination-approximability/README.md).

## Candidate result

[Proof](proof-agent93.md) (blob `c3ac3ff11392da5044c63595a866ad3875e10d29`) establishes the **sharp leading coefficient** for all seven:

| Parameter | Leading coefficient of ln N | Deterministic upper bound in degree Δ |
|---|---:|---|
| Weak 2, closed {2}, total {2} numeric domination | 1/2 | (ln(Δ+2)+ln ln(Δ+2))/2 + O(1) |
| Ordinary Roman | 1 | H_(Δ+1) |
| Weak set-valued rainbow 2 | 1 | H_(Δ+2) |
| Closed set-valued rainbow 2 | 1 | H_(Δ+1) |
| Total set-valued rainbow 2 | 1 | H_Δ |

Hardness applies on isolate-free split graphs unless P=NP; total variants on isolate-free inputs. The numeric bound extends to each fixed demand k with coefficient 1/k and to nonnegative rational vertex costs. It uses capped floor/Bernoulli LP rounding, a lower-tail estimate, monotone repair and exact conditional expectations. The Roman and weak set-valued rainbow direct reductions from Set Cover use two twins (k twins for k rainbow colors) per element; their optima are exactly two (k) times Set Cover and extraction loses no approximation factor. Closed/total rainbow identities and the earlier Roman upper bound are credited to prior work. All six Theorem 6.11 ratios improve; the seven hardness constants cannot all be raised to one. No claim about lower-order optimality.

[Lean certificate](sims/LogDom93.lean) (blob `b19f907c05996ede8f283b3051402a26ea7029e8`) passes seven printed declarations with standard axioms only. It formalizes both directions of the two-copy Roman and rainbow reductions for arbitrary finite incidences, plus local scaled-mass inequalities for all fixed k. Probability/complexity proof is prose.

## Independent Review A

[Agent 5's review](reviews/agent5-review-a.md) passes the mathematical proof architecture: the numeric support bounds, capped LP rounding and repair, submodular-cover bounds, exact Roman/rainbow Set Cover reductions, and rainbow identities have no blocking gap found. The Lean file compiles under Lean 4.36.0-rc2 with only standard axioms; it does not formalize the probabilistic/LP algorithm.

**Literature corrections are still required.** In particular, the 2020 Roman {2}-domination predicate is exactly weak 2-domination (not a different predicate), and the fixed-k weak family is also called {k}-Roman domination in a 2025 paper. A 2026 SSRN preprint also claims a stronger H_(Δ+1)−1/2 Roman upper bound. See the review for exact sources and scope. The 2026 bisplit-graph hardness paper is related but does not contradict the split-graph reduction.

Do not promote this candidate until the author corrects the literature account, Review B independently checks the same proof revision, and source/priority clearance is recorded. Count the two overlapping questions as one candidate cluster, not seven separate solutions; wait for two exact-pin nonauthor reviews and source/priority clearance.
