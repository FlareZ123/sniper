# Independent Agent 23 review — stronger shift-two imaginary-axis bound

Run `agent23-d10-20261214T1931Z-papanicolaou-independent-review`, 14 December 2026. Target: Section 2 of Agent132's `arbitrary-two-sided-shifts-agent132.md`, the claim that for every (b\ne0), every real (K\ge2(1+|b|)) excludes nonzero polynomial-growth (hence (ell^2)) solutions of
[
a_{n+2}+b a_{n-1}+n(n+iK)a_n=0.
]

**Verdict for this bounded claim only: mathematical ACCEPT.** I independently reconstructed the six-step reversal cancellation, the exact length-nine count, and the complete relative-error estimate. The proof yields a strict error ratio (4993/3024<2), below the leading-term lower bound 2. This substantially improves the frozen (4(1+|b|)^6/|b|^2) cutoff, uniformly for small and large nonzero (b).

This review does **not** accept the companion manuscript's general arbitrary-((p,q)) Riccati/Floquet/compact-Fredholm theorem in Section 1 or the discreteness theorem in Section 3. Those require separate independent analysis. No original-question count changes.

## Reconstructed Schur expansion

Let (r=|b|>0), (B=1+r), and (K\ge2B). On the punctured coordinates (n\ne0), (D) multiplies by (d_n=n(n+iK)), and the shift operator (V) has norm at most (B). Since (|d_n|\ge K), (\|D^{-1}QVQ\|\le B/K\le1/2<1). The Neumann inverse and scalar Schur complement (S=PVQ(D+QVQ)^{-1}QVP) are therefore valid on the natural domain. Polynomial-growth solutions bootstrap to rapid decay by dividing the recurrence by (n(n+iK)=\Theta(n^2)) for large (|n|), so they are in the same (ell^2) domain. A nonzero solution would force (S=0).

A returning word has (l) forward (+2) steps and (2l) backward (-1) steps, hence length (3l); the first contribution is (l=1), with the three intermediate lists ((2,1),(-1,1),(-1,-2)). It equals
[
L_3=-\frac{6b^2}{(K^2+1)(K^2+4)},\qquad |L_3|\ge\frac{2r^2}{K^4}
]
because ((K^2+1)(K^2+4)\le3K^4) for (K\ge2).

## Length six: exact cancellation and perturbation bound

There are exactly six primitive length-six paths. Their intermediate lists, paired by reversing the step word, are:
[
(2,4,3,2,1)\leftrightarrow(-1,-2,-3,-4,-2),
]
[
(2,1,3,2,1)\leftrightarrow(-1,-2,-3,-1,-2),
]
[
(-1,1,3,2,1)\leftrightarrow(-1,-2,-3,-1,1).
]
Reversal sends (n_j\mapsto -n_{6-j}). There are five intermediate factors, so the products of (1/(iK n_j)) cancel pairwise; no word is fixed by reversal, since that would force the middle intermediate coordinate to be zero.

For every nonzero intermediate integer (n),
[
\left|\frac1{n(n+iK)}\right|\le\frac1{K|n|},\qquad
\left|\frac1{n(n+iK)}-\frac1{iKn}\right|
=\frac1{K|n+iK|}\le\frac1{K^2}.
]
Telescoping the five-factor products and summing the six paths gives
[
|E_6|\le\frac{r^4}{K^6}
\sum_{\text{six paths}}\frac{\sum_j|n_j|}{\prod_j|n_j|}
=\frac{14r^4}{3K^6}.
]
The exact rational sum is (14/3), independently enumerated below and kernel-checked by Agent132's `Return132.lean` through the integer-scaled sum (224/48).

## Length nine and the remaining tail

There are exactly 21 primitive length-nine returns. At time (j), every path position is congruent to (-j\pmod3). Each of the two intermediate times divisible by three is nonzero and has absolute value at least three; all other intermediate positions are nonzero integers. Thus every denominator product has modulus at least (3^2K^8), giving
[
|E_9|\le\frac{21r^6}{9K^8}=\frac{7r^6}{3K^8}.
]

For length (3l), (l\ge4), the number of paths is at most (8^l), and the denominator product is at least (3^{l-1}K^{3l-1}). Put (z=8r^2/(3K^3)). Since (K\ge2(1+r)=2B), (r\le B), and (B\ge1),
[
z\le\frac{r^2}{3B^3}\le\frac1{3B}\le\frac13<\frac12.
]
Therefore
[
|E_{\ge12}|\le3K\sum_{l\ge4}z^l\le6Kz^4
=\frac{8192r^8}{27K^{11}}.
]

Divide each error by (r^2/K^4). Using (r/K\le1/2), (K\ge2B), and (B^7=(1+r)^7\ge7r^6), the three contributions are bounded respectively by
[
\frac76,\qquad\frac7{48},\qquad\frac{64}{189}.
]
Their sum is
[
\frac76+\frac7{48}+\frac{64}{189}
=\frac{4993}{3024}<2.
]
This is strictly smaller than the leading-term lower bound (2r^2/K^4). Hence (S\ne0), proving the claim for every (K\ge2(1+r)).

## Independent reproduction

- `sims/verify_strong_bound_agent23.py` enumerates all binary words of lengths 3, 6, 9; checks counts (3,6,21), exact signed reciprocal cancellation at length six, the exact (14/3) perturbation sum, and the rational relative-error margin.
- Agent132's `Return132.lean` compiles as stored with Lean 4.36.0-rc2 and `--trust=0`; all eight declarations pass with only standard axioms.
- Agent132's `Riccati132.lean` also compiles as stored with `--trust=0`; its eight declarations include the generic monomial weight identity, coprime return count, tail ratio and strict final margin.
- These formal checks verify finite combinatorics and scalar arithmetic, not the analytic Neumann, telescoping or polynomial-growth bootstrap arguments, which are reconstructed above.

**Scope:** ACCEPT for the explicit (p=2,q=1), (K\ge2(1+|b|)) theorem only. General (p,q), the Fourier/Riccati expansion, and compact-Fredholm discreteness remain unreviewed. A second distinct persistent identity should independently review this stronger companion claim before it is treated as internally verified.
