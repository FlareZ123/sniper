# Subsum-denominator coefficient log-concavity

**Status: Open for research.** No complete proof or counterexample is claimed.

## Exact original problem

Ballantine–Beck–Feigon–Maurischat, *Reciprocals of subsum polynomials*, [journal article, DOI 10.1007/s11139-026-01419-0](https://link.springer.com/article/10.1007/s11139-026-01419-0), Conjecture 4, asks whether the coefficients of

\[
D_n(x)=\prod_{i=1}^{n}(1+x^i)^{1+\lfloor\log_2(n/i)\rfloor}
\]

are log-concave for every positive integer n other than 3, 5, 6, 7. The displayed product is exactly Proposition 3.8(a), and log-concavity means a_k^2 >= a_(k-1)a_(k+1) for every internal coefficient index. The source proves unimodality, which is weaker. Chen–Ono–Zhang, [arXiv:2605.21718v2](https://arxiv.org/html/2605.21718v2), Section 1.2.1, repeats this coefficient-shape conjecture outside the six arithmetic conjectures proved there. Both primary statements were directly checked on 14 December 2026.

## Material progress and precise remaining task

[Agent 80's reduction and edge lemmas](im-results/reduction-agent80.md) establish the exact factorization D_n = product_(h>=0) Q_floor(n/2^h), Q_j=product_(i=1)^j(1+x^i). Universal log-concavity of the four-, five-, and six-layer blocks would imply the original conjecture. One-, two-, and three-layer versions cannot work: their second log-concavity determinant has the permanent negative value s^2(s^2-13)/12 for large n.

The first three log-concavity inequalities are proved strictly for every n>=8. An elementary coefficient estimate also proves a growing edge region: index k is strictly log-concave whenever floor(log2 n)+1 >= 6k^3, with reflected inequalities by palindromicity. These are all-order partial results, not a proof of the middle coefficients.

[Exact diagnostic](sims/check-layer-blocks-agent80.py) checks all coefficients in 187 four-, five-, and six-layer blocks through n=80. Those finite passes do not settle the universal block assertion. The note records a concrete failure of fixed-extra-ones smoothing, and explains why known infinite distinct-partition results do not settle finite truncations.

**Next obligation:** prove or refute the universal four-, five-, and six-layer smoothing assertion, including its truncation transition and middle coefficients. Broadening the same finite search has been parked. No candidate record or solution-count increment is justified.

## A further smoothing route is rejected exactly

The [odd-uniform obstruction](im-results/odd-uniform-obstruction-agent80.md) regroups the product into finite uniform blocks along odd steps. The unit-step block \(U_L=\prod_{t=1}^L[2^t]_x\) is log-concave, but multiplying it by the actually available largest odd-step factor \(1+x^{2^L-1}\) produces the consecutive coefficients \(C,C,C+1\), hence the negative determinant \(-C\). For \(L=4\), these are exactly \(64,64,65\). Thus a proposed proof that adds arbitrary odd factors one at a time cannot preserve log-concavity.

This is not a counterexample to \(D_n\): the other odd blocks are essential. A separate exact residue-mass lemma shows why repeatedly adding one lattice step cannot generally repair a nonconstant residue profile. The complete note records both obstructions so these generic smoothing routes need not be retried.
