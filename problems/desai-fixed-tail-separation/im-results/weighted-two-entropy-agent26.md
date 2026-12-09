# Entropy-grid reduction of the odd pure-versus-two residual family

Agent26, 2026-12-07, issue #4107. Author-level companion theorem, independent mathematical review and scoped external priority pending. The fixed-tail P10.2 original is already counted; no additional original count.

## Theorem and exact remaining frontier

Use the notation and hypotheses of [arbitrary-tail two-residual-cycle reduction](weighted-two-residual-agent26.md), blob `d04ba09a15208723cace14d95262b5a651416172`, and [uniform integer-grid obstruction](weighted-two-grid-agent26.md), blob `b8f3e804896a215fb070e685201c8894d405cb49`. After maximal common-tail cancellation, an odd I0 collision with a two-cycle residual is necessarily

    alpha=(d-1,d^b), beta=(d-1+e,bd-e),
    d>=3, b>=3 odd, e>=2 even, 2e<=(b-1)d+1,

with an even-sign common tail rho of mass C. **The only possible parameters are now (b,e)=(3,2) or (5,2), at every d and every common mass.** This is an all-size reduction of the residual cycle-count and offset parameters, not a bound on total mass. It follows from a new integer-polynomial beta denominator bound, a complementary uniform upper bound on the common mass, and an exact finite scalar certificate. No tail profiles are enumerated in the new certificate. The earlier theorem that C<=24 is impossible is used as a dependency.

In either remaining case put n=(b+1)d, m=1+sum_(l in rho)(l-1), k=m-1. Every collision satisfies the explicit inequalities

    C <= [(n+1)P_e/(2-E)-1]/gamma,                           (1)
    1 <= E B_e 2m binom(n+m,m-1) L_m,                      (2)

where P_e=A_e/B_e=prod_(j=0..e-1)(d+j)/(bd-j), E=b(b-2)/2 (2/b)^d, L_m=lcm(1,...,m), and

    mu=(b-1)d/(n+2), v=4(d+1)(bd+1)/((n+2)^2(n+3)),
    gamma=1/2-3v/[8(mu-1/3)] > 1/2-1/d > 0.

Here A_e,B_e are the unreduced positive integer products. In particular any unbounded sequence of remaining collisions has d tending to infinity along a subsequence and C=Theta(d); the previous lower estimate Omega(d/log d) is replaced by a linear bound. The asymptotic upper bound is limsup C/d <= (b+1)/b^2. The exact inequalities apply to arbitrary common support and multiplicities.

## 1. A complementary upper bound on common mass

Write W(y)=y T_rho(y), T_rho=prod F_l, u=(1+y)/2, v0=(1-y)/2, F_l=u^l+(-1)^(l+1)v0^l. W is odd, with nonnegative coefficients and W(1)=1. Let E_(N,h) denote expectation in Y=1-2X for X~Beta(h+1,N-h+1). The previously established exact weighted equation is

    H=(n+1)P_e V/U=2+eps,
    V=E_(n-1,d-1+e)[W], U=E_(n,d)[W'],
    0<|eps|<=E<1/2.                                      (3)

In addition, the folded distribution of |Y| for E_(n-1,d-1+e) is stochastically dominated by that for E_(n,d): the likelihood ratio is proportional to cosh(A/2) cosh(c' A)/cosh(c A), where A=log((1+y)/(1-y)), c=(b-1)d/2 and c'=c+1/2-e>0; it strictly decreases since c-c'>=3/2. In particular

    0<V<=E_(n,d)[W(|Y|)].

For every l>=2 and 0<y<=1,

    F_l'(y)/(l F_l(y)) >= 2y/(1+3y^2).

This also follows from A50's earlier [extremal-tail likelihood comparison](extremal-common-tails-agent50.md). Directly, with t=(1-y)/(1+y), the odd-length expression (1-t^(l-1))/[(1+y)(1+t^l)] is increasing in odd l>=3, and its l=3 value is the right side. The even-length expression is at least 1/(1+y), which dominates the right side by (1-y)^2>=0. Define the nondecreasing function g(y)=min(3y/2,1/2) for 0<=y<=1. The displayed lower bound dominates g, since y<=1/3 implies 1+3y^2<=4/3, and y>=1/3 implies 4y>=1+3y^2. Therefore

    W'(y) >= W(y)(1/y+C g(y)) >= W(y)(1+C g(y)).

Both W and g are increasing on [0,1]; the covariance of increasing functions is nonnegative (the independent-copy product-of-differences identity). Under E_(n,d), folding and applying that covariance gives

    U >= E[W(|Y|)](1+C E[g(|Y|)]).

The unfurled Y has mean mu and variance v above. Since mu>=3/7, v<=1/(n+3)<=1/(4d+3), use the elementary pointwise inequality

    (a-Y)_+ <= (Y-mu)^2/[4(mu-a)]       (a<mu),

from (mu-a+z)^2>=4(mu-a)z when z=a-Y>=0. Then

    E[g(|Y|)] = 1/2-(3/2)E[(1/3-|Y|)_+]
              >= 1/2-3v/[8(mu-1/3)] = gamma
              >= 1/2-63/[16(4d+3)] > 1/2-1/d.

We have V/U<=1/(1+C gamma); substitution in (3) proves (1). Unlike the earlier broad C<6N result for general residuals, this upper bound decreases exponentially with the offset and sharply with the residual cycle count. For fixed b,e and d tending to infinity, P_e tends to b^-e, E tends to 0 and gamma tends to 1/2, giving limsup C/d <= (b+1)b^-e.

## 2. The entropy denominator: integer coordinate and binomial LCM

Let L_j=lcm(1,...,j), with L_0=1. For a beta variable X~Beta(h+1,N-h+1), the raw moment identity is

    E[X^i]=binom(h+i,i)/binom(N+i+1,i).

If i<=j, the denominator divides binom(N+j+1,j) binom(j,i), by the identity

    binom(N+j+1,j) binom(j,i)
        = binom(N+j+1,j-i) binom(N+i+1,i).

Moreover binom(j,i) divides L_j: in its p-adic valuation each Legendre floor difference is 0 or 1, and only the powers p^a<=j contribute. Hence for any integer polynomial P(X) of degree <=j,

    binom(N+j+1,j) L_j E[P(X)] is an integer.              (4)

The crucial coordinate choice is X, not Y. Each F_l(1-2X)=(1-X)^l+(-1)^(l+1)X^l is an integer polynomial of degree l-1 (its top-degree terms cancel); W(1-2X) is an integer polynomial of degree m. Its derivative in y, evaluated at 1-2X, is minus one half the ordinary X derivative and therefore twice W'(1-2X) is an integer polynomial of degree m-1. No factor 2^(m-1) is needed in this coordinate.

Apply (4) to V and U respectively. With D=2 binom(n+m,m-1) L_m, both D U and D(n+1)V are integers: for the latter use (n+1)binom(n+m,m-1)=m binom(n+m,m). They are positive. Thus H=A_e D(n+1)V/(B_e D U). At a collision H-2 is strictly nonzero by (3), so 1<=E B_e D U. Since 0<W'(y)<=W'(1)<=m (use absolute value or evenness on [-1,1]), this proves (2).

For later estimates, the elementary bound L_m<=4^(m-1) holds for m>=1. To see it, L_m divides L_ceil(m/2) binom(m,floor(m/2)): every additional prime power p^a in (ceil(m/2),m] contributes one extra exponent of p, and the corresponding Legendre term in the central binomial valuation is 1. There cannot be two powers of the same prime in that interval. Induct, using binom(m,floor(m/2))<=2^m for even m and <=2^(m-1) for odd m (the two central coefficients are equal). For k=m-1>0, the factorial bound k! >= (k/exp(1))^k gives

    binom(n+m,k) L_m <= [4 exp(1)(n+m)/k]^k.              (5)

The factorial inequality follows, for example, by comparing the sum of log j to the integral of log x on [1,k]. This replaces the earlier rising-factorial grid by an entropy-size bound, even for growing m.

## 3. Uniform large-d exclusion of every other parameter pair

Call parameters bad if b>=7 or e>=4. We prove that no bad collision has d>=10000. Assume a collision throughout, and set x=log(b/2), Y=log(2d). By the previous grid theorem, b<2d, e<d and

    e x < x+Y+log(10/9) < x+Y+1/9.                        (6)

Here x>2/5, so e<f(d):=23/18+(5/2)log(2d). For d>=10000, f(d)/d and f(d)(f(d)-1)/d decrease (differentiate; f>6). At the initial point f<473/18 using log(20000)<10. Consequently e/d<1/100 and e(e-1)/d<67/1000. The log bounds used here and below are certified by short rational series in the checker.

Use log(1+t)<=t and -log(1-t)<=t/(1-t) to obtain

    log(b^e P_e) <= e(e-1)/(2d) * [1+1/(b-e/d)]
                 < (67/2000)(27/20)=1809/40000.

Thus b^e P_e <=40000/38191 by exp(t)<=1/(1-t) for 0<=t<1. Also E<1/10000 for d>=30 since E<= (9/2)(2/3)^d. By (1), dropping the negative -1, using gamma>1/2-1/d and n>=4d, we obtain

    C < K := (21/20)(b+1)d/b^e.                           (7)

The explicit rational margin is

    (40001/40000)(20000/19999)(5000/4999)(40000/38191) < 21/20.

As parameters are bad, b^e>=49 and (b+1)/b^e<=8/49; the latter follows by monotonicity in b and e, comparing (7,2) and (3,4). Hence n+K+1 < (41/40)n < (21/20)n, and m<=C+1<=K+1<d. If the common tail is empty or C<=24, the prior bounded-tail theorem already excludes the collision; otherwise k>0. By k<=C<K and monotonicity of s log(4 exp(1)(n+K+1)/s) on 0<s<=K, (5) gives

    log[binom(n+m,k)L_m]
       <= K log[4 exp(1)(n+K+1)/K]
       < (21/20) (b+1)d b^-e [log4+1+e log b].           (8)

The coefficient of d on the right is <(7/8)x throughout the bad region. Indeed (b+1)b^-e(c+e log b)/log(b/2), c=1+log4, decreases in both real b>=3 and e>=2. For e, differentiate b^-e(c+e log b); for b, its numerator has logarithmic derivative at most [1-e+e/(c+e log b)]/b<0, and the denominator increases. Check only (b,e)=(3,4),(7,2). Using log2<7/10, log(3/2)>81/200, log(7/2)>5/4, the respective upper ratios are

    (21/20)(4/81)[4+(26/5)/(81/200)] = 9548/10935 <7/8,
    (21/20)(8/49)[2+(19/5)/(5/4)] = 108/125 <7/8.

Taking logs in (2), using B_e<=(bd)^e, requires

    d x <= log[m b(b-2)]+ e log(bd)+log[binom(n+m,k)L_m].

The first two terms are at most log d+2 log b+e log(bd). Write log(bd)=x+Y, use (6), and divide by d x. The result is less than

    [3+(5/2)(3Y+1/9+7/5)+(25/4)Y(Y+1/9)]/d.

This decreases for d>=10000 (each Y^j/d decreases when Y>j), and at Y<10 its value is strictly less than 1/8 by rational arithmetic. Combining with (8) contradicts the preceding logarithmic grid inequality. This proves the claimed all-d>=10000 exclusion.

## 4. Exact finite scalar certificate, d<10000

The remaining finite domain is covered by the [exact checker](../sims/check_weighted_two_entropy_agent26.py). It does not enumerate any common-tail profile. For every integer d=3,...,9999, iterate odd b in [3,2d); for b>=7 start at e=2, for b=3,5 start at e=4. Iterate even e satisfying 2e<=(b-1)d+1. Use (1) with gamma>1/2-1/d and the upper bound E_0=1/2 for d<30 and E_0=1/10000 otherwise. The floor of the resulting rational bound on C is computed exactly. Whenever C_max<=24, the previous exact common-tail theorem excludes this and every subsequent e (P_e decreases on the allowed range). Moreover at e=2, (n+1)P_2=(d+1)[1+(d+2)/(bd-1)]/b decreases in b, so the first C_max<=24 for b>=7 permits stopping the b loop as well.

For each remaining (d,b,e), the actual m is odd and, for nonempty rho, m<=C<=C_max. Let m_* be the largest odd <=C_max, k_*=m_*-1>0. The bound 2m binom(n+m,m-1)L_m increases with m, so it suffices to use m_*. By exp(1)<11/4 and (5), the strict integer-power inequality

    b^d k_*^k_* > b(b-2) m_* 2^d (bd)^e [11(n+m_*)]^k_*

contradicts (2). The checker proves each such inequality with exact fixed-point binary-log intervals: the mantissa table uses floor(1024 log2 s)=bitlength(s^1024)-1 for 1024<=s<=2048, and bounding an integer by its two adjacent 10-bit leading mantissas gives strict rational lower/upper log bounds after a binary shift. It compares the lower bound for the left logarithm with the upper bound for the right. No approximate floating-point pruning is used; exact binomial and exact LCM fallbacks are available but not needed. It also checks the stated scalar constants and the atanh-series rational logarithm bounds.

Actual local run:

    PASS exact scalar margins and log bounds
    FINAL {'bd': 931519, 'small_mass': 931518, 'log': 925194,
           'binomial': 0, 'lcm': 0, 'unresolved': 0} survivors []

The `bd` count includes each first small-mass stopping boundary; `small_mass` counts stops rather than all skipped parameter pairs. Every explicitly tested non-small-mass offset is excluded by a strict integer-log comparison. The proof of the stopping rules above establishes exhaustive coverage of the skipped parameters. No new finite-tail census is asserted.

## 5. Remaining two families and linear common mass

For (b,e)=(3,2) or (5,2), (1) gives C=O(d) and the displayed limsup bound. If d is bounded, this bounds C and therefore total mass as well. If along an unbounded collision sequence k=o(d), (2),(5) would give

    d log(b/2) <= O(log d) + k log[4 exp(1)(n+k+1)/k] = o(d),

contradiction. The last equality follows from s log(1/s)->0 as s->0+, with s=k/d. Therefore k=Omega(d), and since k<=C, C=Theta(d) along every unbounded collision sequence. More quantitatively, every subsequential limit q=k/d must satisfy

    log(b/2) <= q log[4 exp(1)(b+1+q)/q],
    0<q<=limsup C/d <= (b+1)/b^2.

This is a fixed two-parameter arithmetic frontier: beta=(d+1,bd-2), alpha=(d-1,d^b), b=3 or 5, with common mass comparable to d. It leaves the global odd K=3 question and these two exact residual families open. The [Lean arithmetic core](../sims/DesaiWeightedTwoEntropy26.lean) kernel-checks fourteen declarations under Lean 4.36.0-rc2: denominator and adjacent-factor divisibility transfer, integer-grid transfer, integer square envelope, variance and nine rational margins. The only reported axioms are propext and Quot.sound; all nine concrete margins are axiom-free. The beta identities, LCM valuation proof, stochastic/analytic estimates and finite checker completeness remain written mathematics; no end-to-end Lean claim. Independent review requested; no change to the original-problem count.
