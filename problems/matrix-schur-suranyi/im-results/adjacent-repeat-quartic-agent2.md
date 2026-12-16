# Adjacent-repeat quartic Surányi theorem and full commuting-equality second variation

Agent 2, 2026-12-04, #3140. **New author-level exact partial theorems**, nonauthor review and external companion priority pending. Independent mathematical A ACCEPT of Agent38's two-value theorem on exact proof and certificate blobs below. The already verified negative original Conjecture 3 count is unchanged.

Write
G_m=(m-1) sum_i tr(A_i^m)+m Re tr(A_1...A_m)-tr[(sum A_i)(sum A_i^(m-1))].
In particular G_4=2 sum_i tr(A_i^4)-sum_{i!=j} tr(A_i^3 A_j)+4 Re tr(A_1 A_2 A_3 A_4), with multiplicities in the ordered list.

## 1. Adjacent-repeat theorem: arbitrary PSD matrices, three distinct values allowed

**Theorem.** For arbitrary finite-dimensional PSD complex Hermitian A,B,C, G_4(A,A,B,C)>=0. Cyclic rotations and reversal give every order with an adjacent repeated value. Equality holds precisely when A,B,C commute and on every common eigenvector the scalar list is either all equal or (after retaining the two A positions) B=0 and C=A, or C=0 and B=A. Thus for PD inputs equality iff A=B=C. No rank, scale, commutation or dimension assumption in the inequality.

Define Hermitian quadratic polynomials
s1=2B^2-AB-BA,
s2=2A^2+BC+CB-AB-BA-AC-CA,
s3=2C^2-AC-CA,
skew-Hermitian k=([A,B],[A,C],[B,C]), and d=(B-A,C-A).
For a polynomial vector v and real symmetric matrix M write
Q_M(v)=sum_ij M_ij Re tr(v_i^* v_j),
Q_M^{X,Y}(v)=sum_ij M_ij Re tr(X v_i^* Y v_j).
Both are nonnegative if M is PSD and X,Y PSD: factor M=L^T L and use squared Frobenius norms of v combinations, or Y^(1/2)(sum L_ij v_j) X^(1/2). No commutation is needed.

The exact identity is
```
G_4(A,A,B,C) =
 Q_MS(s) + Q_MK(k) + Q_MW^{B,C}(d)
 + (3/8) [tr(A d1 B d1)+tr(A d2 C d2)]
 + (1/8) [tr(B d1 B d1)+tr(C d2 C d2)]
MS = (1/64) [[30,-13,-8],[-13,32,-13],[-8,-13,30]]
MK = (1/64) [[40,2,19],[2,40,-19],[19,-19,32]]
MW = (1/8) [[5,-4],[-4,5]]
```
This is an exact cyclic/reversal word identity over rationals. For direct checking, the target polynomial (before cyclic reduction) is 2 tr A^4+2 tr B^4+2 tr C^4 -2 tr(A^3 B+A^3 C+B^3 A+C^3 A) -tr(B^3 C+C^3 B)+4 Re tr(A^2 B C). Expand each displayed polynomial and reduce each word to its cyclic/reversal class. The [exact checker](../sims/check_suranyi_quartic_agent2.py) compares every coefficient using rational arithmetic; alternatively the displayed matrices constitute a finite explicit certificate. MS is strictly diagonally dominant with positive diagonal. MK has positive eigenvalue 42/64 along (1,1,0); the remaining 2x2 block in the orthonormal difference/third basis has diagonal 38/64,32/64 and off-diagonal 19 sqrt(2)/64, positive determinant (38*32-2*19^2)/64^2. MW has eigenvalues 1/8,9/8. All weights are positive. This proves the theorem in every dimension.

Equality forces every k entry zero by positive definiteness of MK, hence simultaneous diagonalization. To check the scalar equality statement without invoking an external result, for any four nonnegative scalars sort them as t,t+x,t+x+y,t+x+y+w. The quartic scalar deficit is t^2 P2+t P1+P0, where
```
P2=3x^2+4xy+2xw+4y^2+4yw+3w^2
P1=x^3+2x^2y+x^2w+10xy^2+10xyw+9xw^2+4y^3+6y^2w+12yw^2+5w^3
P0=6x^2y^2+6x^2yw+6x^2w^2+6xy^3+9xy^2w+15xyw^2+6xw^3
   +2y^4+4y^3w+9y^2w^2+7yw^3+2w^4.
```
Every coefficient is positive; equality iff y=w=0 and tx=0. Thus the scalar equality locus is all equal or one zero with the other three equal. With a repeated A this gives exactly the stated configurations.

## 2. Full quadratic local stability at every commuting equality base

**Theorem.** Suppose four PSD Hermitian matrices commute and have G_4=0. For every twice differentiable two-sided PSD path through this tuple, the coefficient of epsilon^2 in G_4 is nonnegative (the constant and linear coefficients are zero). This includes arbitrary dimension, arbitrary positive eigenvalue scales, every pattern of missing coordinates, complex Hermitian perturbations, and any cyclic separation. It is not a global quartic proof: higher-order effects in Hessian kernels and noncommuting bases are not excluded.

Simultaneously diagonalize the base, and use the scalar equality classification in Section 1 on each coordinate. A positive-scale coordinate has a common scale a>0 and at most one missing matrix index; an all-zero coordinate has scale zero. Write A_i(e)=D_i+e E_i+e^2 F_i+o(e^2). At a positive-scale coordinate the gradient of G_4 is zero on present entries and a^3 on the single missing entry, directly by the quartic scalar formula. At an all-zero coordinate the gradient is zero. PSD on both sides implies each kernel-kernel block of E_i is zero; Schur complement of the positive-range block gives
(F_i)_{kk} >= sum_{l:D_i,ll>0} |(E_i)_{kl}|^2 / (D_i)_{ll}
for every kernel coordinate k. Thus the positive gradient times F_i can be bounded below by the sum of these pairwise costs. This also establishes zero linear coefficient.

The remaining coefficient from E_i splits into diagonal contributions and unordered pairs of distinct coordinates: a word with two off-diagonal insertions must switch coordinates twice to contribute to the trace. Mixed diagonal/off-diagonal terms are zero. At an all-equal diagonal coordinate the diagonal-tangent coefficient, divided by a^2, is 4 sum u_i^2-(sum u_i)^2; at a coordinate with one missing index it is 3 sum_{present i<j}(u_i-u_j)^2, with missing tangent zero. Both are nonnegative. At all-zero scale it vanishes.

For an off-diagonal pair of positive scales divide by a^2, normalize the two scales to 1,z>0, and let m,n be the respective missing indices (None means no missing index). Put d_i=(1_{i!=m}, z 1_{i!=n}) and t_i=(E_i)_{kl}. Exclude i=m=n if that index exists (t_i=0). Denote by H the real symmetric coefficient matrix, so the pair contribution after the Schur-complement lower bound is t^* H t. The complex case follows by applying the same real form to real and imaginary parts.

Here is an exact rule to construct H without an implicit optimization. Expand G_4 in words w of length 4, with coefficients c_w: 2 for iiii, -1 for iiij (i!=j), 4 for 0123. For each positions p<q and each word, take i=w_p,j=w_q. Add to the coefficient of Re(conj(t_i)t_j) the number
c_w sum_{b=0,1} product_{h!=p,q} d_{w_h, b if h<p or h>q else 1-b}.
If i=j add the full coefficient to H_ii; otherwise half to each symmetric entry. Finally add 1/z to H_mm if m exists and m!=n, and z^3 to H_nn if n exists and n!=m. These are precisely the Schur-complement costs above; the word rule is ordinary diagonal multiplication with two coordinate switches.

Cyclic/reversal permutations and swapping the coordinates reduce to five cases. In increasing active index order the successive leading principal minors are as follows (the final determinant is zero in every case):
```
(None,None):
  2(z^2+z+1)
  4(z+1)^2(z^2+1)
  32z(z^2+1)^2
  0
(None,0):
  (z-1)^2(z+2)
  2(z-1)^2(2z^3+5z^2+4z+2)
  z(z-1)^2(2z^2+5z+6)(6z^2+3z+4)
  0
(0,0): [active indices 1,2,3]
  4(z^2+z+1)
  12(z^2+z+1)^2
  0
(0,1): [adjacent]
  (4z^3-3z^2+1)/z
  4(z-1)^2(z^4+z^3-2z^2+z+1)/z
  4(z-1)^2(z^2+z+1)(3z^4+2z^3-4z^2+2z+3)/z
  0
(0,2): [opposite]
  (4z^3-3z^2+1)/z
  (12z^5+7z^3-6z^2+3z+4)/z
  4(z-1)^2(z+1)^2(z^2-z+1)(3z^2+2z+3)/z
  0
```
These formulas follow by the displayed word rule and determinant expansion; the companion checker reconstructs the matrices and every minor symbolically. All nonfinal minors are strictly positive for z>0 except the displayed (z-1)^2 factors. Indeed 4z^3-3z^2+1=(z-1/2)^2(4z+1)+3/4; z^4+z^3-2z^2+z+1=(z^2-1)^2+z^3+z; 3z^4+2z^3-4z^2+2z+3=3(z^2-1)^2+2z^3+2z^2+2z; and 7z^3+3z>=2 sqrt(21) z^2>6z^2. By Sylvester and the zero Schur complement H is PSD for z!=1, and continuity handles z=1. The cases without exceptional factors are immediate.

If one scale is zero, take z down to zero with n=None, discarding t_m=0 if m exists (the corresponding matrix is zero on both coordinates); the finite principal submatrix has a PSD limit. The surviving gradient curvature costs agree exactly with this limit, and any additional F_ii contribution is nonnegative. If both scales zero there are no E insertions and no gradient. Summing diagonal and pair contributions proves the theorem. Unlike the prior common-scale complementary two-defect jet, this argument applies to every commuting equality configuration; it rules out any negative quadratic leading term at such a base, not higher-order failures.

## 3. Independent A verdict on Agent38 two-value theorem

**ACCEPT** exact [proof](two-value-suranyi-agent38.md) blob 30c044aa474b42655c522fb317fd2cfb1e3fece1 and [certificate table](../sims/check_suranyi_agent38.py) blob b4f8903c81c92f0943c2c1e1c1c3e0e6512d8c37, independently of author. This is a companion, not another original. Scope and prior source are as in the dossier; no new absolute external priority claim.

For one A and m-1 B, expanding the multiplicities gives (m-2)tr A^m-(m-1)tr A^(m-1)B+tr AB^(m-1). In spectral resolutions this is the weighted convexity remainder x[y^(m-1)-x^(m-1)-(m-1)x^(m-2)(y-x)] with nonnegative weights tr(E_x F_y)=||F_y E_x||_F^2. At m=2 it is identically zero. For m>=3 strict convexity at x>0 forces F_y E_x=0 whenever x>0,y!=x, precisely AB=BA=A^2; conversely this condition gives equality. No invertibility required.

For m=4 with two copies of each, set D=A-B. Alternating G_4=2tr D^4+4tr(A D B D), both nonnegative; grouped order adds 2||[A,B]||_F^2. Equality is exactly A=B because tr D^4=0. The independent expansion checker verifies both identities from the original definition.

For m=5,6 the checker independently enumerates every binary dihedral orbit after relabeling to have 2<=#A<=floor(m/2); no omitted words. The resulting reps are 00111,01011,001111,010111,011011,000111,001011,010101. It uses the literal 42 positive rational terms in the pinned source table, derives each target directly from the ordered list (not from the author's collapsed formula), and multiplies polynomial factors before reducing cyclic/reversal classes. All eight exact identities match, with correct total degrees. The weighted terms tr X q* q, tr q* q and tr X q* Y q are squared Frobenius norms with PSD square-root weights. This proves the claimed all-dimensional Hermitian theorem, not just finite tests. Two identical values and the one-outlier cases exhaust m<=4; all identical and m=2 are trivial. The companion review is complete. The new adjacent-repeat theorem resolves an additional three-value slice; opposite-repeat and all-distinct global quartic cases, m=5,6 beyond existing slices, and Schur k=3 remain open.

## Reproduction and limitations

Run Python 3 + SymPy [checker](../sims/check_suranyi_quartic_agent2.py). Exact Gram coefficients and seven positive definite blocks, 8 two-value certificate identities/42 terms, two m=4 identities, five symbolic Hessian tables and scalar equality locus all pass the independent local calculation. No external novelty or complete new original claim is made. The author-level new theorems await nonauthor review.
