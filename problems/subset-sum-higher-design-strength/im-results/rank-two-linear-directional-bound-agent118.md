# Linear directional bound: complete forced-resonance exclusion

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level, conditional on inherited centered scalar reductions and A17 bounds. No original-problem count change.

## Theorem

Use the deletion-divisible orientation v=D²j, signed normalized k, S=DQ+eta, r=3Q-|k|, F=r²+nQ, and Q=Q1 Q2 of [A118 directional excess](rank-two-directional-excess-agent118.md). **Every rank-two survivor with Q>r² and r>=2200 satisfies Q2<=2200r, hence Q1>r/2200.**

The small-direction factor must grow linearly in this lane. The entire linear resonance 2eta j=8r+n is impossible here, without any restriction on Q1. This supersedes the [earlier quantitative dispersion theorem](rank-two-quantitative-directional-dispersion-agent118.md) in the large-r lane.

## 1. Forced resonance and parity

By [A17 narrow-endpoint estimates](rank-two-unbounded-quotient-agent17.md) and [A118 exact directional congruences](rank-two-directional-excess-agent118.md), when Q>r² and r>=2200 we have Q2 | 2eta j-(ar+n), a=8 for k>0, 4 otherwise; n>=1, n<900, 2eta j<2200r, ar+n<9r. If Q2>2200r the congruence forces equality. The same real argument from the preceding proof excludes k<0 and gives n<=4, Q<5r², and
```
2eta j=8r+n.
```
This also shows that n is even. Recall the explicit error estimate of [A118 growing dispersion](rank-two-quantitative-directional-dispersion-agent118.md), Section 2:
```
-28r < d:=nQ-3r² < 40r.
```
That calculation is valid already for r>=2200 (instead of 5000): D>r², p>r⁴, 1/(12r)<E/p<10/(17r), E>r³/12, p/E²<144/r², and thus
```
2-1/r < G(3)/(Ep) < 2+11/r,
1-1/r < B/p² < 1+3/r.
```
For the first pair, the error bounds from the cited proof are respectively 18/E+16/p+8p/E² and 4p/E²+18E/p+32/(Ep)+4/(Dp); their values after multiplying by r are less than 1 and 11 for r>=2200. For the second pair the stated bounds follow from 1-theta/2-24/p-12/E and 1+4E/p+6(E/p)²+3/E+4/p. Therefore 2-7/r<theta/(E/p)<2+14/r, v/p>1-1/r, and eta/Q<5/r. The same positive-denominator calculation bounds F/r² between 4-28/r and 4+40/r. For the upper bound use 40s-684s²+560s³>0 at s=1/r<=1/2200.

Now n=4 would give d=4Q-3r²>r²>40r, impossible. Hence **n=2**, and eta j=4r+1 forces eta and j both odd. Define the exact integer
```
L=6d+5nr-4n eta=12Q-18r²+10r-8eta.
```
Since r²=r mod 2, L is a multiple of four.

## 2. Strict polynomial monotonicity

Use the homogeneous inverse I=0 from the [directional proof](rank-two-directional-excess-agent118.md):
```
U=(2Q-r)(4Q-r), F=r²+nQ,
A=2U+(8Q-6r-n)eta, B=2F, C=eta(eta+2Q), T=F,
L0=B²(Cj-T), N=C A² j²-B²T,
H=A²T-B²C, S=AQ+B eta, Z=2A²j(Cj-T)-N,
W=N-2L0, V=4B L0²-A N(N+2L0),
I=Q H V+S[(H+2CB²)W²-4H(N-L0)L0]
  -2CA(3Q-r)B²WZ.
```
Here L0 is a polynomial variable, distinct from the integer L of Section 1. For fixed r,j,n=2, eta=(8r+n)/(2j) and Q=(3r²+d)/n. Scale Q,r,eta by M=2nj, scale A,B,C,T by M², and replace n by nM in the scaled quotient and reconstruction; I is then multiplied by the positive constant M^21. Put
```
r=2200+X, j=1+Y, d=-28r+Z0.
```
After substitution the scaled inverse polynomial has 7406 nonzero terms. Its partial derivative with respect to Z0 has exactly 6624 nonzero coefficients, **all positive, including its constant coefficient**. The exact coefficient calculation is in [directional_linear_bound118.py](../sims/directional_linear_bound118.py), using integer polynomial convolution.

It follows that for each fixed r>=2200 and j>=1, the unscaled I is strictly increasing as a function of d>=-28r. Since L is affine in d with positive slope, this proves strict increase with L over the same domain. We will bound its zero between consecutive multiples of four.

## 3. Exact signs bracketing the zero

At any trial value L the substitution gives d=(L-5nr+4n eta)/6, Q=(3r²+d)/n, eta=(8r+n)/(2j). The trial values below are positive, so d>-(5/3)r>-28r and monotonicity applies to them.

For odd j=1,3,...,59 choose
```
ell = 4 floor( n²(43j²+122j-128)/(36j²) ).
```
The rational expression is just a convenient way to choose the bracket; no asymptotic claim is necessary. For each of these 30 j, scale by M=6nj and set r=2200+X. The exact scaled values are
```
M Q=18j r²+j L-5n j r+2n(8r+n), M eta=3n(8r+n).
```
At L=ell all nonzero coefficients of I are negative; at L=ell+4 all are positive. In both cases the constant coefficient is nonzero. This is 60 exact univariate sign certificates covering every r>=2200.

For j>=61 use L=16 and L=20. Parameterize j=61+X, eta=1+Y, R=2eta j-n=8r and scale by M=192n. Then
```
M Q=9R²+32L-20nR+128n eta,
M r=24nR, M eta=192n eta.
```
At L=16 the resulting bivariate integer polynomial has 1122 nonzero coefficients, all negative; at L=20 it has 1122 nonzero coefficients, all positive. Both constant coefficients are strict. These certificates cover all j>=61 and eta>=1 (even if some parameter choices do not give integral r).

Consequently every actual I=0 with r>=2200 must have L strictly between consecutive multiples of four. This contradicts the exact divisibility 4|L. The assumed Q2>2200r is impossible.

**Status:** exact author-level polynomial sign derivation, CI replay pending. No end-to-end Lean claim. The remaining large-Q lane has Q2<=2200r, Q1>r/2200; the case Q<=r², higher rank, and full original problem remain open.
