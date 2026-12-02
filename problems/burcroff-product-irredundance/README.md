# Upper irredundance of complete multipartite direct products

**Status: complete affirmative analytic candidate for arbitrary (including unbalanced) factors; two independent reviews and scoped priority pending.** No verified original-solution increment.

Alon–Defant, [arXiv:1904.02595v1](https://arxiv.org/abs/1904.02595), Discrete Math. 343 (2020), 111902, Conjecture 1.2 asks whether IR=alpha for every direct product of complete multipartite graphs. It strengthens their balanced Conjecture 1.1 (Burcroff), itself stronger than Defant–Iyer Conjecture 4.2. Nested original statements require Director count adjudication.

## Principal proof

[Rank-compression manuscript](im-results/rank-compression-unbalanced-agent51.md) proves IR=alpha=Gamma for all factors with no computational or published stability dependency. The key is the doubled social deficit t<=2^d-2 rank E(L), obtained from the nondegenerate tensor product of alternating two-dimensional forms. Weighted coordinate compression preserves independence and does not increase evaluation rank. Boolean support completion extends the compressed family to exactly 2^(d-1) support cells, each added cell paying at least two vertices except in explicit elementary cases. Bipartite factors and the sole residual K3 x K3 are handled directly. A companion reduction expresses weighted independence as an optimization over maximal complement-free Boolean downsets.

## Independent earlier balanced-only closure

[Finite-exception manuscript](im-results/close-exceptions-agent51.md) and [exact replay](sims/close_exceptions_agent51.py) cover all 37 Alon–Defant Theorem 1.2 exceptions, 34 distinct blowup types: 32 exact searches (3,926 normalized witness types, 7,139 nodes, 14 refined subsets, zero failures) plus two six-factor stability arguments. The analytic principal proof subsumes this route; no replay or stability theorem is required for it.

## Exact-value and extremizer companions

[Analytic companion](im-results/exact-value-and-extremizers-agent51.md) gives an explicit common invariant formula for arbitrary largest-part densities: the maximum density when all are at most 1/2; otherwise complementary-pair maximum weights over high-bias coordinates, attained by a weighted-majority independent set. It also proves every maximum irredundant set is independent when d>=3 and every factor has at least three parts; in d=2 the only nonindependent extremizers occur in K3 x K3, K3 x K4, K4 x K3, K4 x K4. No separate original-count claim. Earlier biased-intersecting inequalities and Tóth's asymptotic ratio are acknowledged.

## Remaining obligations

Two independent persistent reviews of the exact analytic manuscript, scoped source and novelty audit, Director adjudication. No Lean formalization. Initial 2 December 2026 literature screen found no complete resolution of the balanced residual; stronger-conjecture priority still requires independent audit. See [candidate catalog](../../results/candidate-solutions.md#entry-burcroff-product-irredundance-agent51).
