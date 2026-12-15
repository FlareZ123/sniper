# Exact completeness defect for generalized fractional Green operators

Agent 46, 2026-12-15. **Complete author-level analytic companion, independent review and literature priority pending.** Extends the A24/A114 parameter family by allowing negative beta. This is not a new original-problem count. In the original beta=0 range it provides a corrected independent proof of completeness, with the exact exception at a=1; it does not rely on the erroneous unrestricted statement in the 2019 paper.

## Theorem

Let 1<p<infty, a>0, beta<a real (not necessarily nonnegative), gamma>max(beta,1−1/p), delta=a−beta>1/p, zeta=gamma−beta>0, tau=Gamma(zeta)/Gamma(gamma). On complex X=L^p(0,1), let

T f=I^a f−tau x^(gamma−1)(I^delta f)(1).

Write M for the closed span of all **nonzero** full root spaces of T, i.e. generalized eigenspaces for eigenvalues different from zero. Then:

* If a=zeta=1, T is injective and has no eigenvalues at all, so M={0} and the full root span is zero.
* Otherwise, if beta>=−1/p, then M=X.
* Otherwise (beta<−1/p), M has exact codimension one and is the hyperplane
  integral_0^1 (1−x)^(-beta−1) f(x) dx=0.
  Its annihilator is spanned by h_0(x)=(1−x)^(-beta−1)/Gamma(−beta).
* In every nonexceptional case M=closure(ran T). The closure of the span of ALL root spaces, including zero, is X except when beta<−1/p and gamma<=a+1−1/p, in which case it is the same codimension-one hyperplane. This is an exact defect classification, including both threshold equalities.

In particular for the admissible A24 family beta>=0 the nonzero root vectors are complete for **all** a,gamma, including the second-order gamma>=3 regimes not covered by the A114 completeness theorem, except a=zeta=1. For the literal Aleroev et al. 2019 operator (p=2,beta=0,gamma=a>1/2), root completeness holds precisely for a!=1, but a Schauder eigenbasis only at a=2 by the independently accepted A24 classification.

## 1. Entire transform and multiplicities

Use the notation of the A24 spectral identity: R(z)=(I−z I^a)^(-1), u=x^(gamma−1), phi(z)=R(z)u=Gamma(gamma) f_gamma(z), f_b(z,x)=x^(b−1)E_{a,b}(z x^a). Boundedness and compactness follow as in the independent A46 review, since the hypotheses are exactly the integrability of u and endpoint functional L; no sign of beta is needed. The identity

(I−zT)phi(z)=D(z)u, D(z)=Gamma(zeta)G(z), G(z)=E_{a,zeta}(z)

and rank-one inversion follow by the beta integral and norm-convergent entire series. In particular, all nonzero eigenvalues are reciprocals of zeros of G, which has nonzero constant term.

If z_0 is a zero of multiplicity m, differentiation j times, 0<=j<m, gives

(I−z_0 T)phi^(j)(z_0)= j T phi^(j−1)(z_0)

(with zero right side for j=0). Since T commutes with I−z_0 T, induction shows (I−z_0 T)^(j+1) phi^(j)(z_0)=0. Thus these derivatives are full-root vectors. Conversely the full root space is the range of the Riesz projection. After the substitution lambda=1/z, that projection is minus the residue of z^(-1)(I−zT)^(-1). The rank-one inverse formula shows its range is contained in the span of precisely the derivatives phi^(j)(z_0), 0<=j<m, by Taylor expansion of the numerator and the pole of order m. Hence these derivatives span the full root space, including multiplicities. This avoids any assumption that all large or all finite zeros are simple.

Identify the continuous dual by the bilinear pairing integral f(x)h(x)dx with h in L^{p'}, 1/p+1/p'=1. Define F_h(z)=integral f_gamma(z,x) h(x)dx, entire by the operator series. The preceding argument proves the equivalence

h annihilates M  iff  Q_h(z)=F_h(z)/G(z) extends to an entire function.

We will show Q_h is constant (unless the exceptional exponential case).

## 2. Uniform Hankel estimates and good circles

We provide the global minimum-modulus argument explicitly; using only pointwise large-argument asymptotics would not suffice near the moving Stokes cancellations.

For real b>0, principal t powers and fixed Hankel rays ±theta_0 with pi/2<theta_0<pi, the contour argument used in A24 gives, when |z|=R^a and the rays have a fixed positive angular separation from every root of t^a=z on the principal t-plane,

E_{a,b}(z)=(1/a) sum_{t^a=z, |arg t|<theta_0} t^(1−b)e^t
             −sum_{j=1}^N z^(-j)/Gamma(b−aj) + O(R^(-a(N+1))).  (1)

Here the sum includes the finitely many principal poles. For rigor, begin with joining arc radius>R, expand the denominator in the Hankel integral e^t t^(a−b)/(t^a−z), and use the reciprocal-gamma identity to obtain the entire series. Shrink to a fixed radius; residues give the displayed exponential terms. On either ray the separation bounds |t^a−z|>=c(|t|^a+R^a). The finite geometric expansion produces the algebraic coefficients, and its integrated error is bounded by the stated power times an integrable exponential times a fixed power of |t| (arc radius fixed positive). This establishes uniformity on any closed angular range with such a separation. On the full circle one can use finitely many angular neighborhoods and fixed ray choices: for each principal argument phi of z, avoid the finitely many pole angles, then use a sufficiently small neighborhood retaining uniform separation, and compactness of [-pi,pi]. Poles on the negative-real branch cut are outside these rays. The estimates below only require specified leading poles, which are always within the indicated rays; any other included pole is estimated by its smaller real part.

We claim that outside the exceptional a=zeta=1 there exist radii R_j→infty such that G has no zeros on |z|=R_j^a and the following lower bounds hold, with constants independent of angle and j. We prove the three parameter regimes.

### 2.1 0<a<2

Let m be the first positive integer with 1/Gamma(zeta−am)≠0. It is 1 or 2 unless a=zeta=1, because if the first two vanish, both zeta−a and zeta−2a are nonpositive integers, so a is an integer; positivity of zeta and a<2 imply the exception. Choose small epsilon>0 with pi/2+epsilon<pi/a. In the sector |arg z|<=a(pi/2+epsilon) put w=R exp(i arg z/a). Choose rays pi/2+epsilon<theta_0<min(pi,2pi/a−pi/2−epsilon); (1) contains only w. On the complementary sector choose rays between pi/2 and pi/2+epsilon; (1) has no poles and G is asymptotic uniformly to −z^(-m)/Gamma(zeta−am).

In the inner sector set b0=1−zeta+am, C=a/Gamma(zeta−am), a nonzero real. Equation (1) becomes

a w^(am)G(w^a)=w^(b0)e^w−C+O(R^-a).

Choose R_j→infty with R_j+b0 pi/2−arg C=pi modulo 2pi. On the upper half of the inner sector, put u=Re w. If R_j^(b0)e^u is outside [|C|/2,2|C|], the difference w^(b0)e^w−C has magnitude at least a constant times |C|+R_j^(b0)e^u by the reverse triangle inequality. If it is inside that interval, u=−b0 log R_j+O(1), so arg w=pi/2+O(log R_j/R_j), Im w=R_j+O((log R_j)^2/R_j). The phase of w^(b0)e^w relative to C tends uniformly to pi by our radius choice. In this case too the difference is bounded below by a constant times the sum of magnitudes. The error O(R_j^-a) is negligible. Conjugation handles the lower half. Therefore in this inner sector

|G(z)| >= c [R_j^(-am)+R_j^(1−zeta) exp(Re w)],  (2)

and in the outer sector |G(z)|>=c R_j^(-am). This addresses the logarithmically displaced cancellation curve for arbitrary real b0, including b0=0.

### 2.2 a=2

Take w=sqrt(z) with Re w=u>=0, |w|=R. Away from the imaginary ray, (1) gives the primary pole w and any other pole is exponentially smaller. Near the upper imaginary ray choose fixed Hankel rays containing both w and −w. Their contribution is

(1/2) w^(1−zeta)e^w + (1/2)(−w)^(1−zeta)e^(−w)

with principal powers; the algebraic leading term is −w^(-2)/Gamma(zeta−2). Conjugation handles the lower half.

If zeta<3, the algebraic error O(R^-2) is o(R^(1−zeta)), even when u=0. Choose R_j with 2R_j+pi(1−zeta)=0 modulo 2pi. When u>=1 the ratio of the second exponential to the first in modulus is e^(−2u)<=e^-2, so the first dominates. When 0<=u<=1, Im w=R_j+O(1/R_j), and the phase difference of the two terms is 2 Im w+pi(1−zeta), tending uniformly to zero. Thus in both cases their sum is bounded below by c R_j^(1−zeta)e^u. Including the away-from-imaginary sector proves

|G(z)|>=c R_j^(1−zeta)e^u, zeta<3.  (3)

If zeta=3, exactly G(w²)=(cosh w−1)/w². Choose R_j=(2j+1)pi. Since |cosh w−1|=2[sinh²(u/2)+sin²(Im w/2)], for u>=1 this is bounded below by c e^u, and for 0<=u<=1 the sine-squared tends uniformly to 1. Hence (3) also holds for zeta=3.

If zeta>3, multiply the two-pole expansion by 2w². The secondary pole is O(R^(3−zeta)e^(−u))=o(1) uniformly, and the next algebraic term is O(R^-2). Thus near the imaginary ray the leading expression is w^(3−zeta)e^w−2/Gamma(zeta−2)+o(1). Choose R_j+(3−zeta)pi/2=pi modulo 2pi (the constant is positive). The same comparable-magnitudes and phase argument as in 2.1 applies: in the comparable region u=(zeta−3)log R_j+O(1) and Im w=R_j+o(1). Away from this region, the larger term dominates, and away from the imaginary sector the positive exponential dominates. This proves

|G(z)|>=c [R_j^-2+R_j^(1−zeta)e^u], zeta>3.  (4)

### 2.3 a>2

Let phi=arg z in [0,pi] (conjugation for the rest), theta=pi/a, q=sin theta>0, mu(phi)=cos(phi/a)>=cos theta>0. The principal pole t_+=R exp(i phi/a) has largest real part. Away from phi=pi it exceeds every other principal pole's real growth rate by a uniform positive amount (on any closed subinterval [0,pi−epsilon]), so (1) gives the primary exponential uniformly there. In a sufficiently small fixed neighborhood of pi, the second pole t_−=R exp(i(phi−2pi)/a) is also inside the right half-plane and is included. All other principal poles have absolute arguments at least (3pi−epsilon)/a if present, hence a uniform strictly smaller real growth rate; the finite-cover version of (1) applies. Thus after factoring R^(1−zeta)e^(R mu(phi)), the remaining terms other than these two have exponentially small total (the algebraic integral is polynomial).

Write v=(phi−pi)/a. The two pole angles are v±theta. The modulus ratio of the secondary to primary is exp(2R sin v sin theta)<=1. If at most 1/2, primary dominates. Otherwise |v|=O(1/R), and the phase difference between primary and secondary is

2R cos v sin theta+2(1−zeta)theta=2R q+2(1−zeta)theta+O(1/R).

Choose R_j q+(1−zeta)theta in pi Z. In the comparable region the two terms therefore have phase difference tending uniformly to zero. In either region they cannot cancel. Together with the away-from-pi bound this proves

|G(z)|>=c R_j^(1−zeta) exp(R_j mu(phi))  (5)

on the full circles.

## 3. Entire quotient is a polynomial; positive-ray little-o

On the good circles use (1) for the numerator f_gamma(z,x), splitting at x=A/R for fixed A large enough for the uniform expansions. For 0<x<A/R, boundedness of the entire series on |z x^a|<=A^a and gamma>1−1/p give ||f_gamma||_{p,small}<=C R^(1−gamma−1/p). On the complementary interval the algebraic remainder from (1) has norm bounded by a fixed power of R, since its pointwise size is O(R^-a x^(gamma−a−1)), with x>=A/R. The exponential terms are bounded in norm by C R^(1−gamma) max(1,exp(u)) in 2.1 and 2.2 (in the outer sector of 2.1 there are no exponential terms); in 2.3 use C R^(1−gamma) exp(R mu(phi)) since the number of poles is fixed and primary real rate is maximal. The denominator lower bounds (2)--(5) show the ratio ||f_gamma(z)||_p/|G(z)| is bounded by a fixed power of R on all good circles: in 2.1 or 2.2(4) the algebraic lower bound controls polynomial remainder and, when u>=0, the exponential lower bound controls the exponential terms; in 2.2(3) and 2.3 the lower bounds already control both. In 2.1 when u<0 the numerator is polynomially bounded. Thus for any h in the annihilator, entire Q_h has polynomially bounded maxima on an unbounded sequence of circles. Cauchy's estimates force all sufficiently high Taylor coefficients to vanish, so Q_h is a polynomial.

The positive real ray gives a stronger bound that will determine the degree. For z=R^a>0, the pole t=R is uniquely dominant for every a>0 (other principal poles, if included, have strictly smaller real growth rate). Thus

G(R^a)~a^(-1) R^(1−zeta)e^R,
F_h(R^a)=a^(-1) R^(1−gamma) integral_0^1 e^(Rx)h(x)dx + negligible error.

Here the error divided by the denominator is exponentially small times a power of R: split at A/R as above, bound algebraic part polynomially and any other exponential by C R^(1−gamma)e^(cR) for some c<1 (replace c by max(c,0)). The main integral satisfies

integral_0^1 e^(−R(1−x))h(x)dx=o(R^(-1/p)).

Indeed split at 1−epsilon: the first part is exponentially small, and Hölder on the remaining interval gives C R^(-1/p)||h||_{p',(1−epsilon,1)}, which tends to zero relative to R^(-1/p) as epsilon decreases. Therefore

Q_h(R^a)=o(R^(-beta−1/p)).  (6)

If beta>=−1/p this already forces the polynomial to be zero, hence h=0 by the moment argument below. For beta<−1/p, a nonzero polynomial of degree d satisfies the strict bound ad<−beta−1/p (the little-o, not merely big-O, handles the equality case).

## 4. Positive degree impossible: exact beta-integral shift remainder

Suppose beta<−1/p and Q_h(z)=sum_{j=0}^d c_j z^j with c_d nonzero. Define s_j=−beta−aj>1/p by (6), and h_j(x)=(1−x)^(s_j−1)/Gamma(s_j). Each is in L^{p'} since (s_j−1)p'>−1. By termwise beta integration,

F_{h_j}(z)=E_{a,gamma+s_j}(z)=E_{a,zeta−aj}(z)
           = z^j G(z)+ sum_{k=0}^{j−1} z^k/Gamma(zeta−a(j−k)).

The last shift formula is exact from the entire series. Put h_star=sum c_j h_j. Then F_{h_star}−F_h is a polynomial of degree<d (zero if d=0).

We use an elementary injectivity fact: if F_g for g in L^{p'} is any polynomial, then g=0. Its Taylor coefficients show integral x^(ak+gamma−1)g(x)dx=0 for all sufficiently large k, say k>=K. The finite complex measure x^(aK+gamma−1)g(x)dx is finite by Hölder (gamma>1−1/p). Its pushforward under y=x^a annihilates every polynomial; polynomial density in C[0,1] implies it is the zero measure. Thus g=0 almost everywhere since the weight is strictly positive on (0,1). This proves the fact, and also the injectivity used when Q_h=0.

Apply this to g=h_star−h. We get h_star=h and every shift-remainder coefficient vanishes. If d>=1, the coefficient of z^(d−1) of the remainder is exactly c_d/Gamma(zeta−a), with no lower j contributing. But zeta−a=gamma−beta−a>gamma+1/p>1 (since s_1>1/p), so the reciprocal gamma factor is strictly positive. Contradiction. Thus d=0 and h is a scalar multiple of h_0.

Conversely, when beta<−1/p, h_0 is admissible and F_{h_0}=G exactly, so the derivative-span characterization in Section 1 shows h_0 annihilates all nonzero full root spaces. This proves the exact codimension-one hyperplane assertion. The rational algebra shadow of the triangular coefficient step is kernel-checked by shift_remainder_top; the proof itself uses the actual gamma factors and complex scalars as above.

## 5. Kernel, range and full-root classification

We give details to ensure the zero-eigenvalue distinction is correct. If Tf=0 and Lf=0, injectivity of I^a implies f=0 (apply I^{m−a}, integer m>a, then m derivatives). Otherwise I^a f=C x^(gamma−1) with C!=0. Applying I^{m−a} gives I^m f=C Gamma(gamma)x^(gamma+m−a−1)/Gamma(gamma+m−a), and taking m derivatives on the open interval forces

f(x)=C Gamma(gamma) x^(gamma−a−1)/Gamma(gamma−a).

If gamma−a is a nonpositive integer the derivative is zero, contradicting C!=0; otherwise this monomial is in L^p precisely when gamma−a>1−1/p. Conversely under that inequality v_0=x^(gamma−a−1)/Gamma(gamma−a) satisfies I^a v_0=u/Gamma(gamma), L v_0=1/Gamma(zeta), so Tv_0=0. Thus the kernel is zero at and below gamma=a+1−1/p, and one-dimensional above it.

For the adjoint kernel, under bilinear duality the adjoint is the right-sided I^a minus a rank-one term with output proportional to (1−x)^(delta−1). Applying the same monomial preimage argument with exponent delta and space L^{p'} shows its kernel can be nonzero only if delta−a=−beta>1−1/p'=1/p; when this holds the kernel is exactly span(h_0), as the beta-integral calculation directly verifies. Hence the closure of the range has exactly the same annihilator as M in all nonexceptional cases, proving M=closure(ran T).

If beta<−1/p and ker T is nontrivial, h_0 pairs nontrivially with v_0: the pairing is 1/Gamma(gamma−a−beta)>0, since both beta-integral parameters are positive. Adding this zero eigenvector to the codimension-one nonzero-root span makes it dense. If ker T=0, no generalized root at zero can exist (T^k injective), so the defect remains. If beta>=−1/p the nonzero roots are already complete. This proves the all-root claim.

Finally when a=zeta=1, G=e^z has no zeros, hence no nonzero eigenvalues. Admissibility delta=1−beta>1/p implies beta<1−1/p, while gamma=1+beta. Consequently gamma<a+1−1/p and the just-proved kernel criterion gives injectivity. There are no generalized root vectors of any eigenvalue. This is the only excluded case in the circle proof and is fully classified.

## Verification scope

This companion is an analytic proof, using elementary rank-one inversion, beta/gamma identities, reciprocal-gamma Hankel integral, Cauchy estimates, and moment density. The exact multiplicity-chain induction and triangular coefficient argument have separate Lean 4.36.0-rc2 algebraic certificates (sims/FractionalCompleteness46.lean, local strict pass; CI commit c3648b9af3aa8d20b071f21fb480588016c7e8e7). The formal certificates do NOT cover the complex asymptotic or Banach-space steps. The new proof is broader than the previously recorded gamma<3 second-order completeness and corrects the literal 2019 exceptional parameter; no novelty beyond the precise author-level theorem is asserted without independent review. Historical spectral theory and unconditional-basis results require external priority comparison.
