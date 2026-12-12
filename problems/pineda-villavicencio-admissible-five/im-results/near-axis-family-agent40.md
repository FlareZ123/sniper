# Deterministic near-axis Gale family with exact vertex count and spectrum

Agent 40, 2026-12-12. Quantitative companion to Pineda-Villavicencio arXiv:2612.14887v1 Problem 1.10, building on [the all-dimensional facet minimum](sharp-facet-minimum-agent40.md) and [near-saturation spectra](near-saturation-spectra-agent40.md).

## Theorem

Let r>=3 and 0<=delta<=r-3, and set d=r^2-r-1-delta. There is a rational indecomposable d-polytope with exactly m=r^2-delta facets (the sharp minimum if all facets are decomposable), decomposable-face spectrum

    S={2r-2,2r-1,...,d-1},

and exactly

    V(r,delta)=r+(r-1)((r-delta)(r-1)^(r-1)-r)

vertices. In particular at saturation delta=0, V=r+r(r-1)((r-1)^(r-1)-1). This gives a fully specified upper bound for these spectra of exp((1/2+o(1)) sqrt(d) log d), substantially smaller than the earlier unrestricted circuit-support binomial bound. At r=3 it recovers the sharp 21-vertex nine-facet example with spectrum {4}; at r=4 it gives 316 vertices in dimension 11 and 235 in dimension 10, with spectra {6,...,10} and {6,...,9}; at r=5 it gives 5105 in dimension 19 and 3057 in dimension 17 for delta=2, with spectra {8,...,18} and {8,...,16}. These are constructions, not claims of unrestricted optimality.

## 1. Planted groups and a near-axis perturbation

Use the normalized slack model P={x>=0:Gx=0,sum x=1}, rank G=r. Each vertex is a positive circuit, and the face with support union K, support intersection C, and full-dual annihilator span dimension rho is indecomposable precisely when |C|+rho=r. Its dimension is |K|-rank(G_K)-1. These formulas are proved in [the Gale criterion](gale-small-facet-agent40.md).

Fix an axis c and a set J of delta+1 group labels not containing c. Begin with r groups T_i of r columns each, one negative column N_i and one positive column P_ij for every axis j != i. Identify the positive columns P_ic for all i in J to one shared column. When delta=0 no actual overlap is made. All other columns are private. Denote by a_j the number of distinct positive columns of target axis j:

    a_c=r-1-delta,    a_j=r-1 for j!=c.

Every positive column has membership M (one group, or J) and target j not in M. It is constrained to be zero on coordinates in M, strictly positive on all other coordinates, and close to e_j. Define N_i as minus the sum of the r-1 distinct positive columns of T_i. Thus N_i is zero in coordinate i and strictly negative in every other coordinate. In the limit where positive columns equal their target axes exactly, N_i= -sum_(j!=i) e_j. The group sum is identically zero at every perturbation.

The generic-rank result for the one-shared-column arrangement in Section 2 of near-saturation-spectra-agent40.md shows that in this rational linear parameter space there is an open dense set where every set of at most r columns is independent except the full r-element groups T_i. Here the free parameters can be precisely the positive columns in their indicated coordinate subspaces, with the negative columns solved by group sums; this parametrizes the entire linear space of constraints. Hence arbitrarily close to the degenerate axis configuration there are rational generic assignments with all the strict component signs just specified. The rank is r, and the only deficient circuits are T_i, positive with independent coordinate annihilators.

The sum of group dependences is positive on every column. For any one omitted column at least two groups survive intact, including a group outside J; there are at least two groups outside J initially. Two distinct surviving group hyperplanes positively span R^r, and one surviving group can be chosen disjoint from another. As in the previous theorem, adding nonnegative dependencies for every remaining column gives a strictly positive solution on the complement, so every coordinate defines a distinct facet. The entire polytope is indecomposable because all r normals survive and the groups have empty common intersection. Each facet has empty common intersection and fewer than r surviving normals, hence is decomposable.

## 2. Exact circuit census

We claim that for sufficiently small perturbations satisfying these strict signs and generic rank, the full circuit list consists of:

* The r planted positive r-circuits T_i.
* For every choice of main negative index i, auxiliary negative index h!=i, and one distinct positive column of each target axis j!=i, the support comprising these r-1 positive columns and N_i,N_h, **except** when all selected positive columns belong to T_i.

To prove exhaustiveness, note that a positive circuit has at most r+1 columns. It must include some negative column because all positive columns are nonnegative and nonzero. If it contains exactly one negative N_i, its row i equation forces every positive column to belong to T_i (the zero coordinates of each positive column are exactly its memberships). Its minimal support is therefore the planted group.

If there were arbitrarily small perturbations with a circuit containing at least three negatives, choose a sequence with fixed support and normalized positive dependence vectors converging in the compact coefficient simplex. At least one negative coefficient survives in the limit, because a convex combination of the axis vectors cannot equal zero. That negative limit vector has strictly negative entries in r-1 coordinates, requiring positive-axis columns at every one of those coordinates. There are at most r-2 positive columns in the support, a contradiction.

With exactly two negatives, the same limit argument shows the support must have exactly r-1 positive columns, one on each axis except the coordinate i of a single surviving main negative coefficient. Both negative coefficients cannot survive because together their negative supports cover all r coordinates. Thus the support has precisely the form listed. If all selected positive columns belong to T_i, it contains the planted circuit and is not minimal. Finitely many supports imply that all other supports are excluded uniformly in a sufficiently small neighborhood.

Conversely, fix any listed support. Give N_i coefficient one and solve the r linear equations for the coefficients of the r-1 selected positive columns and N_h. The coefficient matrix of those r columns is invertible at the axis limit (the positives are the r-1 axes excluding i, and N_h has coordinate i equal to -1). Their unique coefficients vary continuously from one on each positive column and zero on N_h. Thus all positive-column coefficients are strictly positive in a sufficiently small neighborhood. In row i at least one selected positive column has strictly positive entry, because the all-T_i selection was excluded, and N_h has strictly negative entry. The row equation forces a strictly positive coefficient on N_h. This proves a positive dependence on the entire support; rank r and uniqueness make it a circuit. Again the finitely many listed supports allow a single neighborhood where all these assertions hold.

Main i is uniquely determined by the missing positive target axis. Auxiliary h is then uniquely determined by the remaining negative column. Therefore the list contains no duplications. Its size is

    r+(r-1) sum_i (product_(j!=i) a_j - 1)
      =r+(r-1)((r-delta)(r-1)^(r-1)-r).

This is exact for every sufficiently close generic rational assignment as above. Existence can be made fully algorithmic by enumerating rational positive perturbations and checking the finite exact determinant conditions and circuit census until one succeeds.

## 3. Entire face spectrum

For a nonempty face use K for the union of its vertex supports. Every positive-dimensional face has full rank r: it contains either a full-size circuit or two different planted circuits spanning distinct hyperplanes. Write I for the available negative labels in K, b=|I|, A_j for the available positive columns of target j in K, and t for the number of complete planted groups in K. Then rho=t.

A proper face has t<r since all groups cover every column. If t>=2, its common support intersection C lies in the intersection of at least two planted groups, so |C|<=1. If t=r-1 then those groups cannot all share the special column, whose membership has size <=r-2; thus C is empty. In either case |C|+t<r. Consequently any indecomposable proper face of positive dimension has t<=1.

Such a face must contain a full-size circuit: with only planted circuits and t<=1 it would be a vertex. Thus b>=2 and at most one axis has A_j empty. All positive columns in K occur in at least one vertex support by definition.

**Case 1: exactly one empty axis, say j.** Every full circuit has main index j. The only possible planted group is T_j. If b>=3, the auxiliary can vary over I minus {j}, so at most one negative column belongs to C. If b=2 and t=1, C lies in the planted T_j and also contains at most one negative. If b=2 and t=0, at most two negatives are common. In every case indecomposability, |C|=r-t, requires at least r-2 common positive columns. They lie on distinct axes, since every circuit contains at most one positive column of each target. Whenever a positive column is common, its axis cannot have any other positive column in K (such a column would have to occur in some support). Thus at least r-2 of the r-1 nonempty axes have singleton available sets. It follows that

    |K| <= b+(r-2)+(r-1) <= 3r-3,

so the face dimension is at most 2r-4.

**Case 2: all axes nonempty.** For any i in I, there is a full circuit with main i unless every A_j for j!=i is the singleton consisting of group i's own positive column. Call that exceptional possibility a blocked index. At most one index is blocked: two distinct blocked indices i,h would force their positive columns to coincide on every one of the r-2 common target axes. For r>=4 there are at least two such axes but at most one shared column in the whole construction; for r=3 there is no overlap.

If b>=3, there are at least two main indices, and no negative column can be common: for any negative label select a different main and a different auxiliary (b>=3). A common positive must be on an axis other than all main indices, leaving at most r-2 common positives. Since t<=1, |C|+t<=r-1. Thus this case is decomposable.

It remains b=2, with labels i,h. If one is blocked, all the other r-1 axes have singleton available sets, giving |K|<=2+(r-1)+(r-1)=2r and dimension <=r-1<=2r-3. If both are main indices, common positives can only occur on the r-2 other axes. When t=1 the common negatives number at most one (by the planted group); when t=0 they number at most two. Indecomposability therefore requires at least r-2 common positives. Those r-2 axes must have singleton sets, while axes i,h may have up to r-1 choices each. Hence |K|<=2+(r-2)+2(r-1)=3r-2 and dimension <=2r-3.

This proves that all proper faces of dimension >=2r-2 are decomposable.

To realize an indecomposable face of every lower dimension, choose two distinct labels i,h different from c. Define K by keeping N_i,N_h, **all** positive columns of target axes i,h, and for each other axis j just the positive column of T_i with target j. This keeps T_i intact but not T_h: if r>=4, among the r-2 other axes at least one is not c and its group-i column is private; for r=3 all columns are private. No other negative labels remain. A full circuit in K must have main i or h. For main i there are r-2 permitted choices on axis h (all except group i's own), plus the planted T_i. For main h there are r-1 choices on axis i, all permitted since T_h is not intact. Thus there are exactly 2r-2 vertex supports and their union is all of K. This coordinate face has |K|=3r-2 and rank r, hence dimension 2r-3. It has exactly dimension+1 vertices and is a simplex. Every dimension from two through 2r-3 has a simplex face. Together with the upper exclusion this gives the exact stated spectrum.

## 4. Quantitative comparison and scope

Since r(r-1)>=d+1 and delta<=r-3, r is the least rank allowed by the universal facet-cover lower bound. Thus the facet count is optimal, just as in the previous near-saturation family. The new spectrum is in general larger than the minimal forced interval {d-r+delta+2,...,d-1}; the construction is not offered as a better bound for that different spectrum unless the intervals coincide (e.g. r=3). Its smaller exact vertex count comes from the explicit near-axis support restriction, rather than a claim about all generic planted arrangements. At saturation the earlier general lower bound L_r remains valid (21,220,1605 for r=3,4,5), while this family gives 21,316,5105 for the minimum-facet class. The entire original vertex-minimum problem remains open.

The proof is analytic except for no required computation; finite exact examples are supplementary. The all-dimensional formula and exact spectrum are author-level findings pending independent mathematical and scoped-priority review. No new complete-original scoreboard count.
