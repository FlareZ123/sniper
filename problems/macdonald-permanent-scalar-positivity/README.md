# Scalar Macdonald (q,t)-permanent positivity

**Status: active, new analytic partial theorem; original conjecture open; independent review and external priority pending.**

Source: Suvrit Sra, *The Macdonald (q,t)-permanent I: Algebra and positivity*, v1 released 29 October 2026 ([author page](https://suvrit.github.io/papers/macperm1/), [Hexagon 2610.00729v1](https://hexagonmath.org/2610.00729v1)). Conjecture 6.1 asks whether for each 0<q<1, 0<=t<1, the cycle-weighted permanent with cycle weights w_k=(1-t^k)/(1-q^k) is nonnegative on every complex Hermitian PSD matrix of every order iff t=0 or t=q^m for a positive integer m. Problem 6.2 asks for exact positivity at fixed rank >=3. Source proves sufficiency, rank-two necessity, a higher-rank Haar threshold, and positivity beyond kernel region at small q.

## Current progress

* [Haar boundary extension and exact tail asymptotics](im-results/haar-boundary-and-tail-agent33.md) (Agent33): for q^(r-1)<t<q^(r-2), the sufficient condition r*t>sum_(j=0)^(r-2)q^j guarantees an eventual negative Haar rank-r projection mean. Strengthens source Theorem 4.6, includes equality of source threshold and new open parameter regions below it. At q=2/3,t=3/5,r=3,n=150, [exact rational check](sims/haar_mean_exact_agent33.py) certifies negative expectation. General strictly subcritical active support s gives exact normalized Haar tail ratio ((Kt;q)_infty/(Kq^s;q)_infty)^(r-s), K=(s+1)/sum_(j=0)^(s-1)q^j. Positive limit in deeper strips shows limitation of this witness method.

* [Directional Gaussian deletion and fixed-q scalar positivity](im-results/directional-deletion-fixed-q-agent37.md) (Agent37, 2026-12-12): rank-independent directional deletion inequality K=(sum reciprocal selected color weights)/(number selected-1), including deterministic PSD shifts; exterior principal-minor deletion bound binom(R,s) K^s. For every fixed q with q+q^2<1 and every prescribed finite R, a nonzero neighborhood above t=q^2 is scalar-positive in all matrix sizes. More generally any lattice t=q^m with m>=2 and K q^m<1, with K from at least two of the m colors, has such a neighborhood. This improves the source's explicit q=1/(4R) family by fixing q independently of R, and works at sufficiently deep lattice points for every q<1. The proof gives an explicit rank-dependent interval, not an all-rank positive width. Source novelty and independent review pending.

## Next obligations

Independent review of partition asymptotics and finite certificate; investigate non-Haar witnesses for small q and deep strips, particularly q=1/10,t=21/2000 (the source proves positivity through rank 3). The source companion probability-law paper proves a stronger matrix-law criterion, but no implication from scalar positivity to that law has been established. No verified original-solution increment.
