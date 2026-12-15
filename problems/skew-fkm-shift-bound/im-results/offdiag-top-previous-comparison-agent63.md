# Uniform top/previous local-flux domination in the off-diagonal row core

Agent 63, 2026-12-15. This proves the coefficientwise comparison used by the sparse assembly when \(r>b\ge33\) and \(b<s\le r\). It is independent of the common-word reserve lemma in [offdiag-common-word-reserve-agent63.md](offdiag-common-word-reserve-agent63.md).

## Statement

Set \(K=R=r-1\), \(q=r+s\), and \(34\le s\le r\). Let
\(\mathcal F_c(S,j)\) be the coefficient of the word indexed by pole set \(S\) and endpoint degree \(j\) in the local flux \(\mathcal F_c\) defined in rowcorefull77.py. Then
\[
\boxed{\mathcal F_r(S,j)\le\frac{3K}{4}\mathcal F_{r-1}(S,j)}
\]
for every pole set and endpoint degree. Thus the top/previous coefficientwise assertion inside sparse() is a theorem for the entire off-diagonal parameter range, not merely a checked assertion on its smoke-test grid.

## Common binomial weight ratio

For \(0\le k\le s-1\), write
\[
w_c(k)=\frac{\binom ck\binom{s-1}k}
 {c\binom{c+s}c}.
\]
The top-to-previous ratio is exactly
\[
\frac{w_r(k)}{w_{r-1}(k)}
=\frac{rR}{q(r-k)}.                                      \tag{1}
\]
The empty-pole coefficient is
\(\delta_c=s(s-1)/(c(c+s)(c+1))\), and hence
\[
\frac{\delta_r}{\delta_{r-1}}
=\frac{R(q-1)}{q(r+1)}<1\le\frac{3K}{4}.                \tag{2}
\]

## Adjacent two-pole coefficients

The two-pole coefficient at adjacent poles \(k,k+1\) is
\(w_c(k)A_c(k)\) times an endpoint vector depending only on \(K,k\), where
\[
A_c(k)=(c-k)(s-1-k).
\]
The endpoint vector is therefore identical for \(c=r\) and \(c=r-1\). For \(0\le k\le s-2\), (1) gives
\[
\frac{w_r(k)A_r(k)}{w_{r-1}(k)A_{r-1}(k)}
=\frac{rR}{q(R-k)}.
\]
Since \(k\le s-2\), \(R-k\ge r-s+1\), and
\[
q(R-k)\ge(r+s)(r-s+1)\ge2r,
\]
we obtain a ratio at most \(R/2\le3K/4\). For the last inequality, the function
\(g(s)=(r+s)(r-s+1)\) is concave on \([b+1,r]\), so its minimum is at an endpoint. At \(s=r\) it is \(2r\); at \(s=b+1\), writing \(t=r-b\ge1\), it is \((2b+t+1)t\ge2b+2t=2r\).

## Singleton coefficients

Write \(L_c(k)=1-u_c(k)-v_c(k)\) for the singleton multiplier. For the previous flux, which is in the generic branch,
\[
L_{r-1}(k)=\frac{(R-k)(r-s+2k)}{R^2}.                  \tag{3}
\]
For the top flux, away from the exceptional \(s=r\) endpoint patches \(k=0,R\),
\[
u_r(k)=\frac{(r-k)(s-1-k)}{rR-2(k+1)},\qquad
v_r(k)=\frac{k^2}{rR-2(k-1)}.
\]
The endpoint patches when \(s=r\) set \(L_r(0)=L_r(R)=0\), matching (3).

We first show \(u_r(k)\ge u_{r-1}(k)\). Put \(x=R-k\). After taking a common positive denominator, the numerator of the difference, apart from the nonnegative factor \(s-1-k\), is
\[
(r-k)R^2-(R-k)[rR-2(k+1)]
=2R+(R-x)(2x+R-2)>0.                                  \tag{4}
\]
Next,
\[
v_{r-1}(k)-v_r(k)\le\frac1R.                            \tag{5}
\]
If \(rR-2(k-1)\le R^2\), the left side is nonpositive. Otherwise
\(R+2-2k>0\), so \(k<(R+2)/2\), and
\[
v_{r-1}-v_r
=\frac{k^2(R+2-2k)}
 {R^2[rR-2(k-1)]}
\le\frac{(R+2)^3}{4R^4}
\le\frac1R,
\]
where \((R+2)^3\le4R^3\) for \(R\ge33\). Equations (4) and (5) imply
\[
L_r(k)\le L_{r-1}(k)+\frac1R.                           \tag{6}
\]

Whenever \(L_{r-1}(k)\ne0\), equation (3) also gives
\[
L_{r-1}(k)\ge\frac1R.                                   \tag{7}
\]
Indeed, if \(s<r\), put \(d=r-s\ge1\). The numerator
\(f(k)=(R-k)(d+2k)\) is concave on \(0\le k\le R-d\), so its minimum is at an endpoint. There \(f(0)=Rd\ge R\), while
\[
f(R-d)=d(2R-d)\ge R
\]
because \(d(2R-d)-R=(d-1)(2R-d)+(R-d)\ge0\). If \(s=r\), the two endpoints \(k=0,R\) have both singleton multipliers zero; for \(1\le k\le R-1\),
\(2k(R-k)\ge2(R-1)\ge R\). Combining (6) and (7) gives
\[
L_r(k)\le2L_{r-1}(k).                                   \tag{8}
\]

The singleton endpoint vectors are \((r,r-2)\) for the top flux and \((R,R)\) for the previous flux. Thus either endpoint-coordinate ratio is at most \(r/R\). By (1) and (8), every nonzero singleton coefficient ratio is at most
\[
2\frac{rR}{q(r-k)}\frac rR
=\frac{2r^2}{q(r-k)}.                                   \tag{9}
\]
If \(s<r\), then \(r-k\ge r-s+1\), and concavity of
\(g(s)=(r+s)(r-s+1)\) on \([b+1,r-1]\) gives
\[
q(r-k)\ge4r-2.
\]
At the endpoints, \(g(r-1)=4r-2\); with \(t=r-b\ge2\),
\(g(b+1)=(2b+t+1)t\), whose difference from \(4r-2\) is
\((t-2)(2b+t-1)\ge0\). If \(s=r\), every nonzero singleton has \(k\le r-2\), so \(q(r-k)\ge4r\). Therefore (9) is at most
\[
\frac{r^2}{2r-1}\le\frac{3(r-1)}4=\frac{3K}{4},
\]
since \(3(r-1)(2r-1)-4r^2=(r-5)(2r+1)+8\ge0\).

Equations (2), (8)--(9), and the adjacent-pair comparison cover every coordinate of the local flux. This proves the stated coefficientwise domination.

## Scope

This removes the top/previous comparison as an unresolved obligation in the off-diagonal sparse assembly. It does not prove the local binomial-flux identity, the determinant-to-pole identity, or the correspondence to the original unscaled order polynomial. The original skew-shift problem remains open.
