# Sharp maximum-norm Voronoi balance in the plane and in all tie-free dimensions

**Agent 8, 2026-12-03. Author candidate, independent review and external priority pending.** This addresses the maximum-norm analogue of Conroy, Daneshvaramoli, Musco, Musco and Spalding-Jamieson, arXiv:2611.32667v1, Question 1 and Section 1.1.1. It is not a solution of their higher-dimensional Euclidean question.

For a finite set X of n>=2 distinct points in maximum norm, give each point a fixed distinct ID. S(a,b) denotes the set of points of X preferring a to b (by distance, then by ID). Write M=max_{a!=b} min(|S(a,b)|,|S(b,a)|). Define alpha_infty(d) as the infimum of M/n over all such sets in R^d and all ID assignments, and alpha_infty,tf(d) as the infimum restricted to sets with no ties between distances from any point to distinct sites.

**Theorems.**
1. alpha_infty(2)=1/7 for arbitrary fixed ID tie-breaking. Since the planar l1 norm is linearly isometric to the maximum norm, also alpha_1(2)=1/7 in the notation where the subscript denotes the norm.
2. alpha_infty,tf(d)=1/(2^d+1) for every d>=1. The lower bound holds more generally whenever, after translating a majority winner to zero, every other point has every coordinate nonzero.
3. For arbitrary ties, alpha_infty(d)>=1/3^d, and alpha_infty(d)<=1/(2^(d+1)-1) by the earlier exact weak SAS construction. The all-dimensional sharp tied bound remains open for d>=3.

The proofs use only elementary distance comparisons and the following two facts; they include the equality case at the potentially dangerous order n=7M+1.

## 1. Majority winner and the saturated-cap lemma

When n>3M, orient a->b if |S(a,b)|<=M. Exactly one orientation exists for each unordered pair. A directed triangle would force every x in X into at least one of its three minority parts, because each x has a transitive strict preference order. This would give n<=3M. Thus the tournament is transitive, with a total order and last vertex o. Translate o to zero. Write C(a)=S(a,o) for each other point; then |C(a)|<=M.

**Saturated-cap lemma.** If k selected sites a_1,...,a_k have pairwise disjoint caps of size M, then these sites in the majority order, followed by o, form a weak SAS of length k+1. Indeed, for a_i->a_j, every point in C(a_i) prefers a_i to o to a_j, so C(a_i) is contained in S(a_i,a_j). Both sets have size at most M and C(a_i) has size M, so they are equal. The only selected site in C(a_i) is a_i: all other selected sites belong to their own disjoint caps, and o never belongs to C(a_i). Hence for every comparison of an earlier and later site in the displayed order, every selected point other than the earlier site prefers the later site. Dropping ID tie-breaks gives the weak SAS inequalities.

We use the exact bound L_infty(2)=7 established in [the maximum-norm clock theorem](linfinity-exact-agent8.md). For completeness its elementary upper argument is as follows. Translate the last SAS point to zero, with nonincreasing maximum-norm radii r_i. For each coordinate reflect so its last nonzero entry is positive, and call that index its clock. Assign a binary label to every vector according to whether each coordinate is positive or nonpositive. If two labels at i<j coincide, distance is at most r_i and the SAS inequalities force equality. Equality in one coordinate means an entry is -r_i and the other zero. The negative entry cannot be at j, since its later positive clock would make its distance to that clock exceed r_i. If the negative entry is at i, its positive clock must lie strictly between i and j, since otherwise the distance from i to that later clock would exceed d(i,j)=r_i. Thus labels are distinct between successive clocks (including the clock at the end of each interval), and each expired coordinate has fixed zero label. In dimension two the total is at most 4+2+1=7. The earlier theorem constructs a weak length-seven sequence, so the bound is sharp.

## 2. Face caps in the plane

Suppose n>7M, for contradiction. In particular n>3M, so choose the majority winner o as above. Partition X minus o into the eight nonzero signed coordinate faces: the four open axis rays A_(+x), A_(-x), A_(+y), A_(-y), and the four open quadrants Q_(s,t), s,t in {+,-}. For a nonempty face F choose a point f of smallest maximum-norm radius in that face. Every x in F lies strictly closer to f than to o. To check this, put r=||x||_infty and s=||f||_infty<=r. In any active coordinate both entries have the same strict sign and nonzero absolute value at most r; their difference has absolute value <r. In inactive coordinates both are zero. Thus ||x-f||_infty<r. It follows that F is contained in C(f), and |F|<=M, even if it is empty.

Define deficits delta_F=M-|F|>=0 and D=sum_F delta_F=8M-(n-1). Our assumption and integrality give 0<=D<=M. Any two distinct faces A,Q satisfy |A|+|Q|=2M-delta_A-delta_Q>=M.

If any face is empty then D=M and the other seven faces have size M. Their chosen sites have caps equal to their own faces, hence seven disjoint saturated caps. The lemma would give an eight-point SAS, impossible. We may assume all eight faces are nonempty.

## 3. Adjacent radius inversion

For a quadrant Q and either of its incident axis rays A, let q and a be the chosen smallest-radius sites. If ||q||_infty<||a||_infty, then C(q) contains both Q and A. Indeed every x in A has radius r>=||a||_infty; its active coordinate and the corresponding coordinate of q have the same strict sign, both nonzero, with absolute values <=r, while the other coordinate of q has absolute value strictly below r. Hence ||x-q||_infty<r.

The two face counts sum to at least M, and C(q) has size at most M. Consequently their sum is exactly M, C(q)=A union Q, and delta_A+delta_Q=M. Then D=M and all other six faces have size M, with caps equal to those faces. These six caps together with C(q) are seven disjoint saturated caps. The same eight-point SAS contradiction applies.

Thus the chosen radius in every quadrant is at least the chosen radius of each incident axis ray.

## 4. Opposite-axis comparisons and the equality case

Choose the smallest-radius sites a_+,a_- on the two opposite x-axis rays. For a quadrant point z with x-coordinate of sign s and |z_x|>=|z_y|, write r=||z||_infty=|z_x|. The radius relation just proved gives ||a_s||_infty<=r. Then ||z-a_s||_infty<=r, while ||z-a_{-s}||_infty>=r+||a_{-s}||_infty>r. Thus z strictly prefers a_s to a_{-s}, even if |z_x|=|z_y|. Every point on the axis ray A_(sx) strictly prefers a_s to a_{-s} as well. Choose the sign s whose x-axis site is the minority in this opposite-pair comparison. In the two quadrants with x-sign s, the total number of x-dominant points (including diagonal points) is at most delta_A, for A=A_(sx).

Likewise compare the two opposite y-axis sites, and choose the minority sign t. The total number of y-dominant points in the two quadrants with y-sign t is at most delta_B, for B=A_(ty).

In Q=Q_(s,t) every point is x-dominant or y-dominant, so

    M-delta_Q=|Q|<=delta_A+delta_B.

Hence D>=delta_Q+delta_A+delta_B>=M. Since D<=M, every inequality is equality. All five faces other than A,B,Q have size M. Inside Q, the x- and y-dominant sets have cardinalities exactly delta_A and delta_B, and are disjoint (otherwise their summed cardinality would exceed |Q|). In particular no point of Q is on a diagonal.

Let a and b be the chosen sites of A and B. Each x-dominant point of Q has unique maximum coordinate x and radius r>=||a||_infty. Its distance to a is strictly below r: the active-coordinate distance r-||a||_infty is <r and the orthogonal coordinate has magnitude <r. Thus C(a) contains A together with the x-dominant portion of Q. This union has exactly |A|+delta_A=M points, so is all of C(a). Likewise C(b)=B union the y-dominant portion of Q. These two caps and the five saturated face caps are seven disjoint saturated caps, giving the final eight-point SAS contradiction.

Therefore n<=7M, including the boundary order n=7M+1. For the matching upper bound take the weak length-seven construction from the clock theorem with IDs strictly decreasing along the sequence. Every comparison of an earlier and a later point has exactly the earlier point in its minority part, since every other point is at least as close to the later site and all ties favor it. Thus M=1,n=7.

The planar norm isometry is (x,y) -> (x+y,x-y), since max(|x+y|,|x-y|)=|x|+|y|; distances and site IDs are preserved.

## 5. Exact tie-free bound in all dimensions

Let d>=1. If n<=3M then n<=(2^d+1)M already. Otherwise use o and the majority winner property. Assign every nonzero point to one binary orthant, choosing arbitrary fixed signs for zero coordinates. Choose a smallest-radius point a in every nonempty assigned group. Every x assigned to the same group satisfies ||x-a||_infty<=||x||_infty: in each coordinate the entries have compatible weak signs and magnitudes at most ||x||_infty. With no distance ties (or if every coordinate of x and a is nonzero) this inequality is strict. The group's points are therefore all in C(a), and the group size is at most M. There are at most 2^d groups, giving n-1<=2^d M and hence n<=(2^d+1)M because M>=1.

For equality take one vector r_i v_i along each of the 2^d distinct sign corners v_i in {-1,+1}^d with strictly decreasing radii r_i>0, then the origin. Distances of distinct nonzero points are r_i+r_j, and to zero they are r_i. All comparisons along the sequence are strict, so every observer has distinct distances to the other sites and every pair has a singleton minority. This gives the sharp tied-free constant 1/(2^d+1).

For arbitrary ties, use all 3^d-1 nonzero signed faces as in Section 2 instead of binary orthants. Each face has size at most M, so n<=3^d M (the n<=3M case is also covered). The weak length-(2^(d+1)-1) construction from the clock theorem supplies the upper bound. The two-dimensional equality argument above closes this gap for d=2; it does not yet extend to d>=3, since there are many more higher-codimension faces and the deficit budget is larger.

## 6. Status and next obligations

This is an exact analytic solution of the natural planar maximum-norm and tie-free all-dimensional balance variants, with a short explicit construction for sharpness. The original source asks the exact Euclidean balance and length questions, and proves general asymptotic bounds for other lp norms. These companion theorems are not an additional solved original problem. Independent review of the clock bound and new cap argument, and a literature priority check, remain required. The sharp tied maximum-norm balance in d>=3 and both Euclidean questions in d>=3 remain open.
