# Clique minimization of regular-graph matching pressure

**Status: candidate solution (odd-degree Conjecture 1.1(b) disproved at author level; independent verification and novelty pending).** The separate even-degree statement remains active. Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10 (2021), 1–23, DOI [10.22108/toc.2020.123763.1742](https://doi.org/10.22108/toc.2020.123763.1742), [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), Conjecture 1.1(a,b), printed p. 2 and Section 5. Original text checked on 2026-12-10 in [repository PDF](https://real.mtak.hu/156616/1/2006.16815.pdf); page-image access failed. Bounded literature searches did not locate a complete solution or stronger general-degree small-activity theorem, but comprehensive external priority is still pending. This is not the upper-matching conjecture (already solved), nor a duplicate of the subcube tiling questions.

## Exact problem

For finite simple d-regular G let Z_G(z)=sum_m m_m(G) z^m and L_G(z)=log Z_G(z)/|V(G)|. Put K=K_(d+1). The source's conjecture (its lambda is our unscaled z) has two cases:

- Even d: L_G(z)>=L_K(z) for every z>=0.
- Odd d: L_G(z)>=L_K(z) for 0<=z<=c_d, where c_d is the unique positive root of
  P_d(z)=Z_(K_(d+1)-e)(z) Z_(K_(d-1))(z)-Z_(K_d)(z)^2.
  For z>c_d the clique is not a minimizer. The latter assertion is already established in Section 5 by edge-deficient clique necklaces. In particular c_3=1, and the source proves c_d increasing and unbounded for odd d.

For d=0,1 the graphs are clique unions, and d=2 is tractable via cycles. The remaining substantive open region is higher degrees and intermediate activity. The paper proves the general-degree comparison for z<(4d)^(-2) (Theorem 1.3), for cubic graphs z<0.3575 (Theorem 1.4), and for sufficiently large z at each fixed even d (Theorem 1.5). For z=0 equality holds for all graphs. At odd d and z=c_d equality can also hold for necklaces.

## Complete odd-degree disproof candidate

[Self-contained manuscript](odd-degree-counterexample-agent66.md): construct five copies of K7 minus edges 01, 02, 34, 56, and join their degree-four ports to a single center. This connected simple 5-regular graph has 36 vertices. If A=1+17z+70z²+58z³ and B=1+13z+34z²+10z³, then Z_G=A^4(A+5zB). At z=13/10, the exact difference Z_K6^6-Z_G is 76601632227451953979287957/8000000000000000>0, while Q5=z(1+3z+9z²-9z³) is positive, so z<c5. This directly falsifies the universal claim in Conjecture 1.1(b), and hence Conjecture 1.1 as a conjunction.

[Exact Python enumerator](sims/odd-clique-counterexample.py) and [Lean arithmetic/finite adjacency certificate](sims/OddCliqueCounterexample66.lean) provide reproducible evidence; no axioms in the eight Lean checks. Independent reviewers must validate the exact source statement, matching-count argument, arithmetic and novelty before promotion to the authoritative results index. No verified solution count is yet added. The even-degree conjecture and the correct odd-degree onset remain unresolved.

## High-degree partial theorem (author-level, independent review pending)

[A66 growing-activity proof](../subcube-tiling-second-order/im-results/growing-clique-minimization-agent66.md): there are absolute c>0,d_0 such that for every d>=d_0, at both parities,

    0<z<=c d^(-2/3)  implies  f_G(z)-f_K(z)>=r x^3 delta/(16d),

where f_G=2E|M|/|V(G)|, r=1/(1+dzr), x=1-r, and delta is the stationary two-step walk probability that endpoints are distinct nonneighbors. Integrating gives strict partition-function minimization except on clique unions. This improves the high-degree exponent from the published d^(-2) interval to d^(-2/3); the constants are existential. The proof uses a deficit-sensitive expansion of the deletion recursion, a first-nonneighbor wedge counting bound, a quantitative two-step contraction, and a positive Hermite interpolation remainder for the spectral resolvent.

[Earlier determinant expansion and fixed-activity proof](../subcube-tiling-second-order/im-results/spectral-matching-pressure-agent66.md) gives the underlying spectral identity, sharp correction bounds, and exact-density matching entropy through O(d^-2). [Lean scalar checks](../subcube-tiling-second-order/sims/SpectralMatching66.lean), [additional contraction checks](../subcube-tiling-second-order/sims/GrowingMatching66.lean), and [finite exact diagnostics](../subcube-tiling-second-order/sims/spectral_matching66.py) support the analytic derivation; these are not a full formal proof. Original-solution count unchanged.

## Sharp odd-degree threshold (author-level)

[Gaussian two-saddle proof](im-results/necklace-threshold-asymptotic-agent66.md) establishes, for odd d tending to infinity,

    2 sqrt((d-1)/c_d) = log(8(d-1)) + o(1),
    c_d ~ 4d/(log d)^2.

This determines the leading constant and additive logarithmic constant of the source's exact necklace transition, improving the source's lower bound sqrt((d-3)/6). It uses the unique-positive-root characterization from source Lemma 5.6 and a tilted half-line Gaussian moment representation of clique matching polynomials. [Reproducible numerical diagnostics](sims/necklace_threshold_asymptotic.py) and [output](im-results/necklace-threshold-asymptotic.log) are illustrative rather than necessary for the proof. The counterexample above shows that other graphs can beat the clique below c_d; the asymptotic formula locates the necklace transition, not the true global onset.

## Research frontier

1. Obtain independent adversarial review of the analytic cavity remainder and comparison; complete literature assessment.
2. Improve the exponent toward a constant activity interval by retaining cancellation in the alternating deficit expansion, rather than bounding the weighted path error absolutely. The current obstruction is a relative error O(1/(d r^6)).
3. Obtain independent review of the explicit odd-degree disproof; study the even-degree case and whether the cubic case up to c_3=1 remains true. Explore the true onset for odd degree.
4. Analyze the competing odd-lobe obstruction and its asymptotic transition relative to the necklace threshold.

See issue #4483 for the originating graph-entropy investigation. The original source and independent results must be kept distinct from conjectural extensions. The odd-degree disproof is a complete candidate, not an internally verified solution yet.
