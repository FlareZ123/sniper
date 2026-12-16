# Three incoming forks plus an outward path: diagonal nonvanishing

**Theorem.** Let (P_{3,L}) be the tree quiver with three source vertices, each pointing to a common center and to its own private sink, and with an outward directed path of (L\geq1) vertices from the center. Give every vertex mass one. Then the rank-one factor at the diagonal point is nonzero for every prime power (q=p^f) and every rank (n\geq2). Subject to the rank-one residue and pole-free-strip reduction A75, this proves the Conjecture 5.3 pole conclusion for this family.

## Transfer expansion

Put (M=L+7), (r=n-1), and choose (x) with (x^M=q), normalized by \(\nu(x)=1\). Each fork has source and sink weights
[
A=x^{rM-1},\qquad C=x^{-rM-1},\qquad AC=x^{-2}.
]
For a center label (H), one fork contributes
[
F(H)=c_0(AC)^H+c_1A^H,quad
c_0=\frac{-C}{(1-C)(1-AC)},quad
c_1=\frac1{(1-C)(1-A)}.
]
Thus
[
G_{P_{3,L}}=\sum_{j=0}^3\binom3j c_0^{3-j}c_1^jP_j,
quad
P_j=\prod_{i=0}^L(1-\lambda_jZ_i)^{-1},
]
where
[
\lambda_j=x^{j(rM+1)-6},\quad
Z_i=x^{-(i+1)} (i<L),\quad
Z_L=x^{-(L+rM+1)}.
]
This follows from the (L+1) successive nonnegative differences of the center/path labels. All factors used below are nonzero.

Set (D=6L+L(L+1)/2) and (V=V_1=rM+L+11). Direct valuation of (c_0,c_1,P_j) gives
[
\nu(G_0)=V+D+2,\
\nu(G_1)=V,\
\nu(G_2)=V+(r-1)M,\
\nu(G_3)=V+(2r-1)M-1,
]
before the (p)-adic valuations of the integer coefficients (1,3,3,1). The leading coefficients are a unit, (+3), (-3), and a unit, respectively. Also (
u(3)=M/f) when (p=3).

## Rank two

Here (r=1), so (G_1) and (G_2) tie at (V), and their leading coefficients (+3) and (-3) cancel. Let (R=c_1/c_0=x^{M-1}(1-x^2)/(1-x^{M-1})) and (A_j=P_j/P_0).

The (j=1) path denominator list contains (1-x^2), which cancels the (1-x^2) factor in (R). Its next correction is therefore at degree at least three. The (j=2) denominator list also contains (1-x^2), but (R^2) contains its square, leaving one factor (1-x^2). Consequently the first correction from the (j=2) group occurs at valuation (V+2), with coefficient (+3). The (j=3) leading term is a unit at (V+M-1=V+L+6). The (j=0) unit term is at (V+D+2), and
[
D+2-(M-1)=5L+\frac{L(L+1)}2-4>0.
]
All later corrections to the (j=1,2) groups have larger valuation than their degree-two correction.

If (p\ne3), the coefficient (3) is a unit and the degree-two correction is uniquely minimal. If (p=3), the two possible lowest valuations are
[
V+2+M/f\quad\text{and}\quad V+M-1.
]
They tie only if (M/f=M-3=L+4), equivalently (f=(L+7)/(L+4)), which lies strictly between one and two. No positive integer (f) satisfies this. Thus one of these two terms is uniquely minimal, proving nonvanishing.

## Higher rank

Now (r\geq2), so the (j=1) group is uniquely minimal before its coefficient is considered. Its leading coefficient is (+3). If (p\ne3), it is a unit and the result follows.

Suppose (p=3). The first correction to the (j=1) group is at relative degree two, with coefficient (-3): the factor (1-x^2) in (R) does not cancel, since the first (L) path denominator exponents in (P_1) are at least ((r-1)M+2>2). This correction has valuation (V+2+M/f). The (j=2) group starts at (V+(r-1)M+M/f), strictly later, and (j=3) is later still.

The only other possible competitor is the (j=0) unit term at (V+D+2). Equality with the degree-two correction would require (M/f=D). For (L\geq2), (D>M), so this is impossible. For (L=1), (D=7), (M=8), and (8/f=7) has no positive integral solution. Hence the degree-two correction or the (j=0) term is uniquely minimal. Nonvanishing follows.

This completes all characteristics and all ranks for (P_{3,L}). The proof establishes the diagonal rank-one nonvanishing; the local-zeta pole conclusion uses A75 and is conditional on that separate reduction.
