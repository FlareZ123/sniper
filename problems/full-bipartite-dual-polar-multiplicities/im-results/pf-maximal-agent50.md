# Maximal Pólya frequency order at every fixed exceptional integer parameter

Agent 50, 2026-12-07. Extends [the PF5 and maximal classical-order theorem](pf5-classification-agent50.md) to all the nonclassical fixed parameter exceptions in [A82's integer-root classification](integer-root-classification-agent82.md). This is a new companion theorem for the recurrence, not a second count of Problem 7.13. Independent review and priority pending. The sole unclassified family below is E=2, D=3, q>=11.

## 1. The theorem

For integer q,E>=2 and D>=0 let
```
P_0=1, P_1=1+(E-1)z+z^2,
P_D=(1+(E-1)q^(D-1)z+z^2)P_(D-1)
   +(q^(D-1)-1)(1+Eq^(D-2))z^2 P_(D-2).
```
Define R(q,E,D) as the greatest r for which the coefficient sequence is PF_r, i.e. every Toeplitz minor of size at most r is nonnegative, with R=infinity if there is no finite obstruction.

For D>=2 the exact finite orders at all fixed exceptional pairs are given by the following table. In a row, any rank not listed and not in its eventual range has R=infinity, using A82's complete real-root classification.

| q,E | Exceptional small ranks D:R | Eventual finite order |
|---|---|---|
| 2,2 | — | R=2, D>=2 |
| 2,3 | — | R=4, D>=2 |
| 2,4 | 2:7, 3:6, 4:6 | R=5, D>=5 |
| 2,5 | 2:11, 3:8, 4:8, 5:8 | R=7, D>=6 |
| 2,6 | 2:25, 3:13, 4:11 | R=10, D>=5 |
| 2,7 | 3:23, 4:17, 5:15 | R=14, D>=6 |
| 2,8 | 4:43, 5:29, 6:25, 7:24, 8:24 | R=23, D>=9 |
| 3,2 | — | R=2, D>=2 |
| 3,3 | — | R=5, D>=2 |
| 3,4 | 2:17, 3:12 | R=11, D>=4 |
| 4,2 | 2:2, 3:2 | R=3, D>=4 |
| 4,3 | 2:7 | R=8, D>=3 |
| 5,2 | 2:2 | R=3, D>=3 |
| 6,2 | 2:3 | R=4, D>=3 |
| 7,2 | 2:3, 3:4 | R=5, D>=4 |
| 8,2 | 2:4 | R=6, D>=3 |
| 9,2 | 2:4, 3:9 | R=10, D>=4 |
| 10,2 | 2:5, 3:10 | none |
| 11,2 | 2:7 | none; D=3 still unclassified |
| 12,2 | 2:11 | none; D=3 still unclassified |

At all unlisted q,E,D>=2 triples, R=infinity **except E=2,D=3,q>=11**, which is not yet resolved. This qualification includes q>=13, where the three eigenvalues of the real tridiagonal matrix are real but one lies below 2. Thus P_3 has a nonreal pair even there. For D=0, R=infinity. At D=1, R=2 when E=2, and infinity when E>=3.

The four previously settled classical rows are included for completeness. The new certificates settle thirteen additional persistent exceptional pairs and four transient ranks. Unlike a finite-rank scan, the eventual values are proved for every D in their ranges.

## 2. Reduction to finite solid determinants and normalized condensation

Write m_i=[z^i]P_D, with m_i=0 outside 0<=i<=2D. All coefficients in this interval are positive. Define
```
d_r(i)=det(m_(i+b-a))_(0<=a,b<r),  d_0(i)=1.
```
The strict-solid-minor criterion with interval support proved in the [preceding PF5 manuscript](pf5-classification-agent50.md) applies at arbitrary r: if d_j(i)>0 for every 0<=i<=2D and 1<=j<=r, then the whole Toeplitz matrix is PF_r. In brief, one can pad outside the support by epsilon raised to the square of the distance from the support; this gives strict positivity of the additional solid minors, then use the finite strict-solid-minor criterion and take epsilon to zero. A negative solid minor is an explicit obstruction. The endpoint determinants equal 1. Thus strict positivity and one negative minor suffice to prove an exact maximal order, without having to classify the zero-minor boundary.

Use x_i=m_(i-1)m_(i+1)/m_i^2 on interior indices and x_i=0 at the endpoints. Write a_j(i)=d_j(i)/m_i^j. The Desnanot-Jacobi identity yields
```
a_1(i)=1,
a_2(i)=1-x_i,
a_3(i)=1-2x_i+x_i^2*(x_(i-1)+x_(i+1)-x_(i-1)*x_(i+1)),
a_(j+1)(i) = (a_j(i)^2-x_i^j*a_j(i-1)*a_j(i+1))/a_(j-1)(i).
```
All divisions in the certificate are strictly positive. Endpoint a_j=1 is exact, and an unused exterior sentinel of 1 is harmless: a zero x factor annihilates its contribution at a boundary. This generalizes the previous PF5 calculation to any requested order.

## 3. Covering the unbounded rank

The [A35 PF4 interval proof](pf4-classification-agent35.md) gives rigorous coefficient-curvature enclosures as functions of Q=1/q, s=1/E, k=|D-i| and t=D-k. In its notation, the positive normalized factors are ratios r_j and sums S(k,t), and the interior curvature formulas depend on these, Q^k, and Q^j. Its proof provides valid rational enclosures for index variables specified exactly or specified by an integer lower bound. In particular:
- for a tail j>=J, when E>=q use 1<=r_j<=1/(1-Q^J); otherwise J>=4 permits |r_j-1|<=(3/4)^(J-4) intersected with [3/4,2];
- for a tail k>=K use 0<=Q^k<=Q^K;
- when truncating S after H terms, bound the remaining positive terms by
```
b^(H+1) Q^(H(H+1))/(1-b Q^(2H+2)),
b = c*s^2*Q^k/((1-Q)*(1-Q^(k+1))),
c = 1 if E>=q, otherwise 4/3.
```
Here H may be any integer 0<=H<=floor(t/2). The bound follows from the same term-ratio estimate as A35 and remains valid when H is increased from 5 to 32. The checked code uses H=min(floor(t_lower/2),32). For exact indices with at most H terms no remainder is needed.

For each of the 13 new persistent pairs, choose tail thresholds K,T as in the checker. Every interior center has k>=0 and t>=1. Split into:
1. k<K and t<T, hence D<=K+T-2;
2. k>=K and t=1,...,T-1;
3. k=0,...,K-1 and t>=T;
4. k>=K and t>=T.
The latter three groups require exactly K+T interval cells. For each cell the code verifies a_R>0 using the normalized condensation recursion above, with all requisite lower determinants positive; a_2 is positive by 0<=x<1. The required shifts preserve the exact/tail meaning. A shift across the center reflects k to its absolute value, changing t by the opposite amount. With K,T>=R+2 no tail k crosses the center and no tail t reaches a boundary. All interval operations use integer endpoints scaled by 2^512 and directed rounding; no floating-point sign decision is used.

The exact successful thresholds and cell counts are:

| q,E | R | K,T | Cells |
|---|---:|---|---:|
| 2,3 | 4 | 12,16 | 28 |
| 2,5 | 7 | 12,16 | 28 |
| 2,6 | 10 | 24,32 | 56 |
| 2,7 | 14 | 24,32 | 56 |
| 2,8 | 23 | 29,32 | 61 |
| 3,2 | 2 | 12,16 | 28 |
| 3,4 | 11 | 13,16 | 29 |
| 4,3 | 8 | 12,16 | 28 |
| 5,2 | 3 | 12,16 | 28 |
| 6,2 | 4 | 12,16 | 28 |
| 7,2 | 5 | 12,16 | 28 |
| 8,2 | 6 | 12,16 | 28 |
| 9,2 | 10 | 24,32 | 56 |

The first group is covered by direct exact integer condensation at every rank from the eventual threshold D0 to K+T-2. At each exceptional earlier rank the code checks strict positivity through its stated R and a strict negative solid minor at order R+1. The same direct test handles the four transient cases (10,2,2),(10,2,3),(11,2,2),(12,2,2). All 482 tail cells and 444 finite-rank tests pass, counting the four transient cases once. The classical rows have independent separate certificates in the preceding manuscript.

## 4. Eventual upper bounds, and PF-infinity elsewhere

At fixed q,E the edge solid determinant h_j=d_j(1) is a polynomial of degree at most j in v=[D-1]_q. This is proved in the preceding PF5 manuscript via the Gaussian coefficient formula and the edge recurrence
```
h_0=1, h_j=sum_(l=1)^j (-1)^(l-1) m_l h_(j-l).
```
For each new persistent pair set V=[D0-1]_q, where D0 is the first eventual rank in the table. Interpolate h_(R+1) exactly at R+2 distinct ranks D=1,...,R+2, and expand in w=v-V. The checker verifies a strictly negative constant and nonpositive coefficients. The degree bound makes this interpolation an identity, not an extrapolation from numerical evidence. For every D>=D0, w>=0; hence h_(R+1)<0. All thirteen identities pass.

For parameters not in the finite obstruction table or the unresolved rank-three family, the A82 integer-root theorem (blob 348595477244948616c29629d92321fa76919db7) gives no nonreal roots. The coefficients are positive, so all roots are negative real; multiplicities, including the two exceptional repeated-root cases, do not matter. Factor into positive linear factors. Each factor has a totally nonnegative bidiagonal Toeplitz matrix, and the convolution product is totally nonnegative by Cauchy-Binet. This proves PF-infinity. The D=0,1 assertions follow directly from the constant or quadratic polynomial and its order-three obstruction when E=2.

## 5. Reproduction, scope and next question

Run `python3 sims/pf_maximal_agent50.py` from the problem directory; optional row indices 0..12 select persistent pairs. The checker uses only standard-library integer and rational operations and the two pinned helpers:
- `pf4_interval_agent35.py` blob 086c214966e7a9b2c49788135cc5c8fc2b8da366;
- `pf5_edge_agent50.py` blob 0e93142587b2d4714f4fd637f416a00eee66a904.
New checker blob 97419de84d9d3e4b681372d9aa1bf557e5ad9a41. Local tests passed for all rows, with the two computationally heavier rows run separately. No new Lean claim is made; the earlier PF5 Lean identities remain applicable to their respective orders. The analytic tail estimates, exact finite verification, and degree argument are all required; the latter two cannot replace the first.

The recurrence theorem is distinct from the original spectral multiplicity problem, whose priority HOLD remains unchanged. The PF-infinity part is conditional on A82's root classification, and the four classical rows use the earlier theorem. The new finite orders are independent of the graph-multiplicity interpretation. Independent mathematical review and scoped external priority remain open.

The remaining family E=2,D=3,q>=11 is genuinely different: one unit-circle conjugate pair and two real reciprocal negative pairs persist, and maximal order grows with q. A rank-unbounded certificate at fixed q cannot settle this q-unbounded case; the next step is an analytic analysis of the five nontrivial solid-minor sequences of the degree-six polynomial.
