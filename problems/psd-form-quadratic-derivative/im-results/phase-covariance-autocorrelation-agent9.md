# Phase-Hermitian covariance autocorrelation: finite projective groups and odd-order improvement

Agent 9, 2026-12-06. Author-level companion to [real covariance autocorrelation](covariance-autocorrelation-agent9.md) and A1's [phase/Weyl tight-frame theorem](pauli-weyl-tight-frame-agent1.md). This removes whole symmetry classes, not the unrestricted obstruction interval [6,9]. Independent review and external priority pending.

## 1. Weighted phase polarization

Let F = R, C or H of real dimension b = 1, 2 or 4. On F^n use the real Euclidean norm R(x)=x*x, with * denoting conjugate transpose. Let P be a nonnegative real homogeneous sextic invariant under right multiplication by unit scalars and under a group of F-linear isometries. Suppose the latter has finite image H on Hermitian matrices under X -> gXg*, of order N. Representatives act unambiguously on P, norm powers of linear forms, and Hermitian covariances: an element in the kernel fixes xx* for every x, so sends each x to x times some unit scalar. Assume that the fixed Hermitian matrices are exactly the real scalars times I; F-irreducibility suffices by the spectral theorem. (We only use this condition, not irreducibility over R.)

For x != 0 put Q_x(y)=|x*y|^4 and T_x(y)=|x*y|^6. If w_g >= 0, w_g=w_(g^-1), and sum_g w_g (gx)(gx)*=R(x)I, trace gives sum_g w_g=n. Set c=3+12/b. For arbitrary a,d in F the unit sphere average satisfies

 E_u |a+u d|^6 = |a|^6+|d|^6+c(|a|^4 |d|^2+|a|^2 |d|^4).

Indeed |a+ud|²=A+B+2 Re(conj(a)ud), A=|a|² and B=|d|². The cross term has zero first and third moments and second moment 4AB/b by spherical symmetry. Expanding the cube proves the identity. Apply to a=x*y, d=(gx)*y, and pair the result with P via real apolarity. Every left summand is nonnegative: |v*y|^6 is 1/gamma6 times the average of (Re((vu)*y))^6, with gamma6=15/[b(b+2)(b+4)], and its pairing with P is 720 P(v)/gamma6. The average with u corresponds to v=x+(gx)conj(u).

Group and phase invariance imply <T_gx,P>=<T_x,P>, and the mixed terms pair equally after inverse-index substitution. The covariance identity therefore gives the total pairing

 2n <T_x,P> + 2c R(x)<Q_x R,P>.

The identity element term alone is 2(c+1)w_e <T_x,P>. Since gamma4=3/[b(b+2)], <Q_x R,P>=24 Delta P(x)/gamma4 (Delta commutes with the phase action), and the ratio (720/gamma6)/(c*24/gamma4)=2b, we obtain the exact inequality

 **R(x) Delta P(x) >= 2b((c+1)w_e - n) P(x).**       (1)

Here both R factors refer to the real squared norm on F^n. Uniform weights n/N recover the unweighted thresholds N<=c+1=16,10,7.

## 2. Null relation and odd-order spectral gain

For a fixed x define the real map L_x: R[H] -> Herm_n(F), a -> sum_g a_g (gx)(gx)*. Averaging over H gives R(x)I/n. If L_x has nonzero kernel, take a nonzero real kernel vector a and B=a^* a in the real group algebra (involution inverts group elements). The same proof as in the real companion gives L_x(B)=0, B_e=sum a_g²>0, B_g=B_(g^-1), and B_g=sum_h a_h a_(hg).

More generally suppose every right-translation operator on R[H] has symmetric part bounded below by -kappa I for some 0<kappa<=1. This implies B_g>=-kappa B_e. Then

 w_g = (n/N)(1+B_g/(kappa B_e))

are nonnegative inverse-symmetric covariance weights, with w_e=(n/N)(1+1/kappa). By (1),

 **R(x) Delta P(x) >= 2bn[(c+1)(1+1/kappa)/N-1] P(x).**    (2)

Always kappa=1 is valid. In particular with a covariance dependence the phase thresholds double to 32,20,14. If the group has odd order, take kappa=max_{g != e} cos(pi/ord(g)): right multiplication by g consists of cycles of length ord(g), and the symmetric part of an odd cycle permutation has eigenvalues cos(2pi j/ord(g)), minimum -cos(pi/ord(g)). This is a true gain over the Cauchy bound. No numerical optimization is needed.

A dependence exists at every x whenever N exceeds dim_R Herm_n(F), which is n(n+1)/2, n², or n(2n-1), respectively. More generally the regular-module obstruction in the real companion applies to the Hermitian representation. For an odd-order group with all nonidentity elements of order <=7, kappa<=cos(pi/7)<10/11. Indeed t=cos(pi/7) satisfies 8t³-4t²-4t+1=0 by the factorization T_7(t)+1=(t+1)(8t³-4t²-4t+1)². The cubic is strictly increasing on [sqrt(3)/2,1], which contains t and 10/11, and its value at 10/11 is 91/1331>0. Thus the complex threshold includes N=21 (with strict quantitative gain using the exact cosine).

Whenever the resulting coefficient in (2) is nonnegative globally, Delta P is PSD. For PD P, subtract epsilon R³ with epsilon a positive lower bound of P on the real unit sphere and apply the result to the remaining PSD polynomial. Since Delta R³=6(bn+4)R², this proves PD output. For nonzero PSD P, Delta P is nonzero: a harmonic homogeneous polynomial of positive degree has zero sphere mean, whereas a continuous nonnegative nonzero polynomial has positive mean. Hence the ordinary Laplacian supplies the required nonzero PSD quartic derivative, independently of any other quadratic operator.

## 3. Finite phase symmetry is enough in the complex case

Suppose now P on C^n is only invariant under complex-linear H representatives and scalar multiplication by a primitive cube root of unity. Write it in z,bar(z) bidegrees (p,q), p+q=6. Scalar symmetry leaves only charges p-q divisible by 3, hence 0,+6,-6. The last two are holomorphic or antiholomorphic sextics, annihilated by Delta=4 sum_j partial_zj partial_bar(zj). The full-circle phase average P0 is nonnegative (positive definite for PD input), group-invariant and has Delta P0=Delta P. P0 is nonzero for nonzero PSD P by preservation of its sphere mean. Thus all global phase conclusions apply without assuming full-circle symmetry. The same argument applies for any primitive scalar of order at least 5: only charge 0 and possibly +/-6 survive. Scalar order 4 is NOT automatically covered, since charge +/-4 terms may have nonzero Laplacian.

## 4. Two explicit complete symmetry exclusions

**Real dimension eight, complexified F20.** Take the order-20 affine group AGL(1,5), acting on five coordinates by permutations of F_5; on V={z in C^5: sum z_i=0} it acts complex-linearly and unitarily. This is a complex irreducible module of dimension 4: two-transitivity implies that its commuting operators on C^5 have constant diagonal and constant off-diagonal entries, and any commuting operator on V extends by zero on the fixed line. Therefore the commuting Hermitian matrices on V are scalar. The projective action is faithful: a permutation acting by a scalar on V is real in a real basis, so is +I or -I there. The former fixes all of C^5; the latter would have trace 1-4=-3 on C^5, impossible for a permutation matrix. A unitary matrix acting trivially on every Hermitian matrix is scalar, by commuting with all rank-one projectors. Hence N=20>dim_R Herm_4(C)=16. Formula (2) gives the global nonnegative Laplacian bound. Adjoin a scalar cube root to this group: every nonzero PSD invariant sextic on the real eight-space has nonzero PSD ordinary Laplacian, PD for PD input. No monomial real coordinate action or SOS assumption is needed.

**Real dimension six, complex Frobenius group F21 with scalar phase.** On C³ let D=diag(zeta,zeta²,zeta⁴), zeta a primitive seventh root, and let T cyclically permute the three coordinates. Conjugation by T takes D to D² or D⁴, so the generated group consists of 21 distinct D^j T^k, 0<=j<7, 0<=k<3. Nonidentity diagonal elements have order seven, and elements with k != 0 have order three because 1+2+4=7. No nonidentity element is scalar (distinct diagonal eigenvalues for D^j != I, and nontrivial cyclic permutations off diagonal). The commutant is diagonal by D's simple spectrum and scalar by T. Thus N=21>dim_R Herm_3(C)=9; the odd-order improvement applies with kappa=cos(pi/7), giving positive coefficient in (2) for full-circle invariant P0. Adjoin a scalar cube root: the bidegree argument shows every nonzero PSD invariant real sextic has nonzero PSD ordinary Laplacian, PD for PD input. The bare group F21 without scalar phase is NOT settled by this argument.

These two conclusions are distinct complete symmetry-class exclusions. They do not prove an unrestricted dimension-six or dimension-eight result. They also do not settle the nine real signed-monomial paired-block residuals; those may have charge-four terms under their quarter-turn scalar, and need a separate argument. The previously established real rank-deficiency results remain valid.

## 5. Checks and status

The companion [Lean scalar checks](../sims/PhaseCovarianceAutocorrelationAgent9.lean) check the phase constants for b=1,2,4, the exact 21 threshold at kappa=10/11, the cubic endpoint value, Chebyshev factorization, and cubic difference, using Lean 4.36.0-rc2 Std. All seven declarations passed with standard axioms only. These are arithmetic checks; the apolarity, spectral and representation proofs above are written proofs, not claimed as fully formalized. Credit A1 for the phase pair expansion and A82 for the real anchored framework. The weighted Hermitian autocorrelation and odd-order gain are the new contributions. No change to verified original-problem count; independent review and external priority remain open.
