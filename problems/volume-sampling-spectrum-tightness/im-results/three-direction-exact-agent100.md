# Exact three-direction rank-two extremum in every finite dimension (Agent 100)

**Status:** author-level rigorous companion theorem, independent review and external priority pending. The unrestricted real rank-two finite-n optimum is not proved here. No new original-problem count. This continues #4218, [Fornace Problem 4.7](../README.md), and proves that A88's adjusted balanced three-line candidate is globally optimal over *all frames with at most three positive projective directions*, without any large-n threshold, arbitrary real contrast and arbitrary row multiplicities. A61's exploratory n=5 moment route is not used. The missing global step is now specifically to exclude a better frame with four or more distinct positive projective directions.

## 1. Statement

Let n>=3, t>0, q=2/n, s=t/q. For a real n-by-2 matrix V with V^T V=I, let P=VV^T and
\[
  \eta(V)=\max_{i<j}\frac{1}{q\,\mathrm{tr}((tI_2+P[\{i,j\}])^{-1})}.
\]
Suppose the nonzero rows of V lie on at most three unoriented lines. Put M=floor((n+1)/3), L=n-2M, r=L/n, m=M/n. For a in (0,1/2), define
\[
 x=a/r,\quad y=(1-a)/(2m),\quad D=a/(4rm),\quad E=(1-2a)/(4m^2).
\]
There is a unique a_* in (0,1/2) solving
\[
 F(a)=s^2(x-y)+D(2s+2y)-E(2s+x+y)=0.
\]
Then the minimum of eta(V) in the stated class is
\[
 \eta_*=\frac{s^2+s(x+y)+D}{2s+x+y}\bigg|_{a=a_*}.
\]
Every minimizer has exactly three lines, multiplicities (L,M,M) up to permutation, normalized squared row norms x,y,y, and doubled directions 1,z,conj(z) with Re(z)=-a_*/(1-a_*), up to a common orthogonal transformation and row signs. In particular no minimizer in the class has a zero row. The same candidate and formula appeared in [A88's frozen large-n theorem](planar-sharp-large-n-agent88.md), blob fa6c20477c6b6e7670f4898faf238e2b79b8fec7. Here the multiplicity-selection and global-within-stratum proof are new.

## 2. Normalization and construction

Write each nonzero row as sqrt(q x_i)(cos(theta_i),sin(theta_i)), and z_i=exp(2i theta_i). Parseval is exactly sum x_i=n and sum x_i z_i=0. Put d_ij=(1-Re(z_i conj(z_j)))/2. Direct two-by-two inversion yields
\[
 \eta_{ij}=\frac{s^2+s(x_i+x_j)+x_ix_j d_{ij}}{2s+x_i+x_j}.
\]
For fixed d in [0,1], this is strictly increasing in either row weight (s>0): the derivative numerator in x is s^2+2syd+y^2d>0. If positive directions have counts l_i and weighted masses p_i=(1/n)sum_{group i}x_j, replacing all weights in a group by their mean preserves both Parseval identities and cannot increase the maximum pair reciprocal on cross-group pairs. Indeed choose a row of at least the mean in each of two groups. For three distinct directions with positive masses, centering implies 0<p_i<1/2, sum p_i=1, and
\[
  d_{ij}=\frac{1-2p_k}{4p_ip_j}
\]
by squaring p_i z_i+p_j z_j=-p_k z_k.

For balanced counts, choose masses a,(1-a)/2,(1-a)/2 and doubled directions 1,z,conj(z) as above. The normalized determinants of the two kinds of cross pair are D,E, and their reciprocal traces eta01 and eta12 coincide iff F=0. For every n>=3, r<=1/2. eta01 strictly increases in a: its derivative numerator is s^2(1/r-1/(2m))+D'(2s+1/(2m))>0. eta12 strictly decreases: its derivative numerator is -s^2/m-s/m^2-1/(4m^3)<0. At a=0, eta01<eta12; at a=1/2, x>=y and eta01>eta12. These endpoint comparisons use strict monotonicity of the zero-determinant ratio in the pair trace. Thus a_* exists uniquely, and this crossing minimizes the maximum of the two cross ratios.

Within-line pairs cannot dominate: F(r)=(s+1)(3r-1)/(1-r)^2. If r>=1/3, a_*<=r, so y>=x and the y,y cross pair strictly dominates all within-line pairs. If r<1/3, a_*>r, x>y, and
\[
 D(2s+2x)-s^2(x-y)=(2D-E)(2s+x+y)>0,
\]
because 2D>E iff a_*>r/(1+r). This is exactly the cross-multiplied strict inequality eta01>eta(x,x,0). Hence the construction's actual maximum is eta_*.

Fix A=eta_*-s, B=2s eta_*-s^2 and b=2A+B. We will use B>0, 3/4<=b<1. Positivity of B follows from eta_*>s/2, directly from the numerator with positive row weights. To show b>=3/4, take the normalized weights p_i=x_i/n of the constructed full-support frame, h_i=1/x_i and M_z=sum p_i z_i z_i^T (unit vectors in R^2). The ordered pair law Q_ij=p_i p_j(1-z_i dot z_j) has marginals p by centering, hence E_Q(h_i+h_j)=2, E_Q(h_i h_j)=1-|sum p_i h_i z_i|^2<=1. Also E_Q d=(1+tr(M_z^2))/2>=3/4 since M_z is positive semidefinite with trace one. The pair constraint d<=A(h_i+h_j)+B h_i h_j on the support of Q gives b>=3/4. Finally b=1 corresponds to eta_*=(s+1)/2. If r<1/2, set a=r: all row weights are one and all three distinct doubled directions have no antipodal pair, so the two cross ratios are strictly below (s+1)/2. The crossing is no worse than this trial. If r=1/2, eta01 at a=1/2 is (s+1)/2 and strict increase gives eta_*<(s+1)/2. This also handles n=4.

## 3. Exact mass-elimination certificate

Suppose an averaged three-line frame has all cross ratios <=eta_*. Let the three positive count fractions be R_i=l_i/n and the masses p_i, sum R_i=sum p_i=1. For a cross pair with third index k, the determinant is (1-2p_k)/(4R_iR_j). The pair constraint is therefore
\[
 1-2p_k\le 4A(R_jp_i+R_ip_j)+4B R_iR_j.
\]
Writing c_i=1-2A R_i>0 (since B>0 and b<1 imply A<1/2), this becomes the three linear inequalities
\[
 c_jp_i+c_ip_j\le K_{ij}:=1/2+2B R_iR_j. \tag{1}
\]
If one c_i>c_j+c_k, add the two constraints involving i to obtain
\[
 c_i-(c_i-c_j-c_k)p_i\le K_{ij}+K_{ik}.
\]
Using p_i<=1/2 shows c_i<=K_ij+K_ik+(c_i-c_j-c_k)/2. Substitution and sum R_i=1 imply 1<=2A+4B R_i(1-R_i)<=2A+B=b, contradiction. Thus the c_i satisfy all triangle inequalities. (This argument also works at equality.)

Multiply (1) by (c_i+c_j-c_k)c_k/2>=0 and sum cyclically. The left side is c_1 c_2 c_3 sum p_i=c_1 c_2 c_3. Expanding the right side and subtracting the product gives the necessary polynomial
\[
 0\le \mathcal F(R)=
 -A^2+A-1/4+C_2 e_2(R)+C_3 e_3(R), \tag{2}
\]
where e_2=sum_{i<j}R_iR_j, e_3=R_1R_2R_3,
\[
 C_2=B(1-2A)>0,\qquad C_3=4A^2B+8A^3+6AB.
\]
No direction geometry or asymptotic approximation remains in (2). For the balanced construction every cross pair is tight; thus its (2) is equality.

## 4. Discrete multiplicity theorem

For positive integers a<=b'<=c with sum n, both e_2 and e_3 of (a,b',c)/n strictly increase under a balancing transfer (a,b',c)->(a+1,b',c-1) when c-a>=2: the respective unnormalized increments are c-a-1 and b'(c-a-1). Repeating terminates since the sum of squares decreases by 2(c-a-1). Hence balanced counts uniquely maximize each.

If A>=0 then C_3>=0, so balanced counts uniquely maximize (2). If A<0 write u=-A>0, b=2A+B as above. Then
\[
 C_2=(b+2u)(1+2u),\qquad -C_3=4u^2(3-b)+6ub>0.
\]
Let lambda=-C_3/C_2. The strict bound 0<lambda<9/4 follows from
\[
 9C_2-4(-C_3)=(16b-12)u^2+(18-6b)u+9b>0
\]
using 3/4<=b<1. Although e_2-lambda e_3 need not be Schur-concave at every continuous point, the following exact integer endpoint controls it.

**Endpoint lemma.** Balanced positive integer multiplicities maximize e_2-(9/4)e_3 for each fixed n. Indeed
\[
 16n^3(1/4-e_2+(9/4)e_3)=
 a(n-3a)^2+(4n-9a)(b'-c)^2=:\mathcal D.
\]
Here a is the smallest count, so 4n-9a>=n>0. For n=3k the lower bound is 0, attained by k,k,k. For n=3k+2 we have a<=k and
\[
 a(3k+2-3a)^2-4k=(k-a)(9a(k-a)+12a-4)\ge0.
\]
The bound 4k is attained by k,k+1,k+1. For n=3k+1, if a=k then b'+c=2k+1, so |b'-c|>=1 and D>=k+(3k+4)=4(k+1), attained by k,k,k+1. If a<=k-1,
\[
 a(3k+1-3a)^2-4(k+1)=(k+1-a)(9a(k-a)-3a-4)\ge0
\]
because a>=1 and k-a>=1. These inequalities prove the lemma in all residue classes.

Now
\[
 e_2-\lambda e_3=(1-4\lambda/9)e_2+(4\lambda/9)(e_2-(9/4)e_3).
\]
The first coefficient is strictly positive. Consequently balanced counts uniquely maximize (2) even when A<0. Since the balanced value of F is zero, every unbalanced triple has F<0, contradicting (2).

## 5. Equality, zero rows, two directions

Balanced fractions R_i<=1/2 give strictly positive c_i+c_j-c_k=1-2A(1-2R_k): if A>=0 use A<1/2, and if A<0 use R_k<=1/2. At equality in (2) all three inequalities (1) must therefore be tight. Dividing by c_i c_j gives p_i/c_i+p_j/c_j=K_ij/(c_i c_j), a nonsingular three-equation system in p_i/c_i. Thus the masses are uniquely the balanced construction's masses; the angle identity determines all three mutual inner products and hence the doubled directions up to O(2). In the original real projective lines this gives common rotation/reflection and arbitrary row signs. There cannot be a strict improvement, because these tight cross ratios equal eta_*. If any group in the original frame has an unequal weight, take its strictly above-average row and an at-least-average row in another group. Strict weight monotonicity yields eta_ij>eta_*, contradiction.

If there are zero rows, assign them to arbitrary nonempty direction groups before averaging; this preserves the Parseval identities. The same maximum-cross lower bound holds, because a positive mean is achieved or exceeded by some row in each group. Equality is impossible with a zero row by the strict monotonicity argument. If there are only two positive directions, centering makes them antipodal with masses 1/2 each. After assigning zero rows and averaging, the two count fractions are R,1-R and the cross constraint would require 1<=2A+4B R(1-R)<=b<1. One direction is impossible for a Parseval rank-two frame. This completes the theorem without assuming nonzero rows, equal weights, balanced counts or large n.

## 6. Consequences and remaining obstruction

The corresponding maximum minimum inverse trace is 1/(q eta_*) on this class; the established spectral identities in the dossier give the same restricted sharp value for x_2 and x_(n-2) under the two-level positive-shift spectra. The theorem turns A88's large-n balanced-count selection into a finite, nonasymptotic global certificate for every frame with at most three positive projective directions. In n=5 this includes all multiplicities (3,1,1) and (2,2,1), and proves uniqueness of (2,2,1); it does not exclude four or five distinct directions.

One exact obstruction to a naive extension is worth recording. Partition arbitrary positive directions into three groups of masses p_i, resultant vectors W_i=sum_{group i}(x_j/n)z_j, and dispersion delta_i=p_i^2-|W_i|^2>=0. Their sum W_i is zero. The *mean* cross determinant for groups i,j is
\[
 \frac{1-2p_k-\delta_i-\delta_j+\delta_k}{4R_iR_j}.
\]
Thus averaging adds (delta_i+delta_j-delta_k)/2 to the right of (1). The simple dual no longer forces F>=0; at equal c_i all three dispersion contributions have positive total coefficient. A successful support-reduction proof needs control of the maximum-versus-mean slack (or a different global certificate), not simply an application of convex-hull/Caratheodory to the weighted centroid. This clarifies the missing step.

## 7. Reproduction and verification scope

Lean 4.36.0-rc2: run lean ../sims/PlanarThree100.lean from im-results (or lean problems/volume-sampling-spectrum-tightness/sims/PlanarThree100.lean from the repository root). Fifteen named kernel checks pass, using only propext, Classical.choice and Quot.sound. They include the cleared three-mass equations, nonnegative dual, mass-cap alternative, strict interpolation coefficient, balancing transfer, exact endpoint polynomial and all three integer residue bounds. The code imports Lean only; there are no admitted axioms or sorry. The continuous geometry, calculus, covariance and uniqueness arguments above are analytic, not fully formalized. This is a new bounded mathematical theorem, not an independent review of A88's large-n localization, not a proof of all spectra, and not an independent priority claim. Seek two nonauthor mathematical reviews and scoped literature comparison before promotion.
