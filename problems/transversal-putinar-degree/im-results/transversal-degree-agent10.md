# Sharp Putinar degree at an arbitrary transverse corner

**Agent 10, 8 December 2026. Complete author-level affirmative candidate.**
This proves the literal Conjecture 2 of Lorenzo Baldi and Michal Kočvara, arXiv:2612.07255v1 (4 Dec 2026), §2.2, p.8, and the general-transversal question recorded in Blomenhofer et al., arXiv:2610.24638v1, Remark 2.13, and Goel, Hexagon 2612.00320v1, Open Problem 5.1. Independent A/B review and external priority review pending. No new verified-original count.

## 1. Statement

Let g_1,...,g_s be real polynomials on R^n, S={g_i>=0 all i}, and Q(g) their quadratic module, i.e. sums of terms sigma_i g_i with sigma_i sums of polynomial squares and g_0=1. The degree of a certificate is the maximum degree of its individual terms, and sosdeg is the minimum such degree (infinity if no certificate).

**Theorem.** Suppose g_1(z)=g_2(z)=0, their two gradients at z are linearly independent, g_i(z)>0 for every i>2, and Q(g) is Archimedean. There are constants c,C,epsilon_0>0 depending on g and the chosen z such that, for 0<epsilon<epsilon_0,

    c epsilon^(-1/4) <= sosdeg_g(g_1 g_2 + epsilon)
                      <= C epsilon^(-1/4).

In fact the lower bound is entirely local and needs no Archimedean hypothesis. The upper bound needs only the Archimedean hypothesis and nonempty S, no gradient or intersection conditions anywhere. It has a direct elementary proof in section 5, not dependent on the full recent quantitative Putinar theorems.

## 2. A localized polynomial Markov lemma

For a positive integer m, write T_m for the Chebyshev polynomial with T_m(cos theta)=cos(m theta). On [0,1] define the polynomial

    K_m(t) = (1 - T_m(1-2t))/(2m^2 t),  K_m(0)=1.

This is a polynomial of degree at most m-1: the numerator has a factor t, and T'_m(1)=m^2, which follows by the cosine identity and the limit sin(m u)/sin u -> m. If t=sin^2(u), 0<u<=pi/2, then

    K_m(t) = sin^2(m u)/(m^2 sin^2 u).

The sine addition formula and induction give |sin(m u)|<=m|sin u|; thus

    0 <= K_m(t) <= min(1,1/(m^2 t))     (0<t<=1).            (1)

We will also use K_m(-s^2)>=1 for real s>=0. For s>0 take u=arcsinh(s) and apply T_m(cosh(2u))=cosh(2m u), an immediate identity from the Chebyshev recurrence. The ratio is sinh^2(m u)/(m^2 sinh^2 u)>=1 by the hyperbolic addition formula and induction. At s=0 this follows from K_m(0)=1.

**Lemma (weighted endpoint derivatives).** Fix L>0, 0<=alpha<=2, beta>=0. Let P:[0,L]->R^N be a polynomial vector of degree at most m>=1, with arbitrary finite N. If for 0<t<=L

    ||P(t)|| <= A (t^alpha + eta t^(-beta)),                 (2)

where A>=0 and eta>=0, then for j=0,1,2,

    ||P^(j)(0)|| <= C A m^(2j) (m^(-2alpha)+eta m^(2beta)).  (3)

Here C depends only on L,alpha,beta,j, not on m,N,A,eta.

**Proof.** Set H(t)=K_m(t/L)^2 and Q(t)=H(t)P(t). Then H(0)=1, ||H||_infty<=1, deg H<=2m-2, deg Q<=3m. Vector-valued Markov on [0,L] gives ||Q'||_infty <= (18m^2/L)||Q||_infty: apply scalar Markov to <w,Q> for each unit w, then take the supremum over w. The argument and constants are independent of N, and the same method gives iterated derivative bounds.

Set h=L/(36m^2) and M=||Q||_infty. If a maximum of ||Q|| lies at t<h, the derivative bound implies ||Q(h)||>=M/2. If a maximum lies in [h,L], no loss occurs. Hence M<=2 sup_{[h,L]}||Q||. For t in this interval, (1) gives

    t^alpha H(t) <= (L/m^2)^alpha,
    t^(-beta) H(t) <= h^(-beta).

For the first inequality split at t=L/m^2 and use alpha<=2; for the second use H<=1. Thus M<=C_0 A(m^(-2alpha)+eta m^(2beta)). Repeated Markov gives ||Q^(j)(0)||<=M (18m^2/L)^j. Also |H^(j)(0)|<=(8m^2/L)^j for j=1,2 by scalar Markov. Finally Q(0)=P(0), Q'(0)=P'(0)+H'(0)P(0), and Q''(0)=P''(0)+2H'(0)P'(0)+H''(0)P(0). Sequential substitution yields (3). QED.

The kernel localization is essential: an unweighted Markov bound on a full fixed interval loses powers of m. No rational or exact algebraic parametrization of the constraint boundaries is needed.

## 3. Feasible polynomial probes near the corner

By linear independence choose fixed vectors v_1,v_2 with

    D_{v_1} g_1(z)=D_{v_2} g_2(z)=1,
    D_{v_2} g_1(z)=D_{v_1} g_2(z)=0.                        (4)

Choose w_1 so that D_{w_1}g_2(z)+D^2_{v_1 v_1}g_2(z)/2=1; this is possible as the gradient of g_2 is nonzero. Likewise choose w_2 for g_1 and v_2. Define curved probes

    c_1(t)=z+t v_1+t^2 w_1,    c_2(t)=z+t v_2+t^2 w_2.

Taylor expansion gives g_1(c_1(t))=t+O(t^2), g_2(c_1(t))=t^2+O(t^3), and the reverse for c_2. Take also the three straight probes

    z+t(v_1+v_2), z+t(v_1+2v_2), z+t(2v_1+v_2).            (5)

Both active g's have positive linear coefficient on each straight probe. All the other g_i are strictly positive at z. Consequently there is one L>0 and fixed positive comparison constants so that, for t in (0,L], all five probes lie in S; on c_1, g_1 is comparable to t and g_2 to t^2, on c_2 these are reversed, on (5) both are comparable to t, and g_i for i>2 are bounded below by a positive constant on every probe. We may choose L<=1. All comparisons are independent of epsilon and of any certificate.

## 4. Lower bound

Suppose

    g_1 g_2 + epsilon = sum_{i=0}^s g_i sigma_i,
    sigma_i=||q_i||^2, g_0=1,                               (6)

is a certificate of degree D. Here q_i is a finite polynomial vector, one component per square. Its components have degree <=D (indeed <=D/2, since the highest homogeneous squares cannot cancel, and degrees add on multiplication by a nonzero generator). A composition with any of our probes has degree <=2D. In all bounds below we may choose an arbitrary integer m>=max(1,2D). Write

    eta=sqrt(epsilon), a=m^2 eta, b=1/m.

Constants denoted C can change from line to line; they depend only on g,z and our fixed probes, never on the certificate, its number of squares, m or epsilon. We may assume a<=1, since a>1 already yields m>epsilon^(-1/4).

Every summand in (6) is nonnegative on S. Thus at any point of a probe with g_i>0,

    ||q_i||^2 <= (g_1 g_2+epsilon)/g_i.                     (7)

**Inactive terms i=0 and i>2.** At z, ||q_i(z)||<=C eta. On c_1 and c_2, (7) gives

    ||q_i(c_j(t))|| <= C(t^(3/2)+eta).

Apply (3) with alpha=3/2, beta=0, j=1, using c'_j(0)=v_j:

    ||D_{v_j}q_i(z)|| <= C(m^(-1)+m^2 eta)=C(b+a).

On each of the straight probes with direction v in (5), (7) gives ||q_i(z+t v)||<=C(t+eta). Formula (3) with alpha=1, beta=0, j=2 implies ||D^2_{vv}q_i(z)||<=C(m^2+m^4 eta)=C m^2(1+a). The identity for every symmetric bilinear form B,

    2 B(v_1,v_2) = 5 B(v_1+v_2,v_1+v_2)
                    - B(v_1+2v_2,v_1+2v_2)
                    - B(2v_1+v_2,2v_1+v_2),

then gives ||D^2_{v_1 v_2}q_i(z)||<=C m^2(1+a).

By Cauchy-Schwarz, the first derivative of sigma_i=||q_i||^2 is bounded by 2||q_i|| ||Dq_i||, and its mixed derivative equals

    2 <D_{v_1}q_i,D_{v_2}q_i> + 2 <q_i,D^2_{v_1 v_2}q_i>.

Therefore at z

    |sigma_i|<=C eta^2,
    |D_{v_j} sigma_i|<=C eta(b+a),
    |D^2_{v_1 v_2}sigma_i|<=C[(b+a)^2+a(1+a)].

Since 0<=a,b<=1 and eta=a/m^2, all these bounds are <=C(a+b). The mixed product rule with the fixed values and derivatives of g_i yields

    |D^2_{v_1 v_2}(g_i sigma_i)(z)| <= C(a+b).              (8)

**Active term i=1.** On c_1, use (7) to divide by g_1 comparable to t:

    ||q_1(c_1(t))|| <= C(t+eta t^(-1/2)).

Formula (3) with alpha=1,beta=1/2,j=0 gives

    ||q_1(z)|| <= C(m^(-2)+m eta) = C(b+a)/m.               (9)

On the straight probes we instead obtain ||q_1(z+t v)||<=C(t^(1/2)+eta t^(-1/2)). Formula (3) with alpha=1/2,beta=1/2,j=1 gives ||D_v q_1(z)||<=C(m+m^3 eta)=C m(1+a). Subtract the first derivatives along v_1+2v_2 and v_1+v_2 to obtain the same bound on D_{v_2}q_1(z). By (9),

    |sigma_1(z)| <= C(b+a)^2/m^2,
    |D_{v_2}sigma_1(z)|<=C(b+a)(1+a)<=C'(b+a).

By (4) and g_1(z)=0, the mixed derivative of g_1 sigma_1 at z equals

    D^2_{v_1 v_2}g_1(z) sigma_1(z) + D_{v_2} sigma_1(z).

Both terms are <=C(a+b) in absolute value. Interchanging indices gives the same conclusion for g_2 sigma_2, now using c_2 and the difference of the first derivatives along 2v_1+v_2 and v_1+v_2. Thus (8) holds for every i.

Finally (4) and g_1(z)=g_2(z)=0 imply D^2_{v_1 v_2}(g_1g_2+epsilon)(z)=1. Differentiating (6), summing (8) and using the triangle inequality gives

    1 <= C_* (m^2 sqrt(epsilon)+1/m) whenever a<=1.         (10)

To avoid any preliminary assumption that D diverges, fix M>=max(1,2C_*) an integer and choose m=max(2D,M). For sufficiently small epsilon, M^2 sqrt(epsilon)<min(1,1/(2C_*)); then m=M would contradict (10). Hence m=2D. If a<=1, (10) gives 1/2<=C_* m^2 sqrt(epsilon); if a>1 this is replaced by m^2 sqrt(epsilon)>1. In either case D>=c epsilon^(-1/4) for a fixed positive c. This proves the lower bound. (For epsilon=0, arbitrarily large m in (10) also gives the familiar nonmembership.)

Notice that the argument only uses two quadratic curves with the prescribed first and second Taylor coefficients, not exact boundary curves. It applies without restriction on the degrees or curvatures of the two generators or on global LICQ.

## 5. Direct matching upper bound

We first construct a univariate polynomial that lies below sqrt(t) on [0,1] and whose **squared** residual is O(m^-2). Use the same polynomial K_m as in (1). For s>0 let

    P_{m,s}(t) = t [1-K_m(t)/K_m(-s^2)]/(t+s^2).

The quotient is a polynomial because the numerator vanishes at -s^2, and P_{m,s} has degree <=m-1. From (1) and K_m(-s^2)>=1,

    0 <= P_{m,s}(t) <= t/(t+s^2)   (0<=t<=1).

Define the coefficientwise integral

    p_m(t) = (2/pi) integral_0^infty P_{m,s}(t) ds.

This defines a polynomial of degree <=m-1. Indeed, evaluate at m fixed distinct nodes in [0,1]; each evaluation is bounded by min(1,1/s^2), and the fixed inverse Vandermonde matrix bounds all coefficients by a constant depending on m times this integrable function. Thus the coefficient integrals converge and commute with evaluation. In particular p_m(0)=0. For t>0 the integral of (2/pi)t/(t+s^2) is sqrt(t), so

    0 <= sqrt(t)-p_m(t)
       = (2/pi) integral_0^infty [t/(t+s^2)] [K_m(t)/K_m(-s^2)] ds
       <= sqrt(t) K_m(t).

Hence, writing r_m(t)=t-p_m(t)^2 and c_m=2/m^2,

    0 <= r_m(t) <= 2t K_m(t) <= c_m     (0<=t<=1).           (11)

The endpoint t=0 follows directly. Both r_m and c_m^2-r_m^2 are nonnegative on [0,1]. We invoke the classical univariate Markov-Lukacs theorem: a polynomial nonnegative on [0,1] of even degree 2k has a representation A^2+t(1-t)B^2 with deg A<=k, deg B<=k-1 (sums of squares also suffice); one of odd degree 2k+1 has a representation t A^2+(1-t)B^2 with deg A,deg B<=k. Zero and constant cases are immediate. The identity

    t(1-t)=t(1-t)^2+(1-t)t^2

converts the even case to the quadratic module generated by t and 1-t with total term degree at most the original degree plus one. In particular both polynomials in (11) have interval-module certificates of degree O(m).

Since Q(g) is Archimedean, S is compact. Choose constants B_i>max(0,max_S g_i) for i=1,2, and write A=g_1/B_1, B=g_2/B_2. These two polynomials take values in [0,1] on S and are in Q(g); the polynomials 1-A and 1-B are strictly positive on S, so each has a fixed degree certificate in Q(g) by the ordinary Putinar theorem. Substituting either A or B into an interval-module certificate of degree O(m) gives one in Q(g) of degree O(m): composition multiplies degrees by a fixed constant and replacing the two generators incurs only a fixed additive cost.

Write p=p_m(A), q=p_m(B), r=A-p^2, s=B-q^2, c=c_m. The following exact polynomial identity holds:

    AB+c^2 = A q^2 + p^2 s + (r+s)^2/2
                + (c^2-r^2)/2 + (c^2-s^2)/2.               (12)

The first summand is a generator times a square (up to a positive constant). The second is a square times the interval certificate of s. The third is a square. The final two have the interval certificates from (11). The quadratic module is closed under addition, nonnegative scalar multiplication and multiplication by a square, with corresponding additive degree costs. Thus (12) proves AB+c_m^2 belongs to Q(g) with degree O(m). Take m=ceil((4 B_1 B_2/epsilon)^(1/4)) or any larger positive integer. Then B_1B_2 c_m^2<=epsilon; multiply (12) by B_1B_2 and add the nonnegative constant epsilon-B_1B_2 c_m^2. The resulting certificate for g_1g_2+epsilon has degree O(epsilon^(-1/4)). QED.

This is stronger in scope than an application of an upper bound requiring global LICQ, which is not assumed in the literal conjecture. The only general membership theorem used here is strict Putinar for the fixed positive complements 1-A and 1-B, not for an epsilon-dependent polynomial.

## 6. Companion consequences

### (a) General fixed preordering elements

For any finite fixed list of generators of an Archimedean module and any fixed preordering element f=sum_I sigma_I prod_{i in I} g_i, the upper bound sosdeg_g(f+epsilon)=O(epsilon^(-1/4)) also follows directly. This extension is not claimed as a separate novel original solution; quantitative cube transfer may already imply it.

Here is the constructive proof. Normalize all generators to A_i=g_i/B_i in [0,1] as above, and expand a product of the A_i using A_i=p_m(A_i)^2+r_m(A_i). Terms with zero or one residual are already in Q(g). Consider a term with k>=2 residuals, writing it as P^2 R where P is the product of the remaining p_m(A_i), R the product of the k residuals. Write c=c_m>0. Telescoping gives c^(2k)-R^2 in Q(g): each summand of the telescope has the form (positive constant) times a square times c^2-r_m(A_j)^2, which has an interval certificate. Then

    R+c^k = [(R+c^k)^2+(c^(2k)-R^2)]/(2c^k)

is in Q(g). Likewise 1-P^2 is in Q(g), by telescoping the product of the p_m(A_i)^2 using 1-p_m(t)^2>=0 on [0,1] and their interval certificates. Consequently P^2 R+c^k=P^2(R+c^k)+c^k(1-P^2) is in Q(g). All costs are O(m) for a fixed list. Adding the expansions shows each normalized product plus a constant O(m^-4) is in Q(g); an empty or single factor requires no shift. Rescale by the fixed B_i and multiply each product certificate by its fixed SOS coefficient sigma_I. The shift can be replaced by a constant times its size using a fixed strictly positive complement C_I-sigma_I in Q(g), which exists by strict Putinar and compactness. Summing the finitely many certificates and choosing m of order epsilon^(-1/4) completes the extension.

### (b) Local obstruction with additional positive factor

The lower proof works unchanged for f=h g_1 g_2 where h is a fixed polynomial with h(z)>0 and f>=0 on S: on the five fixed probes, f is bounded above by a constant times g_1g_2; the mixed derivative of f at z equals h(z)>0. Replace the left side 1 in (10) by h(z). Thus any such preordering element with a transverse double-zero corner and all other generators inactive there has the sharp exponent 1/4. The C3 cube counterexample in the neighboring dossier can accordingly be strengthened by taking its z=0 square face: the lower bound on sosdeg(xy+delta) is now Omega(delta^(-1/4)) instead of the earlier elementary Omega(delta^(-1/8)). The original C3 conclusion is unchanged.

## 7. Lean evidence and prior scope

See sims/Transversal10.lean, checked locally on Lean 4.36.0-rc2 with import Std. All 17 named theorems pass; the only axioms printed are propext, Classical.choice, Quot.sound. These are ordered-field algebraic statements, not numerical testing: exact upper certificate (12), interval product and residual/shift inequalities, product differentiation via two- and four-coordinate jets, recovery of mixed second directional derivatives from the three interior probes, arbitrary-length SOS sum, and final scale inequality. The real-analytic Markov localization, Chebyshev identities and integral, geometric probe construction, ordinary Putinar and Markov-Lukacs theorems remain analytic, not claimed end-to-end Lean-formalized.

Primary source: Baldi–Kočvara arXiv:2612.07255v1 p.8, Conj. 2. Blomenhofer, Gribling, Henrion, Korda, Kumar, Magron, Slot, Vargas, Vera, arXiv:2610.24638v1, Theorem 2.12 and Remark 2.13 give the sharp cube case and explicitly state the more general transverse conjecture. Theorem 2.19 requires global LICQ; no such requirement is used here. Goel, "Putinar Degree Lower Bounds on Simplices, Lenses, and Spectrahedra", Hexagon 2612.00320v1 (3 Dec 2026), Theorems 1.1 and 1.2 give simplex and two-ball lens cases, and Open Problem 5.1 (p.11) explicitly leaves the general transverse corner unresolved, noting the lack of rational parametrizations. The proof here uses a different Markov localization mechanism and only quadratic approximate-boundary probes; it covers the general case. The bounded priority screen on 8 Dec 2026 found these partial results but no general resolution; independent scoped novelty review remains required. Source text verified through indexed PDF mirrors; screenshot service failed. See resources/source.md.
