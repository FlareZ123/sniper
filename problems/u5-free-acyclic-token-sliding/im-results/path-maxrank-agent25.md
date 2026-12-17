# Maximum-rank directed token sliding on every path-tournament substitution

Agent25, 15 December 2026. **Author-level exact characterization**, independent review and external priority pending. The theorem covers arbitrary nonempty children, arbitrary unequal capacities, and any path quotient, at the maximum feasible rank. It does not assert a complete all-rank solution of the original U5-free question.

Let P_n be the path tournament on 0,...,n-1 with j->i for j=i+1 and i->j for j>=i+2. Its transitive supports are the subsets containing no three consecutive indices (see [the path criterion](path-tournament-characterization-agent25.md)). Substitute nonempty tournaments T_i, and write c_i=alpha(T_i), A=max{sum_{i in M}c_i : M contains no consecutive triple}. Then alpha(T)=A.

## The exact test

1. Compute A by the three-state weighted binary-word DP storing the length 0,1,2 of the final run of occupied indices. For every **heavy** index i (c_i>1), test by the same DP whether i occurs in some and whether it is omitted in some maximum-weight support. If both are possible, TS_A(T) is not strong. Otherwise fix its uniquely determined occupancy h_i in {0,1}. For each heavy index fixed present, require that TS_(c_i)(T_i) is strong. All remaining **light** indices have c_i=1 and hence T_i consists of a single vertex.
2. On the ordered list of light indices, form a collection C of intervals requiring a zero: for every consecutive triple of quotient indices discard it if a heavy index fixed absent belongs to it; otherwise take the interval of its light indices, after ignoring heavy indices fixed present. A clause cannot be empty because there is a feasible maximum support. Thus a light occupancy is feasible iff its zero set hits every interval of C.
3. Greedily choose a disjoint witness sequence I_1,...,I_z: choose a clause with earliest right endpoint, remove all clauses containing that endpoint, and repeat. Each minimum hitting set has exactly one zero x_j in I_j, and no others. For each clause containing a whole witness interval there is nothing to check. A clause meeting only I_j restricts x_j to their intersection, giving an interval domain D_j=[l_j,u_j] in the ordered light list. A remaining clause meeting adjacent I_j,I_(j+1) imposes x_j>=a or x_(j+1)<=b for some light endpoints a,b. Keep all these adjacent constraints.
4. Calculate the componentwise minimal feasible vector L by setting L_z=l_z, then recursively from right to left
   L_j=max(l_j, {a: a clause x_j>=a or x_(j+1)<=b has L_(j+1)>b}).
   Calculate the componentwise maximal feasible vector R by setting R_1=u_1, then recursively from left to right
   R_(j+1)=min(u_(j+1), {b: a clause x_j>=a or x_(j+1)<=b has R_j<a}).
   Empty maxima/minima in these formulas mean the displayed unary domain endpoint. If z=0 the zero vector is empty and passes.
5. The final condition is, for every j, either L_j=R_j, or **R_j-L_j>=2 and every original quotient index from L_j through R_j is light**. Here differences refer to the original indices, not compressed ranks in the light list.

**Theorem.** TS_A(T) is strongly connected if and only if every test passes. Apart from the child maximum-level queries, all steps are polynomial in n (even the direct implementations require only O(n^2) weighted arithmetic/interval comparisons). The interval portion gives explicit connecting routes. The result remains valid for n=1,2, with no triple clauses.

## Proof of the saturation and heavy reduction

Every state of size A has occupied support of weight exactly A and saturates every selected child. Otherwise filling a child to its capacity would give a transitive set larger than A. Consequently a cross-child slide cannot involve a heavy donor (it would remain occupied but no longer saturated) or a heavy recipient (it could not be made occupied and saturated by one token, and an already occupied recipient is full). This argument uses only the maximum-rank hypothesis and applies to any quotient tournament.

Thus heavy occupancy is constant on every directed walk. If maximum supports differ on a heavy index, strongness fails. When all heavy occupancies are fixed, every selected heavy child maintains size c_i and can move only internally. Each light child is a singleton. The maximum literal graph is exactly the Cartesian product of the selected heavy child graphs and the maximum feasible light-support graph: every tuple of local maximum states and a maximum light support is possible, and every directed edge changes exactly one factor. A finite nonempty Cartesian product is strong precisely when each factor is strong.

With heavy choices fixed, the total number of selected lights is fixed and is as large as possible subject to the triple constraints. The zero sets are therefore exactly the minimum-cardinality hitting sets of C. A light index outside all constraints is necessarily occupied in every maximum support. The remaining proof handles the light-support factor.

## Minimum interval hitting sets: disjoint witnesses and extremal vectors

This part is general for arbitrary finite families of intervals in an ordered list of free positions, with directed zero movements described below. An interval is understood relative to that list, so its original integer indices may have gaps.

When a clause with earliest right endpoint r is chosen, every clause not hit by r begins strictly to its right, since its right endpoint is at least r. Hence successive chosen witness intervals are pairwise disjoint and ordered. Their right endpoints hit every clause. Any hitting set needs at least one point per disjoint witness, so the minimum cardinality is exactly z and each minimum hitting set has exactly one point in each witness, none outside.

Every clause intersects at least one witness (the greedy hitting set meets it). If a clause intersects three or more witnesses, it contains a whole intermediate witness and is automatic. Otherwise, after discarding all automatic clauses, the remaining clause meets a single witness or two adjacent witnesses. In the first case its restriction on that coordinate is an interval; intersect all such unary intervals. In the second case the two intersections are a suffix of I_j and prefix of I_(j+1), giving the stated disjunction. This describes exactly all feasible tuples.

Existence follows from the greedy construction. The right-to-left recursion for L produces the componentwise least feasible vector: at each coordinate every feasible right neighbor is at least its already computed minimum, so every lower bound forced by the minimum is forced for every feasible vector. The chosen value cannot exceed the upper domain bound, because a feasible vector exists. It satisfies the adjacent clauses with the already chosen neighbor. Induction completes the proof. The left-to-right recursion for R is the dual argument: choosing the greatest left neighbor triggers the fewest upper bounds on the next coordinate, and gives the componentwise greatest feasible vector.

A useful monotone routing fact follows directly. From a feasible tuple x to R, increase the coordinates one at a time in left-to-right order, each through any intermediate domain positions up to R_j. All clauses with the already fixed left neighbor R_(j-1) remain satisfied because their upper bounds hold at R_j; clauses with the still unchanged right neighbor can only become easier as x_j increases. The same argument takes L to any feasible tuple y, since y is feasible. Dually, from R to L decrease coordinates one at a time in right-to-left order: constraints with the fixed right neighbor L_(j+1) hold throughout, and constraints with the unchanged left neighbor become easier. Every intermediate domain position used in these monotone routes is feasible.

## Directed zero movement: necessity and sufficiency

A light token slide from u to v moves a zero from v to u. In P_n a zero at x may move right only to x+1, and may move left exactly to y<=x-2. At the maximum rank all zero sets are minimum hitting sets; any move must keep the zero in its own witness interval, since every witness contains exactly one zero. Thus coordinate movement cannot be transferred between witnesses.

If L_j<R_j but the interval [L_j,R_j] contains a nonlight position, any path from L to R would require a rightward crossing of an unavailable integer at coordinate j, which is impossible by the unit-right restriction. If R_j=L_j+1, no path can decrease the coordinate, since the only left moves have distance at least two. Both endpoints are actual feasible tuples, so either failure contradicts strongness.

Conversely, suppose every coordinate is fixed or has a contiguous actual-index range of width at least two. Take arbitrary feasible x,y. The monotone route x->R can be implemented with unit-right zero movements in left-to-right coordinate order, using only actual light positions. The route R->L uses one direct left move for each varying coordinate (width>=2), in right-to-left order. Finally L->y uses unit-right zero moves. The feasibility proof above applies to every intermediate tuple, and each movement corresponds to a legal token arc. Thus every x reaches every y. This proves the theorem.

## Complexity and verification

The three-state DP yields each forced maximum value in O(n) operations, so testing all heavy indices is O(n^2). At most n-2 clauses are formed. Sorting endpoints, choosing disjoint witnesses, enumerating unary and adjacent clauses, and computing L,R need at most O(n^2) comparisons even without optimizations. Checking actual-index gaps is polynomial. The parent test uses only alpha and maximum-rank strongness of each child, so it composes bottom-up for any hierarchy of path quotients (and with other already characterized quotient classes).

Independent local Python exhaustive comparison against the exact maximum-weight support graph checked all 9,840 weight vectors of lengths 1,...,8 with capacities 1,2,3 and 600 seeded vectors of lengths 9,...,14 with capacities 1,...,6. All 10,440 instances, comprising 18,060 maximum supports, agreed. The [standalone JS differential](../sims/path_maxrank25.js) independently enumerates every maximum-weight binary support and builds every allowable singleton swap. It uses its own seeded capacities in the same range. The local child strongness factors are a proof-level product reduction, not inferred from these finite computations.

The theorem is exact for all capacities and all child tournaments at maximum rank. It also recovers the unweighted exceptional n=3p+1 family. Nonmaximum mixed-capacity levels and unrestricted prime three-chain quotients remain open. No original-solution count increment.