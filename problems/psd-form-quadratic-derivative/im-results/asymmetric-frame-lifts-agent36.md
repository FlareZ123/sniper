# Asymmetric frame lifts and the complete nine-dimensional ternary-block exclusion

Agent36, 2026-12-06. Author-level analytic result for [#4087](https://github.com/FlareZ123/sniper/issues/4087); follow-up to the [angular/block-cost manuscript](angular-moment-block-cost-agent36.md). No new original-problem count. The unrestricted minimum sextic obstruction dimension remains in [6,9].

## 1. Main statements

Use the positive even-power cone C_(2d), the apolar pairing, and normalized quartic moment coordinates of the preceding manuscript. In a directional span of dimension r write
```
q = sum_i w_i l_i^4,   S = sum_i w_i l_i^6,
l_i(x) = v_i dot x,    |v_i| = 1,   w_i > 0,
sum_i w_i v_i v_i^T = I_r,   sum_i w_i = r,   R = |x|^2.
```
A reserve alpha means qR-alpha S belongs to C_6. The choice of representing unit-direction measure of q matters.

**Theorem A (frame certificate).** Let N be the number of positive atoms in a normalized finite representation, k=N-r, and w_* = min_i w_i. For any t>=0, the representation has reserve alpha whenever, for every i,
```
15 alpha <= (t-4)^2 w_i - r - t^2 + (8-2k)t.      (1)
```
In particular if 0<=k<=4, t=4-k gives reserve
```
alpha = ((4-k)^2-r+k^2 w_*)/15.
```
In codimension one this gives (9-r+w_*)/15, with the *fixed ordinary norm-square* multiplier; positivity is not based on choosing a different multiplier for each representation. A negative numerical lower bound on alpha has no positive-reserve implication. A separate spectral-coherence version in Section 3 can outperform the codimension estimate.

**Theorem B (all normalized ternary quartic moments).** Every q in C_4(R^3) satisfying Delta q=12 R has a unit-direction normalized representation with **reserve alpha=2/5**. This improves the previous 1/3 reserve, whose sharpness applies only to the shared rotationally symmetric one-atom construction. No SOS assumption on a sextic tested against the lift is needed.

**Corollary C (all small-block configurations).** If a positive fourth-moment symbol is supported on a direct sum of subspaces of dimensions 1,2,3, put them orthogonal and normalize each block by an invertible linear change. Let m be their total dimension, T the number of ternary blocks. Then
```
3m+7T <= 48
```
suffices for a positive definite quadratic multiplier on the directional span into C_6. In particular **every such symbol through dimension nine, including the formerly unresolved 3+3+3 case, is excluded as an NSD separator for a PD sextic.** In common normalized coordinates the ordinary R works for every such block configuration with m<=9, and therefore for every conic combination of them (possibly different orthogonal decompositions). This is a restriction on the dual moment, not on the primal polynomial or its symmetry. The unrestricted [6,9] interval is not improved by this theorem.

## 2. Asymmetric binary certificates and frame relations

A degree-six binary form expressed as
```
F(a,b)=d a^6+6 h a^5 b+15 a^4 b^2+15 a^2 b^4+6 h a b^5+e b^6
```
lies in C_6(R^2) whenever its middle moment matrix
```
      d h 1 0
      h 1 0 1
      1 0 1 h
      0 1 h e
```
is PSD. Indeed pairing F with a squared cubic in the ordered monomial basis a^3,a^2b,ab^2,b^3 gives 6! times this quadratic form. Every nonnegative real homogeneous binary sextic is a sum of squares of real cubics: factor it over C, real factors have even multiplicity, pair conjugate factors, and write the resulting product as a nonnegative constant times |g|^2 with g a homogeneous complex cubic. Thus positivity on squares gives positivity on every nonnegative binary sextic, and by the closed-cone bipolar theorem it belongs to C_6. Substitution of any two linear forms for a,b preserves membership in the positive-power cone even if they are linearly dependent.

Set d=1+h^2+A and e=1+h^2+B. The quadratic form of the displayed matrix on (X,Y,Z,U) is exactly
```
(Y+hX+U)^2 + (Z+X+hU)^2 + A X^2 -4h XU + B U^2.
```
It is PSD if A,B>=0 and AB>=4h^2. In the rank-one complement case h=t ab, A=2t b^2, B=2t a^2 for t>=0, the last three terms are simply 2t(bX-aU)^2 (the letters a,b here denote scalar parameters). These are genuine binary moment certificates; the asymmetry in odd monomials is allowed and essential.

Now define the r by N matrix V with columns sqrt(w_i) v_i, and the complementary projection H=I_N-V^T V. Because VV^T=I_r, H^2=H=H^T, VH=0, rank H=k, H_ii=1-w_i, tr H=k. In particular 0<w_i<=1. For i≠j put
```
h_ij = t H_ij/sqrt(w_i w_j) = -t (v_i dot v_j),
A_ij = 2t H_jj/w_j,
d_ij = 1+h_ij^2 + A_ij.
```
Since H is PSD, H_ij^2<=H_ii H_jj, so A_ij A_ji>=4h_ij^2. In the preceding binary formula use h=h_ij, d=d_ij, e=d_ji. Every F_ij(l_i,l_j) is in C_6; hence so is
```
T = (1/15) sum_{i<j} w_i w_j F_ij(l_i,l_j).
```
The even mixed terms of T are exactly the ordered cross terms of qR, since R=sum w_i l_i^2. For the odd term with fifth power l_i^5,
```
sum_{j≠i} w_j h_ij l_j
  = t/sqrt(w_i) sum_{j≠i} H_ij sqrt(w_j) l_j
  = -t H_ii l_i.
```
This uses the actual linear relations VH=0. Thus the odd terms, summed over all pairs, contribute only a *negative* diagonal pure-power correction -(6t/15)w_i H_ii l_i^6 at index i. The pure diagonal terms have coefficient (w_i/15) sum_{j≠i} w_j d_ij. The elementary projection identities give
```
sum_{j≠i} w_j         = r-w_i,
sum_{j≠i} w_j h_ij^2  = (t^2/w_i)(H_ii-H_ii^2)
                       = t^2(1-w_i),
sum_{j≠i} w_j A_ij    = 2t(k-1+w_i).
```
Consequently the exact identity, including all odd cancellation, is
```
qR - alpha S =
  T + sum_i (w_i/15) [(t-4)^2 w_i-r-t^2+(8-2k)t-15 alpha] l_i^6.     (2)
```
This proves (1) without any assumption of equal weights, equal pair correlations, generic linear dependence, or sign pattern. Substitution t=4-k is permitted for k<=4 and gives the asserted residual k^2 w_i+(4-k)^2-r-15 alpha. If k=0, all w_i=1, H=0 and the result recovers the orthogonal-axis reserve (16-r)/15; if k=1 it gives (9-r+w_*)/15. The result also holds for repeated directions, although combining them may improve the atom count.

## 3. Spectral-coherence refinement

Keep h_ij but allocate the Schur-complement budget adaptively. Suppose L>=0 and positive numbers u_i satisfy
```
sum_{j≠i} |v_i dot v_j| u_j <= L u_i.
```
Set A_ij=2t |v_i dot v_j| (w_i/w_j)(u_j/u_i). Then A_ij A_ji=4h_ij^2, so the binary certificates remain PSD. Now sum w_j A_ij<=2t L w_i. The identical expansion gives a sufficient bound
```
15 alpha <= 9-r-(t-3)^2 + ((t-3)^2+7-2tL) w_i
```
for every i. One can choose L arbitrarily above the spectral radius of the real symmetric nonnegative matrix with zero diagonal and off-diagonal entries |v_i dot v_j|: for L>rho use u=(L I-B)^(-1) 1, positive by the convergent nonnegative Neumann series. Taking L down to rho uses closedness of C_6. Thus one may optimize the displayed bound over t>=0. For example L<=7/6 and t=3 give reserve (9-r)/15 independent of the smallest weight. This is separate from the earlier symmetric-pair weight threshold and independent of the codimension estimate.

## 4. Proof of the ternary theorem

We include the extreme-point reduction explicitly because the six-moment representation is part of the conclusion, not fixed in advance.

For a ternary quartic symbol q, use its 6 by 6 middle moment (catalecticant) matrix M(q) in any degree-two monomial basis, with entries the apolar pairings of q with products of quadratic monomials, divided by 4!. The map q -> M(q) is linear and injective (products span all quartic monomials); its range has dimension 15 in the 21-dimensional space of symmetric 6 by 6 matrices. Hilbert's theorem on ternary quartics says every PSD ternary quartic is a sum of quadratic squares, so by closed-cone duality q belongs to C_4 iff M(q) is PSD. We use exactly this classical result, not an analogous assertion in four or more variables. References: Pfister–Scheiderer, *An elementary proof of Hilbert's theorem on ternary quartics*, J. Algebra 371 (2012), 1–25, [DOI link](https://doi.org/10.1016/j.jalgebra.2012.07.042); also Reznick, *Sums of Even Powers of Real Linear Forms*, Mem. AMS 96 (1992), no. 463, Chapters 5–7, [DOI](https://doi.org/10.1090/memo/0463). Only Hilbert's classical equality of cones is needed here.

Let K={q in C_4(R^3): Delta q=12 R}. It is compact convex: in any unit-direction representation Delta q=12 sum w_i l_i^2, so the constraint fixes the covariance and mass 3, and K is closed in the compact convex hull of unit-direction fourth powers scaled by 3. In the matrix realization there are at most 12 independent affine constraints: six for the Hankel subspace and six for the coefficients of Delta q=12 R. An extreme point of K must have matrix rank <=4. To see this, if rank s>=5 the symmetric matrices supported on its image form a space of dimension s(s+1)/2>=15>12. A nonzero perturbation satisfying all homogeneous linear constraints exists; for sufficiently small ± multiples the rank-s positive definite block remains PSD, contradicting extremality.

For such an extreme q, at least two linearly independent real quadratics Q1,Q2 lie in ker M(q). In any positive unit-direction representation, Q1,Q2 both vanish at each supporting projective point because their squared evaluations have zero pairing. If they share no nonconstant complex factor, their projective intersection has at most four points by the degree-two case of Bezout's theorem (counting multiplicities only increases the bound). Then q has a positive representation on at most four lines, combining collinear unit directions since even powers agree up to sign.

If they share a factor, their independence implies a common linear factor. A nonreal common linear factor would imply its distinct conjugate also common, hence proportional quadratics, impossible; a real factor can thus be chosen. Write Q1=L L1,Q2=L L2 with L1,L2 independent real linear forms. Their simultaneous real zeros lie in the plane L=0 and the line L1=L2=0. All the mass in the plane yields a binary quartic positive-power symbol. This binary symbol admits a representation of length <=3: its 3 by 3 degree-two moment matrix is PSD, the binary quartic PSD cone is SOS by the same complex factorization argument, and if the matrix is singular its support lies among the at most two projective zeros of a nonzero binary quadratic in its kernel. If positive definite, subtract a maximal positive multiple of any unit-direction fourth power while keeping the moment matrix PSD; the maximum exists, is positive and finite by the trace bound, and the remaining matrix is singular. Restoring the subtracted power gives at most three atoms. After adding at most one atom for the extra line, q therefore again admits a representation of length <=4. The reduction preserves the actual polynomial q and consequently its covariance and mass. In both cases directional span is three since Delta q=12R. Thus N is either 3 or 4.

For an extreme q, apply Theorem A: if N=3 the orthogonal reserve is 13/15; if N=4, k=1 and reserve is (6+w_*)/15>=2/5. Every q in K is a finite convex combination of extreme points (finite-dimensional compact-convex extreme-point theorem). Choose the indicated representation for each summand, take the weighted union of the measures, and call its sixth symbol S. The fourth symbol and covariance are correct by linearity; the reserve inequality qR-(2/5)S in C_6 follows from convexity. This proves Theorem B. In particular there is no assertion that an arbitrary prescribed normalized sixth symbol S has the stronger reserve; the representation may have to be changed. The weaker equatorial 1/3 reserve remains useful when the measure is fixed.

## 5. Improved block costs

In dimension one the reserve is 1, in dimension two 14/15 by the preceding manuscript's orthogonal-pair symmetrization, and by Theorem B in dimension three it is 2/5. The general pair-budget theorem of that manuscript states that normalized orthogonal blocks with dimensions r_i and reserves alpha_i admit a positive definite block-diagonal multiplier when
```
sum_i r_i/(r_i+15 alpha_i) <= 1.
```
The new costs are 1/16, 2/16, 1/3. With n1,n2,T blocks of dimensions 1,2,3, their sum equals (3m+7T)/48 where m=n1+2n2+3T. If m<=9, then 3m+7T<=3m+7m/3<=48. Moreover all blocks have r_i+15 alpha_i>=9 (respectively 16,16,9), so when m<=9 the *same* norm-square R satisfies every pure budget. Thus the claim holds for every mixture of such normalized full-span configurations, without requiring the same block decomposition. The proof of exclusion is the apolar pairing: if q(D)P were NSD for a PD sextic P then the nonzero C_6 symbol qA would pair nonpositively with P by A(D)q(D)P, a contradiction to strict positivity on every nonzero positive sixth moment. A multiplier on a proper directional span is extended by zero as a PSD quadratic symbol on the ambient space for this argument; no claim that an arbitrary positive augmentation outside the span preserves C_6 membership.

## 6. Reproduction, scope and remaining gap

[Lean scalar core](../sims/AsymmetricFrameAgent36.lean) exact blob `6484e818c11ba635fa7d4f658264fba158422419` locally kernel-checks 14 named theorems under Lean 4.36.0-rc2 with import Std, only propext, Classical.choice and Quot.sound. It checks the binary Hankel square identities and rank-one PSD certificate, Schur determinant, exact pure budgets (including arbitrary complement rank and spectral-coherence bound), the extreme rank-five dimension obstruction, and refined block costs. Real cone duality, Hilbert's theorem, compactness, projective intersections and linear algebra are written arguments, not an end-to-end formalization. No numerical optimization is used in the proof. The motivating numerical LPs suggested improved reserve, but were finite-grid lower estimates only and are unnecessary.

The earlier angular theorem gave m+3T<=16 and all direct ternary-block configurations through eight dimensions. The present result supersedes that bound and excludes 3+3+3. It remains consistent with A12's unrestricted nine-dimensional construction, whose moment support is not of this type. It does not settle the unrestricted cases m=6,7,8 or prove all ternary q admit a reserve greater than 2/5; the four-vector identity is not claimed sharp. Related classical moment/catalecticant theory is credited; scoped literature searches on even-power cone multipliers and ternary quartics found no matching asymmetric-frame certificate but do not constitute exhaustive priority. Independent review requested. No change to verified-original count.
