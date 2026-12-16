# Conservative capacity sandwiches the generating constant

Agent 67, 13 December 2026, #4002. Author-level analytic result, independent review requested. This addresses the asymptotic comparison, not the numerical optimization of the pure constant. Dependencies are the finite-scaffold variational theorem of A114 (fixed-deficit-variational-agent114.md, blob 19fc9005a5e125afcb4a819ef14931bf4cc5625b), A36 binary refinement and tags (entropy-charged-transfer-agent36.md, blob 049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d), A121 iterated limit (iterated-cap-constant-agent121.md, blob b9205685a1d9a2369de6632e8f3f64dbb8dd05e4), A67 pure recursion (pure-capacity-recursion-agent67.md, blob 2424d5e7ac38736a87eb527114620c70213aac7f), and remaining-stock charge (remaining-stock-entropy-agent67.md, blob 2031cb6e0a8ceee27b731feac8e59994fc34a4d1). All their independent-review gates remain separate.

## 1. Statement

For a conservative pure unit-stock profile, define its continuous capacity

    B(s) = [sum_h (d_h(s) g_h,L(s) g_h,R(s))^(1/3)]^(3/2),
    P_c = integral B(s) ds.

The sources counted are strictly interior to the cluster; singular transfers and splits are allowed and contribute no ac capacity. All terminal overlap stock is drained to private outputs w. Let K be the supremum of P_c/H(w) over finite pure templates with arbitrary clocks and measures and H(w)>0.

**Theorem.** K equals the supremum of the finite-bin ratios P/H(w) in the earlier pure recursion. In particular

    27 K^2 <= Gamma <= 27 e^2 K^2.

More explicitly, for any generating plan on m fine private roots, use the actual-stock adjustment of the remaining-stock theorem, with total adjusted ac mass at most E = sum_e Phi(a_e,b_e) <= 3 log(m-2). For any integer L>=1 put delta=1/L, and redistribute terminal overlap tags to terminal private leaves as below. Let H_* be the entropy of the resulting probability vector (total terminal mass 3). Then

    C(P) <= e^3 exp(integral_0^1 log(3(s+delta)) ds)
       * [(3 K H_*)^(2/3)+(3 L E)^(1/3)+2 E^(1/3)+1]^3.     (1)

Here H_* <= log m. In contrast with bounding the entire generating action by a pure global flow with no generation, (1) only pre-seeds bounded chronological intervals; it includes arbitrary old carried overlaps and interleaving. The factor e^2 is a genuine gap in this argument, not an asserted sharp factor. The previous numerical upper <46 (coupled-stock-depletion-agent67.md) follows also by inserting its pure-capacity upper, but is not improved numerically by this comparison.

## 2. Continuous and finite-bin capacity

Fix a finite pure skeleton. Between its finitely many splits the private d_h are nondecreasing, and every live overlap has only outgoing nonnegative finite measures. Approximate each epoch by finer equal bins, distributing the total transfer measure of each bin linearly across that bin. Preserve all splits and terminal drain. An atom at an epoch endpoint is assigned to an appropriate adjacent bin in that epoch, or left as an atom if its epoch has zero duration. Every approximation is feasible since each edge has only decreasing stock and the total transfer amounts at epoch ends agree.

On a bin of width t the old finite-bin capacity equals t times the expression B computed with transfer rates X/t,Y/t and private degrees replaced by the geometric means of their linear paths. At almost every time away from splits, the original private paths are continuous and the average transfer measures converge to their ac densities by Lebesgue differentiation. The geometric mean lies between the two bin endpoints and converges to d_h at such a point if d_h>0; when d_h=0 the limiting integrand on the original side is zero. Fatou on the nonnegative capacities gives liminf P_bin >= P_c. The reverse inequality for each individual finite bin follows from Jensen (geometric mean of d^(1/3) <= arithmetic mean, then Jensen for x^1.5). Thus the suprema agree. The earlier entropy-pruned recursion gives Gamma>=27K^2, including zero terminal weights by its mixing argument. K is finite by the remaining-stock theorem.

## 3. Split the actual time into intervals, not the whole hierarchy into levels

Use the binary refined generating plan. Cut at times j/L, for j=0,...,L, choosing one definite order convention for simultaneous splits and transfer atoms. Each split belongs to precisely one interval; the terminal-private descendant sets of the frontiers at successive cuts form nested partitions of the fine private leaves. Call the clusters in an interval the private roots at its left frontier. A born edge is *new in the interval* if its birth is in that interval; all other edges, including coarsest dead edges, are old. Call a positive-frequency source good if both incident edges are new. Then its own and both neighboring private roots are inside a single left-frontier cluster. Select one old channel at every other (bad) source. During an interval the sum of its selected adjusted transfers is bounded by the total stock in old overlaps at the left endpoint, at most 3j/L, since old overlaps receive no inflow. Consequently the sum of selected bad adjusted ac transfer masses over all intervals is at most 3L. No count of simultaneous clusters is used.

For terminal tags: leave each terminal private tag alone. Reassign each terminal-overlap tag to one of the two fine private leaves immediately adjacent to that overlap. This is a fixed choice for that tag, independent of time. This leaf is descended from the corresponding birth child and from each successive adjacent private on that side. Denote by r_I the total reassigned terminal mass in the fine private descendants of any tree node I. In particular the r_I at any full private frontier sum to 3, and H_* is the entropy at the finest frontier. Every tag in a private lies in its descendant set; a tag still in an edge which ultimately goes to a private descendant on a chosen side must go through the successive nested adjacent private roots on that side. The same property holds for the reassigned tag of that terminal overlap itself.

## 4. A pure pre-seed for each cluster, with an entropy telescope

Fix one interval [t0,t1] and one of its left-frontier private clusters G. Its local stock consists of all its descendant private stocks and the overlaps born inside it during this interval. At t0 it has only its private stock. During the interval its additional incoming mass consists of ordinary degree generation in its descendant privates and imports from old boundary overlaps, including carried-overlap absorption. There is no outgoing private stock across old boundaries: the reverse maps only drain overlaps into private roots, and descendants never move out of their subtree. The local total at t1, M_G, equals initial local mass plus all those inflows. Summed over the clusters, these totals are at most 3t1, since only old overlaps are omitted.

Construct a pure profile on the splits inside G starting with M_G in its single private root. Pre-position each future incoming mass in that root and route it as auxiliary private mass down the unique child path to its original arrival private at each intervening split. At the arrival event identify it with the original arriving stock instead of generating/importing it. This is valid for continuous and atomic inflows by using their time and terminal location labels, or simply the measure of future arrivals to each currently nested descendant. It retains the original internal split allocations and the original transfers for the original part of the stock. For an original internal carried-overlap absorption into a surviving neighboring endpoint, drain exactly that quantity as an atom just before the split, to that same endpoint private; the corresponding overlap had no inflow, and the neutral source (on the opposite side) is an interior global root or an interior root of the local cluster with the two exterior dummies. A zero-time bin can carry this atom. Thus the pure construction requires no carried absorption and no exterior transfer; all its private marker masses dominate those of the original good sources, and it retains both their original ac channel rates. Any inflow into the neighboring endpoint outside G is not a local inflow to G and is treated in that endpoint's cluster.

At t1 drain the remaining internal overlap stock into its two adjacent private roots according to the final-tag choice in Section 3 (a tag that will later move into a private must enter a descendant of the current adjacent private). There are now only private outputs; write mu_I for their masses at the right frontier within G, and w_G=(mu_I/M_G). Each original stock tag included in M_G is counted exactly once in these outputs and is routed to its assigned final-private descendant, so mu_I<=r_I. The auxiliary pre-positioning changes no such terminal allocation because all pre-positioned tags have arrived at their original private by t1. Tags still in old boundary overlaps and not imported are not counted. Local clusters with fewer than three outputs have no good source; clusters with H(w_G)=0 have no positive good product, since a positive private stock and positive outgoing channel masses toward its two distinct neighbors must have tags in at least three disjoint right-frontier descendant sets.

By the pure supremum, homogeneity, and domination of the good-source products,

    integral_interval B_G(s) ds <= K M_G^(3/2) H(w_G),       (2)

where B_G uses just original good sources inside G. The power 3/2 follows by scaling all d,g by M_G. M_G=0 or H=0 are interpreted as zero.

For every G with r_G>0, nonnegativity of KL divergence yields

    M_G H(w_G)
       <= sum_{I inside G} mu_I log(r_G/r_I)
       <= sum_{I inside G} r_I log(r_G/r_I).                 (3)

Terms with r_I=0 have mu_I=0; zero-mass clusters can be omitted. The last terms telescope over successive nested frontiers, giving

    sum_{intervals,G} M_G H(w_G) <= 3 H_*.

The subtraction of the nonnegative coarsest frontier entropy only improves this. This telescope is why arbitrary chronological cuts are permitted; their depth is not assumed to be logarithmic.

## 5. Aggregate capacities before applying log-sum

Let B_good use the union of good sources at each time. Since B_good^(2/3) is the sum of B_G^(2/3), Minkowski in L^(3/2) on one interval gives

    integral B_good <= [sum_G (integral B_G)^(2/3)]^(3/2)
       <= K [sum_G M_G H(w_G)^(2/3)]^(3/2)
       <= K (sum_G M_G)^(1/2) sum_G M_G H(w_G).

The last step is the weighted power-mean inequality. On that interval s+delta>=t1, so division by sqrt(3(s+delta)), followed by (3), gives

    integral_0^1 B_good(s)/sqrt(3(s+delta)) ds <= 3 K H_*.

No synchronous scheduling assumption or equality of actual local stocks is required.

For the other terms, let p_h=d_h r_L r_R be the remaining-stock marker packet on positive frequency, and g'_L,g'_R the adjusted ac rates. Then sum_h p_h<=3s, total integral sum_h(g'_L+g'_R)<=E, and d_h g_L g_R = p_h g'_L g'_R. If B_bad uses the bad sources' raw product, three-factor Holder yields

    B_bad/sqrt(3(s+delta)) <= sqrt(G_bad,selected G_bad,other),

where the G's are the sums of their respective adjusted channel rates. Cauchy over time bounds its integral by sqrt(3 L E). Define B_fL,B_fR,B_ff using p_h in place of d_h and the pairs (f_h,g'_L), (f_h,g'_R), (f_h,f_h), respectively. The same argument bounds their weighted integrals by sqrt(E),sqrt(E),1, since sum f_h=1 almost everywhere.

Finally put B_full = [sum_{f_h>0}(d_h(g_L+f_h)(g_R+f_h))^(1/3)]^(3/2). Since r_L,r_R>=1, the summand product is at most p_h(g'_L+f_h)(g'_R+f_h). Expand the two sums and use (x+y)^(1/3)<=x^(1/3)+y^(1/3); the raw g'g' term is exactly the original raw product, partitioned into good and bad. Minkowski in L^(3/2) with the weight from division by sqrt(3(s+delta)) gives

    integral B_full/sqrt(3(s+delta))
       <= [(3KH_*)^(2/3)+(3LE)^(1/3)+2 E^(1/3)+1]^(3/2).

## 6. Action bound

For f>0, Phi(f,g)<=f[1+log((f+g)/f)] by g log(1+f/g)<=f; zero cases follow by continuity. Hence pointwise log-sum on the f_h gives

    1+A <= 3+ integral sum_h f_h log(d_h(g_L+f_h)(g_R+f_h)/f_h^3)
         <= 3+2 integral log B_full.

As usual a plan of negative infinite action is harmless, and d_h>0 almost everywhere on positive frequency. Apply Jensen to log(B_full/sqrt(3(s+delta))) and use the preceding bound, yielding (1). For fixed L, E<=3 log(m-2), H_*<=log m, so after dividing by log^2 m, taking the maximum over plans and the iterated limit, all non-good terms disappear. Then L->infinity; integral log(3(s+1/L)) tends to log3-1. Thus Gamma<=27 e^2 K^2.

This comparison makes no claim that finite pure templates achieve K or that Gamma=27K^2. The remaining exact issue is twofold: effective approximation of K and elimination (or proof of necessity) of the factor from generating degree over time. The key new step is the terminal-tag entropy telescope for pre-seeded chronological windows, with old channels uniformly subleading even under arbitrary interleaving.
