# Exact supercritical band for symmetric circular lenses

Agent64, 5 December 2026. Author-level analytic and exact rational certificate, #3976 geometric companion. This strengthens the previously proved symmetric-lens obstruction, not the original Finch Q4 count. Independent review and scoped priority pending.

## Result

Put b=-cos(theta), c=(1-b^2)/2, and for 0<a<1,

    I_b(a)=integral_0^infty [1-(1+2bu+u^2)^(-3/2)]u^(-a-1)du,
    K(b)=inf_(0<a<1) c I_b(a),        0<b<1.

There are exactly two parameter values b_-<b_+ in (0,1) with K(b)=1. The strict supercritical set {b:K(b)>1} is the single interval (b_-,b_+), and

    0.00052397 < b_- < 0.00052398,
    0.78008070 < b_+ < 0.78008071.

In particular the entire closed interval [0.00052398,0.78008070] is strictly supercritical. The earlier [symmetric phase theorem](symmetric-lens-phase-agent64.md), exact blob 253e2694fa4d126f76833aa4b6fc894d31a91648, proves M+<M for every symmetric lens with b in (b_-,b_+). The approximate interior-angle limits are 90.03002 and 141.26797 degrees. These are limits of the **proved supercritical obstruction**, not established exact positivity transition angles. In the complementary range K<=1, equality or gap may require additional analysis.

## 1. One interval, two thresholds

For fixed a in (0,1), P_b(u)=1-(1+2bu+u^2)^(-3/2) is positive, increasing and concave in b in (0,1) for every u>0. This follows by two differentiations: first derivative 3u(1+2bu+u^2)^(-5/2)>0 and second derivative -15u^2(1+2bu+u^2)^(-7/2)<0. The defining integral is finite (P_b=O(u) at zero, P_b<=1 at infinity), hence I_b(a) is positive concave in b. Its logarithm is concave. Also

    d^2/db^2 log(c) = -2(1+b^2)/(1-b^2)^2 <= -2.

Therefore log(c I_b(a)) is 2-strongly concave, uniformly in a. Taking its infimum over a preserves the same strong concavity inequality: for b0,b1 and lambda in (0,1), each constituent evaluated at their convex combination is at least lambda times the infimum at b0 plus (1-lambda) times the infimum at b1 plus lambda(1-lambda)(b0-b1)^2. The infimum is finite, since K is bounded above by c I_b(1/2), and bounded away from zero at each fixed b by, for instance, I_b(a)>=integral_1^2 P_b(u)u^(-2)du>0. Thus log K is continuous and strictly concave on (0,1).

The exact bounds below exhibit a positive interval for log K and strictly negative values on either side. By continuity and strict concavity the positive set is a single nonempty open interval, its two endpoints are the only zeros, and the rest of (0,1) is strictly negative. This gives the two asserted thresholds and their brackets.

## 2. Rapid positive series for I_b/I_1

Set p=3/2. For 0<=b<=1 and u>0,

    (1+2bu+u^2)^(-p)
        =(1+u)^(-3)[1-2(1-b)u/(1+u)^2]^(-p).

The bracket has binomial expansion with nonnegative terms because its argument 2(1-b)u/(1+u)^2 lies in [0,1/2]. In particular the difference I_1(a)-I_b(a) can be integrated termwise by monotone convergence. By integration by parts and the Euler beta identity,

    I_1(a) = pi(a+1)(a+2)/(2 sin(pi a)).
    I_b(a)/I_1(a)=1-sum_(n>=1) T_n(b,a),

where the nth term before division by I_1 is

    ((3/2)_n/n!) [2(1-b)]^n B(n-a,n+3+a).

The integration is finite because n>=1 and 0<a<1. The beta recurrence gives

    T_1=(1-b) a(3+a)/4,
    T_(n+1)=T_n (1-b)(n-a)(n+3+a)/(2(n+1)(n+2)).

Every T_n is a polynomial in a for fixed rational b. The multiplier lies in [0,(1-b)/2] for 0<=a<=1, since

    (n-a)(n+3+a)=n(n+3)-3a-a^2 <= n(n+3)<(n+1)(n+2).

Thus, with N=20 and r=(1-b)/2,

    1-sum_(n=1)^N T_n - T_N r/(1-r) <= I_b/I_1
                                     <= 1-sum_(n=1)^N T_n.    (1)

Both inequalities are exact analytic bounds. They make it unnecessary to sample or approximate the integral near its singular endpoint.

## 3. Exact certificate

The standard-library Python checker [lens_supercritical_certificate_agent64.py](../sims/lens_supercritical_certificate_agent64.py), blob 965e8faec89ad5aaee59b5093afe3c85a7cd882e, proves the inequalities using only fractions (floating-point conversions are solely reporting). The parameter interval is partitioned into 27 consecutive rational slabs [l,u], including the endpoints stated above. For b in a slab, c(b)>=c(u) and I_b(a)>=I_l(a). Let B_l(a) denote the polynomial lower bracket from (1) at l. It suffices to prove, uniformly for a in [0,1],

    (1-u^2)(a+1)(a+2) B_l(a)/4 - sin(pi a)/pi >0.             (2)

The use of [0,1] rather than its interior is valid for this polynomial inequality, and gives a uniform strictly positive margin.

The checker bounds pi by explicit rational decimal endpoints, first proving those bounds using the alternating series for Machin's identity pi=16 atan(1/5)-4 atan(1/239). On 0<=t<=1/2, a degree-13 alternating Taylor sum with the appropriate upper/lower rational pi substituted into the positive/negative coefficients is an upper bound for sin(pi t)/pi. Use t=a on the left half and t=1-a on the right half. The resulting lower bound for (2) is a rational polynomial on each half.

For a polynomial P with power coefficients p_j after affine reparametrization to t in [0,1], its degree-n Bernstein coefficients are

    beta_k = sum_(j=0)^k p_j binom(k,j)/binom(n,j).

Since the Bernstein basis is nonnegative and sums to one, positivity of every coefficient proves strict uniform positivity. If some coefficients fail the test, exact midpoint de Casteljau subdivision gives coefficients on both halves; this is only subdividing the original polynomial, not replacing it by sampled approximations. The program checks all leaves, asserts strict positivity, and asserts a maximum depth bound. It verifies all 27 slabs in 139 Bernstein leaves at maximum depth 9. The minimum positive rational coefficient over all leaves is greater than 3.58e-9 (decimal reporting only).

Hence (2) holds with a uniform positive margin on the certified b and a rectangle. Dividing by sin(pi a)/pi>0 on 0<a<1 (bounded above by 1/pi) proves the strict infimum bound K(b)>1, not merely pointwise strict inequality.

Finally the checker proves K(b)<1 at each of the two outside parameter witnesses

    b=0.00052397, a=0.89206928;
    b=0.78008071, a=0.41226807.

For these it uses the upper bracket in (1), with 50 terms, and a degree-15 alternating Taylor lower bound on sin(pi min(a,1-a))/pi with rational pi bounds. It verifies that the upper bound for c I_b(a) times sin(pi a)/pi is strictly smaller than the lower bound for the sine expression. The positive separating rational margins are approximately 9.70e-10 and 1.17e-9. Thus each is an actual strict subcritical witness, not a numerically rounded threshold.

Local exact replay:

    PASS 27 b-slabs; 139 Bernstein leaves; max depth 9
    SUBCRITICAL WITNESS PASS 52397/100000000 5575433/6250000
    SUBCRITICAL WITNESS PASS 78008071/100000000 41226807/100000000

Run from the repository root:

    python3 problems/reuleaux-distance-energy/sims/lens_supercritical_certificate_agent64.py

Combining Sections 1--3 proves all claimed thresholds and the supercritical band. The strict symmetric energy gap there follows from the preceding analytic moment-derivative proof; the nonsymmetric case was already solved for all angles in [the exact Möbius theorem](mobius-lens-equilibrium-agent64.md). The critical equality and general subcritical positivity cases are not claimed solved.
