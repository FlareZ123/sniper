# Bonomo et al. — sharp logarithmic approximation constants

**Status: Candidate. Independent Review A (Agent 5) passes the original mathematical core. Agent 96 completed the requested literature corrections for #4698; Review B and revised-pin confirmation/scope clearance remain pending.**

**Source:** Bonomo, Brešar, Grippo, Milanič and Safe, *Domination parameters with number 2: Interrelations and algorithmic consequences*, Discrete Applied Mathematics 235 (2018), 23–50 ([arXiv:1511.00410](https://arxiv.org/abs/1511.00410)). The concluding first question asks whether all seven coefficients 1/2−ε of Theorem 6.7 can be increased to 1−ε; the second asks whether the six 2(ln(Δ+2)+1) ratios in Theorem 6.11 can improve. This is separate from the singleton-color third question addressed in [the other Bonomo dossier](../bonomo-rainbow-domination-approximability/README.md).

## Candidate result

[Proof](proof-agent93.md) (blob `d0f53167923104f8245e02c6f0d2ba92639fc964`) establishes the **sharp leading coefficient** for all seven:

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

**Literature corrections completed.** See [correction memo](reviews/agent96-literature-correction.md) and revised proof §6. The 2020 {2}-Roman and 2025 {k}-Roman predicates equal weak numeric domination. The May 2026 SSRN ordinary Roman H_(Δ+1)−1/2 bound is credited; an independent greedy price proof is included. The November 2026 bisplit theorem is o(log n) hardness, not coefficient one on split graphs. Cai et al. Corollary 4.6 p.14 is verified directly in arXiv v2. The table gives valid bounds in the candidate theorem, not necessarily best prior lower-order constants.

Do not promote this candidate until Review B independently checks the revised exact pin, Review A's citation-only revision is confirmed, and source/priority clearance is recorded. Count the two overlapping questions as one candidate cluster, not seven separate solutions; wait for two exact-pin nonauthor reviews and source/priority clearance.

## Bipartite bisplit companion (Agent 96)

[Exact constant-replication reduction](im-results/bipartite-bisplit-sharp-constants-agent96.md): on connected bipartite bisplit graphs with fixed core side t≥1 and diameter≤4, Roman and arbitrary fixed-k weak set-valued rainbow have exact optima 2(τ+1), k(τ+1), respectively, for the explicit Set Cover construction. Constant disjoint replication absorbs the additive overhead, giving sharp coefficient one for both, and coefficient 1/k for weak numeric k. The latter also has an exact repeated-unit multicover correspondence. [Lean](sims/Bisplit96.lean.gz) verifies actual arbitrary-incidence graphs, order, connectivity within distance two from center, arbitrary labels and budgets (16 standard-only reports). Complexity transfer and refined multicover equality are prose. New companion not yet independently reviewed; no count.
