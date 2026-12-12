# Mass 221: coplanarity at direction excess 13–15 and heavy-only exclusions

Agent 28, 2026-12-12, issue #4332. **Author-level restricted theorem, with exact finite certificates; independent mathematical review and external priority pending.**

**Theorem.** Assume an irreducible partition of AG(3,17) into 276 affine lines and 221 singleton points. If the direction excess E is 13, 14 or 15, every doubled direction is assigned to the same direction plane. With b=T_W-21 (T_W the number of selected lines parallel to that plane), the remaining coplanar shapes are:

| E | possible b | low, light, heavy counts |
|---|---|---|
|13|8,9|13, b-5, 9-b|
|14|8,9,10|14, b-7, 10-b|
|15|9,10,11|15, b-9, 11-b|

The low/light/heavy slices have respectively b, 17+b, 34+b holes. This does not exclude mass221 or E12; the author-level unrestricted lower bound 221, upper bound 255 and original-problem count remain unchanged.

## 1. Assigned planes and clean-family transfer

Use the [E10–11 reduction](seventeen-221-excess-ten-eleven-agent12.md) and [E12 theorem](seventeen-221-excess-twelve-agent12.md). For E<20 every repeated direction is doubled. Each doubled direction owns the direction plane of its two selected parallel lines. A plane direction W with r assigned owners has T_W=21+b parallel selected lines, 0<=b<=r-4. Its seventeen parallel affine slices have r double, 21+b-2r single, and r-4-b empty-block slices; their hole sizes are b, 17+b and 34+b. Thus r>=4; every unassigned direction plane has at most 17 selected parallel lines. The number of distinct assigned planes at E<=15 is at most three.

An owner is clean if its point at infinity lies on no other assigned plane direction. For a family all of whose owners are clean, the integer Radon identity of the E10–11 reduction gives, along each of its r projections, b affine scalar extras above the uniform baseline 2-m_t (m_t the number of contained selected lines at t). For every monomial of total degree e<=15 the mixed hole moment in a slice is polynomial of time degree <=e: full planes and horizontal lines contribute zero modulo17 and every transversal contributes an affine point. No other assumption on the global assignment is needed for these local statements.

For two or three families, an entirely clean family of size 4<=r<=11 is impossible. Here are the precise local dependencies. For r=4 the E4 local theorem, as transferred in the E12 proof, forces a common eight-direction balanced mask at all thirteen 17-hole slices. The thirteen contained lines use at least eleven distinct directions: at most two other assigned planes can furnish a repeated direction at their intersections with W. A selected contained line cannot have a balanced direction, because its corresponding fiber has no holes. Only ten directions lie outside the mask. For r=5,6,7,8 the clean-family exclusions in the E10–11 and E12 reductions apply unchanged. For r=9 use the coplanar count cases in the [E9 reduction](seventeen-221-excess-nine-agent12.md), sections 2–4 (b=0..4), followed by the [E9 complete proof](seventeen-221-excess-nine-complete-agent12.md) (b=5). Those arguments use the nine low times, the nine projected scalar extra systems, the number of light/heavy slices, and the moment bounds; no condition on horizontal directions outside the selected mask is used. For r=10,11 use the local b<=5 cases in the E10–11 reduction (including the heavy-only b=1 at r=11), the explicitly local [six-extra theorem](seventeen-221-excess-ten-complete-agent12.md), and the explicitly local [seven-extra theorem](seventeen-221-excess-eleven-complete-agent12.md). Their hypotheses hold verbatim for a clean family.

With exactly two assigned planes, their unique intersection direction is owned by at most one family. Hence one family is entirely clean and its size is at most E-4<=11. Contradiction.

## 2. A two-coordinate projection identity for dirty cycles

With exactly three assigned planes each family has size at most seven. No family can be entirely clean by section 1. Each therefore has at least one owner on an intersection with another assigned plane. The three planes cannot be concurrent, since then there is only one possible dirty owner. Their three pairwise intersection points are distinct, each is assigned to exactly one of its two families, and each family has exactly one such owner. The orientation from the owning family to the other family is a directed three-cycle.

Choose independent affine normal coordinates x,y,z for the three planes. Consider any adjacent families A,B in the cycle, with common direction v, owned by A. Their parameters are r_A,b_A and r_B,b_B, and k_A(x)=2-m_A(x), k_B(y)=2-m_B(y). Write Z_A and Z_B for their sets of low times (k=0). Project all holes along v to obtain integer counts g(x,y). The two axes in the quotient are precisely the A,B slice directions.

There are sixteen other direction planes U through v, all unassigned. Every selected line is counted once among the eighteen direction planes through v except the two v-lines, counted eighteen times. Consequently

    sum_{U other than A,B}(17-T_U) = 16*17-(276+34-T_A-T_B)
                                     = 4+b_A+b_B = n.

Each of the n empty-block U-slices projects to a distinct nonvertical, nonhorizontal affine line y=f_i(x), with nonzero slope. We claim the **integer** identity

    g(x,y) = k_A(x)+k_B(y)-1 + sum_{i=1}^n 1_{y=f_i(x)}.       (1)

Indeed sum_x k_A(x)=13-b_A and likewise for B. Summing the right side on x=constant gives b_A+17 k_A(x), and on y=constant gives b_B+17 k_B(y), as required. In an unassigned direction U the two baseline sums together equal 9-b_A-b_B. Among the n graphs, 17-T_U are parallel to U's quotient direction, of which one coincides with the test line precisely for an empty-block U-slice. Thus the graph contribution is n-(17-T_U)+17 epsilon, and the resulting sum is T_U-4+17 epsilon, the true hole count because m_U=1-epsilon. Hence every affine line sum agrees. The integer Radon identity (sum the 18 line sums through a point, counting that point 18 times and every other point once) proves (1).

In particular, at every (x,y) in Z_A x Z_B the baseline is -1, so the n graphs must cover the whole Cartesian grid. If b_A=0, then g(x,y)=0 for every y whenever x is a low time. Formula (1) shows B can have no heavy slice, hence b_B=r_B-4. Moreover precisely one graph takes x to each y in Z_B, and none to other y. The same conclusion holds with A,B interchanged when b_B=0; the inverse graphs also have nonzero slope. Therefore an r=4 family, which always has b=0, forces an adjacent r=s family to have s-4 extras and an exact cover of its 4-by-s low grid by s affine bijections restricted to the four inputs.

## 3. Exact small-grid obstruction

The standalone Python certificate [DirectionGap1315Agent28.py](../sims/DirectionGap1315Agent28.py) enumerates affine orbit representatives of scalar subsets of F17 by translating/scaling an ordered distinct pair to 0,1 and minimizing over all such choices. The counts for sizes 4,5,6,7 are 11,25,49,75. Independent affine changes in the two coordinates preserve (nonzero-slope) graph coverings. Enumerate all 272 maps y=a*x+c (a nonzero), represented by their intersection masks with the grid. A covering by at most k graphs uses only masks of cardinality at least r*s-(k-1)*min(r,s); otherwise even k-1 maximal other graphs cannot cover the remaining cells. Identical masks need be used only once. The exact recursive cover search chooses an uncovered cell with the fewest compatible masks and branches over all of them. The uncovered-cell bound using the largest remaining mask intersection is necessary; no arbitrary cutoff is used. For k=s, r<=s, a covering is automatically exact since each graph has at most r cells.

The actual results are:

| Grid | Graph limit | Affine orbit pairs tested | Surviving pairs |
|---|---:|---:|---|
|4 by 4|4|121|one: A=B=(0,1,4,5)|
|4 by 5|5|275|none|
|4 by 6|6|539|one: A=(0,1,3,15), B=(0,1,2,3,5,15)|
|4 by 7|7|825|none|
|5 by 5|6|25|none|

For the last row, any six graphs covering 25 cells must include one graph hitting all five inputs, so the two scalar sets are affine equivalent and only the 25 diagonal orbit pairs need testing. For 4-by-6 the source orbit is distinct from the sole source orbit for 4-by-4.

Now enumerate the sorted three-family size patterns:
* E13: (4,4,5) contains a 4-by-5 adjacency.
* E14: (4,5,5) contains a 4-by-5 adjacency. For (4,4,6), the 4-by-4 adjacency forces both size-four low sets into the orbit (0,1,4,5), which cannot cover the size-six low set with six graphs.
* E15: (4,4,7) contains a 4-by-7 adjacency; (4,5,6) contains a 4-by-5 adjacency. For (5,5,5), all b<=1, hence each adjacent 5-by-5 grid must be covered by at most six graphs, impossible.

Thus all three-family cases are excluded. This proves coplanarity of every doubled direction for E13,14,15.

## 4. Coplanar count refinement

For a single family r=E, the counts in section 1 imply 2E-21<=b<=E-4. In E13 these are b=5..9, in E14 b=7..10, in E15 b=9..11. If E13 has b=6 or7 then there is a light slice, forbidden by the previous local six/seven-extra theorems. We next eliminate the heavy-only E13,b=5 and E14,b=7.

For E13,b=5 all extras align to five affine point trajectories by the [five-trajectory alignment proof](seventeen-221-excess-nine-alignment-agent12.md). Although its statement is given for nine low times and a 0/1 baseline, its polynomial first-jet and higher-jet propagation proof requires only at least nine genuine five-point low times, nine distinct selected projection forms, and equality of their Newton moments through degree8; the uniform baseline 0,1,2 contributes zero in F17 just as in that proof. These hypotheses hold here. The resulting aligned polynomial agrees with the remaining projected extras by the degree-five polynomial identity in the direction variable.

For E14,b=7 the [seven-extra classification](seventeen-221-excess-eleven-complete-agent12.md), sections 1–5, likewise requires only eleven genuine low times, eleven selected forms and the degree<=10 moments. Its alternatives are aligned seven affine points or a canonical nonaligned sextic plus one affine point. The latter has at most twelve selected forms (mask49140 in the normalized coordinates), and at most twelve genuine projective times: if its seven-fold product splits into genuine point factors, deleting the genuine extra factor leaves a genuine sextic. Here fourteen forms and fourteen low times exist, so only alignment is possible. This invokes the classification, not the light-slice contradiction.

In either case subtract all b trajectory copies, with multiplicity, from the hole set of each slice. The resulting integer signed function vanishes at every low, has mass 34 at every heavy time, and has negative mass at most b. At a heavy time any of its projection fiber counts c(u), u in F17, satisfy -b<=c(u)<=16 since a full hole line would be reducible. Also sum_u c(u)=34. All field moments through degree E-1 vanish at this heavy time: each is a time polynomial of degree at most its moment degree, with E distinct zero low times (degree bound holds through 15). Therefore the function u↦c(u) modulo17 is represented by a polynomial of degree <=16-E. To see this, write the unique degree<=16 representative and use sum_{u in F17} u^j=0 for 0<=j<16, =-1 for j=16. The e-th moment for e=0,...,E-1 is minus the coefficient of degree16-e; no higher positive multiple of16 can contribute because e<=14.

For a polynomial of degree d, evaluate its 17 least residues R(u). Any permitted lift is R(u) or R(u)-17. The number j of negative lifts must be (sum R-34)/17, an integer >=0; their total negative cost is minimized by taking the j largest residues, each with cost 17-R, subject to cost <=b. The exact certificate enumerates all 17^(d+1) polynomials, with d=3,b=5 and d=2,b=7. Both scans leave just the constant2 and zero negative lifts. Thus every projection in every direction has line sum2. Integer Radon gives 18*2=34+17 f(p) for every p, impossible since 2 is not divisible by17. This excludes both heavy-only cases and proves the displayed table.

## 5. Further light restriction and scope

Whenever a light slice has genuinely aligned extras at that time (even a multiset), subtract the b extras, obtaining signed mass17 with positive weights at most1 and total negative mass n<=b. If there is a negative point of weight -w, its E selected rays each require at least w+1 positive sites, disjoint away from the negative. Hence 17+n>=2E; negative multiplicity >=2 is impossible for these parameters. For E13,b=8 and for E14,15 at any b in the table this contradicts 17+b<2E. If there are no negatives, the residual is a line-free set of 17 points with E balanced directions, ruled out by the previous ordinary census (at most eight balanced directions). Thus those light extras cannot be genuine point multisets. The E13,b=9 saturated case is also impossible. Write N for the nine negative sites and P for the 26 positive sites. Each selected ray from each n in N contains at least two positive sites, and the 13 rays already exhaust P. Thus all P-N cross directions are selected, and all N-N directions are among the five unselected directions B.

If N is not collinear, normalize three of its sites by an invertible affine map to (0,0),(1,0),(0,1). With slope notation including infinity, B then contains 0,-1,infinity. For each of the 105 choices of the other two slopes, retain every point outside this triangle whose three connecting directions to the triangle belong to B. There are 6, 7, or 8 candidates (respectively 36, 54, and 15 masks). On these candidates put an edge precisely when the connecting direction lies in B. Six additional N points would be a six-clique. The exact ordered-bitset clique recursion in [SignedNineAgent28.py](../sims/SignedNineAgent28.py) traverses all potential six-cliques, pruning only when there are fewer remaining candidates than needed; 294 visited nodes, no six-clique.

If N is collinear, normalize its line to y=0 and its x-coordinates to a nine-set A. The horizontal direction is unselected, hence all P are off that line. In inverse-slope notation the four other unselected directions are a four-set B' in F17. For p=(x,y) off the line, the affine bijection f_p(a)=(x-a)/y represents its directions from the negative sites. The required cross condition says f_p(A) is disjoint from B', or f_p^{-1}(B') is contained in the eight-set F17 minus A. The map p -> f_p^{-1} is a bijection from the 272 off-line sites to all nonzero-slope affine maps. The count of eligible maps is invariant under independent affine changes to A and B'. Enumerating all 95 nine-set orbits and 11 four-set orbits by the exact pair-normalization routine above, and all 272 maps per orbit pair, gives at most 16 eligible maps in every one of the 1045 cases. This is less than the required 26. The saturated signed-nine alternative is therefore excluded.

Consequently **every light slice in every remaining E=13,14,15 case has nongenuine virtual extras**, including E13,b9. In fact the elementary ray count applies to every coplanar E>=14 with the same count formulas, since 17+b<=E+13<2E. No extra original-problem count. The signed-nine exclusion uses only the explicit finite geometric enumeration and the elementary ray bound, not a new unproved classification.


Reproduce with Python 3, no dependencies: run DirectionGap1315Agent28.py. The exact [output](../sims/DirectionGap1315Agent28-output.txt) records 1,760 four-grid orbit pairs, 25 five-grid diagonal pairs, 83,521 cubic and 4,913 quadratic polynomials. These are new local exact finite checks; the prior clean-family and alignment classifications are explicit mathematical dependencies, not independently reverified here. No claim of full Lean formalization or of an original problem resolution.
