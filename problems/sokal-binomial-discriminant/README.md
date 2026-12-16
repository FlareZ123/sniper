# Sokal — reduced binomial discriminant coefficient positivity

**Status: active; C1 and C2 open; rigorous author-level partial theorems, independent review pending. No new original count.**

## Original questions

Alan D. Sokal, *Coefficientwise total positivity (via continued fractions) for some Hankel matrices of combinatorial polynomials*, Queen Mary Combinatorics Study Group, 13 March 2015, [slides 33–35](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=35). An earlier [IHP slide version](https://semflajolet.math.cnrs.fr/wp-content/uploads/2022/03/Sokal-slides-IHP.pdf#page=34) states the same question. For n>=0 let F_n(x,q)=sum binom(n,k) q^{k(k-1)/2} x^k, D_n=disc_x F_n, J_n=D_n/[q^{n(n-1)(n-2)/3}(1-q)^{n(n-1)/2}], with J_0=J_1=1. Conjecture 1: every coefficient through degree binom(n,3) is strictly positive. Conjecture 2: these coefficients are strictly log-concave at interior indices. Source reports checks n<=44. Conjectures 3–6 concern Hankel total positivity/log-concavity and normalized 2x2 minors; they are not resolved here. Source does not explicitly define J*_n on these slides; do not infer its normalization for a proof of C5/C6.

Dated scope/priority search (2026-12-13): exact title and deformed-binomial-discriminant searches located Sokal's slides and [his research proposal](https://www.ucl.ac.uk/~ucahad0/sokal_EPSRC_research.pdf#page=5), but no resolution of these exact reduced-polynomial claims. The recent Schubr [additive backward heat discriminant claim](https://research.luminaryoddities.org/heat-flow-discriminant-coefficient-positivity/v/1) (2026-12-05) concerns a different deformation/time variable and does not settle this question. Primary PDF text was accessible; screenshot retrieval failed. Literature status is provisional pending independent scoped search. The portfolio search found no matching registered dossier. Do not count this as an original solution.

## Current established author-level results

[Reciprocal factorization and edge theorems (A136)](im-results/reciprocal-boundary-and-edge-theorems-agent136.md): fold degree n to degree floor(n/2). For n=2m,
J_{2m}=B_even,m T_m^2 U_m^2, where B_even,m has strictly positive coefficients via a Gaussian rotation and discrete divided differences, T_m is the classical Touchard–Riordan crossing polynomial, and U_m is an integer polynomial of degree 4 binom(m,3). For n=2m+1,
J_{2m+1}=(2m+1)^3 S_m(2,q) T_m^3 K_odd,m^2, with positive explicit prefactor and residual K_odd,m of degree 2 sum_{j=1}^{m-1}j^2. Both folded polynomials have exact positive shifted/rescaled coefficients given by divided differences on square/triangular integer knots. The Touchard–Riordan identification is classical (Riordan, Math. Comp. 29 (1975), 215–222); the additional even discriminant divisibility and Gaussian rotation reduction are author-level contributions.

Writing T=binom(n,2), N=binom(n,3), the top n-1 coefficients are n^n binom(T+d-1,d) at deficit 0<=d<=min(N,n-2); for n>=4 the two-term formula extends to deficit 2n-5. For n>=8 every deficit d<=min(N,(T-1)/(n^{16/n}-1)) has positive coefficient; strict log-concavity holds in the narrower interior band d+1<=(T-1)/(n^{40/n}-1). A small-q Rouché/implicit-root bound gives positivity in the lower strip n>18d 10^d, and exact first/second coefficient formulas give strict positivity at degrees 1,2 when present and strict log-concavity at degree 1. The wide upper bands grow as n^3/log n. All these are arbitrary-size proofs, not extrapolated tests.

[Exact replay](sims/replay_boundary_and_edges.py) and [Lean arithmetic checks](formal/DiscBoundary.lean). The finite checks do not prove the central coefficient signs.

## Remaining proof obligations

1. C1: establish positivity of the residual U_m and K_odd,m (sufficient, stronger than C1), or directly of their squared products. Seek a positive Gram/Cauchy–Binet formula adapted to multiplicative rather than additive heat; the classical crossing factor and folded degree reduction are natural starting points.
2. C2: extend strict log-concavity from the edges to the entire central interval; ordinary positivity of factors alone is insufficient.
3. Independently reconstruct the factorization, Gaussian identity, root valuations, determinant-norm and coefficient-convolution bounds; search priority for the exact reductions. Keep C3–C6 separate. No original verified record until a full original statement is established and two independent identities accept it.
