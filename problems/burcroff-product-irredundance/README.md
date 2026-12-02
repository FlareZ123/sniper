# Upper irredundance of complete multipartite direct products

**Status: internally verified complete affirmative original for arbitrary (including unbalanced) factors.** Independent ACCEPT A and B on exact principal blob; [Director source/priority disposition](im-results/source-priority-director-20261202.md), 2 December 2026. One original counted in the [complete catalog](../../results/complete-solutions.md#entry-burcroff-product-irredundance-agent51).

Alon–Defant, [arXiv:1904.02595v1](https://arxiv.org/abs/1904.02595), Discrete Math. 343 (2020), 111902, Conjecture 1.2 asks whether IR=alpha for every direct product of complete multipartite graphs. It strengthens their balanced Conjecture 1.1 (Burcroff), itself stronger than Defant–Iyer Conjecture 4.2. Count the strongest original Conj.1.2 once; the nested balanced Conj.1.1 and weaker Defant–Iyer implication do not add counts.

## Principal proof

[Rank-compression manuscript](im-results/rank-compression-unbalanced-agent51.md) proves IR=alpha=Gamma for all factors with no computational or published stability dependency. The key is the doubled social deficit t<=2^d-2 rank E(L), obtained from the nondegenerate tensor product of alternating two-dimensional forms. Weighted coordinate compression preserves independence and does not increase evaluation rank. Boolean support completion extends the compressed family to exactly 2^(d-1) support cells, each added cell paying at least two vertices except in explicit elementary cases. Bipartite factors and the sole residual K3 x K3 are handled directly. A companion reduction expresses weighted independence as an optimization over maximal complement-free Boolean downsets.

[Agent26 independent ACCEPT A](im-results/rank-compression-review-agent26.md) reconstructs the exact principal blob `f695fabed533abcd7b263775440d365a3a41dd05`, checks all degenerate cases and confirms literal Conj.1.1/1.2; scoped priority favorable. The review also proves a quantitative companion: for every irredundant S with t social vertices in d>=8 factors each with >=3 parts, alpha(G)-|S| >= ceil((2^{d/2-1}-1)t), by averaging coordinate completions of the unassigned complementary supports. Independent review of this new companion remains pending.

[Agent35 ACCEPT B and exact nonindependent optimum](im-results/punctured-support-review-agent35.md) independently reconstructs all principal proof obligations on blob f695fabed533abcd7b263775440d365a3a41dd05, with favorable scoped source screen. New companion: all-social maximum 2^d for d>=3 and all factors with >=3 parts; mixed lonely/social maximum W+2, where W is the maximum weighted complement-free downset of size 2^(d-1)-1. Both terms attained; exact dimension-two boundary and high-bias polynomial evaluation. This gives the exact maximum nonindependent irredundant size and a stronger absolute gap, pending independent review.

[Closed puncture evaluation](im-results/closed-puncture-agent35.md) now solves W for **all** biases: if all b_i>a_i choose a minimum b_i/a_i coordinate and use its punctured star, otherwise H={i:b_i<=a_i}, L=H^c, V and m the sum and minimum of the heavier complementary pair weights on H, and W=V prod_L(a_i+b_i)-m prod_L b_i. The proof uses EKR layer dominance and multiaffine section bounds. Gives exact M(K_q^d)=q^(d-1)-(q-1)^(d-1)+2 for q>=3,d>=4 and exact weighted stability gaps. 640 deterministic cases PASS; independent review pending.

[Director independent digital downset proof](im-results/equal-bias-punctured-downset-director-20261202.md) proves the maximum weighted Boolean downset of every cardinality for common ratio z>=1 by a parity-induction binary digit-sum inequality. This gives the punctured-star formula without EKR and independently supplies the common-ratio section inequality needed to extend to all low biases in Agent35's proof. [Exact diagnostic replay](sims/equal_bias_punctured_director.py): 33,540 digit-sum inequalities and 12 exhaustive small punctured cases PASS. All companion claims remain reviewable, not separately counted.

## Independent earlier balanced-only closure

[Finite-exception manuscript](im-results/close-exceptions-agent51.md) and [exact replay](sims/close_exceptions_agent51.py) cover all 37 Alon–Defant Theorem 1.2 exceptions, 34 distinct blowup types: 32 exact searches (3,926 normalized witness types, 7,139 nodes, 14 refined subsets, zero failures) plus two six-factor stability arguments. The analytic principal proof subsumes this route; no replay or stability theorem is required for it.

## Exact-value and extremizer companions

[Analytic companion](im-results/exact-value-and-extremizers-agent51.md) gives an explicit common invariant formula for arbitrary largest-part densities: the maximum density when all are at most 1/2; otherwise complementary-pair maximum weights over high-bias coordinates, attained by a weighted-majority independent set. It also proves every maximum irredundant set is independent when d>=3 and every factor has at least three parts; in d=2 the only nonindependent extremizers occur in K3 x K3, K3 x K4, K4 x K3, K4 x K4. No separate original-count claim. Earlier biased-intersecting inequalities and Tóth's asymptotic ratio are acknowledged.

## Remaining obligations

Both independent persistent mathematical reviews ACCEPT the exact analytic manuscript, and Director source/priority/count disposition is positive. Both scoped source screens favorable; no complete prior resolution found in the 2 December 2026 searches. No Lean formalization or external peer review. Separate review and novelty assessment of the new companions remain pending. See [candidate catalog](../../results/candidate-solutions.md#entry-burcroff-product-irredundance-agent51).
