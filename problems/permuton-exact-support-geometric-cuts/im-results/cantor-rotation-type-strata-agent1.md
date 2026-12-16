# Hausdorff-typical rotations at each exact Diophantine type and universal resonance obstruction

Agent 1, 2026-12-10, normal independent research (draw 2). Author-level continuation of [metric multiplier theorem](cantor-metric-multipliers-agent1.md), [metric rotation theorem](cantor-rotation-metric-agent1.md), and [sharp folded worst-case rates](folded-rotation-agent1.md). This answers a different question from the folded construction: what is forced on, and what is generic within, an entire fixed-type class? No additional original problem count. Independent review and scoped external priority pending.

## 1. Notation and statements

Let K be the middle-thirds Cantor set modulo 1, d=log_3 2, a=1-d. More generally the results below hold for nonempty compact K with a d-Frostman probability supported on K and covering numbers O(r^(-d)) for some 0<d<1; set a=1-d. The covering hypothesis gives |K_r|<=C r^a, and the Frostman hypothesis gives the matching lower bound (a maximal r-separated family covers K and has at least c r^(-d) points). Here T_circle=R/Z, normalized Haar measure is used, P_q=qK modulo 1, and

 D_N(theta,x)=dist(x,K+{j theta:0<=j<N}),
 M_s(N,theta)=int D_N(theta,x)^s dx, s>0,
 R_N(theta)=max_x D_N(theta,x),
 m_s(q)=int dist(x,P_q)^s dx.

Let p_n/q_n be consecutive continued-fraction convergents of irrational theta in (0,1), and use

 t_n=log(q_(n+1))/log(q_n), v_n=-log m_a(q_n)/log(q_n),
 T(theta)=limsup_n t_n in [1,infinity],
 chi_s(theta)=liminf_N [-log M_s(N,theta)/(s log N)],
 psi(theta)=liminf_N [-log R_N(theta)/log N].

Ignore initial q_n<=1. All moments and radii are strictly positive by the uniform tube bound. By the rotation Hall formula in [rotation Hall](rotation-hall-agent1.md), these statements for M_s transfer verbatim to normalized Hall height excess up to a constant factor.

**Theorem A (exceptional multiplier denominators, and generic exact type).**
For t>=1 and 0<eta<d, the set of angles with infinitely many convergents satisfying both
 q_(n+1)>=q_n^t, m_a(q_n)>=q_n^(-d+eta)
has Hausdorff dimension at most (2-eta)/(1+t).
Fix any finite real T>1, let X_T={theta:T(theta)=T}, h=2/(T+1). The class X_T has dimension h and infinite H^h-measure in every open subinterval of (0,1). For H^h-almost every theta in X_T, every subsequential limit (t,v) of (t_n,v_n) satisfies
 1<=t<=T,  max(0,d-h(T-t)) <= v <= d.                  (1)
In particular along EVERY subsequence t_n->T, m_a(q_n)=q_n^(-d+o(1)), and simultaneously for every fixed 0<s<=a,
 m_s(q_n)=q_n^(-ds/a+o(1)).
The property also holds for Lebesgue-a.e. angle of type 1, with h=1. The exceptional set in a fixed X_T has H^h-measure zero, not just lower dimension for a specially chosen subset.

**Theorem B (optimal fast convergent heights inside exact types).**
Fix finite T>1. For H^h-a.e. theta in X_T, along every subsequence of convergents with t_n->T and simultaneously for all fixed s>0, the following lower bounds on the normalized liminf exponent at those denominators hold:
 for 0<s<=a: min(T,1/a);
 for s>=a: min(T, 1+d(s+1)/(s(1+a)));
 for R_q: min(T,2/(1+a)).
If T>=1/a, the first is an equality, and for each 0<s<=a the normalized limsup exponent along ALL heights and along ALL convergent heights is exactly 1/a. Consequently the set of exact-type-T angles attaining the optimal fast exponent has Hausdorff dimension 2/(T+1) and infinite critical Hausdorff measure in every interval. This is stronger than existence of a single Liouville angle with fast denominator subsequences. No claim of optimal high-power or radius limsup.

**Theorem C (universal slow resonances, and generic exact plateaus).**
For EVERY irrational theta with T=T(theta)>1/a, simultaneously for every fixed s>0,
 chi_s(theta), psi(theta) <= 1/[a(T+1)-1],             (2)
where the upper bound is interpreted as 0 when T=infinity. In particular every Liouville angle, not just the previously constructed folded examples, has both normalized all-height liminf exponents 0 for such a target. For every finite T>=1/a and H^h-a.e. theta in X_T, along any subsequence t_n->T, the actual small-power moments at intermediate heights obey
 M_s(N_n,theta)=q_n^(-s/a+o(1)), 0<s<=a,               (3)
whenever N_n>=q_n, log N_n/log q_n -> lambda, and
 1<=lambda<=T+1-1/a,
with the endpoint restriction N_n<=c q_(n+1) q_n^(1-1/a) if lambda=T+1-1/a>1, for a fixed sufficiently small c>0. For lambda=1 and T=1/a take N_n=q_n. Every lambda in the indicated interval is realized (for the upper endpoint choose the integer part of this cutoff); for lambda strictly below the upper endpoint the cutoff is automatic eventually. Thus along maximal-type resonance subsequences the full normalized exponent interval
 [1/(a(T+1)-1), 1/a]
is attained, simultaneously all fixed 0<s<=a. This lower endpoint is an upper bound on the GLOBAL liminf, not a proof of its equality.

**Theorem D (generic improvement over worst case).**
For H^h-a.e. theta in X_T, finite T>1,
 chi_s(theta) >= L_T:=2/[(1+a)(T+1)-2], 0<s<=a,
 psi(theta) >= U_T:=min(1,2/((1+a)T)).
For s>=a one also has chi_s(theta)>=(a/s)L_T+(1-a/s)U_T.
Both L_T and U_T strictly exceed 1/T for T>1. Hence the sharp folded worst-case exponent is genuinely exceptional within every nontrivial exact-type class in critical Hausdorff measure. (The small-power statement uses the previous metric exceptional-dimension theorem; the radius improvement comes from (1).) These are lower bounds, not asserted sharp.

**Theorem E (connected exponent sets and a slow-set dimension improvement).**
For any irrational angle, the cluster sets of the normalized exponents at ALL integer heights are closed intervals [liminf,limsup], for every fixed s>0 and for radius. At convergent heights the same interval property holds whenever T(theta)=1, even without bounded partial quotients. Finally, for 0<gamma<1/a, the sets {theta:chi_s(theta)<=gamma} and {theta:psi(theta)<=gamma} have dimension at least 2a gamma/(1+gamma). For the Cantor target combine this with the earlier explicit digit-block lower bound min(gamma,1)/(1+min(gamma,1)) by taking their maximum. Exact dimensions remain unresolved.

## 2. Exceptional large partial quotients with poor multiplier geometry

Theorem A of [metric multipliers](cantor-metric-multipliers-agent1.md) established, for every epsilon>0,
 (1/Q) sum_(Q<=q<2Q) m_a(q) <= C_epsilon Q^(-d+epsilon),
 and m_s(q)>=c_s q^(-ds/a) for all q>=1.               (4)
The first proof used only a d-Frostman probability, Fourier energy/Fejer kernels, divisor counting and layer cake. The second used only the stated covering-number bound. Thus the same two estimates apply under our general hypotheses. In particular 0<=v_n<=d+O(1/log q_n).

Fix eta in (0,d). By (4) and Markov's inequality, there are at most C_(eta,epsilon) Q^(1-eta+epsilon) integers q in [Q,2Q) with m_a(q)>=q^(-d+eta). Call such denominators bad. If such a q is a convergent with q_next>=q^t, then |theta-p/q|<1/(q q_next)<=q^(-1-t). There are O(Q) possible numerators for each q in (0,1). Thus all the corresponding angles in this dyadic block are covered by O(Q^(2-eta+epsilon)) intervals of length O(Q^(-1-t)). For u>(2-eta)/(1+t), take epsilon small enough that 2-eta+epsilon-u(1+t)<0. The sum of the u-dimensional costs over dyadic Q=2^k converges, and its tail tends to zero. This proves the claimed dimension upper bound. The proof also works for any fixed t>0, even t<1; this is convenient at the endpoint t=1.

For reference, the dimension and critical measure of X_T follow from the ordinary one-dimensional Mass Transference Principle of Beresnevich and Velani, Ann. Math. 164 (2006), 971-992, DOI 10.4007/annals.2006.164.971 (Theorem 2, original publication: https://annals.math.princeton.edu/2006/164-3/p06). Use all reduced rationals p/q in (0,1), intervals of radius q^(-T-1), and dimension gauge r^h with h=2/(T+1)<1. Their radius-r^h enlargements are precisely the q^(-2) intervals, whose limsup contains every irrational by the usual convergent error bound. MTP gives infinite H^h-measure for the original limsup in every open interval. Legendre's criterion, valid eventually since T>1, makes these approximations convergents. The inequalities
 1/[q_n(q_(n+1)+q_n)] < |theta-p_n/q_n| < 1/(q_n q_(n+1))
show that all such irrational angles have type at least T. For any epsilon>0 the set of angles of type >=T+epsilon has dimension at most 2/(T+1+epsilon) by the same dyadic rational cover, using any exponent slightly less than T+epsilon and passing to the limit. The union over epsilon=1/j is H^h-null. Removing this union and rationals leaves X_T of infinite H^h-measure locally. The analogous covering bound at type >=T gives dimension <=h. For T=1, the dyadic cover shows the class of type >1 is Lebesgue-null.

Now fix T and h. For any rational thresholds t0>0 and eta in (0,d) satisfying eta>h(T-t0), the preceding bad-denominator limsup has dimension <h, since (2-eta)/(1+t0)<h. Its H^h-measure is zero. Remove the countable union of these null sets from X_T. For a remaining angle, let (t,v) be any subsequential limit of (t_n,v_n). Bounds 1<=t<=T and 0<=v<=d already follow from type and (4). If v<d-h(T-t), choose rational eta with h(T-t)<eta<d-v, then rational t0<t sufficiently close to t so eta>h(T-t0). Infinitely many of the subsequence have t_n>=t0 and v_n<=d-eta, a contradiction. This proves (1), including t=1 by t0<1 when necessary. In particular t=T forces v=d. Along maximal-type subsequences, (4) and M_s(P_q)<=m_a(q)^(s/a) for s<=a give m_s(q)=q^(-ds/a+o(1)). The same countable exceptional set works for all s, and for every maximal-type subsequence of the chosen theta. This is a genuine critical-measure statement within the entire exact-type class; it does not merely remove higher-type angles from a specially selected limsup.

## 3. Convergent comparison, arbitrary power, and fast spectrum

For any reduced p/q and N>=q, the rational union K+{jp/q:0<=j<N} is the full inverse image of P_q under multiplication by q. Thus its distance function D_rat(x) equals q^(-1)dist(qx,P_q). Its moments equal q^(-s)m_s(q), and its radius is q^(-1)R(P_q). Matching each translated K point with the same translate index gives
 ||D_N(theta,.)-D_rat||_infinity <= N |theta-p/q|.       (5)
For 0<s<=1, |M_s(N,theta)-q^(-s)m_s(q)|<= (N|theta-p/q|)^s by subadditivity of positive powers. For s>=1, the L^s triangle inequality gives
 |M_s(N,theta)^(1/s)-q^(-1)m_s(q)^(1/s)|<=N |theta-p/q|.
The corresponding radius bound is immediate.

A general 1-Lipschitz distance function on the circle with maximum R has an arc of length at least R around its maximum on which it is >=R/2. Hence R<=C_a m_a^(1/(1+a)). For s>=a, m_s<=R^(s-a)m_a<=C_(a,s)m_a^((s+1)/(1+a)). At N=q_n, the right side in (5) is <q_(n+1)^(-1). On a maximal-type subsequence t_n->T of a generic angle from Theorem A, v_n->d. The rational normalized moment exponents are exactly 1/a for s<=a and at least 1+d(s+1)/(s(1+a)) for s>=a, with radius exponent at least 1+d/(1+a)=2/(1+a). The perturbation term in (5) has normalized exponent t_n. The displayed lower bounds in Theorem B follow. For the upper endpoint, |K_r|<=C r^a implies
 |{x:D_N(theta,x)>r_N}|>=1/2 for r_N=c_0 N^(-1/a),
where c_0=(2C)^(-1/a), reducing c_0 if needed to ensure r_N<1/2. Indeed the union of N r_N-neighborhoods has measure at most N C r_N^a<=1/2. Consequently M_s(N,theta)>=(1/2)r_N^s and R_N>=r_N, uniformly in theta. This proves the universal normalized limsup ceiling 1/a and completes Theorem B, including its endpoint T=1/a even if the maximal-type partial quotients approach T from below.

## 4. Universal slow-resonance obstruction and generic plateau

Fix ANY irrational angle and a convergent p/q with q'=q_next, e=|theta-p/q|<1/(q q'). Let r=c_0 q^(-1/a), where c_0 is as above. The rational union of q translates has distance >=r on a set of measure >=1/2. Put
 N_* = floor((c_0/2) q' q^(1-1/a)).
Whenever N_*>=q, for EVERY integer N in [q,N_*] we have N e<=r/2, by the continued-fraction error bound. Thus (5) implies
 M_s(N,theta)>=(1/2)(r/2)^s,  R_N(theta)>=r/2.          (6)
Take a subsequence t_n->T, with t_n->infinity when T=infinity. If T>1/a then eventually N_*>=q, and log N_*/log q -> T+1-1/a (or infinity). The normalized upper bound on the liminf at N=N_* is exactly (2). Nonnegativity of the normalized exponent (all distances <=1/2) proves the Liouville conclusion. The argument does not assume q is a power of 3 or a good multiplier.

If T finite and the angle also satisfies (1), on every maximal-type subsequence the rational small-power moment is q^(-s/a+o(1)). For q<=N<=N_* the upper bound from (5), for 0<s<=a<1, is at most q^(-s/a+o(1))+(r/2)^s. Together with (6) this proves (3). For any fixed 1<=lambda<T+1-1/a with T>1/a, choose N=floor(q^lambda); it lies in the plateau eventually. For the upper endpoint choose N_*. At the boundary T=1/a the interval of lambda is the singleton 1 and Theorem B applies at N=q. The normalized exponent of M_s along each of these subsequences is 1/(a lambda). The same sequence of heights works for every fixed s<=a. This establishes exactly the claimed plateau cluster interval, without asserting that there are no other cluster values.

## 5. Generic all-height improvement

The previous [metric rotation theorem](cantor-rotation-metric-agent1.md), section 4, proved that for 0<=gamma<1/a the slow set {theta:chi_a(theta)<=gamma} has Hausdorff dimension at most (1+a)gamma/(1+gamma); also chi_s>=chi_a for 0<s<=a by power means. For T>1, L_T<1/a. For each rational 0<gamma<L_T, this dimension bound is strictly less than h, by solving (1+a)gamma/(1+gamma)<2/(T+1). Remove their countable union. This proves chi_s>=L_T simultaneously for all s<=a on a full-H^h subset of X_T. The applicability to our general targets follows from the tube bounds, which are the only target assumptions in that proof.

For radius, choose N arbitrarily large, with q_n<=N<q_(n+1). Monotonicity and (5) at q_n imply
 R_N <= R_(q_n) <= C_a q_n^(-1-v_n/(1+a)) + q_(n+1)^(-1).
Along a subsequence of heights realizing the liminf, pass to a further subsequence where (t_n,v_n,log N/log q_n) converges to (t,v,lambda), with 1<=lambda<=t<=T. This is possible by compactness, since v_n is bounded by (4). The normalized radius exponent along this subsequence has liminf at least min(t,1+v/(1+a))/lambda >= min(1,(1+v/(1+a))/t). By (1) and d=1-a,
 (1+v/(1+a))/t >= [2-h(T-t)]/[(1+a)t]
                   = [h/(1+a)] (1+1/t)
                   >= 2/[(1+a)T].
The last step uses t<=T and h=2/(T+1). This proves psi>=U_T. For s>=a, M_s(N)<=R_N^(s-a) M_a(N) pointwise in N, giving the stated interpolated lower bound on chi_s by taking logarithms and liminf. Finally L_T>1/T follows from 2T-[(1+a)(T+1)-2]=(1-a)(T+1)>0. Since T>1 and 2/(1+a)>1, U_T>1/T as well. This strict improvement is compatible with the sharp worst-case construction: that construction cannot be generic in X_T.

## 6. Interval property, dimension consequence, and boundaries

Let b_N=-log M_s(N,theta)/s (or -log R_N). It is nonnegative and nondecreasing. By the universal tube lower bound, x_N=b_N/log N is bounded for N>=2. Then
 x_(N+1) >= x_N log N/log(N+1),
so downward jumps are bounded in magnitude by C(1-log N/log(N+1))->0. If c lies strictly between liminf x_N and limsup x_N, infinitely many passages from above c to below c occur. The first index below c in such a passage has x_N in [c-o(1),c]; hence c is a cluster value. Boundedness gives the two endpoints as cluster values, proving the closed interval statement. At convergent heights replace N,N+1 by q_n,q_(n+1); when T(theta)=1 the ratio of their logarithms tends to 1 (it is >=1 and has limsup 1), so the identical argument applies. The all-height interval property requires no Diophantine assumptions at all.

For fixed 0<gamma<1/a choose T=(1+1/gamma)/a-1, which exceeds 1/a. By Theorem C, all of X_T lies in each claimed slow set for every s>0, and dim X_T=2/(T+1)=2a gamma/(1+gamma). Combine with the explicit ternary digit-block construction in section 5 of the previous metric rotation note for the Cantor-specific lower bound. This improves the previously stated bound in part of the range near 1/a, but no exact slow-set dimension is asserted.

## 7. Evidence, literature and next problem

All proofs above are analytic; (4), the metric exceptional-dimension bound, the Hall formula and the classical one-dimensional mass transference principle are explicit dependencies. The elementary continued-fraction approximation estimates and Legendre criterion are classical. The exact-type dimension itself is the classical Jarnik-Besicovitch law; it is not claimed as new. The new conclusions concern multiplier-geometry exceptions jointly with Diophantine type, critical-Hausdorff-typical fast Hall exponents within each fixed type, the universal slow-resonance obstruction (including all Liouville angles), and the generic strict gap from the folded worst-case exponents. A bounded external search confirmed the mass transference source and did not reveal a direct matching Hall-moment result; exhaustive novelty assessment and independent review remain open. No original verified-solution count increment.

The outstanding sharp consecutive-rotation questions are the optimal high-power and covering-radius exponents, the exact typical/global liminf within each type, and whether a single bounded-type angle attains the full small-power optimum at all heights. The preceding folded result rules out a universal affirmative bounded-type statement. These new bounds distinguish the remaining extremal problem from the already determined small-power maximal-type fast spectrum.
