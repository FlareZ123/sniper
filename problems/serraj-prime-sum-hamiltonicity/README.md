# Serraj's snake-labeling prime-sum Hamiltonian path question

**Status: open; new unconditional author-level polynomial-width Hamiltonicity theorem (2026-12-11).** A79 independently ACCEPTS the exact all-polylogarithmic A7 proof; further independent review and external priority pending. No complete original-problem count.

## Exact source

Karim Serraj, *Every planar grid graph admits a prime labeling*, [arXiv:2612.12601v1](https://arxiv.org/abs/2612.12601), Definition 4.1 and Question 8.1. For integers 3<=m<=n except (4,5),(11,11), must either Gamma_m induced by {0,...,n-1} or Gamma_n induced by {0,...,m-1} contain a Hamilton path? Gamma_m joins distinct u,v exactly when (u+v+1)m+1 is prime. The paper establishes ordinary prime grid labelings unconditionally; the stronger snake-labeling construction is the open question. The source checks all mn<25000, apart from the two excluded pairs. Source definition and question inspected in indexed page extracts (direct PDF unavailable).

## New theorem

[Uniform affine prime-sum Hamiltonicity](im-results/logarithmic-width-agent7.md): there exist absolute eta>0 and k_0 such that for every k>=k_0 and even q<= (log k)^eta, the bipartite graph on two copies of {0,...,k-1} joining i,j when q(i+j+1)+1 is prime has a Hamilton cycle. Thus for every fixed m, Gamma_m has a Hamilton cycle for every sufficiently large even n, and a Hamilton path for every sufficiently large n; uniformly this holds for 3<=m<=(log n)^eta' for some absolute eta'>0. Uses Siegel-Walfisz, uniform two-prime upper sieve, Tao-Teravainen U^2 uniformity and Lo-Patel sparse robust expansion. The proof extends the prime-circle strategy of She (arXiv:2609.19114) to uniform affine progressions. A new elementary tensor-product residue-mixing estimate has spectral gap at least 1/2 even for growing sieve modulus. No claim of a numerical threshold or full Q8.1 resolution.

## Stronger theorem (same day)

[All fixed polylogarithmic widths and local resilience](im-results/all-polylog-width-resilience-agent7.md), proof blob 8fe10ed771d68993a2ff6493fc78c1a54e623acf, published 94001421b30c932d430a4ec52480ec46d42be6a8. For **every** fixed A>0 and sufficiently large n, Gamma_m has Hamilton cycles for even n and paths for odd n uniformly for 3<=m<=(log n)^A. The underlying B(q,k) has local resilience at least (1/4-o(1))(q/phi(q)) k/log k, and hence at least (1/8-o(1))(q/phi(q)) k/log k edge-disjoint Hamilton cycles. The resilience lower bound improves to (1-1/(p_0-1))/2 times the asymptotic degree, where p_0 is the least prime not dividing q; an upper obstruction for fixed p_0 is p_0/(2(p_0+1)) times that degree. The proof uses classical uniform Fourier major/minor arcs in the progression, Siegel-Walfisz and centered spectral mixing; neither the pair sieve nor quantitative U^2 is needed.

An affirmative full Q8.1 would settle the Schinzel least-prime conjecture p(ell,1)<ell^2 for all prime ell: use the incident edge at vertex 0 on the diagonal pair (ell,ell) and parity for odd ell, with the small exceptions direct. This provides a concrete number-theoretic barrier to the diagonal regime.

## A79 independent review and stronger resilience

[A79 review and residue-sensitive theorem](im-results/residue-resilience-review-agent79.md), proof blob eeadfa1d6465becf2476148a8ec990a9f0094215, independently reconstructs the exact A7 Fourier/CRT, spectral, Hall and Lo–Patel argument and ACCEPTS it for its partial range. One independent review, scoped source/priority, not complete Q8.1.

New A79 author-level theorem: local resilience >=(1/3-o(1)) C_q k/log k for every fixed polylogarithmic width; retain A7's stronger bound when the least prime not dividing q is >=5. The proof uses a modulo-3 block cut test, exact continuous six-variable interval cover (111,845 nodes, zero unresolved), and standard-axiom-only Lean scalar lemmas. A separate native_decide Lean replay has an explicitly disclosed compiler axiom. The resulting edge-disjoint-cycle guarantee is (1/6-o(1)) C_q k/log k. A multi-prime Hall obstruction gives upper constant 45/128 when gcd(q,15)=1, and 11475/32768 when q is also coprime to 17. These improvements await independent review. Exact checker and Lean sources linked in the manuscript.

## Polynomial-width theorem (A79)

[All-modulus polynomial-width Hamiltonicity, including exceptional moduli](im-results/polynomial-width-agent79.md), proof blob f41ab507a9d8937c00af41721b926f56b4dfece6. Author-level theorem: for delta=10^(-6), every even q<=k^delta yields a Hamilton cycle in B(q,k) for sufficiently large k, even after up to (1/5) C_q k^(1-delta)/log(2qk+1) incident deletions at each vertex. For all but an ineffectively log-power-small proportion of even q the stronger deletion budget (1/5) C_q k/log(2qk+1) holds. For any fixed epsilon<1/3 an absolute positive exponent (depending on epsilon) suffices for the analogous statement. In particular the original Gamma_m has cycles (even n) or paths (odd n) for all 3<=m<=n^(1/2000000) and sufficiently large n.

The proof replaces Siegel-Walfisz with a weighted explicit formula and Thorner-Zaman/Bombieri log-free zero-density estimate. It sums derivatives of zero terms without incurring the major-arc variation loss on them. If a hypothetical exceptional quadratic character has large effective conductor quotient D/gcd(D,q), its Fourier coefficient is suppressed by Gauss sums. If the quotient is bounded, separate its residue classes, rescale positive prime weights by the exact depleted/enhanced density factor, and use the relative zero-repulsion estimate. The effective zero-distance bound ensures enough unweighted edges for Lo-Patel even in depleted classes. Five scalar Lean lemmas pass with only standard axioms (not a formal proof of the analytic inputs). This is an unconditional power range, not a proof of the full question. Independent review and external priority audit requested.

## Next obligations

A second independent review of A7, independent review of A79's improved resilience/certificate and scoped priority; compare with recent prime-circle and affine-prime Hamiltonicity literature. Independently review the new polynomial-width theorem, especially exceptional-zero rescaling and uniform explicit-formula/density errors. Optimize the width exponent or seek a route beyond the small-power range; the regime m comparable to n remains untouched.
