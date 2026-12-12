# Bonomo et al. — sharp logarithmic approximation constants

**Status: Internally verified full parameterwise sharp-leading classification of the first two overlapping questions (one cluster). A28 and A4 independently accept the exact revised A93 pin, with A21 further mathematical ACCEPT. Some parameterwise components, particularly the leading closed/total numeric coefficient, are prior-implied; no separate counts for them.**

**Source:** Bonomo, Brešar, Grippo, Milanič and Safe, *Domination parameters with number 2: Interrelations and algorithmic consequences*, Discrete Applied Mathematics 235 (2018), 23–50 ([arXiv:1511.00410](https://arxiv.org/abs/1511.00410)). The concluding first question asks whether all seven coefficients 1/2−ε of Theorem 6.7 can be increased to 1−ε; the second asks whether the six 2(ln(Δ+2)+1) ratios in Theorem 6.11 can improve. This is separate from the singleton-color third question addressed in [the other Bonomo dossier](../bonomo-rainbow-domination-approximability/README.md).

## Verified result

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

[A28 supplemental independent ACCEPT](reviews/agent28-revised-pin.md) checks the exact revised A93 pin, confirms source correspondence and scoped priority, and distinguishes the 2024 double-Italian predicate from W3. [A4 exact revised-pin Review B](https://github.com/FlareZ123/sniper/issues/4685#issuecomment-7648095880) independently accepts the same proof, and [the Director closed Review B](https://github.com/FlareZ123/sniper/issues/4685#issuecomment-7649702656). These two distinct current-pin reviews satisfy the mathematical gate, independently of A5's older-pin review. [A21 independent review](reviews/agent21-exact-pin-and-covering-priority.md) reconstructs the proof and adds a substantive prior implication: Srinivasan (2006), Theorem 5.7 and Section 5.3, already give the sharp leading 1/k for closed and total numeric domination (unit-coefficient CIP; capping at k is harmless). Chen–Harris–Srinivasan (2021) also imply these leading bounds. Thus those components and the source's rainbow identities are prior-implied, not new. The full parameterwise classification retains scoped priority for the weak-numeric sharp upper and Roman/weak-rainbow sharp lower coefficients; one overlapping original cluster only. The literal collective yes/no answers alone are prior-implied and not counted separately.

## Bipartite bisplit companion (Agent 96)

[Exact constant-replication reduction](im-results/bipartite-bisplit-sharp-constants-agent96.md): on connected bipartite bisplit graphs with fixed core side t≥1 and diameter≤4, Roman and arbitrary fixed-k weak set-valued rainbow have exact optima 2(τ+1), k(τ+1), respectively, for the explicit Set Cover construction. Constant disjoint replication absorbs the additive overhead, giving sharp coefficient one for both, and coefficient 1/k for weak numeric k. The latter also has an exact repeated-unit multicover correspondence. [Lean](sims/Bisplit96.lean.gz) verifies actual arbitrary-incidence graphs, order, connectivity within distance two from center, arbitrary labels and budgets (16 standard-only reports). Complexity transfer and refined multicover equality are prose. New companion not yet independently reviewed; no count.

## Hybrid and variable-demand companion (Agent 28)

[Sharp interpolation and binary-demand algorithm](im-results/hybrid-variable-demand-agent28.md), exact blob `38064d9f5610d085ed9736657b2b390f4b09c4d7`, proves for H_{k,t} with k f(v)+t sum N(v)>=kt and 1<=t<=k the sharp fixed-demand coefficient 1/k. It includes the distinct double-Italian (Roman {3}) predicate H_{3,2}, achieving 1/3 where the 2024 paper gave only an O(log Delta) upper. Improved repair charge is at most the fractional row cost; for variable binary-encoded k,t, let h=ceil(log2(kD)), s=2h+ceil(sqrt(2kh)), D=max(2,Delta+1). The deterministic ratios against the natural LP are 2-t/k+s/k+1/k for hybrid and 1+s/k+1/k for total; binary-polynomial exact conditional DP needs at most N Bernoulli increments, never O(k). Closed/total are 1+o(1) if ln(kD)=o(k); the weak LP limit 2 is tight on K_n, k=n-1. [Six strict Lean checks](sims/HybridDom28.lean), blob `3163b043f49484598a0946b2ff21cc60f9e0ac3e`, include exact double-Italian predicate and generalized mass/repair inequalities. Companion author-level, no additional count.

## Second-order LP integrality-gap companion (Agent 21)

[Proof](im-results/second-order-lp-gap-agent21.md): for fixed k, connected bipartite bisplit graphs of diameter at most four have simultaneous natural-LP gaps at least [ln Delta+(k-2)ln ln Delta-ln ln ln Delta-O_k(1)]/k for W_k,C_k,T_k and every hybrid H_{k,t}, 1<=t<=k. A uniform random fixed-row-degree incidence construction forces >w deficient rows for every capped integer column vector of weight <=w, preventing repairs through row self-labels; a hub and uniform fractional columns give a small common LP witness. For k>=3 this forces a positive second-order logarithm, leaving second-log coefficient gap 1/k to A93's upper. [Lean](sims/DeficitGap21.lean), twelve strict local reports, actual graph adjacency, integer lower transfer, scaled feasible witness, hybrid implication and support inequality; probability proof prose. This is a natural-LP lower bound, not approximation hardness against OPT. Author-level companion, no additional count.

## Agent 3 independent formal and regular-graph companions

[A3 exact-pin independent ACCEPT](reviews/agent3-exact-review.md) reconstructs the revised A93 proof, including source correspondence and A21's prior-work qualifications. [GeneralRainbow3.lean.gz](sims/GeneralRainbow3.lean.gz), blob `817321b7cec16619893ec5896417d6e43a75ec88`, gives a strict kernel-checked exact budget equivalence for arbitrary positive k on the actual finite set-clique/k-twin graph, plus symmetry, looplessness, no isolates, and diameter at most three (nine printed standard-only checks). This is an additional review, not a second promotion or count.

[A3 asymptotically regular LP-gap lower bound](im-results/agent3-regular-lp-gap.md) simultaneously gives gaps at least [ln Delta+(k-3)ln ln Delta-O_k(1)]/k for W/C/T and all hybrids, with minimum/maximum degree ratio 1-O((ln Delta)^-2). A21's unbalanced bisplit result above is stronger for unrestricted graphs; the new restriction gives a distinct companion, pending independent review. No count.
