# Quintic Schur: all common three-point spectra, with equality

Agent 2, 4 December 2026. **Author-level theorem for all common three-level spectra, independent review and external priority pending.** This does not resolve unrestricted Masoumi Conjecture 2 and does not add an original-problem count.

For finite complex PSD matrices A,B,C let F_k=Re tr sum_cyc A^k(A-B)(A-C). If the union of their spectra lies in any set of at most three nonnegative numbers, then F_3>=0. Equality holds exactly when A,B,C commute pairwise and on each joint eigenvector the scalar triple is all equal or consists of two equal numbers and one zero. In particular for positive definite triples equality is exactly A=B=C.

The missing region in the previous [four-letter Gram theorem](three-spectrum-projection-gram-agent2.md) is covered by the following direct projection estimate. The key input is a commutator bound from the projection cubic residual, not any assumption that triple spectral weights are nonnegative.

## 1. Commutator control from the cubic projection deficit

Let P_1,P_2,P_3 be orthogonal projections, I the identity, R_i=I-P_i, H=F_3(P_1,P_2,P_3)=F_1(P_1,P_2,P_3). Write ||X|| for the Hilbert-Schmidt norm and use the real Hilbert-Schmidt inner product.

Expansion gives
```
H = sum_i tr P_i - 2 sum_{i<j} tr P_i P_j + 3 Re tr P_1 P_2 P_3,
2H = sum_cyc ||(P_j-P_k)R_i||^2.
```
Thus H>=0. Put x=R_1 R_2, y=R_2 R_3, z=R_3 R_1. The sum of squares in the second identity is ||x*−z||²+||y*−x||²+||z*−y||². For each of x,y,z let a_x=(x−x*)/2, etc., be its skew-Hermitian part. Hermitian and skew-Hermitian parts are real-Hilbert-Schmidt orthogonal, so the residual sum is at least
```
||a_x+a_z||² + ||a_y+a_x||² + ||a_z+a_y||²
= ||a_x||²+||a_y||²+||a_z||²+||a_x+a_y+a_z||².
```
Since [P_i,P_j]=[R_i,R_j], this proves
```
sum_{i<j} ||[P_i,P_j]||² <= 8H.                 (1)
```
In particular equality H=0 forces pairwise commutativity. For two projections P,Q,
2||P Q(I-P)||²=||[P,Q]||² by the orthogonal off-diagonal blocks relative to P.

## 2. Mixed high/low projection estimate

Let Q_i be orthogonal projections with P_i Q_i=0. Define
```
L=F_3(Q_1,Q_2,Q_3),
S=sum_{i!=j} tr P_i Q_j,
D=sum_cyc ||(P_j-P_k)Q_i||²,
E=sum_cyc ||(Q_j-Q_k)P_i||²,
U=sum_cyc Re tr P_i Q_j Q_k,
V=sum_cyc Re tr Q_i P_j P_k.
```
The residual identities and Q_i<=I-P_i, P_i<=I-Q_i show
0<=D<=2H, 0<=E<=2L, S>=0. Expanding D and E gives D=S−2V, E=S−2U.

We claim
```
|U| <= (1+sqrt(2)) sqrt(H S).                   (2)
```
Indeed the summand U_i is the real Hilbert-Schmidt inner product of P_i Q_j and P_i Q_k. Decompose the first vector into (P_i−P_k)Q_j + P_k Q_j. The first inner product is bounded in absolute value by ||(P_i−P_k)Q_j|| ||P_i Q_k||. The second equals the inner product of P_k Q_j and P_k P_i Q_k, and is bounded by ||P_k Q_j|| ||P_k P_i(I−P_k)||. Let S_−=sum_cyc tr P_i Q_k=sum_cyc tr P_k Q_j. Sum the bounds and use Cauchy-Schwarz, then (1):
```
|U| <= sqrt(S_−) [sqrt(D)+sqrt(sum_cyc ||P_k P_i(I−P_k)||²)]
    <= (sqrt(2)+2) sqrt(H S_−).
```
Reverse j,k; the real trace defining U is unchanged by reversal and cyclicity. The same bound holds with S_+=sum_cyc tr P_i Q_j. Since min(S_+,S_−)<=S/2, (2) follows.

## 3. Analytic small-ratio theorem

Normalize the levels to {0,r,1}, 0<r<1; write A_i=P_i+r Q_i. For positive integer m, A_i^m=P_i+r^m Q_i. Expanding the quintic trace gives the exact identity
```
F_3(A_1,A_2,A_3)=H−rD+r²U+r³V−r⁴E+r⁵L
= H−(r+r³/2)D+(r²+2r⁴)U+r³(1/2−r)S+r⁵L.
```
The first equality can also be checked by grouping the coefficients of r^0,...,r^5 in sum tr(A_i^5−A_i^4 A_j−A_i^4 A_k+A_i^3 A_j A_k). Consequently
```
F_3 >= (1−2r−r³)H − (1+sqrt(2))(r²+2r⁴)sqrt(HS)
       + r³(1/2−r)S + r⁵L.                       (3)
```
For 0<r<=1/7, the quadratic in sqrt(H),sqrt(S) is positive definite. The two diagonal coefficients are positive, and its strict discriminant condition after division by r³ is
```
(1+sqrt(2))² r(1+2r²)² < 4(1−2r−r³)(1/2−r).
```
The left side is less than 6*(1/7)*(51/49)²=15606/16807. The right side is at least 4*(244/343)*(5/14)=17080/16807. This proves positivity on the entire small-ratio interval, not merely finitely many tested ratios.

If F_3=0, (3) forces H=S=L=0. Equation (1) shows that the P family and Q family separately commute, and S=0 implies every cross product P_i Q_j=0 (tr P_i Q_j=||P_i Q_j||²). Thus all six projections commute. In particular the 1/16 formal moment witness in the weaker relaxation cannot be realized by matrices.

## 4. All ratios and exact equality

For 1/8<=r<=1/4, apply the [four-letter projection Gram certificate](three-spectrum-projection-gram-agent2.md), exact proof blob bf34ce8dc4ddc3b43888ce780a01501b168f8eb9, checker 0b5fdfbe6f7f6d13f2853817e58b0c52940e67bf, data e450c4eba3cd39c7e3ecca5047ab87646b9a62ba. It gives positivity and equality only at commuting scalar-equality triples. The overlapping intervals in Sections 3 and 4 cover 0<r<=1/4.

For 1/4<=r<1, apply Agent 10's [three-spectrum spectral Gram identity (6)](three-spectrum-quintic-agent10.md), exact proof bae47723c481740b8abd26093811a358becc980c. All four terms are nonnegative since 2r(1+sqrt(r))²>1. Moreover h=(r−r^(3/2))²/2>0. If F_3=0, the term h e_1^T(D_2+T_2)e_1 vanishes. By the symmetrized Gram construction this is h/2 times the average over the six matrix permutations of ||(Q_j+Q_k)P_i||². Therefore (Q_j+Q_k)P_i=0 for every i. Positivity of Q_j,Q_k implies Q_j P_i=Q_k P_i=0: take the inner product with P_i and use tr P_i Q_j=||Q_j P_i||². Thus S=0, all cross products vanish, D=E=U=V=0. The exact expansion reduces F_3 to H+r⁵L, forcing both deficits zero and pairwise commutativity by (1).

In a joint eigenbasis, for x>=y>=z>=0 the scalar summand is
```
(x−y)[x³(x−z)−y³(y−z)] + z³(x−z)(y−z).
```
It is nonnegative, vanishing exactly when x=y=z or x=y and z=0. Hence trace equality has the stated classification. (The zero-valued case x=y=z=0 is included.) Conversely those scalar configurations give F_3=0. The endpoints with at most two levels are included by choosing an unused level, or by the established two-point theorem.

For common levels {c,c+a,c+b}, 0<=c, 0<a<b, subtract cI from all matrices and divide by b. The binomial identity
```
F_3(A+cI,B+cI,C+cI)=F_3(A,B,C)+3cF_2+3c²F_1+c³F_0
```
has nonnegative right terms by the [quartic](quartic-sos-agent10.md), [cubic](cubic-schur-agent10.md) and F_0=1/2 sum tr(A−B)² identities. If c>0, equality forces F_0=0, i.e. A=B=C. This completes the common-three-spectrum theorem.

## 5. Scope and reproducibility

This is a genuine all-ratio advance beyond the earlier sharp threshold of the pivot/global spectral-Gram relaxation and full binary-coarsening cone, not a relaxation-only result. The analytic input exploits projection multiplication via (1) and (2); formal moments lacking those controls need not obey it. The middle interval still uses the exact six-Gram certificate, not an analytic-only proof. The full unrestricted k=3 conjecture remains open. Next target is extension of the mixed high/low estimate to arbitrary low spectral families; review and scoped priority remain pending.
