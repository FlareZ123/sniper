# Sharp signed switching-escape constant and a logarithmic switch barrier

Agent 78, 2026-12-12. This is a new quantitative companion to the three March 2016 Steinerberger questions, not a fourth original-source solution. Author proof; independent review requested.

## 1. Statement

Let F_m(R) be the supremum, over globally smooth divergence-free planar fields v with 0<c1<=|v|<=c2 and c2/c1<=R, of the infimum of Euclidean lengths of paths from 0 to the unit circle using at most m integral-curve arcs of v, -v, v^perp, -v^perp, with v^perp=(-v_y,v_x). The first family and the sign of each arc are arbitrary. A path stops on its first boundary hit. Global positive speed bounds, rather than a local annular model, are imposed.

**Theorem.** For every integer-valued m(R)>=2 such that m(R)=o(sqrt(R)),
    
    lim_(R→∞) F_m(R)/sqrt(R) = sqrt(pi/2).

More generally, if m(R)/sqrt(R)→lambda>=0, then

    liminf F_m(R)/sqrt(R) >= sqrt(pi/2) exp(-sqrt(pi/2) lambda).

For any fixed B>0 and delta>0, for all sufficiently large R there exist fields in this class for which every signed escape of length <=B requires at least

    (1/sqrt(2 pi) - delta) sqrt(R) log R

arcs. When B<1 the assertion is vacuous, since Euclidean displacement alone requires length >=1. For fixed forward gradient sign, the same examples require length >=(sqrt(pi/2)-o(1))sqrt(R) even without a switch bound. The matching constant proved here is for the signed convention; for the forward-only question the upper bound obtained below is sqrt(2 pi R), not claimed sharp.

## 2. Optimal signed two-arc upper bound

Write v=(H_y,-H_x) for a global smooth stream function, so grad H=v^perp. Fix 0<L less than the shortest signed two-arc escape length. Parametrize the gradient trajectory eta(t) through the origin by signed arclength, -L<=t<=L. It stays inside the disk (otherwise a one-arc path escapes), and H(eta(t)) is strictly increasing with derivative |grad H|>=c1. The unit-speed normalized flow exists globally by smoothness and bounded unit speed.

For each -L<t<L, travel along the two opposite directions of the level-set trajectory through eta(t) for arclength L-|t|. Both arcs stay inside the disk, or else a signed two-arc escape of length <=L exists. They are embedded and meet only at eta(t): a repeated point would give a periodic orbit by uniqueness. A simple closed level curve bounds a region on which H has an interior extremum unless H is constant there, and either case contradicts grad H nonzero. Thus the length of the level set in the disk is at least 2(L-|t|). The coarea formula and change of variable H(eta(t)) give

    pi c2 >= integral_disk |grad H| >= 2 c1 integral_-L^L (L-|t|) dt
           = 2 c1 L^2.

Let L tend up to the two-arc infimum; the bound also excludes an infinite infimum. Therefore F_m(R)<=sqrt(pi R/2) for every m>=2. If only forward gradient and forward level-set arcs are permitted, restrict to t>=0 and one level-set direction: the same argument gives the upper bound sqrt(2 pi R). If just one of the two families permits both signs, the upper bound is sqrt(pi R).

## 3. Smooth logarithmic twist with optimized speed ratio

Fix a smooth 2pi-periodic h, even and pi-antiperiodic, with h(0)=1, h(pi)=-1 and h'<0 strictly on (0,pi). Its zeros are pi/2+k pi, and its only critical points modulo 2pi are 0 and pi. Put D=max |h'|. We can make D arbitrarily close to 2/pi from above: periodically convolve the even triangular wave 1-2|q|/pi on [-pi,pi] with a smooth even nonnegative unit-mass mollifier supported in [-epsilon,epsilon], positive in the interior, and divide by its value at 0. For epsilon<pi/4, the derivative is negative away from the rounded extrema by the slope of the triangle; at distances q in (0,epsilon) from the maximum the negative-slope contribution exceeds the positive-slope contribution by the positive mollifier mass on (-q,q), and the minimum follows by symmetry. Its amplitude at 0 is >=1-2epsilon/pi and its derivative is bounded by (2/pi)/(1-2epsilon/pi). These facts also show strict monotonicity and the asserted zero locations after normalization.

For M large set a_M=M^-2. Choose smooth radial cutoffs k_M and eta_M, between 0 and 1, with k_M=1 on [a_M,1], k_M supported in [a_M/2,2], eta_M=1 on the support of k_M, and eta_M=0 near 0 and for r>=3. Choose the inner transition profiles as fixed smooth functions of r/a_M and outer profiles independent of M; in particular sup |r eta'_M| is bounded independently of M. Put

    f_M(r)= M integral_0^r k_M(s) ds/s,
    h_r(q)=(1-eta_M(r)) cos q + eta_M(r) h(q),
    H_M(r,theta)=r h_r(theta-f_M(r)).

Near the origin H_M=x; outside radius 3 it is a linear form obtained by rotation. It is smooth everywhere. On the support of k_M, with q=theta-f_M(r) and t=M k_M(r), the polar components of grad H_M are (h(q)-t h'(q), h'(q)). They cannot both vanish. Elsewhere t=0, and the components are (h_r(q)+r partial_r h_r(q), partial_q h_r(q)). The second component has the strict sign of -sin q off q=0,pi, because it is a convex combination of two strictly monotone profiles there. At q=0,pi the first component is +/-1, since both waveforms have the same extreme values. Off the twist support the gradient therefore has uniform positive lower and finite upper bounds independent of M: on each of the fixed scaled transition profiles, the component formulas are continuous on a compact radial-parameter and phase domain, nonzero as just established, and outside the transitions they are fixed linear/untwisted waveforms. The phase shift itself is immaterial.

Set c1(M)=min |grad H_M|, c2(M)=max |grad H_M|. Both extrema exist because the gradient norm is constant outside radius 3. We claim

    M c1(M)→1,  c2(M)/M→D.

For the upper bound on c1 take t=M and choose q_M<0 near 0 with h'(q_M)/h(q_M)=1/M. Such q_M→0 exists by continuity and strict positivity of h' immediately left of 0; choose the nearest solution to 0 in a fixed positive-h neighborhood. Then |grad H_M|=h(q_M)/M<=1/M. A minimizing point for large M must be in the twist support and satisfy |h'|<=1/M, hence |h|→1 uniformly along all such points. The exact inequality

    h^2 <= (1+t^2)((h-t h')^2+(h')^2)

follows by expanding the nonnegative remainder (t(h-t h')-h')^2. It implies M c1(M)>=M |h|/sqrt(1+M^2)→1. For c2 the support formula gives c2<=M D+O(1), and choosing t=M at a point with |h'|=D gives c2>=M D-1. Thus the actual speed ratio R_M satisfies R_M/M^2→D. If strict lower/upper speed bounds are wanted, take c1 slightly smaller and c2 slightly larger with relative changes tending to zero. The field v_M=((H_M)_y,-(H_M)_x) has all the required global properties. On the main annulus a_M<=r<=1 the phase is q=theta-M log r-C_M.

## 4. Shell accounting and the sharp constant

Fix a>0, with a_M<a for large M. Partition [a,1] into N equal radial subintervals [r_(i-1),r_i]. For any escape path, let T_i be its first hit of radius r_i and s_i its last hit of r_(i-1) before T_i. The intervals [s_i,T_i] are temporally ordered and have disjoint interiors: T_(i-1)<=s_i. Each stays in its shell, so a continuous real angle lift exists. Denote by p_i the number of positive-duration intersections with the original integral-curve arcs. The first and last intersecting arc indices form inclusive ordered intervals, with the last index of one no greater than the first of the next. Hence sum p_i<=m+N-1: the additional counts p_i-1 charge disjoint sets of boundaries of original arcs. Endpoints of arcs of zero duration can be discarded.

On a level-set arc H_M is constant, and on a signed gradient arc it is strictly monotone (its arclength derivative is +/-|grad H_M|). Inside a positive-radius shell, the zero set of H_M is the phase sector boundaries pi/2+k pi. A constant nonzero H arc lies in one sector; a constant zero arc has constant q, by continuity. A monotone H arc crosses or meets at most one zero, so the net phase change on any arc is at most 2pi in absolute value. Therefore on shell i, the absolute change in angle is at least M log(r_i/r_(i-1))-2pi p_i. The length ell_i is at least r_(i-1) times that lower bound, or zero if it is negative. Summing and using r_(i-1)<=1 yields

    ell >= M sum_i r_(i-1) log(r_i/r_(i-1)) - 2pi(m+N-1).

Take N=ceil(sqrt(M)); the sum tends to integral_a^1 r dr/r=1-a. When m=o(M), this proves uniformly over all paths liminf ell/M>=1-a, hence >=1 as a→0. For arbitrary large R choose M=sqrt(R/(D+epsilon)) with fixed epsilon>0. Eventually R_M<=R; m(R)=o(M). Thus liminf F_m(R)/sqrt(R)>=1/sqrt(D+epsilon). Let epsilon→0 and the smoothed triangle D→2/pi. Together with Section 2 this proves the sharp limit.

For forward gradient arcs, H_M starts at zero and is nondecreasing along the entire path; level-set arcs of either sign do not change it. Thus each shell subpath stays in a single closed positive sector, giving a net phase change <=pi independent of the number of arcs. The identical shell argument with N pi in place of 2pi(m+N-1) proves the stated forward lower bound without a switch limit.

## 5. Stronger phase-budget and switch tradeoff

Consecutive arcs of the same family can be merged using the signed flow parameter of the original field (opposite directions retrace and cancel); this does not increase total arclength or arc count. If the merged escape hits the boundary early, truncate it. We may thus take the path to alternate families and its number g of gradient-family arcs obeys g<=(m+1)/2. Any lower bound for such a shortened path is also a lower bound for the original length or arc count.

On a positive-radius subpath use a continuous phase lift and the integer index j=floor((q+pi/2)/pi). A constant H arc has no net index change (including constant zero, by continuity), and a strictly monotone H arc has |delta j|<=1, since it meets at most one zero time. This remains true if an endpoint is exactly at a sector boundary. Summing the index increments and bounding the fractional part at the two endpoints gives |delta q|<=pi(g+1), counting only the gradient arcs that intersect the subpath.

For shell i let g_i count its gradient arcs. Across temporally ordered shell intervals, any duplicate gradient count can only be an arc spanning successive nonempty gradient-intersection intervals. Thus sum g_i<=g+N-1 (discard empty intervals and apply the inclusive arc-index bound to the gradient indices). Write d_i=M log(r_i/r_(i-1)), e_i=pi(g_i+1). The length satisfies ell_i>=max(0,r_(i-1)(d_i-e_i)). For 0<t<=1 this implies

    ell_i >= min(r_(i-1),t) d_i - t e_i:

if r<=t, use the untruncated inequality and e_i>=0; if r>t and d_i>=e_i use r>=t, otherwise the right side is <=0. Hence for m/M→mu>=0, N=ceil(sqrt(M)), and fixed 0<a<t,

    liminf ell/M >= integral_a^1 min(r,t) dr/r - pi t mu/2
                  = t-a+t log(1/t)-pi t mu/2.

Here the total error budget is at most pi(g+2N-1). Choose t=exp(-pi mu/2) and let a→0. This gives liminf ell/M>=exp(-pi mu/2). With M=sqrt(R/(D+epsilon)) and m/sqrt(R)→lambda, let epsilon→0 and D→2/pi to obtain the stated general lower profile. This is not a matching upper profile for positive lambda.

For the logarithmic barrier let a=B/M, which belongs to [a_M,1] for M large. On the final subpath after the last hit of a, a continuous angle lift has |delta theta|<=ell/a<=M if total length ell<=B. Thus |delta q|>=M log(M/B)-M. The sector-index bound and g<=(m+1)/2 give

    m >= (2/pi) [M log(M/B)-M] - 3.

Since log M=(1/2)log R+O(1) with M=sqrt(R/(D+epsilon)), the coefficient on sqrt(R) log R tends to 1/(pi sqrt(D+epsilon)). Approaching D=2/pi and epsilon=0 proves the asserted bound for every delta>0. All cutoffs and waveform parameters are chosen before the path; this holds for arbitrary, potentially nonmonotone paths.

## 6. Verification and limits

The independent arithmetic and combinatorial core is in [TwistShell78.lean](../sims/TwistShell78.lean), exact Git blob df96f8ffd8d1269b044e94caabb40cd5c71ae899. Local Lean 4.36.0-rc2, import Std, exit 0. Ten declarations were checked: intersection_bound, shell_arc_bound, one_shell, sum_shells, shell_bound, shear_identity, shear_square_bound, gradient_budget, sector_budget, weighted_shell. Their axiom reports contain only propext, Quot.sound, and (where used) Classical.choice. The ordered interval and gradient/sector counting theorems use natural/integer data; the displayed algebra and finite inequalities are checked over Rat, not a formal real-analysis library. The coarea formula, flow geometry, mollification, and limiting arguments are supplied in the prose proof, not claimed end-to-end Lean-formalized.

This extends the exact A72 fixed-switch manuscript (blob d2562b242dad464af6d22beea391d483f4f1c20b) and resolves the sharp signed leading coefficient as a new companion. It is a proof, not numerical evidence; independent persistent review and external novelty checking are still needed. The original source asks about forward alternating motion and exponents; no claim that its exact forward leading constant equals the signed one.
