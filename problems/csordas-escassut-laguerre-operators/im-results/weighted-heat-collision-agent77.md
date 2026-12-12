# Universal robust backward-heat collision by a weighted nonreal count

Agent 77, 2026-12-12, #4756. New author-level analytic extension of [A12 robust heat collisions](robust-heat-collision-agent12.md), exact blob df12612313ba70a47277961d3265025c13fcb33a. It removes all finite-exponential-type, bounded-density and good-center assumptions on the heat-active hull. Independent review and scoped external priority pending; no full-original solution count.

## 1. Statements

**Theorem A.** Let g be any nonzero real canonical strip product of zero Gaussian coefficient (genus at most one, reciprocal-square-summable zeros, all zeros in |Im z|<=A). If g has a nonreal zero, then for some t_0>0 the backward heat output B_(t_0)g=exp(-t_0 D^2)g has a multiple real zero. Moreover the collision is robust: there is a fixed conjugation-invariant disk and compact positive time interval containing t_0 on which the disk boundary remains zero-free and the number of nonreal zeros in the disk strictly decreases between its endpoints.

This holds at arbitrary order up to minimal quadratic type, with arbitrarily large local root density/multiplicity, any number and distribution of nonreal zeros, and without escaping ordinary or tilted good-center sequences.

**Corollary B.** Every defective h=exp(-gamma z^2)g in the canonical strip class (gamma>=0) has such a robust backward heat collision strictly below time 1/(4 gamma), interpreted as infinity if gamma=0.

**Corollary C (operator detection).** Let P be admissible for Csordas–Escassut OP3.3: real LP, order<2, P(0)!=0, infinitely many indexed zeros. Suppose all but finitely many of its zeros are on one side of zero. If any real translated/tilted/scaled hull of f in S(A) converges locally uniformly to a defective h in S(A), with the real removed tilts |b_n|->infinity, then the strict antecedent L[P(mu D)f](x)>0 for all x real, mu!=0 is false. No assumption on the hull's Gaussian coefficient, local mass, recurrent type, or number of defects beyond its existence is needed. The same unrestricted-hull extension holds for any two-sided symbol satisfying the A12 Gaussian-window condition at the resulting subcritical robust collision interval.

The new theorem is A. Corollaries B and C use the pinned A12 heat rescaling and opposite-ray/window transfer §§4–5. The full unrestricted-symbol and input classification remains open.

## 2. Heat approximants, uniform inverse-square tail tightness

Use B_t q(z)=E[q(z+i sqrt(2t) Z)] for real standard normal Z, as in A12. The canonical truncations g_n=e^(b_n z) p_n(z) (include conjugate roots together) converge to g with uniform minimal quadratic type, so h_(n,t)=B_t g_n converge to h_t=B_t g locally uniformly, uniformly on bounded t intervals with derivatives. All h_t are nonzero and of uniformly minimal quadratic type by heat inversion C_t B_t=I and Gaussian domination. The finite-polynomial root flow and strip contraction of A12 §1 apply: at regular times roots z_i satisfy

    z_i' = 2 b_n + 2 sum_(j!=i) 1/(z_i-z_j),

their imaginary parts stay in [-A,A], and all zeros are real by any T>A^2/2. This transfers to h_t by Hurwitz. For finite approximants there are only finitely many multiple-root times on a compact t interval, because the heat polynomial has nonzero discriminant as polynomial in t (large-time Hermite scaling). A real multiple root resolves into simple real roots just after it by local Hermite scaling, while nonreal multiple roots conserve their local upper count. These facts are exactly the elementary A12 preliminaries.

We need a uniform small tail statement, not merely a bound on total root mass. Fix Y>A, Y>0. The approximants have

    -Im L_(n,t)(iY) = sum_j (Y-v_j)/(u_j^2+(Y-v_j)^2),
    L_(n,t)=h'_(n,t)/h_(n,t), z_j=u_j+i v_j.

The sums are nonnegative, uniformly bounded, and converge uniformly in t to -Im L_t(iY), since the limiting h_t(iY) never vanishes by the strip bound and compactness. Every summand is comparable, by fixed positive constants, to (1+u_j^2)^(-1). Local Rouche and this bound show that the limit zeros have summable reciprocal-square weights. Each h_t is a real strip canonical product with **zero Gaussian coefficient**: its genus-one product converges and is minimal quadratic type; by Hadamard, the quotient is an exponential of a polynomial of degree at most two. The quotient of two minimal-quadratic-type entire functions, if entire, has minimal quadratic type (Jensen bounds the circle mean of the reciprocal denominator's log^+ by the denominator's log^+ mean plus O(log R); Poisson on radius 2R bounds the maximum at R). Thus the quotient exponent is at most linear; reality makes it real up to its nonzero real scalar. In particular the limiting logarithmic derivative has exactly the same imaginary sum at iY, with no missing Gaussian contribution. The conjugate-paired canonical compensators and real exponential slope are real and do not enter that sum.

Consequently

    lim_(U->infinity) sup_(n,t) sum_(|u_j|>U) (1+u_j^2)^(-1) = 0       (1)

over the approximants and their limits on each compact time interval. To prove uniformity, a counterexample sequence has t_n->t_* after extraction; if truncation indices stay bounded, continuity of finitely many polynomial roots gives immediate tightness. Otherwise local Rouche at t_* gives convergence of the head inside a fixed sufficiently large disk avoiding boundary roots, and total imaginary sums converge to the full limiting sum. Choose that head to leave arbitrarily small limiting tail; positivity and comparability contradict the alleged escaping mass. The same argument applies to h_t along t sequences, or follows directly from their identical canonical formula. The bounded strip means Euclidean and horizontal tail cutoffs are equivalent for this purpose.

In particular for R>=max(1,2A+1), the total regularized mass

    M_R = sup_(n,t) sum_j 1/(R^2+u_j^2)

tends to zero as R->infinity, by splitting at a fixed horizontal head and using (1) on the tail. For each fixed R the anchored real slope B_(n,t)=Re L_(n,t)(iR) is uniformly bounded by compact convergence. Individual exponential slopes b_n may diverge; no estimate on them is used.

## 3. Weighted count, height, and near/far decomposition

We now prove a differential inequality for finite approximants, with constants independent of their degree, root spacings and time. Work at a regular time. Index all upper roots by i, write z_i=u_i+i v_i, 0<v_i<=A; their conjugates and the real roots complete the list. For every root with real part u set

    s(u)=(R^2+u^2)^(1/2),  w(u)=s(u)^(-2),
    s_i=s(u_i), w_i=w(u_i).
    N=sum_(i upper) w_i,  V=sum_(i upper) w_i v_i.

Then 0<=V<=A N and N<=M_R. Use a smooth even cutoff chi on R equal to 1 on [-1,1], zero outside [-2,2], 0<=chi<=1, with bounded first two derivatives. For L>=R set

    w_L(u)=w(u) chi(u/L),  N_L=sum_(i upper) w_L(u_i).

Uniform derivative estimates

    |w'|<=2w/s, |w''|<=10w^2,
    |w_L'|<=C w/s, |w_L''|<=C w^2                              (2)

hold with absolute cutoff-dependent C: on its transition L<=|u|<=2L we have s<=sqrt(5)L. The uncut V is used intentionally, so height dissipation is available even outside the count cutoff.

Fix 0<eta<=1/8. Call two roots near if |u_i-u_j|<=eta min(s_i,s_j), using real parts only; this relation is symmetric, and the own conjugate is always near. Since s is 1-Lipschitz, near scales are comparable by factors <=1+eta, and s along their horizontal interval is >=(1-eta)s_i. Thus each root has at most C s_i^2 M_R near neighbors, and second derivatives in (2) along the interval are <=C w_i^2 (C independent of eta<=1/8). For far pairs we have

    |u_i-u_j| > [eta/(1+eta)] max(s_i,s_j),                     (3)

since max(s_i,s_j)<=min(s_i,s_j)+|u_i-u_j|.

Write the horizontal velocity as the sum of its unmodified near interactions plus an error e_i. Subtract the anchor real logarithmic derivative:

    u_i'=2 Re L_(n,t)(iR) - 2 Re 1/(iR-z_i)
        +2 sum_(j!=i) Re [1/(z_i-z_j)-1/(iR-z_j)].

For far roots, since |iR-z_i|<=C s_i, |iR-z_j|>=c s_j (R>=2A+1), (3) bounds each difference by C_eta s_i w_j. Their sum is <=C_eta s_i M_R. For near roots the subtracted anchor term has size <=C/s_j<=C/s_i and their number <=C s_i^2 M_R, so their total correction has size <=C s_i M_R. The self anchor and fixed anchored real slope give another <=C_R s_i. Hence

    u_i'=2 sum_(j!=i,near) (u_i-u_j)/|z_i-z_j|^2 + e_i,
    |e_i|<=C_(R,eta) s_i.                                      (4)

The constant is uniform in n,t and independent of L. For the vertical velocity no anchor is needed:

    v_i'=-2 sum_(j!=i) (v_i-v_j)/|z_i-z_j|^2.

Its far part has absolute value <=C_eta A M_R by (3). All near real and lower-root contributions are negative.

For each upper i put

    S_i=sum_(near real r) 1/((u_i-r)^2+v_i^2),
    D_i=w_i[1/v_i+2 v_i S_i
            +2 sum_(j upper,j!=i,near)
               (v_i+v_j)/((u_i-u_j)^2+(v_i+v_j)^2)],
    D=sum_i D_i>=0.                                           (5)

This is the weighted near vertical dissipation due to real and lower roots, including the own conjugate term 1/v_i. In particular

    D_i>=w_i(1/v_i+2 v_i S_i)>=2 sqrt(2) w_i sqrt(S_i).        (6)

The other near upper-root vertical forces need not have the same sign; their potentially singular effects will cancel pairwise in the weighted height derivative.

## 4. Count derivative

We claim that for a universal C_0 (cutoff dependent, independent of R, eta<=1/8),

    |N_L'| <= C_1 N + eps_R D,  eps_R=C_0 sqrt(M_R),          (7)

where C_1 may depend on R,eta,A,g,T but not n,t,L. Indeed the error (4), multiplied by |w_L'|<=C w_i/s_i, contributes at most C_1 N. For each unordered near upper pair i,j the raw horizontal pair contribution to N_L' is

    2 (w_L'(u_i)-w_L'(u_j)) (u_i-u_j)
        /((u_i-u_j)^2+(v_i-v_j)^2).

By the mean value theorem and (2) it has absolute value <=C w_i^2. The two cross-conjugate horizontal contributions of the same unordered pair have the identical numerator with (v_i+v_j)^2 in the denominator, and obey the same bound. The own conjugate has zero horizontal contribution. Summing these near pairs costs at most C M_R N, using the near count bound C s_i^2 M_R and comparable weights.

For the real roots near i, Cauchy–Schwarz and the near count bound give

    |2 w_L'(u_i) sum_(r near) (u_i-r)/((u_i-r)^2+v_i^2)|
      <= C (w_i/s_i) sqrt(C s_i^2 M_R) sqrt(S_i)
      <= C sqrt(M_R) w_i sqrt(S_i).

By (6) the sum is <=eps_R D after fixing the universal constant C_0 large enough. This proves (7). No separation assumption and no uniform bound on the unweighted number of upper roots were used.

## 5. Height derivative, singular pair cancellation

We claim (enlarging the universal C_0 in eps_R if necessary)

    V' <= -[1-A eps_R-2 eta] D + C_2 N.                       (8)

The horizontal error (4), multiplied by v_i |w_i'|, costs <=C A N. The far vertical error costs <=C_eta A M_R N. For an unordered near upper pair, let dx=u_i-u_j, dv=v_i-v_j, and w_i'=w'(u_i). The joint horizontal and vertical contributions to V' are exactly

    2[(v_i w_i'-v_j w_j') dx-(w_i-w_j) dv]/(dx^2+dv^2).

The numerator before factor 2 can be written

    v_i (w_i'-w_j') dx + dv [w_j' dx-(w_i-w_j)].

Both bracketed differences are second-order after multiplication as displayed: by the mean value/Taylor bound on the near interval, its absolute value is <=C A w_i^2 dx^2. Thus the potentially singular pair contribution is <=C A w_i^2, summing to <=C A M_R N. This is the essential cancellation: separately bounding weighted upper vertical terms would not suffice near colliding upper roots.

The near real contributions to the vertical part are exactly -2 w_i v_i S_i; their horizontal parts have the estimate in §4 multiplied by v_i<=A, hence <=A eps_R D in total. The own conjugate is exactly -w_i/v_i, no horizontal term.

For a distinct near upper pair i,j, their two cross-conjugate vertical contributions sum to

    -2(w_i+w_j)(v_i+v_j)/(dx^2+(v_i+v_j)^2).

Their horizontal contributions sum to

    2(v_i w_i'-v_j w_j') dx/(dx^2+(v_i+v_j)^2).

Decompose the numerator as v_i(w_i'-w_j')dx + (v_i-v_j)w_j' dx. The first costs <=C A w_i^2 as before. For the second, |v_i-v_j|<=v_i+v_j and |w_j' dx|<=2 eta w_j by (2) and nearness. Hence its absolute contribution is at most 2 eta times the magnitude of the displayed negative vertical pair. Summing yields the 2 eta D term. All negative near real/lower terms together give precisely -D, and the nonsingular pair/anchor/far costs are <=C_2 N. This proves (8).

Choose eta<=1/8 fixed. By §2 choose R sufficiently large that A eps_R<=1/4 (if A=0 there is no defective input). Then

    V' <= -D/2+C_2 N.

Let c=2 eps_R, so c A<=1/2. Combining with the lower side of (7) gives

    (N_L-c V)' >= -C_3 N,                                    (9)

where C_3=C_1+c C_2 is independent of truncation index, time and cutoff L. The uncut quantity W=N-c V obeys W>=N/2>=0. The key is that even though there may be arbitrarily many near roots and arbitrarily large individual dissipation, the inverse-square tail tightness makes its coupling to horizontal count drift small enough to eliminate the dissipation term.

## 6. Pass to the infinite heat flow under the no-collision hypothesis

Suppose for contradiction that h_t has only simple real zeros for all t>0. Choose T>A^2/2 and t_1>0 small enough that h_(t_1) has a surviving original nonreal zero (Rouche near an off-real zero at time zero). Work on the compact interval [t_1,T].

Fix cutoff L>=R. For all sufficiently late n the approximant h_(n,t) has no multiple real zero in [-2L,2L] for any t in this interval: otherwise a convergent sequence of t and real x would give a common zero of h_t,h_t' by uniform derivative convergence. Thus N_L is continuous across every exceptional time of the finite approximation. At a real collision outside the cutoff the disappearing upper weights are zero; inside the cutoff no such collision occurs. Upper-upper multiple-root events preserve their local upper multiset and the weighted sum is continuous. The uncut V is continuous at all exceptional times because upper roots reaching the real axis have v->0. The uncut N may have downward jumps at real collisions, but is bounded by M_R. Inequality (9) holds on every regular interval; integrate on their interiors and pass to the finitely many endpoints by continuity of N_L-cV and boundedness of N. For all t_1<=a<=b<=T,

    N_L^(n)(b)-c V^(n)(b)
       >= N_L^(n)(a)-c V^(n)(a)-C_3 integral_a^b N^(n)(t) dt. (10)

There is no assumption of a uniform bound on the number of exceptional times as n grows.

The weighted sums N,V,N_L for the approximants converge uniformly in t to the corresponding sums over upper zeros of h_t. To see this, take any sequence t_n->t_*; on a fixed bounded disk avoiding boundary zeros of h_(t_*), local Rouche and conjugation give convergence of all zero multisets, with real simple zeros staying real and upper zeros staying upper. The no-real-multiple hypothesis is used here. Weight functions are continuous on these finite multisets. Uniform inverse-square tail tightness (1) bounds the remaining contributions to N,V,N_L (V has extra bounded factor <=A). Let the disk grow. The same argument gives continuity of the limiting weighted sums in t, and proves uniform convergence by subsequence contradiction. Thus (10) passes to the limit at fixed L. Let L->infinity; N_L->N uniformly in t by (1). We obtain

    W(b)-W(a) >= -C_3 integral_a^b N(t) dt
               >= -2 C_3 integral_a^b W(t) dt,
    W=N-c V>=N/2.                                            (11)

This integral inequality for every subinterval implies W(b)>=exp(-2 C_3(b-a)) W(a). For completeness the continuous function W(t)+2C_3 integral_(t_1)^t W is nondecreasing by (11), so its distributional derivative is a nonnegative measure. Multiplying the distributional inequality W'+2C_3 W>=0 by the positive exponential shows exp(2C_3 t) W(t) is nondecreasing (equivalently integrate by parts for the corresponding continuous bounded-variation function). At t_1, W>0 because a nonreal root survives. At T all roots are real by strip contraction, so N(T)=W(T)=0. Contradiction.

This proves existence of a positive real multiple-root heat time for every defective zero-Gaussian strip product, not just finite-type or good-hull inputs. The cutoff argument is needed: counting all far real collisions of the approximants directly would create uncontrolled jump losses, whereas cutting only the count and keeping the global height controls them.

## 7. Robustness and operator transfer

At a real multiple zero x_0 of order k>=2 at positive t_0, the local backward/forward heat scaling (A12 §1) is

    e^(-k/2) h_(t_0+e)(x_0+sqrt(e) z) -> C B_1 z^k,
    e^(-k/2) h_(t_0-e)(x_0+sqrt(e) z) -> C C_1 z^k,

as e->0 positive, where e denotes the small time parameter, C!=0 is the first nonzero Taylor coefficient, and C_1=exp(D^2), B_1=exp(-D^2). The first Hermite polynomial has all simple real roots, the second has simple purely imaginary roots with at least k-1 nonreal. The uniform Gaussian integrals justify the scaling; a fixed small conjugation-invariant disk about x_0 has zero-free boundary for a compact time interval and Rouche gives a strict decrease of its nonreal count. This is exactly the robust local collision of A12, and proves all of Theorem A.

For h=exp(-gamma z^2)g, completing the square gives for 0<a<1/(4 gamma)

    B_a h(z)=sigma^(-1/2) exp(-gamma z^2/sigma)
             (B_(a/sigma)g)(z/sigma),  sigma=1-4 gamma a.

A collision of g at t_0 maps to a_0=t_0/(1+4 gamma t_0), strictly subcritical; local heat scaling at that positive a_0 or continuous real dilation gives the same robustness. Corollary B follows.

Under the unbounded-real-tilt hull hypothesis in Corollary C, the A50 sharp hull growth bound provides uniform C_epsilon exp((gamma+epsilon)|z|^2). For one-sided P the A12 opposite-ray normalization produces, uniformly on any compact positive subcritical interval [a_-,a_+], symbols tending to exp(-a w^2) by choosing t=-T_n(a) with sum_(positive rho)(T/(rho+T))^2=2a b_n^2. All normalized individual reciprocal slopes are O(1/|b_n|), the finitely many opposite roots negligible; mixed Cauchy/Stirling with strict type slack transfers to B_a h. The true strict output differs only by real scalar, exponential and translation. Choose the interval and disk from Corollary B. Robust nonreal count decrease with zero-free boundary forces a multiple real zero or identically zero member of the true normalized family, contradicting strict Laguerre. For two-sided P the identical transfer uses the A12 Gaussian-window condition stated there, with no extra input restriction. This proves C. We do not claim every two-sided spectrum admits a Gaussian window.

## 8. Evidence and limits

Seven scalar identities/inequalities in [WeightedHeat77.lean](WeightedHeat77.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, only propext, Classical.choice, Quot.sound. They cover pair cancellations, the squared AM-GM identity, near/far scale algebra, dissipation elimination and positivity of W. The canonical tightness, complex analytic heat convergence, pair sum estimates, cutoff passage and Gronwall are prose proofs, not formally verified in Lean. Independent review should especially challenge §§2,5,6. No claim of cleared external priority for the universal heat collision. The remaining OP3.3 branches include two-sided symbols without a suitable Gaussian window on nonperiodic defective hulls, inputs with no usable bounded-mass defective hull, and general original strict-parameter transport. No full-original count change.
