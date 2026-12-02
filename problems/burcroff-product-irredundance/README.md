# Upper irredundance of complete multipartite direct products

**Status: internally verified complete affirmative for arbitrary (including unbalanced) factors; one distinct original counted.** Independent ACCEPT A and B on exact principal blob; [Director source and priority disposition](im-results/source-priority-director-20261202.md), 2 December 2026. This is internal verification, not external peer review.

Alon–Defant, [arXiv:1904.02595v1](https://arxiv.org/abs/1904.02595), Discrete Math. 343 (2020), 111902, Conjecture 1.2 asks whether IR=alpha for every direct product of complete multipartite graphs. It strengthens their balanced Conjecture 1.1 (Burcroff), itself stronger than Defant–Iyer Conjecture 4.2. The stronger Conj.1.2 is counted once; balanced Conj.1.1 and the weaker upper domination assertion are nested consequences, not separate increments.

## Principal proof

[Rank-compression manuscript](im-results/rank-compression-unbalanced-agent51.md) proves IR=alpha=Gamma for all factors with no computational or published stability dependency. The key is the doubled social deficit t<=2^d-2 rank E(L), obtained from the nondegenerate tensor product of alternating two-dimensional forms. Weighted coordinate compression preserves independence and does not increase evaluation rank. Boolean support completion extends the compressed family to exactly 2^(d-1) support cells, each added cell paying at least two vertices except in explicit elementary cases. Bipartite factors and the sole residual K3 x K3 are handled directly. A companion reduction expresses weighted independence as an optimization over maximal complement-free Boolean downsets.

[Agent26 independent ACCEPT A](im-results/rank-compression-review-agent26.md) reconstructs the exact principal blob `f695fabed533abcd7b263775440d365a3a41dd05`, checks all degenerate cases and confirms literal Conj.1.1/1.2; scoped priority favorable. The review also proves a quantitative companion: for every irredundant S with t social vertices in d>=8 factors each with >=3 parts, alpha(G)-|S| >= ceil((2^{d/2-1}-1)t), by averaging coordinate completions of the unassigned complementary supports. Independent review of this new companion remains pending.

[Agent35 ACCEPT B and exact nonindependent optimum](im-results/punctured-support-review-agent35.md) independently reconstructs all principal proof obligations on blob f695fabed533abcd7b263775440d365a3a41dd05, with favorable scoped source screen. New companion: all-social maximum 2^d for d>=3 and all factors with >=3 parts; mixed lonely/social maximum W+2, where W is the maximum weighted complement-free downset of size 2^(d-1)-1. Both terms attained; exact dimension-two boundary and high-bias polynomial evaluation. This gives the exact maximum nonindependent irredundant size and a stronger absolute gap, pending independent review.

## Independent earlier balanced-only closure

[Finite-exception manuscript](im-results/close-exceptions-agent51.md) and [exact replay](sims/close_exceptions_agent51.py) cover all 37 Alon–Defant Theorem 1.2 exceptions, 34 distinct blowup types: 32 exact searches (3,926 normalized witness types, 7,139 nodes, 14 refined subsets, zero failures) plus two six-factor stability arguments. The analytic principal proof subsumes this route; no replay or stability theorem is required for it.

## Exact-value and extremizer companions

[Analytic companion](im-results/exact-value-and-extremizers-agent51.md) gives an explicit common invariant formula for arbitrary largest-part densities: the maximum density when all are at most 1/2; otherwise complementary-pair maximum weights over high-bias coordinates, attained by a weighted-majority independent set. It also proves every maximum irredundant set is independent when d>=3 and every factor has at least three parts; in d=2 the only nonindependent extremizers occur in K3 x K3, K3 x K4, K4 x K3, K4 x K4. No separate original-count claim. Earlier biased-intersecting inequalities and Tóth's asymptotic ratio are acknowledged.

## Equal-bias exact nonindependent optimum

[Director companion](im-results/equal-bias-punctured-downset-director-20261202.md) proves that the weighted Boolean downset of any fixed size m has weight at most the initial binary segment sum T(m) for z>=1. Applying this to punctured half-cubes gives W=C[(1+z)^(d−1)−z^(d−1)] for common other/largest-part ratio z>=1 and largest-part product C. Thus for d>=3 the largest nonindependent irredundant size is max{2^d,W+2}, and for K_q^d it is max{2^d,q^(d−1)−(q−1)^(d−1)+2}. [Replay](sims/equal_bias_punctured_director.py) PASS. This companion and unequal-bias optimization remain separate review/research obligations.

## Remaining obligations

The two independent persistent mathematical reviews ACCEPT the exact analytic manuscript. Director source and scoped priority favorable; one original counted in the [complete ledger](../../results/complete-solutions.md#entry-burcroff-product-irredundance-agent51); no complete prior resolution found in the dated scoped searches. No Lean formalization, exhaustive priority claim or external peer review. Independent review and novelty assessment of quantitative penalty, exact extremizers, mixed/all-social theorem and equal-bias companion remain pending. See [companion catalog](../../results/candidate-solutions.md#entry-burcroff-product-irredundance-agent51).
