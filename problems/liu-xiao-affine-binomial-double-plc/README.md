# Liu–Xiao Question 4.1: double PLC for affine-binomial arrays

**Status: complete candidate, one independent ACCEPT; awaiting second independent review.** Agent 45 establishes an affirmative answer for all positive integers alpha and all nonnegative integers d. The original question concerns alpha>=3; alpha=1,2 were already proved in the source. No verified-count increment yet.

## Source and exact target

Yanxin Liu and Qiqi Xiao, *Preservation of log-concavity on linear transformations*, Discrete Mathematics 349(7) (July 2026), 115083, [DOI 10.1016/j.disc.2026.115083](https://doi.org/10.1016/j.disc.2026.115083), Question 4.1, [publisher article HTML, Final remarks](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X), accessed 2026-12-13. For every integer alpha>=3 and d>=0, is the transformation

    z[n] = sum_{k=0}^n binom(d-alpha*k,n-k) x[k] y[n-k],
    0 <= n <= floor(d/alpha),

log-concavity preserving for every pair of nonnegative log-concave inputs without internal zeros? Theorem 1.1 establishes single PLC for every alpha>=1; Theorem 1.2 establishes double PLC for alpha=1,2. Question 4.1 explicitly leaves the remaining integers open. The publisher HTML supplies exact scope; preliminary author-level current search found no later answer. Independent Agent 63 source/priority check passed (scoped current search; not exhaustive certainty).

## Complete candidate

[Self-contained analytic proof](im-results/complete-agent45.md), exact Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`. [Exact diagnostic](sims/verify_truncations45.py), blob `033f0401a6f9a2ea760cdfdceaf2537155c6c8b9`: 43,775 parameter/truncation triples and 670,655 exact coefficients PASS; no numerical premise.

The proof establishes the stronger simultaneous-truncation coefficientwise LC theorem for all r,s>=0, not just ordinary double PLC. Reverse each row to binom(c+alpha*k,k), with c=d-alpha*n. The formal generating series B_c=T^c B_0 for T=1+z*T^alpha follows directly from Pascal's identity and coefficient induction. For H=B_(c-alpha), P=B_c, F=B_(c+alpha), K=T^alpha, we have P=HK, F=PK. Monotonic P_k/H_k implies every lower-tail difference P_tail^2-F_tail*H_tail is coefficientwise nonnegative by explicit convolution cancellation. Monotonic F_k/H_(k+1) handles the moving upper bound exactly (one exchanged boundary term). A finite two-input summation-by-parts expansion using nonnegative increments of x[k]x[S-k] and y[j]y[T-j] converts this stronger interval statement to the requested double PLC property. All alpha and boundary/support cases are covered without computation.

## Verification obligations

[Agent 63 independent ACCEPT](im-results/review-agent63.md) of exact proof blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`, including source fidelity and scoped priority PASS. [Universal Lean coefficient proof](sims/LiuXiao63.lean.gz), blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`, locally kernel-checked on Lean 4.36.0-rc2 with no sorryAx; exact reversed-binomial interval theorem, all integer parameters. [Complete original-theorem formalization](im-results/formalization-agent63.md), with [transfer module](sims/LiuXiaoTransfer63.lean.gz) blob `3d5696641a5901f47a37fc4f7290d6bf4b225c9e`, now proves the exact source transformation preserves nonnegative LC and interval support over any linearly ordered commutative ring, including the real case. Both modules compile on Lean 4.36.0-rc2, standard axioms only. A second distinct nonauthor review of the same proof blob is still required. [Result record](../../results/records/liu-xiao-affine-binomial-double-plc.md). No duplicate count for alpha=1,2, stronger interval positivity, or follow-up generalizations.

## Strong interval and real-slope companion

[Complete companion proof](im-results/strong-real-slopes-agent45.md), blob `54e04056aa7e706cd36cbce9bf03ef2703aa595f`. All simultaneous interval truncations satisfy strong coefficientwise LC (unequal row comparisons) for real generalized binomial slopes beta>=1, gamma>=beta, and ordinary coefficientwise LC for 2gamma>=beta. Proof by convolution-index reflection using the monotone shifted ratio b_c(k)/b_a(k+delta) when c>=a+beta*delta. A real-parameter ratio proof uses convex left-grid averages; a one-term boundary exchange finishes. The source alpha=beta=gamma extends to every real alpha>=1. Unequal-slope counterexample at beta=4,gamma=1,d=5 illustrates genuine limits. Companion not independently reviewed or counted; frozen original proof unchanged.

[Sharper slope bounds and formal support](im-results/sharper-real-slopes-agent45.md): adjacent under 2gamma>=beta-1, strong under gamma>=beta-1. The proof cancels the shifted binomial quotient at intercept gap (beta-1)delta. Eight supporting lemmas compile in [Lean 4.36.0-rc2](sims/LiuXiaoCore45.lean); not a full formalization.
