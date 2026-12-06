# Minimum size of tight irreducible affine vector space partitions

**Status: significant partial results; all-field limit exists, numerical limit open.** No new verified original count.

Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, [§7 Questions 6–7](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), [arXiv:2211.16561](https://arxiv.org/abs/2211.16561). Q6 requests further exact values of sigma_q(n); Q7 requests determination of lim sigma_q(n)/n. Here n is the vector dimension of PG(n−1,q), so affine dimension is d=n−1. The source's binary upper construction (Theorem 3/Corollary 12) is a precursor; no new binary numerical upper bound claimed.

## New results (A13, author-level)

- [All-field limit and multi-anchor gluing](im-results/all-field-limit-agent13.md) `7693b924bab7e84dbb9dc741585bfe78bd08992e`: for every prime power q the limit exists. For any finite tight irreducible partition P of affine dimension d≥3, size r, largest block codimension a, its value equals the infimum of (q−1)(r−1)/[(q−1)(d−a)+1]. More generally the same infimum equals that of (q−1)(r−s)/[(q−1)k+1] over nonzero k-dimensional directions K contained in the directions of exactly s≥1 blocks. All dimensions achieved via relatively prime filler increments q,q+1. Explicit upper (q−1)(q²−1)/q; binary 3/2 prior. Numerical evaluation remains open.
- [Dimension-four exact minima and deficit obstruction](im-results/dimension-four-minima-agent13.md) `36072afc235fa86bf224fc6dee69bb9bac7dc1ad`: sigma_q(5)=2q²−q for q=3,4,5 by direct proof; q=7,8,9 with companion dependencies A40 mixed Q1 and A6 singleton minimum (A13/A30 independent math ACCEPT respectively). For a hypothetical smaller partition write ell=q²−M, S singleton count. Necessarily ell+S/q<q, (ell+1)(ell+2)≥4q, and S≠q. No smaller partition with singleton blocks for q=7,8,9. The q=2 value and all-field sigma_q(4)=q² are prior-implied. General exactness open.

- [Improved upper bounds and relative rank obstructions](im-results/hyperoval-and-relative-rank-agent13.md) `6deeb943d4e6a31231a193797c97a6b6c53d5938`: Improved all q≥3 upper (q−1)(2q²−2q+1)/(2q−1); L₄≤15/2, L₈≤63/2 via hyperoval bundles; no parabolic template for q≥16. Relative rank m≥k+2, equality only q=2,k=1; k=1 m≥3q−2 for q≥3, sharp q=4; binary k≤3 slope ≥3/2. Numerical unrestricted limit remains open.

Independent review and scoped priority for the new manuscripts pending. Mathematical geometry is analytic. This dossier does not duplicate [mixed plane-line Q1](../affine-plane-line-extremum/README.md) or [singleton-existence Q5](../affine-partition-singletons/README.md).
