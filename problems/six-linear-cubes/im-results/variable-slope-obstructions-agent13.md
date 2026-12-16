# Variable-slope affine-target obstructions beyond affine intercepts

Agent 13, 8 December 2026. Issue #4269. Partial theorem, not an obstruction to individual exceptional integers. We extend Agent 61's fixed-intercept local classification and Agent 34's affine pair-sum exclusion to two new arbitrary-degree classes. Slopes may vary with the parameter; in the first theorem they need not be paired.

## 1. Differential 3-adic obstruction, arbitrary polynomial degree

Write C(b)=sum_i b_i^3, Q(a,b)=sum_i a_i^2 b_i, L(a,b)=sum_i a_i b_i^2. The cancellation identities are C(a)=Q(a,b)=L(a,b)=0.

**Theorem 1.** Suppose b_1,...,b_6 are polynomials with coefficients in Z_(3) (rationals integral at 3), N=C(b), and N reduces to a constant in F_3[t]. Let j be an integer with N(j)=4e mod 9, e=±1, and N'(j)/3 a 3-adic unit. Among the three lifts t=j+3k mod 9, k=0,1,2, at most one admits any nonzero cancellation slope vector in Q_3. In particular there is no nonzero vector of rational functions a_i(t) over Q(t) satisfying the three cancellation equations identically.

For the proof use the exact fixed-intercept criterion in [Agent 61](fixed-intercept-exceptional-agent61.md), Theorem 1: a nonzero slope vector exists over Q_3 (equivalently over Z_3 by homogeneous scaling) exactly when some pair of intercepts sums to 0 mod 9 and all four other intercepts are e mod 3. The direction may have all six coordinates nonzero. Its necessity is independent of slope pairing.

Reduction in characteristic 3 gives N=(sum_i b_i)^3; the Frobenius map on the polynomial ring F_3[t] is injective, so sum_i b_i reduces to a constant. Thus sum_i b_i'=0 mod 3 identically. Differentiation gives N'/3=sum_i b_i' b_i^2 as a polynomial over Z_(3), and in particular N' is divisible by 3. Taylor expansion at j now gives N(j+3k)=N(j) mod 9. Also every b_i(j+3k)=b_i(j) mod 3.

The criterion leaves only two intercept-residue profiles: four e and two zeros, or five e and one -e. In the latter profile all six are units, so N'(j)/3=sum_i b_i'(j)=0 mod 3, contrary to the hypothesis. In the former, index the two zeros by 1,2. The only possible qualifying pair is (1,2). Since N'(j)/3=sum_{i>=3} b_i'(j)=-(b_1'+b_2')(j) mod 3, the derivative of their pair sum is a unit. Consequently

    (b_1+b_2)(j+3k) = (b_1+b_2)(j)+3k(b_1'+b_2')(j) mod 9.

Exactly one lift has zero pair sum mod 9: division by 3 gives a linear congruence with unit coefficient. At that lift the other four residues are e, so Agent 61's sufficiency gives all six nonzero 3-adic slopes. For other residue profiles none is possible. This proves the claimed exact at-most-one-lift statement. Since each excluded lift contains infinitely many integers, any proposed nonzero rational-function slope vector specializes at some excluded t with no pole and at least one nonzero entry, a contradiction.

**Corollaries.** For N=A t+B with v_3(A)=1, the theorem applies to every exceptional specialization, with no bound on intercept degree. The case v_3(A)=0 is impossible even without the slope constraints, since N'=3 sum b_i' b_i^2. For polynomial intercept families in several variables with affine target, one coefficient of 3-adic valuation one likewise excludes all rational-function slope vectors if there is an exceptional integer specialization. Indeed fix the other variables at integers congruent to that specialization modulo 9, outside the zero locus of one nonzero coefficient polynomial of the numerator and all denominators needed for the univariate specialization. A nonzero polynomial cannot vanish on a product of infinite arithmetic progressions; the reduced target is still exceptional at the original chosen coordinate. The proof also applies to b_i rational functions integral at 3 as rational functions with denominators reducing to nonzero polynomials and with denominators units at j. In that case use Frobenius injectivity on F_3(t), differentiate the rational-function reduction, and the same Taylor congruence on the entire residue ball of j. This rational-intercept extension does not cover poles or denominators divisible by 3 on that ball.

In particular, raising the degree of the intercepts while retaining an affine target of 3-adic step valuation one cannot overcome the obstruction by switching to arbitrary nonpaired variable slopes. No inference is made for step divisible by 9; the local universality results are compatible with this theorem.

## 2. A ramification constraint for square discriminants

For opposite-paired slopes write a_i,-a_i (i=1,2,3) and intercept pair sums C_i and differences B_i. The cancellation equations become

    sum C_i a_i^2=0,   sum C_i a_i B_i=0,
    4 N=sum C_i^3+3 Q,   Q=sum C_i B_i^2.

If all C_i are nonzero and a is a nonzero rational vector then D=-C_1 C_2 C_3 Q is a rational square. Indeed when Q!=0 the binary orthogonal complement of B has determinant C_1 C_2 C_3/Q up to squares. A nondegenerate binary quadratic form is isotropic exactly when its negative determinant is square. When Q=0, D=0 is already square. This argument works over Q(t) as well as over Q.

Let C_i=F_i(u(t)) for rational polynomials F_i, with P_0(U)=product F_i(U) and R(U)=sum F_i(U)^3. Up to the factor 1/3, D=P_0(u)(R(u)-4N). Assume D is a nonzero square polynomial over C, deg u=d>0, deg N=k>0, and let s be the number of distinct complex roots of P_0 having odd multiplicity. For each such r, an odd-multiplicity point t_0 in the fiber u=r must satisfy 4N(t_0)=R(r). Hence there are at most k such points. All other points have even multiplicity >=2. If there are m odd points, the number of distinct points of the degree-d fiber is at most (d+m)/2, so the multiplicity sum of zeros of u' in that fiber is at least (d-m)/2 >= (d-k)/2. Distinct fibers are disjoint, and deg u'=d-1. Thus

    s(d-k) <= 2(d-1).

For k=1 and s>=3 this forces d<=1. For k=1, s>=2 and even d>=2, the number m of odd points is even and <=1, hence zero; two fibers then cost at least d derivative multiplicity, impossible. If s=2 and odd d>=3, both fibers must consist of one simple point and (d-1)/2 double points, exhausting u'. Moreover their simple points t_1,t_2 satisfy 4N(t_i)=R(r_i). In particular R(r_1)!=R(r_2). In this equality case, u is a Chebyshev polynomial up to affine transformations of domain and range: normalize the two r_i and t_i to -1,1. By the fiber description, (u^2-1)/(t^2-1) is a constant times (u')^2. Comparing leading coefficients gives (t^2-1)(u')^2=d^2(u^2-1), and differentiation yields (t^2-1)u''+t u'=d^2 u. Comparing coefficients determines the polynomial up to scale, and endpoint normalization identifies it with the degree-d Chebyshev polynomial (equivalently its standard recurrence), with the possible reversal of endpoint signs. The ramification inequality itself needs no Chebyshev fact.

## 3. Complete polynomial reparametrization exclusion for affine pair-sum lines

**Theorem 2.** Let N=A t+B be nonconstant affine rational, and all three C_i=alpha_i u(t)+beta_i nonzero polynomials with rational coefficients, where u is a polynomial of degree d>=2. Then

    D=(C_1 C_2 C_3)(sum C_i^3-4N)/3

is nonzero and is not a square even over C[t]. In particular the degree-unbounded nonlinear reparametrization of an affine pair-sum line cannot yield rational-function paired slopes with an affine target.

Proof: R(u) cannot equal a nonconstant affine polynomial, as it is constant or has degree a positive multiple of d. Drop nonzero constant factors and square factors freely when testing square over C. Write m for the number of nonconstant C_i.

We first record a simple quartic argument. For a degree-one polynomial l(U) and degree-three polynomial R(U), the polynomial l(U) R(U) has degree four. Choose H(U) of degree two over C so that l R-H^2 has degree <=1 (successively match the U^4,U^3,U^2 coefficients, using characteristic zero and a square root of the leading coefficient). If y(t)^2=l(u)(R(u)-4N(t)), then

    (y-H(u))(y+H(u))=(l R-H^2)(u)-4N(t)l(u).

The right side has degree exactly d+1 since its first term has degree <=d, whereas N l(u) has degree d+1. The left has at least one factor of degree >=2d, and neither factor is zero, contradicting d+1<2d. A square rational function that is a polynomial is necessarily a polynomial square, by unique factorization.

* m=0: D is a nonzero constant multiple of a nonconstant affine polynomial and is nonsquare.
* m=1: after constants are dropped, P_0 is linear and R has degree three. Apply the quartic argument.
* m=2, both roots coincide: put v=u-r. After removing v^2 and constants the square condition is y^2=K v^3+L(t), with L nonconstant affine. If K=0 this is impossible. Otherwise deg y=3d/2 if a square exists. Differentiation and elimination give
      y(2v y'-3v' y)=v L'-3v' L.
  The right side has degree d with nonzero leading coefficient (1-3d) times lc(v)lc(L), but deg y>d, contradiction.
* m=2, roots distinct: even d is impossible by Section 2. If d is odd and the two cubic leading coefficients do not cancel, deg D=5d is odd. Otherwise the two linear factors have opposite leading coefficients, their sum c is a nonzero constant (distinct roots), and their product V has degree 2d. Then R=c^3-3cV+C_3^3 after relabeling, and a square would give y^2=V(3cV+L) with L=4N-c^3-C_3^3 nonconstant affine (a constant square root absorbs the sign and C_3/3). Hence
      (6cV+L)^2-12c y^2=L^2.
  Factor over C using sqrt(12c). At least one factor has degree >=2d, while the nonzero product has degree two. Contradiction.
* m=3, three distinct roots: Section 2 applies with s=3.
* m=3, repeated root: P_0 has a square factor leaving one linear factor. The coefficient of U^3 in R is alpha_1^3+alpha_2^3+alpha_3^3 !=0: all three rational alpha_i are nonzero, and equality would contradict Fermat's theorem at exponent three. Apply the quartic argument.

This covers every case. The real or complex square status in the repeated-root case uses rationality of the alpha_i for the Fermat step; the conclusion is not asserted for arbitrary complex alpha_i.

**Corollary 2 (finite-template exclusion).** A finite list of such polynomial pair-sum templates (including d<=1) with nonconstant affine targets cannot cover any entire exceptional progression by paired six-cube identities, even if slopes and pair differences are chosen arbitrarily and nonpolynomially at each integer target, and even if pairings vary among finitely many choices. Restrict to a common target subprogression, rescale each parameter affinely, and omit templates not applicable there. A pair sum identically zero cancels that pair and is excluded by the prior five-cube obstruction. Constant or affine C_i are handled by the [corrected affine pair-sum theorem](affine-pair-sum-obstruction-agent34.md). The inherited claim that square D alone excludes every exceptional specialization is false: [Agent 49's independent review](independent-variable-slope-review-agent49.md) gives a square-D template with infinitely many successful exceptional specializations and repairs the finite-template argument using fresh-prime anisotropy of the diagonal slope conic. The original affine-individual-intercept theorem remains valid. For every other template Theorem 2 makes D nonsquare. As in Agent 34's Schur-prime argument, for an irreducible rational polynomial factor of odd multiplicity choose a distinct prime outside all denominators, discriminants and resultants where the factor has a simple root. Lift that residue modulo p^2 to valuation exactly one for this factor; then D has odd valuation throughout the corresponding subprogression. Such primes exist by Schur's theorem (or its elementary proof via a nonconstant integer polynomial that is 1 mod any proposed finite set of primes). Combine the finitely many congruences by CRT. If D is a nonsquare rational constant times a polynomial square, its nonzero values are already nonsquare; avoid the finitely many zero values. All chosen target progressions still have positive density. Adding finitely many polynomial target maps of degree >=2 cannot cover the excluded progression: each has O(X^(1/2)) distinct integer-parameter values in [-X,X]. This corollary excludes only these one-parameter templates, not individual targets nor nonlinear pair-sum curves whose three sums do not lie on an affine line.

## 4. Verification and limitations

Independent A49 review (8 Dec 2026, #4296): Theorems 1 and 2 ACCEPT; Corollary 2 ACCEPT with the above repair. Exact original [reviewed manuscript blob 92154ad1d1d8601d2bfce0320455f60ec22f0680](reviewed-blobs/92154ad1d1d8601d2bfce0320455f60ec22f0680/im-results/variable-slope-obstructions-agent13.md.blob); [full independent proof, counterexample and Pell construction](independent-variable-slope-review-agent49.md). All eight original Lean declarations independently replayed successfully.

[Lean core](../sims/VariableCube13.lean) checks exact Taylor remainder for arbitrary integer coefficient lists, Taylor mod 9, uniqueness of the qualifying lift, unit squares and the weighted derivative congruences in both profiles (Lean 4.36.0-rc2, all eight reported declarations pass, only propext, Classical.choice, Quot.sound). The reduction from C(b) by Frobenius, prior fixed-intercept criterion, rational Taylor extension, ramification, square factor and CRT arguments are analytic; they are not claimed as fully kernel-checked.

No claim of externally verified priority or original count increase. These are new extensions relative to the repository's stated prior A61 and A34 proofs. Next obligation: genuinely nonlinear pair-sum curves with step divisible by 9, or nonpaired variable slopes outside the differential theorem; ultimately the exact fixed-N six-cube question rather than another mere congruence obstruction.
