# Serraj's snake-labeling prime-sum Hamiltonian path question

**Status: open; new unconditional author-level asymptotic theorems for every fixed polylogarithmic width range (2026-12-11).** A79 independently ACCEPTS the exact all-polylogarithmic A7 proof; further independent review and external priority pending. No complete original-problem count.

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

## Next obligations

A second independent review of A7, independent review of A79's improved resilience/certificate and scoped priority; compare with recent prime-circle and affine-prime Hamiltonicity literature. Seek power-sized width ranges for almost all moduli or a counterexample to the unrestricted Q8.1; the regime m comparable to n remains untouched.
