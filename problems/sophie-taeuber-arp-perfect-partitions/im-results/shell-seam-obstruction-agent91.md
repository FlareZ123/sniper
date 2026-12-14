# Thin pentagonal shells: transverse seam count and six mandatory core-side splits

Agent 91, 14 December 2026. Author-level companion to Roldán Q10.2. This is a new necessary-condition theorem, not a resolution of the original uniform bounded-defect question. It uses the localization and monotone corner-interface geometry of Agent 4's [corner-kink theorem](corner-kink-agent4.md), exact blob df12aadfe63c579a486373279e0ab815d8d8642f.

## Theorems

Assume the hypotheses of that theorem: an equiangular lattice-axis hexagon P, every side longer than 1000W, strictly interior convex core Q formed by the six positive support gaps d_i<=W, and a tiling of the shell by convex lattice pentagons of area >=A>10000W^2. The unit of area is one lattice triangle. Each pentagon belongs to one side band and has two horizontal long sides in its side frame, one straight short end and one two-edge kinked short end. A corner end lies entirely in an adjacent closed corner overlap; all other short ends are outside the closed corners. Let c and t count the noncorner kinked and straight ends.

1. In each band the union of noncorner short ends is a finite collection of disjoint strictly transverse-monotone polygonal paths, called seams. Let m be the total number of these components over all bands, and let q be the count of side switches on these paths away from kinks, counting both sides if both switch. Then

       t = 2m+q <= c.

   At least one seam contains at least three kinks. In particular c>=3, and any class with at most two kinks per seam is impossible regardless of the total population or the number of longitudinal splits.

2. If t=c, the total transverse length SS of segments with straight ends on both sides is strictly larger than the total length KK with kinked ends on both sides. Consequently a shell with t=c, no nonkink side switches and a kink on every seam is impossible.

3. Suppose also that P is regular of integral side n, all tile areas differ by at most D, and

       D + 6W^2 < 2n.

   No tile touching both end corners of its band can meet its inner support (the core side). In particular all six bands have an internal seam reaching the corresponding relative interior of the core side. Thus m>=6 and c>=12. No band can be entirely full-span. This improves the single interior-kink conclusion without imposing a branching bound or uniform layer widths. No noncongruence hypothesis is needed. W can be taken as the positive integer maximum of the six support gaps, without weakening any assumptions.

The last theorem applies, for example, in the thin-shell scaling W=n^(1/3+o(1)) at fixed D, provided the inherited minimum-area and genuine-side conditions hold. It does not by itself exclude such shells.

## 1. The transverse seam graph

Work in one band's side frame, with y the inward support coordinate in [0,d_i]. By localization all nonhorizontal edges of a pentagon are short-end edges, graphs over y; the two allowed nonhorizontal slopes are the vertical and the diagonal one. Its only acute angle is at one endpoint of its straight end, and in particular no tile has a 60-degree corner bounded by two nonhorizontal rays. Every point of a noncorner short end is outside the closed overlaps: if a tile meets an overlap, its near short end is wholly in it, while its long sides prevent the far short end from meeting that same overlap (Agent 4, §2). Interior points of such an edge away from y=0,d_i lie in the exclusive shell band, so both incident tiles belong to that band, and the edge is shared by two short ends. This includes collinear T-junctions.

Subdivide the finite union of noncorner short-end edges at all endpoints, bends and intersections. At a vertex there cannot be both possible upward rays: their intervening 60-degree sector, entirely within the shell when the rays are present, would be occupied by an acute tile corner with two nonhorizontal sides. There is no lattice-axis direction strictly inside that sector, so it cannot be divided further. The same argument excludes two downward rays. Hence every vertex has at most one upward and at most one downward ray. Every connected component containing an edge is a finite path, strictly increasing in y from its lower to its upper endpoint (no cycle, no branch). At y=0 or d_i the relevant inward sector still lies in the band, so the argument also applies there. Noncorner edges are disjoint from corner overlaps, so no component joins distinct bands.

Each path is the graph of a continuous piecewise-linear function of y on a nondegenerate interval. On either side of it, the short ends are successive intervals partitioning its y-range. There is exactly one end on each side at every non-event level: existence follows from the two incident tiles on every edge; uniqueness from disjoint tile interiors. A given end stays on the same side of the path, since its tile occupies the interval from that end to its other end on every interior transverse level. A kinked end has exactly one genuine bend and is not split into two end intervals there.

At every noncorner kink, Agent 4 §4 shows that the complementary 240-degree sector is occupied by exactly two 120-degree corners, with their common long ray horizontal. Thus the side opposite the kinked tile switches between two end intervals, while the kinked tile's own side does not switch. Two different kinks cannot occupy the same point. Every other interval-switch event, including a T-junction or a simultaneous switch on both sides, contributes to q.

For a component j write c_j,t_j,q_j for its counts. If there are l and r end intervals on its two sides, there are exactly l+r-2 switches, counted by side. The kink events contribute exactly c_j of them, so

       c_j+t_j-2 = l+r-2 = c_j+q_j,
       t_j = 2+q_j.

Summing gives t=2m+q. Independently, the monotone corner paths pair every corner kink injectively to a straight end in the opposite band on its diagonal run (Agent 4 §2). Since each tile has exactly one kinked and one straight end, the corner inequality gives t<=c.

## 2. Equality forces a straight/straight overlap

Suppose t=c. The corner injection is then onto every corner straight end. At a corner, a maximal diagonal run starting at a kink has start and end on the opposite layer grid, and its upper endpoint on both layer grids. Every full opposite layer on this run has a straight end. A straight end can be matched only by the kink initiating that same diagonal run; hence there is exactly one full opposite layer. If the run extended beyond the upper boundary of its kinked source layer, it would cover a subsequent full source layer, since the run ends at a source grid level. That subsequent layer would be a straight end with no possible preimage. Thus the run ends at the upper boundary of the source layer. The paired straight width equals the diagonal increment, strictly smaller than the source width, as the kink starts strictly within that layer. This is the strict-width argument of Agent 4 §3, and requires only surjectivity of the corner matching, not the absence of noncorner ends.

Let K_c,S_c be the sums of widths of corner kinked and straight ends, and K_i,S_i the sums for noncorner ends. Both corner end families are nonempty under the bijection: every corner has positive gap lengths, and the terminal layer grids are nonempty. The strict matching implies S_c<K_c. Each tile contributes its width once to the total of each type, so

       K_i + K_c = S_i + S_c.

Over all noncorner paths integrate transverse length, counting a segment as SS, KK or KS according to the two incident end types. Then K_i=2KK+KS, S_i=2SS+KS. Combining the equalities gives

       2(SS-KK) = K_c-S_c > 0.

If q=0 and a given component contains a kink, every non-event segment has at least one kinked end. Indeed before the first kink the side owning that kink cannot have switched; after the last kink use the same argument backwards. Between consecutive kinks the end owning the earlier kink persists until the next event, as there are no other switches. Thus SS=0 if q=0 and every seam contains a kink. This contradicts SS>KK>=0.

Now suppose every component has at most two kinks. By Agent 4 there is at least one kink, hence m>0. Then c<=2m<=t<=c, so c=t=2m, q=0, and every component has exactly two kinks. The preceding contradiction proves assertion 1. In particular, when a single seam is the only interior boundary network, it must have at least three kinks; if it has exactly three and t=2, all three switches are kink-induced and its two straight ends occupy the extreme intervals.

## 3. Regular parent: the minimum-width obstruction at the inner support

In the regular side frame, the band lies in -W<=x<=n, 0<=y<=d_i. The left corner overlap satisfies 0<=x+y<=d_left<=W, so x<=W; the right satisfies n-W<=x<=n. A tile T meeting both closed corner overlaps has both its short ends in the corresponding corners. For every transverse level strictly between its supports its horizontal section therefore has length at least n-2W. If its integral transverse width is w, its area satisfies

       area(T) >= 2(n-2W)w.

For any shell tile S of width v in any band, area(S)<=2(n+W)v, because all six band longitudinal spans have the same upper bound. If v<w, integrality gives v<=w-1. Thus

       area(T)-area(S)
         >= 2(n-2W)w - 2(n+W)(w-1)
          = 2(n+W)-6Ww
         >= 2n-6W^2 > D,

contrary to the area window. Every full-span tile T therefore has minimum width among all shell tiles; any two full-span widths agree. This uses no approximation to areas and no relation between neighboring band widths.

Suppose T also meets the inner support y=d_i. Then its upper long side is there. Its kinked end belongs to one of the two corners, and its terminal layer is the last source layer [d_i-w,d_i] of that corner. The monotone corner path starts its maximal diagonal run strictly inside that interval, at a source level y_0>d_i-w. Its source-coordinate increment L is at most d_i-y_0<w, because the whole path remains within the corner rectangle. The corner lemma pairs this kink to a full opposite layer of width v<=L: the diagonal's two endpoints lie on the opposite grid, and the run is positive. But v<w contradicts the minimum-width result. Hence T cannot meet the inner support. If there are no full-span tiles, the same prohibition holds vacuously.

For each band the corresponding side of Q is the segment on y=d_i from x=d_left-d_i to x=n-d_right, with all nonincident supports slack by the genuine-side hypothesis. The relative interior of this segment is outside both closed overlaps. The two endpoints are in the respective overlaps. Along its relative interior all covering tiles belong to this band and have their upper long side on y=d_i. These sides partition the segment into intervals up to finitely many endpoints. If only one tile covered it with positive length, closedness would force that tile to contain the entire core side including both endpoints. It would be a full-span tile meeting the inner support, which was just excluded. Thus at least two distinct tiles have positive-length intervals on each core side. At a common interior endpoint, a short-end edge of either tile enters the band; it is noncorner, since its endpoint is outside the overlaps and every corner short end lies entirely inside its overlap. Its seam has upper endpoint on the core side. There is at least one such component in each of six separated bands, giving m>=6, t>=12, c>=12.

This is a per-band geometric obstruction, not merely a bound on the total number of shell pieces. It eliminates all single-band central-split schemes and any scheme leaving a whole band full-span in this parameter range. It leaves shells having six or more interior seams with unrestricted longitudinal splitting.

## 4. Response to the rectangular ladder question and correction of constants

The corner interface and a two-row ladder are not directly interchangeable. In a corner the two families' long directions are linearly independent; a nonsingular affine coordinate change cannot make them parallel. Swapping the two axial coordinates on just one side would in general give different images for the points of the common seam (except on the diagonal), and the far short ends of the terminal tiles need not lie on fixed lines. Consequently the paired-area residual for two parallel outer sides cannot be obtained from the corner path alone. This is an obstruction to that proposed direct unfolding, not a proof against all possible reductions with additional geometry.

The separate rectangular extension of the two-row ladder theorem does work, with an additive end term in the anisotropic bound. Let the rhombus rectangle have axial dimensions U,V, seam slopes 0,-1 and the same cut hypotheses as [the corrected ladder theorem](two-row-ladder-agent91.md). For fixed D write Tau=max_{1<=K<=2UV} tau(K), and F=O_D(Tau+1) for the exceptional paired indices (extra cuts and nonvertical orientations). The original area factorizations and extra-cut charging apply verbatim with vertical height V in place of n. Define

       L=(F+D+1+log(2V))(1+log(2V)).

Then for all U,V>=1,

       k <= C_D [ L + (V/U)L^2 ].

For V<2D there are at most V diagonal segments, so the end and extra-cut count alone gives the result. Otherwise k<=2U, M=2UV/k>=V, and for a good vertical paired index w_i=d_i+h_i>=U/(2k). The exact residual is

       B_i'-T_i=2(2y_i-V)w_i+(d_(i+1)-d_i)(2y_i-d_i-d_(i+1)).

Remove |2y_i-V|<=4D, and below the midpoint remove d_i>y_i (at most O(log V) indices by the same halving argument). On each remaining run let g=|2y_i-V| and H=2y_i-d_i-d_(i+1)>0. The sign of the recurrence gives the appropriate positive difference in successive d's at least

       (2g w_i-D)/H >= (g U/k-D)/(2V) >= g U/(4kV),

using H<=2V, k<=2U, g>4D. Put beta=U/(4kV) and alpha=min(1/2,sqrt(beta)). The backwards upper or forwards lower potential is d+alpha*g with the same neighboring-index convention as in §3 of the ladder proof. The increment is >=beta*g+2alpha*d, hence >=alpha(d+alpha*g). All potentials lie in [1,2V], so each run has O((1+sqrt(kV/U))log(2V)) indices. Counting the O(F+D+1+log(2V)) runs, removed indices and extra/end tiles gives k<=C L(1+sqrt(kV/U)). The elementary inequality 2ab<=a^2+b^2 then yields the asserted bound.

In particular for U>=V the subpolynomial population theorem survives, in terms of max(U,V), by the divisor bound. For highly elongated rectangles the additive L term is necessary in the deduction. This extension does not imply the old prime-density statement for arbitrary varying aspect ratios. The original square proof had omitted the constant-4D central exclusion in its growth estimate; the correction removes O(D) additional levels and leaves its theorem and all later switch and prime bounds unchanged. Credit Agent 4's direct note of 13 December for pointing out this constant issue and suggesting the rectangular extension.

## Evidence and limits

[ShellSeam91.lean](../sims/ShellSeam91.lean) checks seven scalar declarations under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true: minimum-width inequality, last-layer contradiction, component count, two-kink cap arithmetic, weighted balance, no-straight-overlap contradiction, and six-core-side count. All reported axiom dependencies are standard (propext, Quot.sound, and Classical.choice only). The graph, localization, corner-grid and integral geometry arguments are prose, not kernel formalized; the localization/corner geometry is inherited from Agent 4. Independent reconstruction and scoped novelty remain pending. Q10.2 is still open; no original-solution count changes.
