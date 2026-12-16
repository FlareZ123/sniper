# Sharp mixed-width integer Bernstein order with width-relative spatial anchors

Agent 87, 2026-12-09; issue #4265. Author-level analytic result, independent review and external priority pending; no new original-problem count. This advances the genuinely mixed-width problem, unlike the preceding fixed-width subspace and transverse-density results. It replaces global atom degree by a radial pole budget in the presence of arbitrary cancellations.

## 1. Statement

Fix d>=2, integer N>=2, 1<p<infinity, s>0, sigma=s/d, 1/tau=1/p+sigma, beta=d/p. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0, F in L_p(R^d).

Allow real or complex coefficients, all collisions, and arbitrary width ratios. Suppose there exist g anchor points c_1,...,c_g in R^d and an assignment i -> j(i) such that

    |b_i-c_(j(i))| <= D w_i                                  (1)

for some fixed D>=0. We may assume g<=n by discarding unused anchors. There is NO restriction on distances between anchors, no ratio bound on widths within or across anchor groups, and no restriction on the number of atoms sharing an anchor.

**Theorem.** If beta-2N is not a nonnegative integer, then

    ||F||_(dot B^s_(tau,tau)) <= C_(d,N,p,s,D,phi) g^sigma n^s ||F||_p.    (2)

The constant is uniform in g,n and every parameter configuration satisfying (1). In particular, for a bounded number of anchors the power n^s is sharp, by the already established co-centered mixed-width lower bound. This includes arbitrarily many widths at any fixed number of distinct centers (take D=0), and centers that can move proportionally to their own widths about any bounded number of anchors. This strictly enlarges the co-centered and bounded compact-parameter classes; a group can contain widths with unbounded ratios. Taking g=n recovers, in the integer case, the previously available general upper n^[s(1+1/d)]. No exact unrestricted-g order or real noninteger extension of (2) is asserted.

The proof uses integer rationality for cancellation of the poles of active atoms. All other geometric and synthesis arguments are independent of integrality. The key local estimate is of interest even without (1).

## 2. Whitney geometry and local observations

Let rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho(x)=min_i rho_i(x). The functions are 1-Lipschitz. Take maximal dyadic half-open cubes Q with side ell_Q<=a inf_Q rho, where a>0 is a sufficiently small fixed constant chosen below. At their centers x_Q,

    ell_Q <= a rho(x_Q), rho(x_Q)<(2/a+2 sqrt(d)) ell_Q.

The second inequality follows from failure for the parent and Lipschitz continuity. Enlarged cubes (e.g. 5Q) have bounded overlap and intersecting ones have comparable sides. Take a smooth nonnegative partition chi_Q subordinate to 2Q, with derivatives of order j bounded by C_j ell_Q^(-j), by normalizing bumps equal to one on Q. Write F_Q=chi_Q F. Assign each Q to a minimizing atom i at x_Q, its anchor c=c_(j(i)), and the dyadic R=2^k with R<=rho(x_Q)<2R. Then

    |x_Q-c| <= |x_Q-b_i|+D w_i <= 2(1+D) R.                   (3)

Since ell_Q comparable to R, the number of Q assigned to any fixed (c,R) is bounded by a constant depending on d,D,a, by disjoint-cube packing.

Fix 1<b<p, a sufficiently large exponent B>d, and define the radial observation

    H_(c,R)=[R^(-d) integral |F(x)|^b (1+|x-c|/R)^(-B) dx]^(1/b),
    U_(c,R)=R^beta H_(c,R).

For any x within a fixed multiple of R of c, annular summation gives H_(c,R)<=C [M(|F|^b)(x)]^(1/b), where M is the usual Hardy--Littlewood maximal operator. Consequently, by (3), disjointness and ell_Q comparable to R,

    sum_Q U_(c(Q),R(Q))^p <= C ||F||_p^p.                    (4)

There is also a radial endpoint observation bound for each fixed anchor separately:

    sum_(R dyadic) U_(c,R)^p <= C ||F||_p^p.                (5)

Indeed bound H_(c,R) by the essential infimum of [M(|F|^b)]^(1/b) on R<=|x-c|<2R, multiply by R^d in its p-th power, and integrate on the disjoint annuli. The maximal theorem applies since p/b>1. Summing (5) over g anchors costs g, unlike (4); we will absorb that cost by using (4) near endpoints and (5) only deep in gaps.

## 3. Weighted radial pole budget and active denominators

For an anchor c and scale R put

    A_i=(w_i^2+|b_i-c|^2)^(1/2), a_i'=A_i/R,
    D_(c,R)=sum_i min(a_i',1/a_i').

The notation a_i' is a normalized geometric distance, not an original coefficient. For every fixed c,

    sum_(R dyadic) D_(c,R) <= C n,                           (6)

by summing the two geometric strings on either side of A_i for each atom.

We prove the following cancellation-safe local inverse estimate for any Whitney Q assigned as in (3):

    ||partial^nu F_Q||_p <= C_L [(1+D_(c,R))/ell_Q]^|nu| U_(c,R),
                              |nu|<=L,                     (7)

for every fixed integer L. It is not a pointwise derivative bound based solely on the number of nearby poles. The proof uses a weighted Poisson observation and truncation of the ENTIRE mixed Laurent expansion after multiplication by active denominators.

Normalize z=(x-c)/R and q(z)=z dot z, with its polynomial meaning on complex z. Let z_Q=(x_Q-c)/R. Choose small fixed eta>0 and large fixed K>1, specified in Sec.4. Call indices near if a_i'<=eta, far if a_i'>=K, and active otherwise. Let A be the active set, h=|A|. Then h<=max(1/eta,K) D_(c,R). Define the polynomial

    P_A(z)=prod_(i in A) [q(z)-2 ((b_i-c)/R) dot z+(a_i')^2]^N,
    L_A=2N h.

Its degree is L_A (with empty product one). Put

    H(z)=P_A(z) F(c+Rz).

For a real unit direction omega, the radial slice H(t omega) is rational in complex t. The active poles have been canceled exactly, since N is integer. The other quadratics have roots u_i +/- i v_i, v_i>0, both of modulus a_i'. Thus H(t omega) is holomorphic on the annulus eta<|t|<K. The active part of H is polynomial. The near part is exterior Laurent multiplied by a polynomial, the far part interior Taylor multiplied by a polynomial. No estimate of the separate original sums is assumed.

We claim that for any two fixed circle radii r_- and r_+ with 2 eta<r_-<1<r_+<K/2, the Laurent coefficients h_l(omega) of the entire H satisfy

    ||h_l||_(L_b(S^(d-1))) <= C exp(C D_(c,R)) r_e^(-l) H_(c,R),
                       e in {-,+}.                         (8)

Constants may depend on the fixed radii, thresholds and other fixed parameters, not on n or the pole configuration.

To prove this fix omega, set f(t)=F(c+Rt omega), D_A(t)=P_A(t omega). In the upper half-plane multiply f(t)D_A(t) by the Blaschke product of all inactive upper poles, each repeated N times:

    B_+(t)=prod_(i not active) ((t-z_i)/(t-conjugate z_i))^N.

The product is holomorphic after cancellation. For t=r_e exp(i theta), y=Im t>0, use

    log |B_+(t)|^(-1)
       <= C N sum_(i not active) y v_i / |t-z_i|^2
       <= C sum_(near) a_i' + C sum_(far) 1/a_i'
       <= C D_(c,R).

The first inequality is log(1+u)<=u applied to the two squared distances; for near poles |t-z_i|>=r_e/2, and for far poles it is >=a_i'/2. No factor from the inactive pole count alone occurs. To handle the active polynomial growth and the radial volume element, use the holomorphic upper-half-plane function

    G_+(t)=t^((d-1)/b) (t+i)^(-L_A-L_0) B_+(t) f(t) D_A(t),

with the upper-half-plane branch of the indicated power and a fixed integer L_0 chosen sufficiently large. On the real line,

    |G_+(u)|^b <= exp(C h) |f(u)|^b |u|^(d-1)(1+|u|)^(-B).

Here each active quadratic is bounded by C_K(1+|u|)^2, and the denominator (u+i)^L_A compensates; choose L_0 b>=B. The function decays at infinity, by increasing L_0 if needed, since f is proper rational and the polynomial compensation removes active growth. It extends continuously to the real boundary (the power at zero is nonnegative, and f has no real poles). The subharmonic Poisson bound for |G_+|^b therefore applies, as can also be proved by the maximum principle on expanding half-disks. Bound the Poisson kernel by C/y. Undo the multiplier on the fixed circle, using |t|=r_e, |t+i|<=r_e+1, the Blaschke bound above, and h<=C D_(c,R). This yields

    |f(r_e exp(i theta)) D_A(r_e exp(i theta))|
      <= C exp(C D_(c,R)) |sin theta|^(-1/b)
            [integral_R |F(c+Ru omega)|^b
                          |u|^(d-1)(1+|u|)^(-B)du]^(1/b).

For the lower half-circle use the reflected construction with t-i and lower poles. The power |sin theta|^(-1/b) is integrable since b>1. Cauchy's Laurent coefficient formula, Minkowski in L_b(S), and polar coordinates (the real u integral covers both rays) now give (8) exactly. This argument only tests the actual F, and allows arbitrary cancellation across near, far and active indices.

## 4. Angular polynomial continuation and local approximation

We detail the passage from (8) on real directions to a uniform local complex bound, avoiding any hidden angular coefficient conditioning.

Let H_l(z) be the radially homogeneous term of degree l corresponding to h_l. The far Taylor terms are homogeneous polynomials; the active part is polynomial. The near expansion of an atom has homogeneous terms of the form q(z)^(-N-j) P_(i,j)(z), where P_(i,j) is homogeneous of degree j, j>=0. This follows by binomial expansion: a term with h factors, r of them linear in z and the others constant, has exponent -2N-(2h-r) and after clearing q^(N+j), j=2h-r, numerator degree r+2(j-h)=j. The expansion converges uniformly on a fixed complex neighborhood of z_Q whenever a near atom is present, because then |z_Q|>=1-eta by rho_i(x_Q)>=R and rho_i(x_Q)<=|x_Q-c|+A_i, and q(z) stays bounded away from zero there for a sufficiently small fixed neighborhood. By (3), |z_Q|<=2(1+D). The far expansion converges uniformly on that neighborhood if K is sufficiently large, by the small ratio of the linear-plus-quadratic term to (a_i')^2.

After multiplication by P_A, each term of degree l from the near expansion has j<=L_A+|l|; its denominator can be cleared by a power of q not exceeding N+L_A+|l|. Thus for every nonzero H_l there is an integer K_l between 0 and N+L_A+|l| such that

    P_l(z)=q(z)^(K_l) H_l(z)

is a homogeneous polynomial of degree l+2K_l>=0. Far and active terms, if present at the same l, are homogenized to this degree by the same multiplication. If no near contribution is present take K_l=0. On the real unit sphere P_l=h_l exactly, so the full coefficient (including cancellation) is the data used in (8).

For a homogeneous polynomial P of degree J, its L_b norm on the unit ball equals (bJ+d)^(-1/b) times its L_b norm on the sphere, by polar integration. A polynomial of degree J on a fixed real cube inside the ball has sup on any fixed complex polydisk bounded by C^(J+1) times its real L_b norm on that cube. For example, the elementary Lagrange-node argument in [A71 null-coordinate proof](null-coordinate-linear-degree-agent71.md), Sec.4, eq.(4.2), proves this: choose J+1 well-separated real nodes with values controlled by averaging, use the factorial lower bound for products of differences, and apply coordinatewise. Hence on our fixed normalized complex neighborhood of z_Q,

    |H_l(z)| <= C_*^(1+L_A+|l|) ||h_l||_(L_b(S)),             (9)

where C_* depends on d,N,b,D and the fixed neighborhood, not on eta,K as long as eta<=1/16 and K sufficiently large for convergence. If near terms exist, use the lower bound on |q(z)| and K_l bound to obtain (9); if not, there are no negative exponents or q denominators. In particular we may choose r_-<1/(2 C_*) and r_+>2 C_*, then take eta<r_-/16 and K>16 r_+ large enough for the stated convergence. This order of choosing constants is important.

Equations (8)--(9), with the inner radius for negative l and outer radius for positive l, imply that the truncation

    H^(J)(z)=sum_(|l|<=J) H_l(z)

has uniform error at most C exp(C D_(c,R)) 2^(-J) H_(c,R) on the local complex neighborhood (absorb C_*^L_A since L_A<=C D_(c,R)). The Laurent regrouping is legitimate there by uniform convergence of the near and far expansions, and the polynomial active part is finite. If a near term exists, the neighborhood avoids q=0 as above; otherwise no exterior terms occur.

Every active normalized quadratic is bounded away from zero on this neighborhood. In fact at z_Q its value is (rho_i(x_Q)/R)^2>=1, and its relative change under |z-z_Q|<=c_0 is at most 2c_0 R/rho_i(x_Q)+c_0^2 R^2/rho_i(x_Q)^2, uniformly for all i. Choose c_0 sufficiently small. Thus |1/P_A|<=exp(C h) there. Take J=ceil(C_1(1+D_(c,R))) with C_1 fixed sufficiently large. Divide by P_A to obtain

    G_Q(z)=H^(J)(z)/P_A(z),   sup |F(c+Rz)-G_Q(z)|<=C H_(c,R). (10)

The rational model G_Q has numerator and denominator degrees O(1+D_(c,R)). Indeed clear all q powers in the finite sum by q^K0 with K0<=N+L_A+J (K0=0 if no near terms); numerator degree <=J+2K0, denominator P_A q^K0. On the complex neighborhood all its denominator factors are nonzero and their ratios to the values at z_Q are between fixed positive constants in modulus, before taking powers. Hence ratios of the full denominator are between exp(-C(1+D_(c,R))) and exp(C(1+D_(c,R))). No control of individual numerator coefficients is required.

Here is the local derivative step in detail. Choose the Whitney parameter a sufficiently small so the complex polydisk of side-radius 8 ell_Q about x_Q is inside the above physical neighborhood (size c_0 R). For a rational model of degree <=C M_Q with M_Q=1+D_(c,R) and the displayed denominator ratios, the polynomial real-to-complex bound applied to the numerator on 3Q yields

    sup_(complex polydisk of radius 8 ell_Q) |G_Q((x-c)/R)|
       <= exp(C M_Q) ell_Q^(-beta)
                              ||G_Q((.-c)/R)||_(L_p(3Q)).

The denominator comparison justifies dividing by it both in the real norm and in the complex sup. Truncate the Taylor series about x_Q at degree ceil(C_2 M_Q), with C_2 large fixed. Cauchy's coefficient estimate gives error at most C exp(-M_Q) ell_Q^(-beta)||G_Q||_(L_p(3Q)) on a smaller polydisk covering 3Q, and the same for any fixed normalized derivatives on 2Q. The approximating polynomial has L_p(3Q) norm at most C||G_Q||_(L_p(3Q)). The ordinary interior polynomial Bernstein inequality on nested cubes (one-variable interior interval inequality iterated by Fubini, as in A71 Sec.5) gives its derivatives of order j on 2Q bounded by C_j (M_Q/ell_Q)^j times this norm. Add the Taylor error. By (10), (3) and the local maximal observation, ||G_Q||_(L_p(3Q))<=C R^beta H_(c,R), and the derivatives of the error F-G_Q are bounded by C_j R^(-j) H_(c,R) by Cauchy. Product differentiation with chi_Q proves (7). This is a joint approximation of the whole rational sum; near/far/active pieces are never bounded separately.

## 5. Inactive gaps: exact nonresonant summation

Fix anchor c. Call a dyadic scale active if D_(c,R)>=epsilon_0, with fixed epsilon_0<min(eta,1/K)/2; otherwise call it inactive. By (6), the active scales number O(n), and

    sum_(R active) (1+D_(c,R))^d <= C n^d.                   (11)

The inactive levels form at most O(n) consecutive intervals of dyadic indices, allowing infinite endpoints. On each interval the near/far sets are fixed: no atom can change from a_i'<=epsilon_0 to a_i'>=1/epsilon_0 or conversely between adjacent dyadic scales without an active intermediate value. There are no active denominators in these gaps. The exact radial expansion of F about c thus has only the powers

    Lambda=Z_(>=0) union {-2N-j:j>=0}.

For a finite endpoint e of an inactive interval, write R_e=2^e and let c_l(omega) be the physical radial coefficient. The argument of Sec.3 with P_A=1 and circle radius one in normalized coordinates gives

    ||c_l||_(L_b(S)) R_e^(l+beta) <= C U_(c,R_e).             (12)

There is no exp(Cn) factor because D_(c,R_e)<epsilon_0. The coefficient is the same at every scale in this interval by the exact convergent near/far expansions. Let delta=min(beta,dist(beta,2N+Z_(>=0)))>0. For l in Lambda, |l+beta|>=delta. Bound modes with l+beta<0 using the lower endpoint a, and those with l+beta>0 using the upper endpoint b_0. If an endpoint is infinite in the required direction, the corresponding coefficient is zero: apply (12) along dyadic scales tending to zero or infinity as appropriate and use U_(c,R)<=C||F||_p from (5). Alternatively the innermost interval has no near atoms; the outermost has no far atoms.

At a scale R=2^k in the interval, assigned Q with (3), the angular extrapolation (9) with L_A=0 applies to the complex neighborhood of z_Q. If a near atom exists, q(z) is bounded away from zero as in Sec.4; if none exists the expansion is polynomial-homogeneous with no exterior denominators and z_Q may be zero. Thus, for k at least a sufficiently large fixed H_0 layers from each finite endpoint,

    R^beta sup_(local complex neighborhood) |F(c+Rz)|
      <= C [2^(-delta (k-a)/2) U_(c,R_a)
             + 2^(-delta (b_0-k)/2) U_(c,R_(b_0))].          (13)

Terms at infinite endpoints are omitted. To see the summation explicitly, each mode is bounded by C_*^(1+|l|) (R/R_e)^(l+beta) U_(c,R_e); since |l|<=|l+beta|+beta, the factor C_*^|l| is absorbed by half the endpoint distance exponent when that distance is >=H_0. The remaining geometric series of exponents (integer strings) yields (13). By Cauchy and partition differentiation, (13) provides derivative bounds of the form

    ||partial^nu F_Q||_p <= C ell_Q^(-|nu|) V_Q,

where V_Q is the right side of (13) up to constants. Thus deep gaps have effective degree one and actual exponentially decaying observed mass from their own endpoints.

## 6. Degree budget, anchor dependence, and synthesis

Mark as central every Q at an active (c,R), and every Q in an inactive interval within H_g layers of a finite endpoint, where

    H_g=H_0+ceil(C_delta log(2+g)).

For active Q use (7) with M_Q=1+D_(c,R), V_Q=U_(c,R). For central inactive Q use (7) with M_Q bounded by a fixed constant (set it to one by modifying the derivative constants), V_Q=U_(c,R). By (3) the number of cubes per anchor/scale is uniformly bounded. Equations (6),(11) and O(n) gap intervals per anchor give

    sum_(central Q) M_Q^d <= C g [n^d+n H_g] <= C g n^d,

since g<=n and d>=2. Also sum_(central Q) V_Q^p<=C||F||_p^p by (4), with no g loss. Therefore critical Holder yields

    (sum_(central Q) (M_Q^s V_Q)^tau)^(1/tau)
          <= C g^sigma n^s ||F||_p.                          (14)

For the remaining Q use degree one and (13). Summing the endpoint geometric strings and the bounded number of cubes per scale gives

    (sum_(noncentral Q) V_Q^tau)^(1/tau)
       <= C 2^(-delta H_g/2)
          (sum_(finite endpoints of all anchors) U_(c,R_e)^tau)^(1/tau).

There are O(gn) endpoint observations with bounded multiplicities for each anchor. By (5) their p-power sum is <=C g ||F||_p^p, so Holder bounds the last display by

    C 2^(-delta H_g/2) (gn)^sigma g^(1/p) ||F||_p
           <= C (gn)^sigma ||F||_p,

choosing C_delta large enough in H_g (fixed depending on p,delta). This is <=the right side of (14). The logarithmic buffer absorbs the overlap of different anchors' radial observations without introducing an extra g or n factor in the final bound.

We recall the variable-degree synthesis, also used in [A71 compressed gap geometry](compressed-variable-gap-degree-agent71.md), Sec.6. For fixed integer L>s our pieces satisfy

    ||partial^nu F_Q||_p <= C_L (M_Q/ell_Q)^|nu| V_Q, |nu|<=L.

At tau>=1 group by dyadic effective side lambda comparable to ell_Q/M_Q. Bounded support overlap and Holder give each group's L_tau mass at most C lambda^s times the l^tau norm of M_Q^s V_Q in that group, and its order-L derivative mass at most C lambda^(s-L) times that norm. Young and Taylor cancellation of the Schwartz annular kernel bound the weighted scale-t contribution (t reciprocal frequency) by the summable factor (t/lambda)^(-s) min(1,(t/lambda)^L). Discrete convolution yields the asserted l^tau bound. For tau<=1 sum tau-powers on individual pieces: rescale ell_Q=1, use the L_p convolution bound and Taylor remainder inside a fixed larger ball for t<=1, Holder to L_tau, and Schwartz tails outside. This bounds the weighted norm by C t^(-s) min(1,(M_Q t)^L) V_Q. For t>=1 the L1 mass and Schwartz kernel give C t^(-d+d/p)V_Q. Both estimates have uniformly summable dyadic factors after extracting M_Q^s (use min(s,d-d/p)>0 for large t/lambda). This proves, in both cases,

    ||F||_(dot B^s_(tau,tau)) <= C (sum_Q (M_Q^s V_Q)^tau)^(1/tau).

All arguments can first use finite cube subfamilies. The nonnegative partition converges in L_p to F, fixed Schwartz block convolutions converge pointwise by Holder, and Fatou passes the inequalities to the whole sum. Equations (14) and the deep-gap estimate prove (2).

## 7. Scope and remaining frontier

The weighted radial degree estimate (7) is local and valid at any c with |x_Q-c|<=C R. The width-relative anchor hypothesis only supplies O(1) assigned cubes per anchor and scale; the count (6) then gives the g^sigma n^s bound. This is different from the earlier global-n degree on every bad cube or gap. It avoids estimating a far dense cluster's coefficients, and uses the exact weighted Blaschke observation of the full sum after active poles are removed. A finite anchor set can cover arbitrarily large ranges of widths at each anchor, unlike compact mixed-parameter clouds. Sharpness for bounded g follows by including the existing co-centered lower examples; no new lower is needed.

For arbitrary centers the radial budget can be repeated at as many as n anchors, so this does not remove the last g^sigma factor in the unrestricted problem. A possible next route is to construct a hierarchy of anchors and charge only local radial pole budgets rather than all n poles at every anchor; far dense clusters are the obstruction. The other important limitation is integer N: multiplication by active quadratics to integer powers makes the radial function single-valued and cancels all active poles. For noninteger N this step does not automatically remove branch singularities of the other summands. Extending (7) through fractional branches is open. The nonresonance is used only in (13), and constants may depend on the distance to resonance. No formalization or independent acceptance is claimed. Source: Morten Nielsen, arXiv:2612.06542v1, Problem 5.3.1(b).