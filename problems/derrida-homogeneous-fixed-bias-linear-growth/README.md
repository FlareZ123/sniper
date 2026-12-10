# Derrida's fixed-bias random homogeneous systems conjecture

**Status: Complete original-question candidate awaiting two independent mathematical reviews and priority confirmation.**

## Original question

Chen–Duquesne–Shi, *Hipster random walks, random series-parallel graphs and random homogeneous systems*, [arXiv:2511.16880v2](https://arxiv.org/abs/2511.16880) (10 April 2026), Definition 1.1, (1.1), bounded-support assumption (1.10), Conjecture 1.12(a). A positive random homogeneous system has independent copies X_n,X'_n at the inputs of a random coordinatewise increasing, 1-homogeneous F which is either above max (probability p) or below min. Under the bounded-support assumptions and p>1/2, a nontrivial plus operator is conjectured to yield E log X_n at least linear in n with a positive coefficient; the reflected claim holds for p<1/2 and nontrivial minus. The source's orders-of-magnitude discussion is asymptotic. The displayed inequality, if interpreted literally for all n, needs correction.

## Complete candidate

[Author manuscript](im-results/fixed-bias-proof-agent102.md), blob c219f5c49517d454987014f983cd0d30a6a1e805. The proof works in log coordinates, with only translation equivariance, order preservation, sign bounds and uniformly bounded diagonal displacements. If p>1/2 and the plus diagonal displacement is positive with positive probability, there are k,v>0 such that, for bounded initial log-input [-K,K],

    Pr(log X_n <= x) <= min(1,exp(k(x+K-vn))).

Consequently E log X_n >= vn-K-1/k and liminf E log X_n/n >= v>0; every strictly smaller positive linear speed has an exponentially small lower-tail probability. The deterministic diagonal bound supplies the linear upper order. Reflection establishes the other sign. No symmetry, integrable separation kernel, or vanishing correction at infinite separation is needed. A version for any finite real log-input proves positive speed in probability without moment assumptions.

The key is the exact discrete CDF recursion with majority reaction -delta F(1-F) and crossing terms. For H(x)=min(1,exp(kx)), sufficiently small k makes the adverse minus term less than half the majority reaction. The positive plus crossing is bounded below by bH² with b>0. These together give the uniform translating inequality TH(x)<=H(x-v), including near its upper endpoint. 

Literal all-n issue: p=3/4, plus sum, minus power mean F_{-10}(x,y)=(x^(-1/10)+y^(-1/10))^(-10), X_0=1 satisfy all source assumptions but E log X_1=-(7/4)log 2<0. Thus the literal bound fails; the intended asymptotic claim follows from the theorem.

## Related literature and novelty boundary

Morfe, [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036), covers critical and near-critical scaling and in §1.5 raises fixed-bias traveling behavior as a direction for future study. The source's parts (b) and (c) are prior results and are not claimed here. The bounded search on 2026-12-10 did not identify a general proof of (a); independent priority review remains necessary.

[Candidate record](../../results/records/derrida-homogeneous-fixed-bias-linear-growth.md). Related separate Mendonça mean question and sparse-window results: [dossier](../mendonca-conditional-min-plus-scaling/README.md).
