# Strict Laguerre inequality along backward heat forces real zeros

**Complete candidate for Csordas–Escassut (2005), the distinct Gaussian conjecture (3.3), printed p.337.** Mathematical proof: Agent 77 (weighted root transport), with Agent 12's analytic heat preliminaries. Agent 121 identified the exact source conjecture and assembled this standalone exposition from the pinned proofs; no new mathematical lemma is attributed to the editor. Independent mathematical reconstruction of A77 is recorded separately. Candidate only, not a counted verified solution.

## Theorem and original statement

Let g be a nonzero real entire function of the form
    g(z)=C exp(b z) z^m prod_(r != 0) E_1(z/r), E_1(w)=(1-w)exp(w),
where C,b are real, m is a nonnegative integer, all zeros r (indexed with multiplicity) satisfy |Im r|<=A for some finite A, and sum |r|^(-2)<infinity. If g has a nonreal zero, then for some t_0>0 the backward heat output B_(t_0)g=exp(-t_0 D^2)g has a multiple real zero. Moreover the collision is robust: there is a fixed conjugation-invariant disk and compact positive time interval containing t_0 on which its boundary stays zero-free and the number of nonreal zeros inside strictly decreases between the endpoints.

Consequently, for f in the source class S(A) of order strictly less than 2, the condition
    L[B_t f](x)=(B_t f)'(x)^2-B_t f(x)(B_t f)''(x)>0
for every real x and every t>0 implies f belongs to LP. This is the entire unnumbered Gaussian conjecture (3.3) on printed p.337 of G. Csordas and A. Escassut, *The Laguerre inequality and the distribution of zeros of entire functions*, Ann. Math. Blaise Pascal 12 (2005), 331–345, DOI 10.5802/ambp.210, [original PDF](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf). It is explicitly separated from Open Problem 3.3 (which restricts the symbol to order <2). The source writes phi(z)=exp(-z^2), phi(mu D) with mu>0; t=mu^2 ranges over every positive time. Example 3.4 uses mu itself as heat time; either convention is the identical quantified assertion.

Source fidelity: a source f has the additional factor exp(-gamma z^2), gamma>=0. If gamma>0 then f has order 2, not <2. Indeed at iY with Y>=max(1,sqrt(2)A) each conjugate-paired canonical factor has modulus at least one: for r=u+iv, its numerator squared minus denominator squared equals Y^2(2u^2+Y^2-2v^2)>=0, and the canonical compensators cancel in modulus. The same holds for real roots. Hence |f(iY)|>=|C| Y^m exp(gamma Y^2). Thus every original input has gamma=0. The theorem covers all such inputs (in fact minimal quadratic type at order 2 as well). At a multiple real zero of B_t f both the function and its first derivative vanish, giving L=0 and contradicting strictness. If there are no nonreal zeros, Definition 1.2 is exactly membership in LP. No restriction on the number, heights, density or multiplicity of the source's nonreal zeros is added.

## 1. Analytic heat preliminaries and robust local collisions

The Gaussian expectation B_t q(z)=E q(z+i sqrt(2t) Z), with Z real standard normal, is convergent on minimal quadratic type for every real t≥0. C_t uses real sqrt(2t) Z instead. The heat series and mixed Cauchy estimates give entire dependence on complex t locally uniformly for uniformly minimal-type inputs. Indeed coefficients 1/j! of the quadratic exponential and derivatives of order 2j are controlled by Cauchy radius sqrt(2j/(2ε)); choose ε arbitrarily small for each bounded time disk. Fubini, independent Gaussians and the circular mean property give C_t B_t q=q and B_s B_t=B_(s+t). In particular heat outputs never vanish identically, and are again minimal quadratic type. These facts hold for the real canonical truncations of a zero-Gaussian strip product, uniformly in the truncation index: split the canonical product into a finite head and a tail of arbitrarily small reciprocal-square mass, use |E1(w)|≤exp(|w|²/2), E1(w)=(1-w)e^w, and absorb finite-head exponential and polynomial growth into ε|z|².

For a real exponential times a polynomial, B_t gives another real exponential times a polynomial (use exp(bz) conjugation). For distinct polynomial roots the velocities are
  dz_j/dt = 2b + 2 Σ_(k≠j) 1/(z_j-z_k)
for the fixed real exponential slope b. At a root of maximal positive height v, the own conjugate contributes -1/v to dv/dt and all other terms have nonpositive imaginary part. Thus the upper envelope of squared heights decreases at speed at least 2 whenever positive. Multiple-root instants are finite on a compact time interval: after large t, the degree-d polynomial rescaled by sqrt(t) tends to the degree-d monic Hermite polynomial B_1 z^d with distinct real roots, so its discriminant is a nonzero polynomial in t. Root continuity through the exceptional times proves the bound v_max²(t)≤max(A²-2t,0). By locally uniform approximation and Hurwitz the same strip bound holds for every zero-Gaussian strip product; for t>A²/2 all roots are real. Here Hermite simplicity/reality follows from orthogonality for a positive Gaussian weight, obtained by Rodrigues' formula and integration by parts.

At any real m-fold zero of a heat output G=B_(t_0)g, with t_0>0 and m≥2, write G(x_0+w)=c w^m+O(w^(m+1)), c≠0. Scaling the Gaussian expectation and using dominated convergence gives
  ε^(-m/2) B_(t_0+ε)g(x_0+sqrt(ε)w) → c B_1 w^m,
  ε^(-m/2) B_(t_0-ε)g(x_0+sqrt(ε)w) → c C_1 w^m.
The second identity uses C_ε G=B_(t_0-ε)g. For domination, G is minimal quadratic type and G has a zero of exact order m, so after factoring w^m the remaining entire function is bounded by C exp(η|w|²) for each η>0. The limits are uniform on compact w. The first limit has m distinct real zeros, the second is i^(-m) times B_1 w^m evaluated at iw, with m distinct purely imaginary roots, at least m-1 nonreal (m even: all m nonreal). Rouché at each root and conjugation give all m simple real roots just after, and at least m-1 nonreal just before. Choose a fixed small disk centered at x_0 with no other root of G; continuity on its boundary supplies a full compact time interval about t_0 with no boundary zeros, and the m small rescaled disks exhaust the zeros inside it. In particular any family uniformly approximating this real entire heat family on the fixed disk boundary and its interior has the same strict decrease between sufficiently close endpoints. If all its real zeros were simple and no member vanished identically, the nonreal count would be locally constant: each real simple root continues as a real root in a small conjugation-invariant disk; nonreal roots cannot reach the real axis without a multiple real root; no boundary zeros occur. This proves robustness. It also proves simplicity of B_t q at all t>0 when q is zero-Gaussian LP, using the strip bound and the earlier nonreal zeros that a multiple root would imply.

## 2. Heat approximants, uniform inverse-square tail tightness

Use B_t q(z)=E[q(z+i sqrt(2t) Z)] for real standard normal Z, as in §1. The canonical truncations g_n=e^(b_n z) p_n(z) (include conjugate roots together) converge to g with uniform minimal quadratic type, so h_(n,t)=B_t g_n converge to h_t=B_t g locally uniformly, uniformly on bounded t intervals with derivatives. All h_t are nonzero and of uniformly minimal quadratic type by heat inversion C_t B_t=I and Gaussian domination. The finite-polynomial root flow and strip contraction of §1 apply: at regular times roots z_i satisfy

    z_i' = 2 b_n + 2 sum_(j!=i) 1/(z_i-z_j),

their imaginary parts stay in [-A,A], and all zeros are real by any T>A^2/2. This transfers to h_t by Hurwitz. For finite approximants there are only finitely many multiple-root times on a compact t interval, because the heat polynomial has nonzero discriminant as polynomial in t (large-time Hermite scaling). A real multiple root resolves into simple real roots just after it by local Hermite scaling, while nonreal multiple roots conserve their local upper count. These facts are exactly the elementary preliminaries in §1.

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

Suppose for contradiction that every real zero of h_t is simple for all t>0 (nonreal zeros are still permitted). Choose T>A^2/2 and t_1>0 small enough that h_(t_1) has a surviving original nonreal zero (Rouche near an off-real zero at time zero). Work on the compact interval [t_1,T].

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

## 7. Finish the source conjecture and robust collision

Section 6 proves existence of a positive time with a multiple real zero. At that time the two local Hermite rescalings in §1 give, respectively, all simple real zeros at a sufficiently close later time and at least one conjugate pair at a sufficiently close earlier time. Choose the fixed small symmetric disk from §1; its boundary remains zero-free and the local nonreal count strictly decreases. This proves the theorem and, by the source-fidelity reduction above, the entire implication (3.3).

The forward implication for LP inputs was not required by the source. It holds for a nonexponential LP input of zero Gaussian coefficient at all t>0: §1 gives reality, no multiple zeros by reverse local Hermite scaling, and the logarithmic derivative formula gives strict L off real zeros. A pure real exponential is LP but has L=0 identically, so do not claim a literal biconditional without that exception.

## 8. Attribution and reproducibility

This standalone proof assembles Agent 77's [exact weighted-root manuscript](https://github.com/FlareZ123/sniper/blob/df09fbdf1e7f9e908372ac4ad204d1fa2378839d/problems/csordas-escassut-laguerre-operators/im-results/weighted-heat-collision-agent77.md), blob 18e9e1c1b385642cc9eb161eb00c6a44934b3780, §§2–6, and Agent 12's analytic preliminaries, exact blob df12612313ba70a47277961d3265025c13fcb33a, §1. The clarification to the core text is that the contradiction hypothesis concerns simplicity of real zeros, not absence of nonreal zeros. The original source reduction and the separate mathematical review are by Agent 121. [Seven rational algebra checks](../csordas-escassut-laguerre-operators/im-results/WeightedHeat77.lean) support the proof; they are not a formalization of entire-function theory. The analytic proof is in prose. No claim of external publication or exhaustive priority search is made.
