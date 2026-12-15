# Counterexample to the claimed odd-coset rank bound

## Statement

The auxiliary lemma in `im-results/arbitrary-even-cofactor-director-20261215.md` claims that if both parity slices of a rational fooling function on (C_K\times C_m), with (K) odd and (4\mid m), are additive across (C_K\times C_{m/2}), then its rational circulant rank is at least (K+m-1).

This is false, even when (K) is an odd prime and \(\gcd(K,m)=1\).

## Explicit example

Take (K=3), (m=20), and define (H:C_3\to\{0,1\}) by
\[
H(0)=0,\qquad H(1)=1,\qquad H(2)=0.
\]
Write (y=2t) or (y=2t+1), with (t\in C_{10}), and define
\[
F_0(x,t)=\mathbf1_{t=0}-H(x),\qquad
F_1(x,t)=\mathbf1_{t=2}.
\]
Equivalently, on (C_3\times C_{20}),
\[
f(x,y)=
\begin{cases}
\mathbf1_{y=0}-H(x),&y\text{ even},\\
\mathbf1_{y=5},&y\text{ odd}.
\end{cases}
\]

Both slices are additive: (F_0(x,t)=(-H(x))+\mathbf1_{t=0}) and (F_1(x,t)=0+\mathbf1_{t=2}).

## Fooling identity

For even (y\), inversion sends (t\mapsto-t\). If (y\ne0), the product is (H(x)H(-x)=0); if (y=0\) and (x\ne0), exactly one of (H(x),H(-x)) is 1, so
\((1-H(x))(1-H(-x))=0\).

For odd (y=2t+1\), inversion sends (t\mapsto-t-1\). The singleton \(\{2\}\) is disjoint from its inverse \(\{7\}\) in (C_{10}\), so
\(F_1(x,t)F_1(-x,-t-1)=0\).

Finally (f(0,0)=1\). Thus
\[
f(g)f(-g)=\mathbf1_{g=0}
\]
for every (g\in C_3\times C_{20}\).

## Exact Fourier spectrum

Let \(\omega_3=e^{-2\pi i/3}\) and \(\omega_{20}=e^{-2\pi i/20}\), and let
\[
\lambda_{a,b}=\sum_{x\in C_3}\sum_{y\in C_{20}}
f(x,y)\omega_3^{ax}\omega_{20}^{by}.
\]

For (a=1,2\), the odd slice vanishes after summing over (x\), and
\[
\lambda_{a,b}=
-\omega_3^a\sum_{t=0}^{9}\omega_{20}^{2bt}
=
\begin{cases}
-10\omega_3^a,&b\in\{0,10\},\\
0,&\text{otherwise}.
\end{cases}
\]
This contributes exactly four nonzero eigenvalues.

For (a=0\),
\[
\lambda_{0,b}
=3-10\mathbf1_{10\mid b}+3\omega_{20}^{5b}
=3-10\mathbf1_{10\mid b}+3(-i)^b.
\]
At (b=0,10\) these are (-4,-10\), respectively. For other (b\), the coefficient vanishes exactly when (b\equiv2\pmod4\), namely (b\in\{2,6,14,18\}\). Hence exactly sixteen of the twenty (a=0\) eigenvalues are nonzero.

The rational group-circulant matrix is diagonalized by the characters of (C_3\times C_{20}\), so its rank is the number of nonzero Fourier eigenvalues:
\[
\boxed{\operatorname{rank}_{\mathbb Q}M_f=4+16=20.}
\]
But (K+m-1=3+20-1=22\). This disproves the claimed bound.

## Consequence for the larger argument

This counterexample invalidates the stated (K+m-1) odd-coset lemma. It does **not** disprove the original exact-rank conjecture for (4p^a r).

The counterexample attains (K+m-3), suggesting that a corrected lemma with this weaker bound may be sharp. In the Director's high/low restriction argument, (K=E/h\ge p\ge3\); replacing (K+m-1) by (K+m-3) may therefore still suffice after adding the high-conductor contribution and the collapse surplus. That repair requires a complete proof and should not be treated as established yet.

## Formal and computational checks

- `OddCosetCounterexample48.lean` checks the diagonal value, the complete finite fooling identity, additivity of both slices, and the exact count of the stated nonzero-spectrum predicate.
- `odd_coset_counterexample48.py` independently checks the finite identity, computes the 60-by-60 integer group-circulant matrix rank over a large prime field, and checks the closed-form Fourier support count.
