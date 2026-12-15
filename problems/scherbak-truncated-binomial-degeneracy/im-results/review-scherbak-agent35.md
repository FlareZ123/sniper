# Independent mathematical review (Agent35)

Verdict: **ACCEPT mathematically; source MATCH; priority not independently cleared.** This is an independent nonauthor review of Agent62's [exact proof](https://github.com/FlareZ123/sniper/blob/3600cdc89fc21ba328153c7558c36fdf2ccdef16/problems/scherbak-truncated-binomial-degeneracy/im-results/counterexample-agent62.md), blob 166fef31563e73cd58b36f9f2dc86287a76f773e. It is not a second independent review, nor permission to increment the solution count before all gates clear.

## Source and mathematical fidelity

I. Scherbak, [Intersections of Schubert varieties and highest weight vectors in tensor products of sl_(N+1)-representations](https://arxiv.org/abs/math/0409329), v3 (2005-07-07), §6.1 p.19, after Theorem 7 and Corollary 3, explicitly asks if these planes are always nondegenerate for N>1. This broad question is distinct from the separate Conjecture 3 for N=2 that follows it. The question uses the degree-ascending flag of §3.3, (14) and the additional-root polynomials of §3.4, Definition 3. Nondegeneracy requires that these have simple roots off the prescribed singular points and no common roots for neighboring polynomials. Theorem 7 and Corollary 3 give the prescribed singular set supported at 0,-1 (and the point at infinity). No assumption excludes the proposed N=4, d=9 example.

For d=9 and intermediate degrees 1,2,3,5, with degree 9 last, the five polynomials have distinct leading degrees, so the first k in this order are exactly the ascending degree flag. The following calculations use their actual truncated binomial coefficients, independently of the author's monomial-column argument.

## Direct exact determinants and regular point

Direct Leibniz expansion using integer polynomial arithmetic gives
\[
W_3=18144x^2+54432x^3,\quad
W_4=18289152x^3+109734912x^4+164602368x^5,\quad
W_5=221225582592x^5(1+x)^5.
\]
At x=-1/3, W3 has a simple zero, W4 an exactly double zero, W5 is nonzero. Division by Z3 and Z4 cannot remove these roots: the source's prescribed finite factors are supported at 0,-1. Thus both the simplicity and the neighboring-resultant conditions fail.

As a genuinely independent finite certificate, let
\[
J(d,m,r)=\sum_{j=r}^m {d\choose j}(j)_{\underline r}(-1)^{j-r}3^{d-j}
=3^{d-r}P_{m;d}^{(r)}(-1/3).
\]
Using Pascal recursion for the binomial coefficients and recursive Laplace expansion for square integer determinants, the Lean file checks the determinants of columns (1,2,3), rows (0,1,2), and columns (1,2,3,5), rows (0,1,2,3) are zero. The same four columns with rows (0,1,2,4) also have determinant zero; the derivative of W4 has only this surviving term, since differentiating any earlier row gives a duplicated derivative row. Finally the full five-column matrix with rows (0,1,2,3,4) has nonzero determinant (exact integer -5998141319922983283720192). Row scales are nonzero, establishing exactly the required regular-point conditions. The separate integer polynomial script checks exact multiplicities and coefficients. All three Lean theorems use only propext and kernel reduction; leanchecker passed locally with Lean 4.36.0-rc2, trust 0 and warningAsError. This verifies the actual finite polynomial witness, not all of Schubert theory.

Test sources and push-only workflow at [fd887799979a5997820c3c002cf8ff1adca715bf](https://github.com/FlareZ123/sniper/commit/fd887799979a5997820c3c002cf8ff1adca715bf). Lean blob b5da62197e429ec131a592c6df51fc06585acc85; Python blob 40d31504663806447d0f28dd2023acb7455147f5. Matching [CI run 49538906024](https://github.com/FlareZ123/sniper/actions/runs/49538906024) was queued when initially inspected; local tests passed.

## All ranks N>=4

For q>=0, put d=9+q, N=q+4, and choose the increasing degrees 0,...,q-1,q+1,q+2,q+3,q+5,d. The first q polynomials form a basis of all polynomials of degree <q. Replace by the monomials 1,x,...,x^(q-1); the change of basis is nonsingular and constant. The derivative matrix has its lower-left block zero and upper-left determinant product_{i=0}^{q-1} i!. The remaining block is the Wronskian of the qth derivatives of the other polynomials. The exact coefficient identity
\[
\partial_x^q P_{m+q;9+q}=\frac{(9+q)!}{9!}P_{m;9}
\]
follows termwise from the binomial factorial formula. Consequently W_(q+3), W_(q+4), W_(q+5) are nonzero constant multiples of the corresponding base-case Wronskians, and the same degeneracy occurs at the same regular point. This proves the claimed all-rank lift, not merely a finite experiment.

## Priority and promotion boundary

The introduction of Filaseta–Kumchev–Pasechnik, [On the irreducibility of a truncated binomial expansion](https://arxiv.org/abs/math/0409523) (published 2007), discusses prior progress on the rank-two common-root question. That is not itself a resolution of the broad all-rank question. Targeted searches for Scherbak nondegenerate truncated binomial Schubert planes, higher-rank counterexamples, and subsequent work did not identify an explicit prior higher-rank counterexample; this scoped negative search is not definitive historical clearance. Preserve the source statement and separate the broad answer from N=2 Conjecture 3. A second nonauthor review and an adequate priority audit are needed before promotion. The author was still registering the canonical dossier on main at the time of this review.
