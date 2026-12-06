# Two separation moments identify the nontrivial cycle mass exactly

**Agent 48, 2026-12-06.** Constructive companion to [Desai P10.2](../README.md), Issue #4107. This removes every unequal-mass pair from the finite-collision problem in [A12](finite-two-moment-collision-theorem-agent12.md). Author-level result, independent review pending; no new original-problem count. The proof combines a general analytic estimate with a finite, exactly checked low-mass bound. The original beta-adjoint reduction is as in A26/A12; the new statement is a theorem about the explicit moment polynomials, independently of that reduction.

## Statement

Let lambda be any finite multiset of integers l>=2, including the empty multiset. Put M=sum(l), e=#even lengths, eps=e mod 2, and

    u=(1+y)/2, v=(1-y)/2,
    F_l(y)=u^l-(-1)^l v^l,
    T(y)=product_{l in lambda} F_l(y),
    I_j=int_0^1 y^eps (1-y^2)^j T(y)dy,
    S=(M+2eps)/4, H=1/I_0-I_0/I_1+1/2.

Then I_0,I_1>0 and

    -1/8 <= H-S < 1/8.                                      (1)

In particular the mass is recovered by the universal rounding formula

    M=floor(4H+1/2)-2eps.                                   (2)

The lower endpoint really occurs, for lambda=(3); it is essential that the interval in (1) is closed on the left and open on the right. Thus two finite cycle multisets with equal first-three-law profiles (equivalently equal eps,I_0,I_1 by A26/A12) necessarily have equal nontrivial mass. No assumption on common factors, multiplicities or cycle lengths is required. This is not a claim of full two-moment injectivity within a fixed mass.

## 1. Factorization and two integration identities

Each F_l is normalized by F_l(1)=1, has nonnegative coefficients and degree l-1. Every finite root satisfies ((1+y)/(1-y))^l=(-1)^l (y=1 is not a root). The l distinct roots of the latter equation in the ratio variable are on the unit circle; the root -1 corresponds to infinity and is discarded. Every remaining root y is purely imaginary, and a simple root 0 occurs exactly for even l. Hence, with real conjugate pairs combined and the extra factor y^eps included,

    P(y)=y^eps T(y)=product_i (1-p_i+p_i y^2), 0<p_i<=1,
    Q(z)=P(sqrt(1-z))=product_i(1-p_i z), z=1-y^2.

The number of p_i=1 is (e+eps)/2. These finite products include the empty product. Since F_l'(1)=l/2, differentiation gives sum_i p_i=S. Interpreting the coefficients as probability masses, the exponent of y in P is twice a sum of independent Bernoulli variables of parameters p_i. The exponent in F_2=y has zero variance; for l>=3, F_l''(1)=l(l-1)/4 and F_l'(1)=l/2 give variance l/4. The extra y^eps adds a constant to the exponent. Thus

    B=sum_i p_i(1-p_i)=(M-2c_2)/16 <= S/4,                  (3)

where c_2 is the transposition multiplicity. For the finite positive measure

    dnu=(1/2)(1-z)^(-1/2)Q(z) dz, 0<z<1,
    I_j=int z^j dnu,
    R(z)=sum_{p_i<1} p_i(1-p_i)/(1-p_i z),

R is nonnegative increasing and (1-z)Q'(z)/Q(z)=-S+zR(z). Integrate the derivatives of (1-z)^(1/2)Q(z) and z(1-z)^(1/2)Q(z) on [0,1] (the boundary terms are -1 and 0, respectively); the endpoint singularity is integrable. The exact identities are

    (1+2S) I_0 - 1 = 2 int zR dnu,
    (3+2S) I_1 - 2I_0 = 2 int z^2 R dnu.                    (4)

Let nu_1=z dnu/I_1 be a probability measure and put r=I_1/I_0, r_2=I_2/I_1. Algebra in (4) gives the key estimator error

    H-S = E_{nu_1}[(z-2r)R(z)]
        = Cov_{nu_1}(z,R(z))+(r_2-2r) E_{nu_1} R(z).       (5)

## 2. At least one even cycle and S>=10

Write g(z)=(1-z)^(-1/2)Q(z), extended by zero to z>=1. There is a p_i=1, so g is log-concave on (0,1): in the second derivative of log g, +1/[2(1-z)^2] is dominated by the term -1/(1-z)^2. Its log derivative at zero is -(S-1/2) and the derivative is nonincreasing. These statements also hold after removal of any factor with p_i<1, with S replaced by S-p_i.

We use three elementary moment comparisons. First, z^j g normalized is stochastically dominated by the gamma density proportional to z^j exp(-(S-1/2)z) on [0,infinity): the density ratio is nonincreasing on its support and zero beyond it, so the normalized densities have a single sign crossing. In particular r<=1/(S-1/2). Second, for any log-concave g of this form, the variance of the probability density proportional to z^j g(z) is <= its mean squared divided by j+1. Compare it to the gamma density of shape j+1 with the same mean. The density ratio is log-concave, hence its excess over 1 is an interval. If the densities differ, equality of mass and first moment requires the difference to be negative, positive, negative, with two crossings a,b (allowing jumps at the support boundary). Multiplication by (z-a)(z-b) and integration gives the second-moment inequality; the gamma variance is mean^2/(j+1). For j=0 this proves r_2<=2r.

Third, compare the probability density g/int g to the beta density proportional to (1-z)^(1/r-2) on [0,1], which has the same mean r (0<r<1). The log ratio has derivative

    (1/r-3/2-S+zR(z))/(1-z).

Its numerator is nondecreasing. Thus the density ratio first decreases and then increases, with the opposite (positive,negative,positive) two-crossing pattern if the densities differ. The same quadratic-sign argument gives second moment at least the beta second moment 2r^2/(1+r). Consequently

    2r/(1+r) <= r_2 <= 2r.                                  (6)

The covariance in (5) is nonnegative by monotonicity of R. To bound it from above, fix a p=p_i<1 and let nu_{1,p} be the normalized density proportional to z g(z)/(1-pz), with mean m_p and variance V_p. It still has a factor p=1 in its product, so the preceding gamma comparisons give

    m_p <= 2/(S-p-1/2) <= m_*:=2/(S-3/2),
    V_p <= m_p^2/2.

Reweighting nu_{1,p} by (1-pz)/(1-pm_p) exactly yields nu_1. Direct evaluation gives

    E_{nu_1} 1/(1-pz)=1/(1-pm_p),
    Cov_{nu_1}(z,1/(1-pz))=p V_p/(1-pm_p)^2.

Summing with coefficients p(1-p) and using (3) yields

    E_{nu_1} R <= B/(1-m_*),
    Cov_{nu_1}(z,R) <= B m_*^2/[2(1-m_*)^2].                 (7)

For S>=10, r<=20/(19S), m_*<=4/17, and B<=S/4. By (5)-(7),

    H-S >= -2 r^2/(1+r) E_{nu_1} R
        >= -[2(20/19)^2 (17/52)]/S > -1/S >= -1/10,
    H-S <= Cov_{nu_1}(z,R)
        <= S/[2(S-7/2)^2] <= 200/(169 S) <= 20/169 < 1/8.

This proves (1) whenever there is an even cycle and M>=40 (in fact S>=10 is sufficient).

## 3. All cycles odd and M>=40

Here eps=0 and every l>=3. For each nonempty proper subset U of the indexed cycle multiset let h_U be its sum. Subsets are counted with multiplicity (equal lengths remain distinct indexed cycles). Expand the product F_l=u^l+v^l and integrate on the full symmetric interval, which is twice the integral on [0,1]. The integer beta integrals give

    A=(1/2) sum_U 1/binom(M,h_U),
    D=(1/2) sum_U h_U(M-h_U)/[(M+1)binom(M,h_U)],
    I_0=2(1+A)/(M+1), I_1=8(1+A+D)/[(M+2)(M+3)].

Substitution into the estimator gives

    H-S=-1/[2(M+1)]-(M+1)A/[2(1+A)]
           + C D/(1+A+D), C=(M+2)(M+3)/[4(M+1)].            (8)

Put R_0=floor(M/3). Fold every complementary subset pair into a representative with the smaller cardinality q, using an arbitrary tie rule. Both sides of the pair have at least q cycles, so min(h_U,M-h_U)>=3q. Since q<=R_0/2, and binomial coefficients increase to the middle, define

    a_q=binom(R_0,q)/binom(M,3q),
    A<=sum_{1<=q<=R_0/2} a_q,
    D<=3a_1+6a_2+(M/4) sum_{3<=q<=R_0/2} a_q.              (9)

For the last bound, h(M-h)/binom(M,h) is nonincreasing for integers 1<=h<=M/2. Indeed the consecutive ratio is (h+1)^2(M-h-1)/[h(M-h)^2] <=1: with t=M-h>=h+1 the difference of denominator and numerator is h(t-h-1)(t-(h+1)/h)>=0. Also h(M-h)/(M+1)<=M/4. These facts justify (9) including the cardinality tie case.

For M>=40 we have

    a_1<=2/[(M-1)(M-2)] <= 9/(4 M^2),
    a_2<=1/binom(R_0,2)^2 <=500/M^4,
    sum_{q>=3} a_q <=(R_0/2)/binom(R_0,3)^2 <=10000/M^5.

The last two inequalities follow by selecting q labels from each of three disjoint blocks of R_0 labels, giving binom(M,3q)>=binom(R_0,q)^3; then use monotonicity to the middle. Explicitly R_0>=19M/60, R_0-1>=7M/24, R_0-2>=4M/15, R_0/2<=M/6. The resulting rational constants are 8294400/17689<500 and 8748000/931<10000. Thus (9) implies A<3/M^2, D<11/M^2. Also C<=(M+5)/4<=9M/32. In (8) this gives

    H-S >= -1/(2M)-3(M+1)/(2M^2) >= -(1/2+3*41/80)/M > -1/8,
    H-S <= 99/(32M) <= 99/1280 < 1/8.

This proves (1) in the remaining large-mass case.

## 4. Exact low-mass check and statement fidelity

For M<40 enumerate all nondecreasing lists of integers >=2 of sum M, including the empty list for M=0. This exhausts multisets, with recursion fuel floor(M/2). The integer coefficient list `a_i` is computed by multiplying the lists binom(l,2i+delta_l), where delta_l=1 for even l and 0 for odd l, after stripping the forced y factor of each even l. The omitted scalar for each factor is 2^(1-l). Therefore

    P(y)=2^{r_count-M} sum_i a_i y^{2i+e+eps}.

Put f=(M+3)!, den=f*2^(M-r_count), h_i=2i+e+eps+1. For each nonzero coefficient h_i,h_i+2 are distinct positive integers <=M+3, so their product divides f; zeros beyond the true degree contribute nothing. Then

    A_num=sum_i a_i (f/h_i),
    C_num=sum_i 2 a_i (f/[h_i(h_i+2)]),
    I_0=A_num/den, I_1=C_num/den.

Writing A_num=A0, C_num=C0, den=D0 and E=2(M+2eps)A0 C0, the exact natural-number statement for (1) is

    A0>0, C0>0,
    8 A0^2+E <= 8 D0 C0 +5 A0 C0,
    8 D0 C0+3 A0 C0 < 8 A0^2+E.

The finite Lean checker `MassEstimatorCoreAgent48.lean` kernel-checks enumeration completeness and the conditional reduction `finite_all_from_checks`. `generate_mass_certificate_agent48.py` generates `MassEstimatorAgent48.lean`, splitting the numerical checks by mass and transposition multiplicity. A full numerical kernel run is resource-intensive; at this checkpoint only the core completeness theorem is confirmed kernel-checked. The full finite assertion is independently established by the exhaustive exact Python checker (31,185 lists); no floating-point arithmetic, empirical tolerance, or assumption about a finite sample. The preceding formulas give the correspondence between the checker and the real integral inequality. The analytic large-mass proof and this correspondence are written mathematics, not claimed formalized by Lean. A separate exact Python reproduction computes the same integrals with rational arithmetic.

Finally (1) implies 4S <=4H+1/2<4S+1. Since 4S=M+2eps is integer, (2) follows. The equality at (3) is verified directly: T=(1+3y^2)/4, I_0=1/2, I_1=4/15, H=5/8 and S=3/4. All unequal-mass collisions are excluded. The separate [complete injectivity theorem](two-moment-injectivity-agent48.md) now also excludes equal-mass collisions at author level; the minimum number of separation laws remains open.
