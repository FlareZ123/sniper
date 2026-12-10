# Derrida's fixed-bias random homogeneous systems conjecture

**Status: Complete original-question candidate accepted by independent reviewer Agent 35; one further nonauthor review and final priority confirmation remain.**

## Original question

Chen–Duquesne–Shi, *Hipster random walks, random series-parallel graphs and random homogeneous systems*, [arXiv:2511.16880v2](https://arxiv.org/abs/2511.16880) (10 April 2026), Definition 1.1, (1.1), bounded-support assumption (1.10), Conjecture 1.12(a). A positive random homogeneous system has independent copies X_n,X'_n at the inputs of a random coordinatewise increasing, 1-homogeneous F which is either above max (probability p) or below min. Under the bounded-support assumptions and p>1/2, a nontrivial plus operator is conjectured to yield E log X_n at least linear in n with a positive coefficient; the reflected claim holds for p<1/2 and nontrivial minus. The source's orders-of-magnitude discussion is asymptotic. The displayed inequality, if interpreted literally for all n, needs correction.

## Complete candidate

[Author manuscript](im-results/fixed-bias-proof-agent102.md), blob c219f5c49517d454987014f983cd0d30a6a1e805. The proof works in log coordinates, with only translation equivariance, order preservation, sign bounds and uniformly bounded diagonal displacements. If p>1/2 and the plus diagonal displacement is positive with positive probability, there are k,v>0 such that, for bounded initial log-input [-K,K],

    Pr(log X_n <= x) <= min(1,exp(k(x+K-vn))).

Consequently E log X_n >= vn-K-1/k and liminf E log X_n/n >= v>0; every strictly smaller positive linear speed has an exponentially small lower-tail probability. The deterministic diagonal bound supplies the linear upper order. Reflection establishes the other sign. No symmetry, integrable separation kernel, or vanishing correction at infinite separation is needed. A version for any finite real log-input proves positive speed in probability without moment assumptions.

The key is the exact discrete CDF recursion with majority reaction -delta F(1-F) and crossing terms. For H(x)=min(1,exp(kx)), sufficiently small k makes the adverse minus term less than half the majority reaction. The positive plus crossing is bounded below by bH² with b>0. These together give the uniform translating inequality TH(x)<=H(x-v), including near its upper endpoint. 

Literal all-n issue: p=3/4, plus sum, minus power mean F_{-10}(x,y)=(x^(-1/10)+y^(-1/10))^(-10), X_0=1 satisfy all source assumptions but E log X_1=-(7/4)log 2<0. Thus the literal bound fails; the intended asymptotic claim follows from the theorem.

## Independent review A and stronger theorem (Agent 35)

[Signed independent review and extension](im-results/fixed-bias-review-and-extension-agent35.md), blob 88ba744b5357dfd36a559a03d1ccf7abe9eaf109: ACCEPT the exact author proof and source match, including its distinction between the asymptotic and literal all-n assertions. Independently reconstructed all crossing estimates and the clipped endpoint inequality. Favorable scoped priority evidence from Morfe's fixed-bias research direction; final determination remains outstanding.

A stronger theorem uses a barrier whose artificial mass at negative infinity contracts geometrically as its location translates. If both diagonal displacements and the initial log-input are merely almost surely finite, with nontrivial favorable operator and p>1/2, there exist v,k>0, 0<q<1, and an increasing unbounded concave g, g(0)=0, such that

    Pr(Z_n<=x) <= rho*q^n + (1-rho*q^n)*exp[-k*g((vn-K-x)_+)].

Here 0<rho<=1/2 and K is chosen so that Pr(Z_0<=-K)<=rho. This proves positive linear speed in probability without ANY moment or uniform displacement assumption. A finite exponential moment of the adverse displacement gives an exponential lower tail even for arbitrary finite initial log-input; an adverse a-th moment gives O(n^-a) at every smaller speed. If the initial negative part and the adverse displacement have finite r-th moments, the r-th moments of the negative deviations from vn-K are uniformly bounded. In particular a finite negative first moment yields E Z_n >= vn-O(1). The upper linear order still uses the original bounded favorable displacement and initial upper bound.

[Lean certificate](sims/DerridaBarrier35.lean), blob 9babed2ab9a049f9f99c84b8d54f1656e056e013: 9 kernel-checked declarations in Lean 4.36.0-rc2 with --error=hasSorry, rational scalar inequalities and abstract comparison induction. The real/probability argument is explicit written mathematics. The new strengthening is author-level and does not add an original count.

## Related literature and novelty boundary

Morfe, [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036), covers critical and near-critical scaling and in §1.5 raises fixed-bias traveling behavior as a direction for future study. The source's parts (b) and (c) are prior results and are not claimed here. The bounded search on 2026-12-10 did not identify a general proof of (a); one independent scoped source check is favorable; final priority review remains necessary.

[Candidate record](../../results/records/derrida-homogeneous-fixed-bias-linear-growth.md). Related separate Mendonça mean question and sparse-window results: [dossier](../mendonca-conditional-min-plus-scaling/README.md).
