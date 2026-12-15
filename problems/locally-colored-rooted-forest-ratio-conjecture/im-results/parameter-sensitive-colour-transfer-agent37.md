# Polynomial-order adjacent-colour transfer and an exponential compressed-defect bound

Agent 37, 2026-12-15. Author-level analytic companion, independent review and external priority pending. The original Kim–Park C4.2 is already verified and is not counted again. This manuscript makes a new noneffective reduction of the full finite-order colour-monotonicity companion to finitely many exact inequalities. It uses the preceding [universal increment identity and coefficient asymptotic](near-saturation-colour-agent37.md), the [uniform analytic transfer domain](uniform-ratio-agent7.md), the [sharp all-size upper bound](sharp-upper-agent7.md) and the [adjacent limiting gap](adjacent-critical-colour-monotonicity-agent37.md). Its polynomial-order bound and exponential compressed-defect estimate do NOT depend on the new contour CI run passing.

## 1. Main statements

Use the saturated series T,F, their radius rho and critical ratio L=1/(rho F(rho)). Set s=m+1>=3 for an adjacent pair of caps. Let R_(n,m)=t_n^(m)/f_(n-1)^(m). Let

    M(x)=product_(j>=1)(1-x^j)^(-f_(j+1)),
    A=M/(1-TF), B=FA, D=(1-L x F)A.

Write a_k,b_k,d_k for their coefficients. Here f_j without cap denotes the saturated counts. The preceding proof gives d_k~c rho^(-k)k^(-3/2) for some c>0 and therefore d_k>0 for all sufficiently large k; it also gives d_k>0 for k<=1000 by exact finite recurrence using the earlier certified upper endpoint for L.

**Theorem A (parameter-sensitive eventual comparison).** There is an absolute C>0 such that, for every s>=3,

    R_(n,s) > R_(n,s-1)   whenever n>=C s^(5/2).

In particular the previous exponentially large sufficient order C' rho^(-s) can be replaced by a polynomial. The constants here are existential, not evaluated.

**Theorem B (compressed-defect comparison).** There are absolute constants c_0>0 and K such that for every s>=3 and n=s+1+k,

    R_(n,s)>R_(n,s-1) whenever K<=k and k+1<=c_0 4^(s/3).

More precisely, there is an absolute C_0 such that for every s>=3,k>=1,

    0 <= a_k - (t_(s+1+k)^(s)-t_(s+1+k)^(s-1))
       <= C_0 4^(-s) rho^(-k) (k+1)^(3/2),
    0 <= f_(s+k)^(s)-f_(s+k)^(s-1) <= b_(k-1).

Theorem A and B have an overlapping order range for every sufficiently large cap. Thus for sufficiently large s, every possible failure of strict comparison has n=s+1+k for one of a fixed finite set of nonnegative excesses k<K. In this fixed-excess range the earlier exact increment identity applies, without any error. If d_k>=0, the comparison is strict; if d_k<0, the comparison fails for all sufficiently large caps at this excess. The k=0 comparison is always strict. Hence:

**Finite reduction.** Nonnegativity of the single universal sequence d_k for every k>=1 is necessary and sufficient for all sufficiently large caps to have strict adjacent-colour monotonicity at every nonsaturated order. Once that nonnegativity is established, only finitely many smaller caps and finitely many orders can remain as exceptions to global monotonicity. Even without the new contour replay, any unbounded-cap counterexample sequence must eventually lie on one of finitely many fixed excess offsets k>1000 with d_k<0. We do not assert that the unknown finite residual has been explicitly enumerated.

For n<=s both adjacent ratios are equal, and cap one has R_(n,1)=1 while cap two is strictly larger for n>=3. Those trivial regimes need no estimates.

## 2. A sharp subcritical cap-tail estimate

Let H(x)=T(x)/x be the multiset series of all nonempty forest groups, and H_(>=s)(x) the part with at least s groups (always using saturated component types). For real 0<r<=rho, the normalized exactly-j group count satisfies

    [u^j] product_(ell>=1)(1-u r^ell)^(-f_ell) <= r^j M(r).

Indeed after paying one vertex per group, every nonsingleton item has positive excess; its multiplicity determines the singleton count uniquely, and the unconstrained excess multiset gives the upper bound. Summing yields H_(>=s)(r)<=r^s M(r)/(1-r).

A pointed tree means a rooted local type with a distinguished vertex up to its automorphisms, NOT a tree weighted by the number of literal vertices. It decomposes uniquely along the ancestor path to the distinguished vertex. At every ancestor, one group contains the marked child; removing that child gives a forest of other children and a multiset of all other groups. Thus each ancestor decoration has OGF x F H=TF; the context of arbitrary length has OGF 1/(1-TF). The distinguished vertex itself can carry any multiset of groups. A pointed forest has in addition an arbitrary forest of other connected components. Uniqueness follows by recovering the distinguished component, group and child from the marked path, and remains valid when groups or children are identical: only the pointed isomorphism class is counted.

Let F_bad,s denote the saturated forest types with at least one vertex having >=s groups. Choose canonically one orbit of such vertices, giving an injection into the pointed forests whose marked vertex has >=s groups. Therefore

    F_bad,s(r) <= F(r) r H_(>=s)(r)/(1-T(r)F(r)).
    T_bad,s(r) <= F_bad,s(r).

For 0<r<=r_*<rho, this is <=C r^s with a constant depending only on r_* (F,M bounded, TF<1). The cap-(s-1) to unlimited difference is exactly this bad class. Coefficientwise positivity therefore extends the estimate to complex |x|<=r_*:

    |F(x)-F_(s-1)(x)| + |T(x)-T_(s-1)(x)| <= C |x|^s.

This improves the naive coefficient-tail estimate, which would have had an unwanted exponential factor from the number of unrestricted types. It counts pointed orbits correctly and does not equate them to literal marked-vertex multiplicities.

## 3. Uniform perturbation at the critical equations

Use A7's implicit equation in the tree variable y:

    E_m(x)=sum_(j>=2) T_m(x^j)/j,
    P_m(x,y;u)=exp(u(exp(y+E_m(x))-1)
                   +sum_(j>=2) u^j(F_m(x^j)-1)/j),
    Psi_m(x,y)=x sum_(j=0)^m [u^j]P_m(x,y;u),
    G_m(x,y)=y-Psi_m(x,y).

At infinity use the entire group sum at u=1. The source and A7 give positive critical pairs (rho_m,tau_m) satisfying G_m=(G_m)_y=0, converging to (rho,tau). At infinity (G_infinity)_x<0 and (G_infinity)_yy<0, so the two-equation Jacobian in x,y is nonsingular. The critical pair remains positive and nondegenerate for large m.

Fix a small compact complex neighborhood of x=rho and y=tau with x modulus between r_- and r_+, where 1/5<r_-<rho<r_+<2/7 and r_+^2<rho. The existence of such a neighborhood follows from the inherited saturated critical enclosure 23/100<rho<1/4. Use the auxiliary group variable radius U=5. Separating the singleton group exactly gives

    P_m=(1-xu)^(-1) Q_m,
    Q_m=exp(u(exp(y+E_m)-1-x)
                 +sum_(j>=2) u^j(F_m(x^j)-1-x^j)/j).

The analytic function Q_m is uniformly bounded on |u|<=U and the compact neighborhood. To see the convergence of its higher sum, the ordered-class bound f_n<=6^(n-1) gives |F_m(x^j)-1-x^j|<=6|x|^(2j)/(1-6|x|^j); here U r_+^2<1 and 6 r_+^2<1. The first-argument exponent is uniformly bounded as well. If q_j=[u^j]Q_m, Cauchy's estimate gives |q_j|<=C U^(-j). The group coefficients of P_m are therefore bounded by

    sum_(i=0)^j |x|^(j-i) |q_i|
       <= C |x|^j /(1-1/(U r_-)).

Although P_m itself has a pole at u=1/x, the separated Q_m is analytic on the larger auxiliary disk; we use its Taylor coefficients, not a Cauchy estimate across the pole. Thus the group truncation beyond m has uniform O(|x|^(m+1)) error. The subcritical tail estimate of Section 2 at x^j, j>=2, bounds all subordinate differences by O(|x|^(2m+2)); their infinite sums converge geometrically. At u=1, exponentiation preserves this bound on the compact set. Hence

    |G_m(x,y)-G_infinity(x,y)| <= C |x|^(m+1).                 (1)

The same bound for any fixed y derivative holds on a slightly smaller y-neighborhood by Cauchy. On the fixed neighborhood the perturbations and all fixed derivatives also converge uniformly holomorphically.

It follows that

    |rho_m-rho|+|tau_m-tau| <= C rho^(m+1).                  (2)

For clarity, the standard inverse estimate used here can be proved by integrating the Jacobian of the two-equation map along the line segment joining the saturated and capped critical pairs. Both pairs lie in a small convex neighborhood for large m by the known convergence. Every Jacobian along it differs from the fixed invertible saturated Jacobian by a uniformly small operator norm (uniform derivative convergence and continuity). Their average is therefore invertible with uniformly bounded inverse. The residual of the capped equations at (rho,tau) is O(rho^(m+1)) by (1) and its y derivative; the residual at (rho_m,tau_m) is zero. This proves (2) without an unjustified application of a scalar real mean-value equality to a vector function. It also gives |F_m(rho_m)-F(rho)|=O(rho^(m+1)) via F_m=exp(T_m+E_m) and the subordinate bound.

## 4. Sensitivity of the scaled square-root expansions

A7's uniform transfer theorem supplies a common dented disk in z=x/rho_m on which the scaled T_m,F_m are holomorphic and uniformly bounded for all sufficiently large m, including infinity. It also supplies a common disk in t=sqrt(1-z) on which the critical expansions are analytic, and their square-root amplitudes are bounded away from zero. We use these established domain and convergence conclusions, not merely a pointwise asymptotic.

Put s=m+1 and let m tend to infinity. For x_m=rho_m(1-t^2), y_m=tau_m+t u, define

    K_m(t,u)=G_m(x_m,y_m)/t^2.

This is holomorphic at t=0: both constant and first-order terms vanish by the two critical equations. At t=0 the equation K_m(0,u)=0 has roots +/-alpha_m with alpha_m>0, where alpha_m is the square-root amplitude of T_m. The negative root is simple (since G_yy!=0), and its unique analytic continuation u_m(t) gives the actual positive-real subcritical branch T_m(rho_m(1-t^2))=tau_m+t u_m(t). For large m, all these roots and functions lie in a common compact neighborhood of the saturated negative root on a fixed small t disk, by uniform implicit-function perturbation. One may also obtain this directly from A7's common inverse-disk construction.

Choose a fixed small epsilon>0 and restrict to |t|<=epsilon/sqrt(s), with u in that fixed neighborhood. By (2), |x_m|<=rho(1+C/s) for large s, and |y_m-tau| is uniformly small. Equation (1) and bounded first derivatives of G_infinity yield

    |G_m(x_m,y_m)-G_infinity(rho(1-t^2),tau+t u)|
       <= C rho^s.

Both summands vanish to order at least two at t=0 for every fixed u. On the circle |t|=epsilon/sqrt(s), division by t^2 costs s/epsilon^2; the maximum modulus principle then bounds |K_m-K_infinity|<=C s rho^s throughout the smaller disk, uniformly in u. Since the saturated root u_infinity(t) is uniformly simple, the actual root u_m(t) differs from it by at most C s rho^s. Precisely, on a circle about u_infinity(t) of radius c s rho^s the saturated function is at least c' times the radius, by its nonzero derivative and bounded second derivative; choose c large enough, apply Rouche to the difference bound, and identify the unique root with the common analytic negative branch. This is uniform in complex t.

It follows that the difference of the two scaled tree functions, as analytic functions of t on that disk, is O(s rho^s). The same holds for the scaled forest functions because their exponents differ by this amount plus the bounded subcritical E_m perturbation and the O(rho^s) shift in x. All constants are uniform. By Cauchy's Taylor bounds, their constant, linear and quadratic Taylor coefficients in t differ by at most C s^(1+j/2) rho^s for j=0,1,2. After subtracting these three difference terms, the remainder on |t|<=epsilon/(2 sqrt(s)) is bounded by

    C s^(5/2) rho^s |t|^3.                                 (3)

This follows by summing the geometric Taylor tail from degree three onward. In z the remainder is O(s^(5/2) rho^s |1-z|^(3/2)) whenever |1-z|<=epsilon^2/(4s). Away from this shrinking neighborhood it is uniformly bounded on the common dented disk, including the subtracted polynomial and square-root terms, because all original scaled functions are uniformly bounded and s^2 rho^s is bounded.

## 5. Parameter-sensitive coefficient transfer and proof of Theorem A

Take the common Hankel contour from A7's uniform proof: a circle of radius 1/n around z=1, two rays departing from it at fixed angles +/-phi (dented-domain angle <phi<pi/2), and a fixed outer circle. If n>=C_1 s^2, the small circle lies in the neighborhood of (3). There its contribution is O(s^(5/2) rho^s n^(-5/2)). On the ray segments at distance w<=epsilon^2/(4s), the same estimate follows by integration of w^(3/2) exp(-c n w). On the remaining rays and outer circle, uniform boundedness gives O(exp(-c' n/s)). For C_1 large enough this is O(rho^s n^(-5/2)) for every n>=C_1 s^2: the function n^(5/2) exp(-c'n/s) is decreasing once n>5s/(2c'), and at n=C_1 s^2 the exponential in s dominates both rho^s and the polynomial. Thus the coefficients of the remainder of the difference expansion are

    O(s^(5/2) rho^s n^(-5/2))                               (4)

uniformly in m=s-1 and n>=C_1 s^2. The constant and quadratic terms in t are polynomials of degree at most one in z, so contribute no coefficient at n>=2. The square-root term is retained exactly.

Let c_n=[z^n](-sqrt(1-z))>0 for n>=1. Then c_n~(2 sqrt(pi))^(-1)n^(-3/2), and c_n/c_(n-1)=1-3/(2n) for n>=2. Write

    rho_m^n t_n^(m)/c_n = alpha_m + e_m(n),
    rho_m^n f_n^(m)/c_n = alpha_m S_m + g_m(n),
    S_m=F_m(rho_m).

A7's uniform transfer gives e_m(n),g_m(n)=O(1/n) uniformly. Equation (4) gives the stronger difference bound

    |e_m(n)-e_infinity(n)|+|g_m(n)-g_infinity(n)|
      <= C s^(5/2) rho^s/n,    m=s-1, n>=C_1 s^2.

The bound at m=s uses s+1 instead of s and is absorbed by the same order. Hence both error differences across adjacent caps obey the displayed bound. From the linear Taylor coefficient estimate, |alpha_s-alpha_(s-1)|=O(s^(3/2)rho^s), while (2) bounds the adjacent rho_m and S_m changes by O(rho^s).

For n>=2 the exact shifted quotient is

    R_(n,m)/(1-3/(2n))
      = (alpha_m+e_m(n))/(rho_m (alpha_m S_m+g_m(n-1))).

The leading value is L_m=1/(rho_m S_m). All positive critical quantities stay uniformly bounded away from zero, and the errors are small for n large. Subtracting L_m from this quotient leaves

    (S_m e_m(n)-g_m(n-1))/
      (rho_m S_m (alpha_m S_m+g_m(n-1))).

Across adjacent caps, the numerator changes by O(s^(5/2)rho^s/n), using the sensitive error bounds and O(1/n) individual errors. The denominator changes by O(s^(3/2)rho^s)+O(s^(5/2)rho^s/n), while bounded away from zero. The difference of these relative-error fractions is therefore O(s^(5/2)rho^s/n). The use of n-1 rather than n only increases the common cutoff constant.

By the earlier adjacent limiting theorem, L_s-L_(s-1)>=(2/25)rho^s. It follows that the adjacent ratio difference divided by the common positive factor 1-3/(2n) is

    (L_s-L_(s-1)) + O(s^(5/2)rho^s/n),

strictly positive for n>=C s^(5/2) with one sufficiently large absolute C. The finitely many smaller caps omitted from the uniform perturbation argument each have positive limiting gap and individual convergence; increasing C to their finite maximum covers them too. This proves Theorem A. No effective value of C is claimed.

## 6. Exponential compressed-defect estimate and proof of Theorem B

Consider the following universal objects of excess k:
- an ancestor-context sequence of arbitrary length, with decorations x F H at each step;
- a multiset of nonsingleton forest groups of original size j+1, each assigned excess j (the series M).

Their OGF is A=M/(1-TF). Each adjacent-cap new tree (cap s but not cap s-1) can be pointed at a canonically selected s-group vertex. Delete the singleton groups of this vertex and charge each remaining group its size minus one. Its original vertex and the baseline s groups account for the removed degree s+1. The marked ancestor context and compressed multiset reconstruct the pointed object by filling up to s groups with singleton groups. This is an injection into the universal objects, even for multiple high vertices, because a canonical pointed orbit was selected. Similarly an adjacent new forest is encoded with an additional multiset of other component trees, giving B=FA. In particular the two upper coefficient bounds in Theorem B hold for all k, not merely near saturation.

A universal object is good if (i) its compressed multiset has <=s items, (ii) at each ancestor the number of groups other than the marked one is <=s-2, (iii) none of the side forests in an ancestor or in a compressed item contains a vertex with >=s groups. A good object reconstructs a cap-s tree with exactly one s-group vertex, all others having <=s-1 groups. The unique high vertex recovers the marked representation, so good objects inject into the adjacent new unpointed trees. The deficit in their number is at most the number of bad objects, which we now bound at real r in [rho/2,rho).

All of F(r),H(r),M(r) are uniformly bounded on this interval (F(rho),T(rho) finite; log M bounded by its convergent shifted forest sum). Put c=TF<1. For (i) the multiset generating function with item weight 4 is

    M(r;4)=product_(j>=1)(1-4 r^j)^(-f_(j+1)).

It is uniformly finite because 4rho<1 and sum_j f_(j+1)rho^j<infinity: use -log(1-z)<=z/(1-z). Hence the weight of multisets with more than s items at r is <=4^(-s) M(r;4).

For (ii) a bad ancestor has at least s-1 other groups, of weight bounded by r F H_(>=s-1)<=C r^s, using Section 2. For (iii), Section 2 without restricting r away from rho gives F_bad,s(r)<=C r^s/(1-c). The weight of a multiset of forest groups with at least one bad group is <=H(r) F_bad,s(r): select canonically a bad group and remove it, an injection into the product. Thus the weight of bad ancestor decorations due to a bad side forest or group is at most r(H F_bad,s+F H F_bad,s)<=C r^s/(1-c). All sequences with a bad ancestor have weight at most that bad-decoration weight times (1-c)^(-2), by choosing one occurrence and splitting the sequence into its prefix and suffix. The bound is an overcount, so no uniqueness of selected occurrence is required.

For (iii) in the high vertex's compressed items, one bad item has excess generating series F_bad,s(r)/r. Choosing one bad item and removing it gives a weight bound M(r)F_bad,s(r)/r. This is an injection when the item is chosen by a canonical multiset rule. The remaining context has weight (1-c)^(-1). Combining the union bounds, using r^s<=rho^s<4^(-s), r>=rho/2 and 0<1-c<=1, the generating value of all bad objects is bounded by

    C 4^(-s) (1-T(r)F(r))^(-3).                             (5)

The saturated square-root expansion and tau F(rho)=1 show 1-T(r)F(r)>=c_* sqrt(1-r/rho) on [rho/2,rho), with c_*>0. This holds near rho by the positive square-root amplitude, and away from rho by continuity and strict monotonic increase of TF to 1. For a fixed excess k>=1 choose r=rho k/(k+1). The bad series has nonnegative coefficients, so its k-th coefficient is at most r^(-k) times (5), which is at most

    C 4^(-s) rho^(-k) (k+1)^(3/2)

because (1+1/k)^k<=e. This establishes the promised explicit-form coefficient deficit bound with an existential absolute constant.

Now compare the new tree increment minus L times the new forest increment. The lower bound is

    d_k - C 4^(-s) rho^(-k) (k+1)^(3/2).

For k>=K the preceding singularity calculation gives d_k>=c' rho^(-k)(k+1)^(-3/2) with c'>0. This difference is strictly positive whenever k+1<=c_0 4^(s/3) for sufficiently small absolute c_0>0. Since the lower-cap actual ratio is strictly below L by A7 (and by the source at cap two), this proves Theorem B.

## 7. Exact finite reduction and remaining work

Choose s large enough that c_0 4^(s/3) exceeds C s^(5/2)+2, and s>K. For every k>=K, the two ranges cover all n=s+1+k: either k+1<=c_0 4^(s/3) or n>=C s^(5/2). Thus only 0<=k<K can remain for these caps. At these fixed excesses the exact identities in the preceding manuscript have no boundary correction since k<s. If d_k>=0 and k>=1, b_(k-1)>0 and the actual lower-cap ratio is strictly below L, giving strict comparison. If d_k<0, that lower-cap ratio converges to L as s tends to infinity along n=s+1+k: use L_(s-1)->L and A7's uniform O(1/n) transfer. Consequently the adjacent comparison becomes negative for all sufficiently large s. The k=0 increment is 1 and the forest increment is zero, giving strict comparison.

The new universal contour certificate, if successful, rules out every negative d_k. The noneffective asymptotic and finite diagnostic through 1000 already show that only finitely many specific excesses >1000 could obstruct the large-cap conclusion. With universal nonnegativity, the finitely many smaller caps each have a finite eventual threshold from Theorem A, so the full conjectured colour monotonicity reduces to a finite residual (still noneffectively bounded here). An effective solution needs quantitative versions of the compact-neighborhood, critical stability and sensitive Hankel constants, or a more direct combinatorial argument for the finitely many remaining cap/order pairs. The present results eliminate an exponential-versus-linear gap in the previous research strategy but do not claim a completed all-cap finite-order proof.

## Evidence scope

All estimates in this manuscript are prose mathematics using the explicitly linked prior analytic and counting results. No new numerical constants, new CI success, full Lean proof, independent review, or original-solution count are claimed. The exact universal finite recurrence and pending contour replay are in the preceding companion; this manuscript does not duplicate that compute.
