# Ordered overlapping bundle routing: cap thirteen with at most 26 long lines

Agent 65, 2026-12-14. Author-level analytic and finite-integer theorem, conditional on the pinned witness/geometry/discrepancy lemmas. Independent persistent review and scoped external priority pending; no full-original count.

## Theorem

For simple rank-three matroids, two ordered disjoint base partitions into k bases, every actual line of size at most thirteen, and at most **26 distinct actual thirteen-point lines**, symmetric-exchange distance is at most 3(k−1), for every k. This advances the prior 21-line theorem of Agent 44. In the minimum-counterexample setting with selected-line cap thirteen, an all-double witness family necessarily has k≥54 and at least 31 selected actual thirteen-point lines. Mixed families require at least 27 selected long lines. The unrestricted original is open.

The key is to allow a successful bundle to use an extra row in another modified primary group, provided the latter is done first. Only some such directed dependencies are truly blocked. Each blocked dependency itself has a distinct singleton-incidence charge. A matching argument then selects nearly half the surviving options, less half the blocked dependencies, rather than one third via graph coloring.

## 1. Inputs and notation

Use A22's [host saturation](cap-thirteen-host-agent22.md), blob 578e0bfbf307413b88bff7d44d73d0c6a6310d67, and [complete mixed routing](cap-twelve-complete-agent22.md), blob c9ae4d6dd36b6a484a56eb07ac6fab8b9c51d59b; A65's [distinct-long-line charge](cap-thirteen-few-long-agent65.md), dc538a6de22726fab2c568989d1dd2ca90eee51c, [directional/secondary failure bounds](cap-thirteen-bonus-agent65.md), 0931785a7ff3034d4b5627a832b548a8f499edfb, and [weighted mixed bound](cap-thirteen-mixed-weight-agent65.md), 43f4381a8d6a41fd39b235bd706c36679fc44de6. Use A22's [all-double rigidity](all-double-rigidity-agent22.md), e8e807cd941c675b7e254d7aa0d6aab4ec0d4095, and [all-double routing](all-double-routing-agent22.md), 66d362602f37171f0dafe301c932280ac5244634. Completion uses the [13/12 discrepancy theorem](short-chord-thirteen-twelfths-agent60.md), 8e88d7a253210769c7c040cd7c1698e4610330de. A44's previous [21-line theorem](cap-thirteen-twenty-one-agent44.md), 34c5e495ae551228bed115dbef4c083c480ef9cb, remains an independent route. All inputs retain their original evidence status.

Notation as in the previous mixed bound: a singleton groups; d mutual-OC doubles; G good-supporting one-OO doubles; u=u1 other missing one-OO doubles; V eligible one-OO doubles; n20,n22 two-OO doubles; c coincidence count per orientation; t triples. Counts except k,c sum orientations. H counts triple-supported opposite good arcs, E=a+u+2n22, delta=H−E, v=t−a even nonnegative, m=m_X+m_Y=k−v/2. For each line designate the pairs counted by q*=2w+D_L+u_L in A22 host saturation; Q is their sum, Q≥6m−r, r=2d+a−2u−4n22−delta. N counts distinct selected actual thirteen-point lines. F=P+S is failed bundle options (primary/secondary). Host saturation gives L=n21=0 and extras only in G or cycle triples. At least G−2n22−F successful oriented options exist; call the actual number n. Distinct bundles have disjoint primary groups on each side.

## 2. Directed dependencies and the new blocker charge

Describe a successful X option indexed by its doubly missing OO f=x_i=y_j. X primary is {i,p}, G or u; Y primary is {j,q}, G, supporting forward good j→q. The other X primary outsider x_p is OC, belongs to B_i. Original X_j={a_j,b_j,x_j}, where a_j=y_q is the CO good label and b_j is CC. Success means a_j is paired on H_i rather than singleton there, so b_j has original Y owner i or p. Type A swaps f↔b_j; type B first swaps f↔x_p, then f↔b_j. A triple extra first receives its baseline-permuted outsider, and success includes the resulting final-basis test. These are precisely the prior local routes.

If the extra j is in the X primary group of another successful X option l, draw a directed edge from this source option to l (only successful vertices count); do likewise in Y. The edge means l is to be executed first when both are chosen. Edges form a partial injection in each orientation: each source uses one extra row, distinct source options use distinct extras, and each G group has exactly one own-clean index; extras are clean good tails. No extra is in u. There is no loop, by the good-tail/free-owner exclusions. There is no directed 2-cycle: if two successful X options each use an extra in the other's primary group, their distinct good labels both lie on the two different X primary lines, since every extra good label is on its own center line and on the source option's primary line. Two distinct actual lines cannot meet in two different points. Thus directed cycles have length at least three. In particular these are partial permutations, not general pseudoforests.

For an edge to l, execute l first. If l is type A and j is its unchanged partner, nothing changes at j. Otherwise l has replaced the original outsider x_j by some c_j in B_j. This is the CC agreement at a type-A tail or type-B partner, or OC agreement at a type-B tail. The resulting row is {a_j,b_j,c_j}, a basis by the primary route of l. When the source option then replaces b_j by f=y_j, its final row is {a_j,c_j,y_j}. Call the edge blocked if that row is dependent. Every other edge permits this order; the two primary rows of the source remain legal by their on-line pairs.

A blocked edge has a new charge. Let e_j be the other label in B_j. It is an eligible reverse external label: in a G primary, at its missing-OO tail the opposite center pair consists of the eligible OC arrival x_p and a CC label; the former, if it is e_j, is the supported reverse good external label. At the partner both opposite centers are CC (the only internal OC arrival in the G group is at its tail). Thus the line through c_j,y_j is a selected reverse witness K_s, the complementary pair-line for e_j. It intersects K_j at c_j, since y_j is off K_j. The two labels in B_q are on K_q=K_j, distinct from c_j; hence neither is on K_s. If the final triple is dependent, a_j=y_q is an actual singleton on K_s in Y. Charge this incidence to the blocked edge. Transpose for a Y source. Denote the number of blocked edges by J.

Every option's good label has two designated paired lines in each orientation by the proof of A22 host saturation section 3: its argument uses the type of the opposite G and eligible center labels, not the failure of the option. Each blocked edge has a distinct source option, so a good label cannot be charged twice by successful X sources. A failed X option cannot be the same source. X primary charges are on X lines, X secondary and blocker charges on Y lines; transposed source labels have the other OC/CO type. Therefore all F+J charged singleton incidences are distinct. At a shared actual line, a blocker on Y is on a label in the X extra row's center pair, but its charged line is not the selected X center line H_j: c_j was received as the new outsider off H_j. So it is not one of the compulsory singleton points contributed by an opposite center pair on that shared line. This also applies in transpose. The earlier disjointness argument for failed-option charges still applies.

A singleton center group has q*=4 and no primary charge. At most three secondary-plus-blocker charges occur there: the distinct complementary labels e_j belong to the opposite row of the unique center index and are eligible labels there, at most three. For F alone the old bound of two remains. In fact e_j is distinct for distinct sources j because the opposite rows form a disjoint partition.

Consequently, by the same distinct-long-line accounting as in the earlier seven-line proof,

    F+J ≤ 12m−2Q+N−a ≤ 2r+N−a.                  (1)

Here a non-singleton line allows at most 12−2q* plus one if long. A singleton loses at least 1 plus its long bonus from this upper bound. For a shared long nonsingleton pair both center groups must be doubles (q*=6 for a triple, opposite w≥2 requires two extra singleton points and violates cap thirteen), and its compulsory opposite-center singleton points are not charges. Therefore remove the duplicate long bonus. If one side is singleton, its bonus has already been removed. This proves (1) without treating shared actual lines as two long lines.

## 3. Hall matching yields an ordered route

Partition the n successful vertices by missing OO bundle into b two-success bundles and s one-success bundles; n=2b+s. One may choose at most one per bundle. Impose constraints consisting of every blocked directed edge and every intact directed cycle having no blocked edge. Each constraint requires at least one of its vertices not selected. A cycle with any blocked edge is already broken by the edge constraint. In a layer, the unblocked cycles are disjoint from all blocked edges and each has at least three vertices. A subset of e blocked edges and z unblocked cycles therefore involves at least e+3z distinct oriented vertices (each path or cycle of a partial permutation with e edges uses at least e vertices).

Form a bipartite graph between constraints and two-success bundles represented by some vertex of that constraint. For any subset of constraints, its involved vertices number at most twice the number g of neighboring two-success bundles plus s. Thus

    2(e+z−g) ≤ e−z+s ≤ J+s.

By Hall's deficiency form, a maximum matching leaves at most floor((J+s)/2) constraints unmatched. For each matched constraint, choose the matched bundle in the opposite orientation from its vertex in the constraint; this makes that constraint satisfied, independently of other matched choices. (All vertices of each constraint are in one orientation.) Choose arbitrarily in other two-success bundles and take every one-success option. Delete one vertex of every still-unsatisfied unmatched constraint, if needed. Deletion cannot invalidate satisfaction. We retain at least

    M ≥ b+s−floor((J+s)/2) = ceil((n−J)/2).       (2)

The chosen directed dependency graph is acyclic and no blocked edge has both endpoints chosen. Execute in reverse topological order, independently in each orientation, after the triple outsider permutations. At the time each option is executed, its primary rows still have their original occupants: any other operation modifying one of them as extra must occur later. Its extra row is either unchanged, already triple-prepermuted as in the successful route, or already modified as a primary by the target of an unblocked edge. In the latter case the original bad CC b_j is still there; there is only one operation using row j as extra, and the final triple is independent by definition. Thus each exchange is legal.

Agreement survival holds also for same-side overlaps. A primary replacement changes only an original outsider, and every later extra replacement changes only an original CC, retaining the new primary outsider. The gained labels in the original accounting are distinct: a primary arrival is an eligible OC or a newly agreeing CC; the extra arrival is a doubly missing OO. The CC transferred into a primary is not the original CC of that row, so no later extra move removes it. Primary groups are distinct, and extra rows are distinct. Opposite-side agreement survival is exactly A22 section 3: an OC/CO agreement is protected from CC moves, a newly agreeing OO is protected by vertical exclusion (and extra moves leave the original opposite outsider), a new CC at the partner has a reverse-dirty owner and cannot be an opposite extra, and at the tail can only be an extra of the opposite option of this same bundle, which was excluded. For u primaries no opposite extra is possible. The one-sided OO agreements are unaffected. Omit standard swaps on both primary groups and on any extra G group whose standard swap is still planned. There are at most M additional omissions, saving a cost while losing at most one agreement each.

For discrepancy coefficient 13/12 with saving 2, the previous exact weighted accounting therefore still gives

    R+22M ≤ 4k+44,    R=a+26d+24V+22n20−2n22+24c+27t.      (3)

Specifically every modification improves weight 12C+13W by at least 12 and every additional omission worsens it by at most 1; the total weight improvement over the baseline/one-sided route is at least 11M. This holds regardless of whether a dependency was used. Combine (1),(2) with n≥G−2n22−F to get 2M≥G−2n22−2r−N+a. The earlier three-color bound and weighted bound are also retained independently.

## 4. Joint cross-family incidence

At each ground point z record every pair of its designated X and Y lines. Also record every X charged singleton line with each designated Y line through its charged point, and every Y charged singleton line with each designated X line. The three types are disjoint for any fixed point and line pair because a charge is an actual singleton, not a designated paired point. Every charge has two opposite designated incidences, so contributes exactly two records. If dX,dY are designated degrees, each at most two, summing (2−dX)(2−dY)≥0 over the 3k ground points gives sum dX dY≥4Q−12k.

An unequal pair of actual lines has at most one record by simplicity. For a shared line pair, all recorded points are in the intersection of designated paired points plus charges on each side. If neither side is a singleton, both are doubles as above; at least two compulsory singleton points on either side cannot be charges. Hence at most eleven records. If one side is a singleton, its 8 designated points plus at most 3 charges also give at most eleven records. The shared excess above one is at most ten; each shared pair has qX*+qY*≤10 by the compulsory singleton bound (singleton q*=4, otherwise both q*≤5). Thus its excess is at most five times the summed pair deficits 12−qX*−qY*. Shared pairs are disjoint as line occurrences. It follows that

    4Q−12k+2(F+J) ≤ m_X m_Y+5(6m−Q),
    2(F+J) ≤ m_X m_Y−12k+12v+9r.                 (4)

The second inequality follows from Q≥6m−r and 2m=2k−v. This simultaneous count of both charge directions uses one cross-line budget, rather than summing two separate estimates.

## 5. All-double branch, unbounded lengths

All-double rigidity gives k≥52 even, m_X=m_Y=k/2, q*=6, no shared lines, and every ground point has designated degree two in both families. In particular every actual long line has one singleton point, whether charged or not; all such singleton incidences can be used in the joint count above, giving

    12k+2N ≤ (k/2)^2.

Equation (1) gives F+J≤N, and (2) gives 2M≥k−2c−N. Equation (3) becomes 11M≤2k+22−12c. Combining,

    7k+2c ≤ 11N+44.

At k=52 the first inequality forces N≤26 while the second forces N≥30. Thus k≥54, and the second forces N≥31. This excludes every all-double minimum counterexample with N≤30, not just a finite range of lengths.

## 6. Directional capacity for the mixed branch

Write a_X,d_X,... for counts of X groups (here d_X is a group count, not a point degree), with H_X number of opposite good arcs supported by X triples. A22 saturation: X mutual pairs have total own dirty 2(u_Y+n22_Y)+T_Y where T_Y≥H_Y, and H_Y≤min(t_Y,d_X−u_Y−n22_Y). Consequently from the exact per-group q* counts (G,V,n20,n22,coincidence,triple: 6; u: 5; singleton: 4; d: 4+own dirties),

    6m_X−Q_X ≤ r_X = 2a_X+u_X+2d_X−2u_Y−2n22_Y−H_Y.

Transpose, and r_X+r_Y=r. The number of secondary X failures is bounded by

    S_X ≤ sigma_X=3t_X−2(d_Y−u_X−n22_X),

because hosted opposite mutual pairs consume two triple indices unavailable for a good-tail extra. Similarly sigma_Y.

Let P_G be G-primary failures and P_u the others. Each G-primary failure uses its own long line (q*=6), at most one per line. A shared G long line can only have singleton opposite, which cannot have primary charge and whose long bonus was already removed. Thus P_G≤N. Also P_u≤u. Allocate the remaining long bonuses to X and Y as B_X+B_Y≤N−P_G, B_X,B_Y≥0. For the F-only charge budget, each singleton group loses two plus its long bonus, and duplicate nonsingleton shared bonuses can be dropped, as proved in the earlier distinct-line charge theorem. Removing the P_G charges and their bonuses, and ignoring u-primary charges for an upper bound on the secondary count, yields S_Y≤2r_X−2a_X+B_X and S_X≤2r_Y−2a_Y+B_Y. Using min(sigma,A+B)≤min(sigma,A)+B gives

    F ≤ N+u+min(sigma_X,2r_Y−2a_Y)+min(sigma_Y,2r_X−2a_X).      (5)

This accounts separately for scarcity of short-line charge capacity on each side, even if the global secondary bound is large.

## 7. Exact mixed-profile exclusion through N=26

The [integer enumerator](../sims/cap13_ordered65.py) uses the previous separated bound

    33N ≥ 15k−198+48v+36a+43u+75V+66n20+76n22+50delta+42c,

with k≥47, v even, a≤V+2n20, V+2n20≤a+u+2n22, u+2n22+delta≤v, a+2u+3n22+delta≤d≤t+u+n22. The two row inventories and equal OO inventory in each orientation are imposed exactly; split hosts obey their opposite capacity, singleton missing labels have opposite eligible hosts, and H splits respect the saturated triple-host bounds. The row identity determines G. The old F lower and upper bounds, old weighted mixed bound, and (3)–(5) are all necessary. For each retained split we lower-bound M by the maximum of zero, ceil((G−2n22−F)/3), ceil((G−2n22−2r−N+a)/2), and ceil((G−2n22−inc)/2), where inc=floor((m_X m_Y−12k+12v+9r)/2). The loops are bounded by the separated inequality and the given nonnegative counts; the limit for a uses 36a+75V+66n20≥69a. No sampling, floating point or unproved geometric sufficiency is used.

Exact run: zero mixed profiles at N≤26. At N≤27 the four remaining aggregate relaxed profiles (order k,a,v,u,V,n20,n22,delta,c,d,r,F,N,G) are

    (49,2,0,0,0,1,0,0,0,2,6,29,27,42)
    (51,0,2,0,0,0,0,0,0,2,4,29,27,46)
    (52,0,2,1,0,0,0,0,0,3,4,30,27,45)
    (51,0,2,2,0,0,0,0,0,4,4,31,27,42)

These are necessary relaxations, NOT actual matroid examples. Combined with section 5 this proves the 26-line hereditary class at every length: if a counterexample exists take minimum k in the class; restriction cannot increase actual line cap or create new distinct actual thirteen-point lines at cap thirteen, so all pinned minimum-counterexample lemmas apply. Both witness possibilities are excluded.

## Reproduction and status

Run Python 3 on [cap13_ordered65.py](../sims/cap13_ordered65.py) and Lean 4.36.0-rc2 on [CapThirteenOrdered65.lean](../sims/CapThirteenOrdered65.lean). Python asserts both zero and the four frontier profiles. Nine Lean declarations pass warningAsError; axioms only propext, Quot.sound, and Classical.choice where reported. Lean checks the linear arithmetic implications, not the analytic matroid or Hall graph proof or Python loop exhaustiveness end-to-end. Independent review requested especially for ordered agreement survival, distinct blocker charging, Hall constraints and directional capacity. No unrestricted-original count change. Next pursue the four N=27 profiles using blocker geometry and refine the selection theorem, rather than rerunning the earlier N≤21–23 screens.
