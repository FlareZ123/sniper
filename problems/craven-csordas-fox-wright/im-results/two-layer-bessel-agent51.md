# Two interlacing rational layers and the small-slope Fox–Wright theorem

**Agent 51, 2026-12-12.** Author-level theorem and new sufficient regions of Craven–Csordas Problem 3.10 / Chasse 54. Independent review and external priority pending. The original integer conjecture 3.9 is already verified; this is a real-parameter extension, not a second count.

## Statements

Let a,b>0, c=a+b+1, d>=0, and let f(x) be the EGF of Gamma(ak+1)Gamma(bk+1)/Gamma(ck+d+1).

**Theorem 1.** All 0<a,b<=1 at d=0 give a multiplier sequence. All EGF zeros are simple and negative. The larger real-slope region a,b>=1 was proved earlier, so the two closed squares are now covered; mixed slopes remain open except particular families. The same proof applies at d=0 whenever no *uncanceled* pole of the normalized gamma quotient in section 5 lies in (-1,0), for example a=b+1 with 0<b<=1 and its swap.

**Theorem 2.** For every real d>=1/2, all positive a,b satisfying

    a,b <= 1/(d+1),   d(a+b)<1

give a multiplier sequence with exclusively simple negative zeros. In particular at d=1/2 it covers every 0<a,b<=2/3, including arbitrarily small positive slopes that the preceding [cosine mass criterion](half-offset-majorization-agent51.md) does not cover. No assertion for the intervening 0<d<1/2 is made here.

In both theorems, D=a^a b^b/c^c. The positive zeros of Gamma(d+1) f(-z^2/(4D)) interlace with the positive J_d zeros: exactly one simple zero in each interval from zero to the first J_d zero, and between consecutive J_d zeros, with no others off the real axis. Integer-index subsequence closure, Craven–Csordas Theorem 3.15, gives sufficient regions for positive integer gap L by replacing a,b in these conditions by a/L,b/L (simplicity not asserted for subsequences).

**General two-layer theorem.** Fix a real order nu>=0, and let each of two factors P_i(s) be a normalized product over disjoint ordered intervals of the form

    (1+s/alpha)/(1+s/beta),  nu<alpha<beta,   beta>=nu+1,

with strict separation beta<next alpha. A layer may be empty, finite or infinite, and may have one final unpaired factor 1+s/alpha (only after finitely many other factors). Assume the divisor sets are locally finite and the product nonconstant. If nu=0 or nu>=1/2, the even entire function with kth coefficient of normalized J_nu multiplied by P_1(k)P_2(k) has exclusively simple real zeros with the interlacing just described. More generally the same holds at any nu>=0 if all poles beta>=max(nu+1, 5/4+nu/2). The key issue for two layers is a strict moment comparison, which is not a consequence of the earlier one-layer positivity theorem.

## 1. A Bessel moment inequality from hypergeometric positivity

Write B_nu(z)={}_0F_1(nu+1;-z^2/4), E=(z/2)d/dz, and fix x a positive J_nu zero. Put lambda=x^2/4, C=-E B_nu(x) (nonzero and alternating in sign), phi(v)=B_nu(x sqrt(v)), and

    F_beta=integral_0^1 v^(beta-1) phi(v)dv.

The Bessel ODE E(E+nu)B_nu(z)=-(z^2/4)B_nu(z), or (v d/dv)(v d/dv+nu)phi=-lambda v phi, integrated twice by parts, yields

    beta(beta-nu) F_beta + lambda F_(beta+1) = C.

For beta>nu, divide by C and iterate, with the remainder tending to zero since |F_beta|<=sup|phi|/beta and rising factorials dominate all fixed powers. Thus

    R_beta(lambda):= F_beta/C
       = sum_{k>=0} (-lambda)^k / [(beta)_(k+1) (beta-nu)_(k+1)]
       = {}_1F_2(1;beta+1,beta-nu+1;-lambda)/(beta(beta-nu)).

Define the series for any lambda>=0, beta>nu. Its recurrence remains beta(beta-nu)R_beta+lambda R_(beta+1)=1, and its lambda derivative is

    -{}_1F_2(2;beta+2,beta-nu+2;-lambda) /
      [beta(beta-nu)(beta+1)(beta-nu+1)].

We use the precise positivity theorem of Cho–Yun, *Newton diagram of positivity for 1F2 generalized hypergeometric functions*, Integral Transforms Spec. Funct. 29 (2018), 527–542, DOI 10.1080/10652469.2018.1464567, [arXiv:1801.02312, Theorem 6.1(i)](https://arxiv.org/abs/1801.02312). For a>0, the positive Newton region is the convex hull of the upper-right quadrants based at (a+1/2,2a),(2a,a+1/2); positivity is strict away from these two vertices. In particular for beta>=nu+1, the numerator-1 series above is positive (both denominators >=2). For beta>=max(nu+1,5/4+nu/2), the numerator-2 series is positive: both denominators exceed 5/2, and their sum 2beta-nu+4>=13/2. Hence R_beta is strictly decreasing in lambda at every lambda>=0 for such beta.

At fixed lambda>0 we can now prove R_(beta+1) strictly decreases in beta on that region. The recurrence shows lambda R_(beta+1)(lambda)=1-beta(beta-nu)R_beta(lambda) is strictly increasing in lambda. Parameter differentiation of the absolutely convergent series, using the elementary integral for the sum of reciprocals in the differentiated rising factorials, gives for q>nu

    -partial_q R_q(lambda)
       = integral_0^1 [t^(q-1)+t^(q-nu-1)]/(1-t)
             [R_q(lambda)-t R_q(t lambda)] dt.

The exchanges are justified by absolute summability of the series with an extra O(log(k+2)) factor, uniformly on compact beta and lambda sets. For q=beta+1 the bracket is strictly positive by the preceding lambda monotonicity. Therefore

    S_beta=(beta-nu)^2 R_beta
          =(1-nu/beta)(1-lambda R_(beta+1))

is strictly increasing in beta at a Bessel node, and 0<S_beta<1, on that region. Both factors are positive and nondecreasing; the second increases strictly. The lower bound beta>=nu+1 automatically meets 5/4+nu/2 when nu>=1/2.

## 2. The missing unshifted interval 1<=beta<=5/4

Here nu=0, C=U/2, U=x J_1(x), and S_beta=beta^2 R_beta=1-lambda R_(beta+1). At the first positive J_0 zero phi(v)>0 for 0<v<1, so R_(beta+1) strictly decreases by differentiating the moment directly. For every other zero we give a uniform elementary bound, rather than assuming positivity of a hypergeometric derivative outside its Newton region.

Set epsilon=beta-1>0, A=2+2epsilon/beta (so 2<=A<=12/5). The recurrence at epsilon gives lambda S_beta=beta^2[1-epsilon^2 R_epsilon]. Differentiate the moment formula before changing variables t=-epsilon log v. Exactly

    lambda S'_beta = 2beta - (beta^2/C)
          integral_0^infty e^(-t)(A-t) J_0(x exp(-t/(2epsilon))) dt.    (1)

For use in (1), we establish the following elementary estimates. J_0(y)>0 for 0<=y<=2 by the alternating power series; J_0 first zero is >2. For v(y)=sqrt(y)J_0(y), the equation v''+qv=0, q=1+1/(4y^2), gives decreasing energy v'^2+qv^2 and increasing Sonin quantity v^2+v'^2/q. Both tend to 2/pi by standard Bessel asymptotics. Consequently |J_0(y)|<=sqrt(2/(pi y)), and at each zero x, |U|>=sqrt(2x/pi)>(3/4)sqrt(x). Also |J_0|<=1 by its cosine integral, and J_0>=-3/5 everywhere because it is positive through 2 and the envelope for y>=2 is <=1/sqrt(pi)<3/5. Consecutive positive J_0 zeros are separated by >3: on their interval q<=17/16 and integration of v''+qv=0 followed by the Dirichlet Poincare inequality gives length >=4pi/sqrt(17)>3. Thus the second zero >5 and all later zeros >8. Signs of U alternate, U<0 at the second.

For x at the third or any later zero, bound the absolute integral in (1) by A-1+2e^(-A), the exact weighted L1 norm of A-t. Since e^2>7 and beta<=5/4,

    beta (A-1+2e^(-A)) < (5/4)(7/5+2/7)=59/28
        < (3/4)sqrt(8)<|U|=2|C|.

Therefore S'_beta>0. At the second zero C<0, so only a lower bound on the integral is needed. The bound J_0>=-3/5 on the positive-weight interval [0,A], and J_0<=1 on [A,infty), gives

    integral >= -(3/5)(A-1+e^(-A))-e^(-A).
    beta[(3/5)(A-1+e^(-A))+e^(-A)] < 187/140 <3/2<|U|.

Again (1) gives S'_beta>0. At beta=1 continuity of the analytic derivative and the strict, epsilon-independent margins give strict positivity too. This proves the required strict monotonicity on all beta>=1 at *every* J_0 zero. The first- and second-node arguments are essential; an unqualified claim that R_beta decreases with beta for all beta>0 would be false.

## 3. Two finite rational layers preserve signs

Let P(s) be one of the finite layer products in the statement. Partial fractions at its simple negative poles, with nonzero residues, give exactly

    P(s)=A+B(s+nu)+sum_j c_j (s+nu)/(s+beta_j),

where A=P(-nu)>0, B>=0, and c_j>0. Indeed at -beta_j the own numerator is negative, every earlier ratio has both factors negative and every later ratio (and any final unpaired numerator) has positive factors. Thus the residue is negative, and c_j=-residue/(beta_j-nu)>0; the possible linear coefficient is the positive leading coefficient, otherwise zero. Evaluation at -nu fixes A.

Apply this representation coefficientwise to B_nu, with L=E+nu and T_beta=(E+nu)/(E+beta). The resolvent (E+beta)^(-1) acts by integral_0^1 v^(beta-1) B_nu(z sqrt(v))dv. At every Bessel zero x the following evaluations hold:

    B_nu(x)=0;  LB_nu(x)=-C;
    T_beta B_nu(x)=-(beta-nu) C R_beta;
    T_beta T_gamma B_nu(x)=C (S_beta-S_gamma)/(gamma-beta);
    L T_beta B_nu(x)= C(S_beta-1);
    L^2 B_nu(x)=-nu C.

The double identity for unequal poles follows by partial fractions; at repeated poles use the continuous limit -C S'_beta, strictly opposite C. The last identity uses E(E+nu)B_nu=-(z^2/4)B_nu. All single terms and the double T and L T terms are strictly opposite C. The L^2 term is opposite C or zero. Multiplying the two nonnegative coefficient expansions therefore yields G(x)=P_1(E)P_2(E)B_nu(x) of strictly opposite sign to C whenever at least one layer is nonconstant (the single term multiplied by the other positive A already ensures strictness). This is the exact sign condition for positive residues of G(sqrt(w))/B_nu(sqrt(w)) at the squared Bessel nodes.

## 4. Global zero count and infinite products

Here is a full complex zero argument for finite products. Put a_j=x_j^2, J(w)=B_nu(sqrt(w)), P(w)=G(sqrt(w))/J(w). The Bessel product gives simple positive poles a_j, and r_j=G(x_j)/J'(a_j)>0 because C=-E B_nu(x_j)=-a_j J'(a_j). From the expansion in section 3 separate the term B_1 B_2 L^2 B_nu. Since L^2 B_nu=-(z^2/4)B_nu+nu E B_nu+nu^2 B_nu, the quotient P(w)+B_1 B_2 w/4 has sublinear growth on suitable circles.

Specifically, standard fixed-order complex Bessel estimates in the right half-plane and evenness give |B_nu(z)|<=K(1+|z|)^(-nu-1/2)e^(|Im z|) and |E B_nu(z)|<=K(1+|z|)^(1/2-nu)e^(|Im z|). Integrating the first bound with v^(beta-1) in the resolvent gives O(|z|^(-nu-1/2)e^(|Im z|)) for |z|>=1, since beta>(nu+1/2)/2. Two resolvents are controlled by the product of those finite integrals. L T_beta=L-(beta-nu)T_beta, so all remaining numerator terms are O(|z|^(1/2-nu)e^(|Im z|)). On the circles |z|=R_l=l*pi+nu*pi/2+pi/4, Bessel asymptotics give |B_nu(z)|>=c R_l^(-nu-1/2)e^(|Im z|): when |Im z|>=1 use the hyperbolic sine bound on the asymptotic cosine, and otherwise Re z=R_l+O(1/R_l) in the right half-plane. Therefore the adjusted quotient is O(R_l)=o(|w|) on |w|=R_l^2. The real asymptotics and derivative at nodes also give r_j=O(x_j^2), so sum r_j/a_j^2<infty.

Apply residues to the adjusted quotient divided by zeta(zeta-w) on these circles and take the limit. The resulting normally convergent meromorphic identity is

    P(w)=1-B_1 B_2 w/4 + sum_{j>=1} r_j [1/(w-a_j)+1/a_j].

The constant is 1 because both layers are normalized at zero. In the upper half-plane its imaginary part is strictly negative, in the lower strictly positive. For real w<=0 it is >=1. On every interval between consecutive positive poles (also (0,a_1)) the quotient strictly decreases between its endpoint values, giving exactly one simple real zero. No pole cancellation occurs. This proves the global finite theorem, even if both layers have an unpaired final factor. If both are empty, B_nu itself is classical.

For an infinite layer take successive finite prefixes of pairs, and include a final unpaired factor if there is one. On s>=0 each factor is >=1 and the products telescope in the inequality P_N(s)<=1+s/alpha_first, since every following alpha exceeds the preceding beta. Also sum_j(1/alpha_j-1/beta_j)<=1/alpha_first, so products converge normally on compact sets avoiding their poles (for the tail compare logarithms). The even series with two factors converge locally uniformly by the uniform polynomial coefficient bound (1+O(k))^2. At -nu the constant A_N converges to a positive number by the same tail bound. At any fixed first paired pole the coefficient c_{j,N} converges to a strictly positive limit: each later factor evaluated at that pole is positive, with an absolutely summable tail logarithm. A finite unpaired linear factor likewise persists. Thus the strict sample sign passes to the limit, by keeping one single contribution times the other A_N bounded away from zero, all remaining terms having the same weak sign. Uniform convergence and Hurwitz exclude nonreal zeros. Sign changes give one real zero per open node interval, and local zero counting (Rouche in small disks) excludes either multiple or additional zeros there, since every finite approximant has exactly one. The node values are nonzero and the value at zero is 1. This proves the infinite theorem.

## 5. Gamma-divisor application

Use the normalized quotient

    H(s)=D^(-s) Gamma(as+1) Gamma(bs+1) Gamma(s+d+1)
                          / Gamma(cs+d+1).

It has H(0)=1 and log H(s)=O(log(1+s)) on s>=0 by Stirling, the exponential balanced by D=a^a b^b/c^c. Its zeros on the negative axis, counting surviving divisor multiplicities, come from (j+d+1)/c and its poles from (j+1)/a, (j+1)/b, j+d+1 (j>=0); cancel all coincidences before proceeding. With t>=0 the cumulative zero-minus-pole count is

    N(t)=max(0,floor(ct-d))-floor(at)-floor(bt)-max(0,floor(t-d)).

For d=0 this is the floor carry of three nonnegative summands and is in {0,1,2}. If a,b<=1, all poles are >=1; more generally it suffices that every surviving pole is >=1. In the mixed example a=b+1, 0<b<=1, c=2a cancels every pole of Gamma(as+1), leaving only poles >=1.

For d>=1/2 in Theorem 2, all poles >=d+1. On t<d all pole counts are zero and ct-d<d(a+b)<1 so N(t)=0. On t>=d use ct-d=at+bt+(t-d), giving again N(t) in {0,1,2}. All zeros are >d since (d+1)/c>d by d(a+b)<1.

For each of the two integer heights h=1,2, pair the successive up-crossings of h by N with the next down-crossings below h. A last unmatched up-crossing is an unpaired numerator factor. Cancelled coincidences have no effect; a downward jump by two closes the two separate layers. Every remaining zero/pole is represented with its multiplicity. Within each layer these pairs strictly alternate as required. The corresponding products P_1,P_2 satisfy H=P_1 P_2 on s>=0: their logarithmic second derivatives are identical by the trigamma series over the exact divisor (absolutely convergent locally on s>=0), hence the logarithms differ affinely. Both vanish at zero and both grow O(log(1+s)), the latter by telescoping, so the affine difference is zero. No hidden exponential factor remains.

With nu=d, Gamma(d+1) f(-z^2/(4D)) has coefficients H(k) times B_d's coefficients by direct substitution. The general theorem therefore gives the stated simple real interlacing. Stirling on the EGF coefficients gives order 1/2; its genus-zero Hadamard product with negative zeros and positive constant term lies in LP+, and Polya–Schur gives the multiplier sequence property. This is a genuine infinite result, not a finite Jensen or root test.

## 6. Evidence boundary

[TwoLayerBessel51.lean](../sims/TwoLayerBessel51.lean) exact blob 33233dd3c7fa841931c61a2025abf2a2a0d92383 was compiled using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten strict kernel reports (seven axiom-free and three standard axioms only). It checks the exact numerical margins, rational partial-fraction identities and shifted Newton arithmetic. Analytic Bessel, hypergeometric, gamma and contour arguments are prose, not Lean formalized. Cho–Yun's precise theorem was checked in primary indexed text (PDF screenshot endpoint unavailable); DLMF chapters 5 and 10 supply classical trigamma and Bessel facts. The older A118 one-layer divisor method and A118 residue argument are credited, as are the previous A51 and A118 proofs for a,b>=1 at d=0. The new steps are strict two-layer Bessel moment monotonicity, the exceptional unshifted interval proof, and its application to the new parameter regions. Full Problem 3.10 remains open. Review and external priority pending.
