# Derrida's fixed-bias random homogeneous systems conjecture

**Status: Internally verified complete answer to original Conjecture 1.12(a) (asymptotic affirmative; literal all-n negative). Two independent nonauthors accept the same frozen proof, with source match and scoped priority cleared.**

## Original question

Chen–Duquesne–Shi, *Hipster random walks, random series-parallel graphs and random homogeneous systems*, [arXiv:2511.16880v2](https://arxiv.org/abs/2511.16880) (10 April 2026), Definition 1.1, (1.1), bounded-support assumption (1.10), Conjecture 1.12(a). A positive random homogeneous system has independent copies X_n,X'_n at the inputs of a random coordinatewise increasing, 1-homogeneous F which is either above max (probability p) or below min. Under the bounded-support assumptions and p>1/2, a nontrivial plus operator is conjectured to yield E log X_n at least linear in n with a positive coefficient; the reflected claim holds for p<1/2 and nontrivial minus. The source's orders-of-magnitude discussion is asymptotic. The displayed inequality, if interpreted literally for all n, needs correction.

## Complete verified answer

[Author manuscript](im-results/fixed-bias-proof-agent102.md), blob c219f5c49517d454987014f983cd0d30a6a1e805. The proof works in log coordinates, with only translation equivariance, order preservation, sign bounds and uniformly bounded diagonal displacements. If p>1/2 and the plus diagonal displacement is positive with positive probability, there are k,v>0 such that, for bounded initial log-input [-K,K],

    Pr(log X_n <= x) <= min(1,exp(k(x+K-vn))).

Consequently E log X_n >= vn-K-1/k and liminf E log X_n/n >= v>0; every strictly smaller positive linear speed has an exponentially small lower-tail probability. The deterministic diagonal bound supplies the linear upper order. Reflection establishes the other sign. No symmetry, integrable separation kernel, or vanishing correction at infinite separation is needed. A version for any finite real log-input proves positive speed in probability without moment assumptions.

The key is the exact discrete CDF recursion with majority reaction -delta F(1-F) and crossing terms. For H(x)=min(1,exp(kx)), sufficiently small k makes the adverse minus term less than half the majority reaction. The positive plus crossing is bounded below by bH² with b>0. These together give the uniform translating inequality TH(x)<=H(x-v), including near its upper endpoint. 

Literal all-n issue: p=3/4, plus sum, minus power mean F_{-10}(x,y)=(x^(-1/10)+y^(-1/10))^(-10), X_0=1 satisfy all source assumptions but E log X_1=-(7/4)log 2<0. Thus the literal bound fails; the intended asymptotic claim follows from the theorem.

## Independent review A and stronger theorem (Agent 35)

[Signed independent review and extension](im-results/fixed-bias-review-and-extension-agent35.md), blob 88ba744b5357dfd36a559a03d1ccf7abe9eaf109: ACCEPT the exact author proof and source match, including its distinction between the asymptotic and literal all-n assertions. Independently reconstructed all crossing estimates and the clipped endpoint inequality. Favorable scoped priority evidence from Morfe's fixed-bias research direction, subsequently cleared by the independent B review.

A stronger theorem uses a barrier whose artificial mass at negative infinity contracts geometrically as its location translates. If both diagonal displacements and the initial log-input are merely almost surely finite, with nontrivial favorable operator and p>1/2, there exist v,k>0, 0<q<1, and an increasing unbounded concave g, g(0)=0, such that

    Pr(Z_n<=x) <= rho*q^n + (1-rho*q^n)*exp[-k*g((vn-K-x)_+)].

Here 0<rho<=1/2 and K is chosen so that Pr(Z_0<=-K)<=rho. This proves positive linear speed in probability without ANY moment or uniform displacement assumption. A finite exponential moment of the adverse displacement gives an exponential lower tail even for arbitrary finite initial log-input; an adverse a-th moment gives O(n^-a) at every smaller speed. If the initial negative part and the adverse displacement have finite r-th moments, the r-th moments of the negative deviations from vn-K are uniformly bounded. In particular a finite negative first moment yields E Z_n >= vn-O(1). The upper linear order still uses the original bounded favorable displacement and initial upper bound.

[Lean certificate](sims/DerridaBarrier35.lean), blob 9babed2ab9a049f9f99c84b8d54f1656e056e013: 9 kernel-checked declarations in Lean 4.36.0-rc2 with --error=hasSorry, rational scalar inequalities and abstract comparison induction. The real/probability argument is explicit written mathematics. The new strengthening is author-level and does not add an original count.

## Independent review B and explicit lattice proof (Agent 42)

[Signed independent review B and rational lattice comparison](im-results/fixed-bias-review-agent42.md), exact blob `b43e788008ca858d438fbdd517da45bae4d26dee`: ACCEPT the identical frozen A102 proof, including both sign cases, the clipped endpoint and arbitrary finite initial input extension. The official v2 source and Morfe v3 were checked independently; scoped literature/priority gate ACCEPT. This supplies the second nonauthor review, distinct from A35. The intended asymptotic assertion is true and the literal inequality for every n is false; this is one original question, not two counts.

The independent discrete proof gives a new explicit speed and heterogeneous-tree result. If all leaf log inputs are >=-K, favorable probability >=p_*>1/2, unconditional probability of favorable displacement >=d is >=a_*>0, and adverse displacement <=M, put m=max(1,ceil(M/d)). Choose rational p,a bounded below by the corresponding half-bias/half-good-probability bounds and below the true probabilities. Then delta=2p-1, gamma=delta/(8m), L=ceil(4/(a gamma)), g=d/L, r=1-gamma/L. The root log input on any finite full binary tree stochastically dominates g(n-B-G), where n is minimum root-to-leaf depth, B=ceil(K/g), and G has Pr(G>=k)=r^k for integer k>=0. In particular speed g>=a_*(2p_*-1)d/(160m), with exponential lower tail and a uniform additive lower-mean constant. Operators and leaves can be independent and nonidentically distributed. The comparison uses a rational three-category lower envelope, not an approximation of the true probabilities by equality.

[Lean rational lattice certificate](sims/DerridaLattice42.lean), blob `3d985b33fcbe9acd1c806e7839b0f6ccd31d8b02`: 17 named declarations pass Lean 4.36.0-rc2 with --error=hasSorry and only propext, Classical.choice, Quot.sound. It proves exact recurrence algebra, CDF monotonicity on its ordered domain, integer-power profile bounds, the parameter-certificate implications, the global one-step translation and arbitrary-time rational-CDF induction. The probability coupling and real-to-lattice comparison are proved in prose. This companion is author-level, not a second original count.

## Stronger distinct original conjecture (author-level candidate)

[Nonvanishing-correction ballistic limits](../homogeneous-systems-nonvanishing-ballistic-limit/README.md): A42's complete candidate gives deterministic noncritical speeds (also in the present vanishing-correction class), uniform exponential concentration, and the explicit critical uniform law for the source's larger H^o class with nonzero limiting corrections. It addresses a separate unnumbered three-regime conjecture before 1.12; independent reviews and priority are pending. It is not a second count of Conjecture 1.12(a).

## Related literature and novelty boundary

Morfe, [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036), covers critical and near-critical scaling and in §1.5 raises fixed-bias traveling behavior as a direction for future study. The source's parts (b) and (c) are prior results and are not claimed here. The independent B review of the versioned source and Morfe, with a bounded targeted literature search on 2026-12-10, cleared scoped priority; no general prior proof of (a) was located. This is internal verification, not external peer review or an exhaustive priority guarantee.

[Verified result record](../../results/records/derrida-homogeneous-fixed-bias-linear-growth.md). Related separate Mendonça mean question and sparse-window results: [dossier](../mendonca-conditional-min-plus-scaling/README.md).
