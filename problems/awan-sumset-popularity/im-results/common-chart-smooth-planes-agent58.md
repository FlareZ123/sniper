# Common-chart smooth planes and sharp wedge counts for odd-degree paired-ear strata

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic partial result; independent mathematical review and scoped priority assessment requested. Builds on A119's [paired-join smooth planes](paired-join-smooth-plane-agent119.md), A40's [sector-wedge enumeration](sector-wedge-agent40.md), A121's [weighted-axis count](weighted-axis-mask-agent121.md), and A138's [horizontal/nonhorizontal split](horizontal-slope-pivot-agent138.md). No original-solution count change.

## Statements

Fix odd n=k-1>=5, a proper prescribed deficit D, h>=2 and q>=C_k h^2. Work in actual generic saturated active rank-two minimum-fan cells, with A34's orientation-neutral Euler list. All argument forms are frozen on the actual sign/comparison/cutoff cell.

(A) Suppose an ear admits a straddling crossing pair, and both its root triangle joins are included. Root the dual tree at that ear. In each other triangle let d be the incoming-diagonal inclusion bit, and j the number of included negative joins. Assume j=1+d in every such triangle. Then the entire population satisfying this condition, summed over all fans, cells, weights and admissible integer bases, has prescribed-deficit frequency

    O_(k,eps)(q^(k-2) h^(2n-4+eps)).

There is no bound on fan length, moment coefficient height, or h relative to that height. The ear need not be a terminal insertion in the shortest chart. Every complete-mask cell admitting a straddling pair is covered (M=3 already has the inherited sharp count).

(B) Suppose two distinct ears admit disjoint nonstraddling crossing pairs. Each triangle on their dual path includes either both joins or neither. Off-path masks are unrestricted. Suppose at least two occupied triangles on that path have nonproportional retained endpoint rays (the join restrictions on their balanced pair-sum plane span its dual). Then the same sharp frequency bound holds for odd n>=7. For n=5 it also holds in the high-V purely horizontal all-join subpopulation (and on bounded fan descriptions as before).

These are sharp-power bounds on subpopulations, not a sharp full Q1 exponent. Unpaired path joins, other unbalanced straddling masks, the rank-one paired plane residual, and remaining two-minimum arithmetic are not asserted solved. The new input is compatibility of smooth-plane arithmetic with the fan summation.

## 1. Analytic local input

In [A119, Sections 1,2,4,6](paired-join-smooth-plane-agent119.md), if a real homogeneous leading signed moment S_n vanishes on a rational two-plane W and a single transverse derivative is strictly nonzero on W minus zero, every real cubic factor of S_n vanishes on W and has a definite transverse quadratic derivative. Absolutely irreducible cubic level factors then obey the sharp local estimate in a translated integer B-box

    O_(k,eps)(A^O_k(1) h^eps B^(2n-2)),

where A bounds the integer basis of W in the chosen coordinates, NOT the height of the leading cubic. The factor and translated chart coefficients may have polynomial height in h. This is the rank-two conic-pencil case of A123's [arithmetic](cubic-pencil-agent123.md). The argument is invariant under invertible linear chart changes. Nonabsolute factors, nonparabolic quadratics, and degree>=4 factors use the inherited sharp cube estimates; A121's leading-square exclusion rules out parabolic factors and A50's ear curvature rules out affine linear factors through actual generic valid points. We use A40's established NCC and all-height arithmetic in their stated scopes.

For (A), W adds x to one row of the chosen ear pair and -x to the other. The signed multiplicities 1+d-j cancel every nonroot group on W. The root straddling pair gives singleton evaluations X,Y,0 and join evaluations X,Y, in independent linear coordinates X,Y. At an actual feasible chart point z*, the derivative of S_n along z* on W has strictly negative coefficients at X^(n-1), Y^(n-1), because each join exceeds its vertex weight. Every nonroot balanced group has coefficient zero (complete group) or strictly negative (one join, no diagonal). Thus this is A119's definite pencil, at all heights.

For (B), W adds x to both rows of one pair and -x to both of the other. Singletons and diagonals annihilate it. Off-path joins vanish, and paired path joins restrict to opposite evaluations of the retained endpoint, including the virtual nonstraddling end updates. Hence S_n vanishes on W. At z*, its derivative restricted to W is -n times the sum of J(z*) J(w)^(n-1) over included joins. Rank two makes this strictly negative away from zero. These are precisely A119's local hypotheses; we do not reprove his conic arithmetic.

## 2. Common-chart principle

Use A40's actual shortest chart z_i=(u_i,v_i), sum_i z_i=0. Let U<=V be dyadic shortest weights, L=V/U, R=h/U. Every row has |u_i|=O(U), |v_i|=O(V); every active primitive ray has weighted height at most O(R). Denote terminal parent weighted heights by A_i<=B_i and B_*=max B_i. All signs and comparisons are fixed by angular sectors. All feasible box sides are at least a constant times s_0=max(1,V/B_*).

For a terminal insertion ear with parents p,q, both of its designated crossing rows may use the SAME full parent wedge coordinates (p.z,q.z) (up to bounded signs and permutations), rather than separately shearing to the two subwedges adjacent to the tip. This is exactly the full-parent wedge bound of A40 Section 2; each crossing row has only two possible adjacent sectors and a sign bit. The two sides remain O(V/B_i), O(V/A_i), up to exchange. If both selected rows are independent, their difference transfer in these coordinates is (x',-x'), where x'=(p.x,q.x) is a unimodular parametrization of x. If one row is the eliminated zero-sum anchor, its dependent variation is automatically the required negative of the free row. Thus the image of W has a basis with entries 0,+/-1. The other free row changes are irrelevant because their variations on W vanish.

If an ear is not a terminal insertion, it is one of the original basis rays. Indeed an inserted vertex which gains a descendant on either of its incident edges ceases to be an ear; only initial rays can be ears without being terminal insertions. The selected crossing rows at such an ear are disjoint from all other ear pairs by A34's disjoint interval lemma. Keep these two free undesignated rows in the original (u,v) coordinates and their O(U) by O(V) box. Their angular intervals have only two sectors adjacent to their ear tip, so this costs O_k(1) sign choices, not a fan-size multiplier. Their total relative volume cost is O(1), just as the undesignated-row sector telescope. Again W has bounded basis. Thus the local sharp cubic estimate in (A) holds in every wedge box's s_0-cubes, with no coefficient-height loss and no assumption on the anchor pair.

For (B), keep all four selected rows in a SINGLE common unimodular chart. In original coordinates this makes W's basis entries 0,+/-1, including after anchor elimination. We may sacrifice the wedge weights of selected terminal pairs but keep all other terminal and free row bounds. The row sign choices of these four are still bounded because their ear intervals have at most two sectors each. In high V we choose a useful common chart other than the original one in one case. Thus arithmetic costs only h^eps, with no height factor. We deliberately avoid the far-weight and initial-slope shears of later refinements; those mix rows and would require a separate transfer-plane check.

All remaining angular sectors telescope as in A40. Tiling the product box at the common minimum side and multiplying the inherited plane tuple weight O(q^(k-2)/(UV)) yields the same base as A40 with rho=0:

    q^(k-2) h^eps U^(n-1) V^(n-3) B_*^2

times the summed terminal weights and cutoff count. A dyadic shell for B_* and all terminal heights incurs only h^eps. We do not apply the conic estimate in any chart where the common-plane basis becomes unbounded.

## 3. Low V: both populations

For V_act<=h/4 the cutoff count is O_k(1) by A40 Section 3, even for branching fans. For (A) terminal wedge weights are unchanged. A40's low-V formula with rho=0 is, for one terminal or at least two respectively,

    O(q^(k-2) h^eps U^(n-1) V^(n-3) L R^2),
    O(q^(k-2) h^eps U^(n-1) V^(n-3) L^3 R).

Writing U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha<=1, these exponents are
    2n-4-(n-4)alpha-(n+1)beta,
    2n-4-(n-5)alpha-(n+6)beta.
Both are <=2n-4 for n>=5.

For (B), at most two selected ear pairs are terminal insertion pairs. For each such terminal drop its row wedge weights, but retain the fan enumeration. A40 bounds its number of choices by O(A_i B_i/L) for nonaxis or O(B_i) for axis; both are O(B_*^2/L), since B_*>=L. For the other terminals, the usual summed weights are <=O(1) for nonaxis (whether one or two free rows), and <=O(L) for axis (at most two). With s selected terminals, 0<=s<=2, the product is at most O(L^2 (B_*^2/L)^s) <= O(B_*^4), using L<=B_* and B_*>=1. Selected nonterminal ear pairs have only the O(1) cost of Section 2. Thus the base times this product is

    O(q^(k-2) h^eps U^(n-1) V^(n-3) B_*^6)
      <= O(q^(k-2) h^(6+eps) U^(n-7) V^(n-3)).

Since n>=7, U,V<=O(h), this is at most the desired frequency. The arithmetic is uniform in the number of actual terminal insertion nodes (bounded in terms of k), and no estimate assumes their row weights are probabilistically independent.

## 4. High V with a nonhorizontal minimum ray

For V_act>h/4 one has V~h, R~L and B_*~L. If some active ray has long coefficient of magnitude >=2, A138 Section 2 gives O_k(1) cutoff descriptions, including the initial horizontal chains. Use that result only for its cutoff count, not the later pivot changes.

For (A) the normal summed terminal weights contribute at most O(L^2): each axis terminal costs at most L, each nonaxis at most 1. This follows directly from A121 Section 2's high-V enumeration, true for any anchor among designated terminals. Including B_*^2 yields

    O(q^(k-2) h^eps U^(n-1) V^(n-3) L^4).

The exponent of U after replacing L=V/U is n-5>=0, so this is sharp.

For (B) each of the at most two selected terminal choices costs O(L) even after dropping its wedge weights; remaining terminals cost at most L^2 total, so together with the base the power is at most L^6. The same estimate is valid for selected nonterminal ears (no extra terminal choices). Since n>=7, U^(n-7)V^(n+3)<=O(h^(2n-4)), proving this high-V case. If all minimum rays have |b|<=1, the active minimum fan is the horizontal chain configuration considered next.

## 5. High V pure horizontal: connected balanced masks

The pure horizontal minimum fan has rays u and consecutive v+j u in the two shortest quadrants, with one or two axis terminal insertions of length O(L). Its dual graph is a path. In each occupied quadrant the two ordered join inclusion bits and incoming-diagonal inclusion bits are prefixes by A50/A40. The central edge, if present, contributes at most a bounded extra choice.

For (A) there is a stronger cutoff restriction, valid on any rooted dual tree. An included edge forces both joins at both incident triangles. If a nonroot triangle has incoming d=0, balance gives j=1, so it cannot have any outgoing included edge. Inductively every descendant has omitted incoming edge and one included join. Therefore included edges form a rooted connected subtree (or none). On the horizontal path rooted at its chosen ear, they form a single prefix, with at most O(L) choices for the frontier. The root and all triangles within the prefix have j=2; every later triangle has j=1. Each shortest quadrant chain meets the j=1 region in an interval, and its two ordered join bits are monotone. On an interval of exactly one included join there cannot be a switch of the retained label: changing 10 to 01 or conversely requires a 0 to become 1. Thus there are only O(1) further choices of join labels per quadrant. The complete mask count is O(L), not a product of two independent triples of prefix lengths. This includes reversed orientation of the quadrant containing the rooted ear: the j=1 interval remains contiguous in shortest-quadrant order.

With one terminal insertion, terminal enumeration costs O(L), base L^2, mask O(L), giving L^4 and hence the sharp bound for n>=5. With two terminals, terminal enumeration costs at most O(L^2), base L^2, mask O(L), giving L^5 before an extra near-row gain. Both ears are then terminal insertion ears. At the selected straddling ear let p=+/-u and q=v+(r-1)p be its signed parents, tip p+q. Its crossing pair has opposite signs at p and opposite signs at q, with each row changing sign between p and q. Since the two rows have equal signs at p+q, one row has its tip sign equal to its sign at p. It must satisfy |q.z|<|p.z|. In the same common parent chart of Section 2, this particular row has two sides O(U),O(U), instead of O(U),O(V). Choose the high-V anchor from the OTHER member of the pair, or another terminal pair, so the narrow row is free. This saves L^-1 without altering the common plane or shrinking the minimum cube side below a constant times U. Terminal count is still at most L^2. We obtain L^4, hence U^(n-5)V^(n+1)<=O(h^(2n-4)). This completes (A) for all n>=5.

## 6. High V pure horizontal: two nonstraddling ears

For (B), the selected path is the whole dual path, so every triangle has either 0 or 2 retained joins. In each occupied shortest quadrant the ordered join masks must agree, hence there is just one join cutoff parameter, and one diagonal cutoff parameter. The mask count is O(L^2) for one occupied quadrant and O(L^4) for two. If every join is retained these improve to O(L) and O(L^2), respectively. A central edge costs a bounded factor. For one terminal the original common chart on selected rows, terminal count L, base L^2, mask count give L^5 (L^4 for all joins), which suffices for n>=7 (n>=5 in the all-join case).

For two terminals, all interior path triangles retain the short-axis ray projectively: every internal edge contains u and each interior update changes the other endpoint. On the balanced plane their joins evaluate as +/-u.x, by A34. The only possible nonparallel join direction comes from one of the two end triangles, and that triangle must retain both joins by hypothesis. At an end triangle use signed shortest parents p=+/-u,q=v+(r-1)p, tip p+q. Choose row order so the crossing pair signs at p are (+,-) and at q (-,+). The other ear pair is sign-stable in this triangle. A34's two-ear join table says when selected pair signs at the tip equal those at p, join restrictions on W are opposite signed evaluations of q; when they equal those at q, they are opposite evaluations of p. This may also be checked by subtracting the stable pair's total maximizing vector p+q from the selected pair's two maximizing vertices in each join. The nonstraddling condition leaves only these two cases. Therefore the rank-two hypothesis forces a retained end triangle in the first case, and BOTH its crossing rows satisfy |q.z|<|p.z|. These two rows are near, not just one.

Use this near pair's parent chart (p.z,q.z) as the common chart on ALL four selected rows. It is integral unimodular. The two near rows each have both sides O(U). The other pair has O(U),O(V) sides even in this common chart: p is the short axis and q=v+(r-1)p with r=O(L), so |q.z|<=O(V+LU)=O(V). Its rows may be counted in this enclosing box without their individual wedge. Choose the anchor in the other terminal pair, so both near rows are free. The image of the balanced plane still has a basis of entries 0,+/-1, because the four rows all use the same common chart. The angular sectors of the other selected pair are still specified by the bounded choices adjacent to its tip, not by an additional fan-length enumeration.

This yields TWO independent L^-1 volume gains, relative to O(U) by O(V) axis row boxes, with no cube-side or leading-height loss. The raw L^2 terminal-choice, L^2 base, L^4 mask count gives L^8, reduced to L^6. For all joins retained it is L^6 reduced to L^4. These prove the sharp bound for n>=7 in general and n>=5 in this all-join high-V pure-horizontal case.

## 7. Conclusion and evidence

Sum dyadic scales and terminal-height shells, adjusting eps. The estimates are uniform in the level, fan size and polynomial coefficient heights; they apply to counts of valid integer reduced bases multiplied by the saturated-plane tuple weight, as in A40. This is the asserted sharp prescribed-frequency power on (A) and (B), including unrestricted fan lengths. The conclusion depends on inherited author-level arithmetic and geometric lemmas; it is not an independent verification of them or an unrestricted Q1 threshold theorem. In particular low-V and nonhorizontal n=5 paired-join populations are not settled by the coarse terminal enumeration.

The new points relative to A119's local conic lemma are (i) common parent-coordinate changes in both rows of a difference transfer, (ii) sacrificing at most two selected ear wedge weights and paying explicitly for their terminal choices for balanced pair transfers, (iii) connectedness of balanced rooted cutoff masks, and (iv) the forced two-near-row gain when a purely horizontal nonstraddling paired plane has rank two. The proof of the mask frontier and near-row assertions is analytic and holds for arbitrary path lengths. A companion exact finite diagnostic is planned in sims/common_chart58.py; it will test the finite sign table, unimodular transfer bases, balanced mask frontier combinatorics and exponent inequalities, not the unbounded asymptotic or a full Lean formalization.
