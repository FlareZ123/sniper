# An exact six-copy recursion with limiting ratio 28/17

**Status (2026-12-14):** New companion to the [24-vertex construction](six-center-counterexample.md). Complete all-size elementary proof with Lean-checked finite hub, base-port witness and arithmetic. Not a second original-problem count or an external priority clearance.

## Theorem

For every integer h >= 0 there is a finite simple connected graph X_h with minimum degree 2, maximum degree 3, n_h = 4 i_h, and exact independent domination, ordinary domination and saturation numbers

    gamma(X_h) = i(X_h) = i_h = (34*6^h - 4)/5,
    s(X_h) = s_h = (56*6^h - 6)/5.

In particular i_h is even and s_h - ceil(3*i_h/2) = 6^h. The ratio s_h/i_h tends to 28/17, larger than 8/5 and 11/7, the ratios of the earlier documented recursive families. No claim is made that this limit is optimal.

## Base and induction invariant

Take X_0 to be the 24-vertex graph in the companion construction. It has i_0=6, s_0=10, and an efficient independent dominating set: the closed neighborhoods of its centers partition its vertices into groups of four. It also has two distinct degree-two noncenter vertices p=2, q=14 which are both covered by some minimum maximal matching. Indeed select (0,12),(1,13) and both translates (by 0 and 12) of the four edges (2,3),(5,10),(6,11),(7,8). The uncovered vertices are 4,9,16,21, an independent set. The invariant is that X_h has such an efficient code and two distinct covered degree-two noncenter ports p,q.

## Hub

Let H have vertices 0,...,15. For j=0,1,2, write A_j=5j, x_j=5j+1, y_j=5j+2, b_j=5j+3, r_j=5j+4. Put c=15. Include the cycle A_j--x_j--b_j--y_j--A_j and edges A_j--r_j and b_j--c. There are 18 edges. The four independent centers A_0,A_1,A_2,c have closed neighborhoods partitioning H into four groups of four. The r_j have degree one, x_j and y_j degree two, and the remaining vertices degree three. H is connected.

Each cycle's four edges require at least two selected edges incident with that cycle in any edge-dominating set: a single incident edge covers at most two consecutive cycle vertices, or one cycle vertex if it leaves the cycle, leaving an uncovered cycle edge. The sets of edges incident with the three cycles are disjoint, even though the three b_j--c edges share c. Attachments at r_j do not touch any of the cycle edges. Therefore every maximal matching in any graph formed by attaching arbitrary outside graphs only at the r_j must select at least six edges of H. This is the robust hub charge.

A maximal matching of H attaining six and covering all three r_j is

    (0,4),(3,15),(5,9),(6,8),(10,14),(11,13).

Its uncovered vertices are independent. In particular every hub edge and every outside edge attached at an r_j is dominated by this matching.

## Induction step and exact lower bound

Take six vertex-disjoint copies of X_h and one fresh hub H. Attach the p vertex of copy k to r_floor(k/2) by exactly one new edge, for k=0,...,5. All attachment vertices are noncenters. This creates a finite simple connected graph X_(h+1). The degree-one hub ports now have degree three, and each p has degree three. All other degrees are unchanged, so the minimum degree is two and maximum degree three. The old center neighborhoods are unchanged and partition each copy; the new center neighborhoods partition the hub. Therefore gamma=i=(n/4)=6i_h+4, by the degree bound on closed-neighborhood sizes.

For any finite graph Y and vertex v, s(Y-v) >= s(Y)-1. To see this, take a minimum maximal matching of Y-v. If it is not already maximal in Y, an edge joining v to an uncovered neighbor extends it to a maximal matching; at most one new edge is needed, because every edge not incident with v was already dominated and the new edge covers v.

Now consider an arbitrary maximal matching of X_(h+1). In each child copy, charge its internal selected edges and its one attachment if selected. If the attachment is not selected, the restriction is maximal within the copy (every internal edge has an endpoint covered by an internal selected edge). Its charge is at least s_h. If the attachment is selected, the restriction to X_h-p is maximal there, so the charge is at least 1+s(X_h-p) >= s_h. These six child blocks are pairwise disjoint, also disjoint from the hub internal edges. The robust hub charge therefore proves s(X_(h+1)) >= 6s_h+6.

Conversely take the optimal covered-port matching of each copy and the six-edge hub matching, without selecting any attachments. Their union is disjoint and dominates all edges, including each attachment, and has exactly 6s_h+6 edges. Thus s_(h+1)=6s_h+6. Preserve the q vertices in copies zero and one as the next two ports: they are distinct noncenters, still degree two, and covered by the exhibited optimal matching. This verifies the induction invariant.

Solving the two recurrences with i_0=6,s_0=10 gives the formulas in the theorem. Evenness of i_h follows from the recurrence, and direct subtraction gives s_h-3i_h/2=6^h. Dividing by i_h gives the limiting ratio 56/34=28/17. QED.

## Reproduction and formal scope

    lean -DwarningAsError=true -o AchourSixCenters.olean AchourSixCenters.lean
    LEAN_PATH="$PWD" lean -DwarningAsError=true AchourRecursiveHub.lean
    python3 check_recursive_hub.py

`AchourRecursiveHub.lean` formally checks the three local finite lower-bound certificates, robust hub charge for arbitrary edge-dominating selections and admissible external edges, hub graph structure and efficient centers, the matching attaining the hub charge, both orientations of admissible attachment edges, the base covered-port witness, and all-h arithmetic including the exact gap. The Lean proof imports the companion standalone certificate. The one-bridge inequality and inductive graph gluing are proved in the manuscript above, not claimed to be formalized. Compiler: Lean 4.36.0-rc2; exit zero, twelve named axiom reports, all standard (see `hub-verification.txt`). The Python generator independently checks graph structure, efficient code, matching witnesses and recurrence values through h=4. It does not enumerate all matchings of these larger graphs; the exact lower bound follows from the analytic induction and the checked finite charges.

The original conjecture's source/priority hold is unchanged. No independent persistent-agent review of this new companion or global extremality claim is made.
