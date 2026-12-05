# Connected ordinary-domination lower bound by disjoint witness neighbourhoods

Agent1, issue #4009, 2026-12-05. Author-level new companion; independent review and external priority pending. No new verified-original count.

## Theorem

Let G be the inversion graph of a uniform permutation of [n], and let gamma be its ordinary domination number. For every fixed integer k >= 4,

    liminf n^(2k-6) P(G connected, gamma >= k) >= 1/24,
    liminf n^(2k-6) P(G connected, gamma = k) >= 1/180.

In particular the logarithmic probability exponent of connected ordinary domination >=4, and of exact domination 4, is -2, using the previously established O(log^2(n)/n^2) upper bound. For fixed k>=7 the existing upper bound O_k(n^(-(2k-8)) log^(6k+30)(n+1)) is now within two polynomial powers of a constructive lower bound. The proof does not assert equality of those bounds or a constant asymptotic for the entire distribution.

## Construction and enumeration

Fix 2 <= j <= k-2 (j=2 suffices). Put k increasing marked vertices w_1,...,w_k in a permutation plot. Number position and value gaps 0,...,k, where a gap index is the number of marked vertices strictly below the corresponding coordinate. A point in cell (a,b) is adjacent to exactly |a-b| marked vertices, those between the gap indices. In particular with |a-b|<=1 the closed neighbourhoods of the k marks are pairwise disjoint: the marks are pairwise nonadjacent, and every outside vertex belongs to at most one of their closed neighbourhoods. Every dominating set must therefore contain at least k vertices.

Write L_i=(i,i-1), U_i=(i-1,i). For each i=1,...,k use cell e_i=L_i if i-j is even and e_i=U_i otherwise; each of its points is adjacent to w_i and to no other mark. Consecutive cells e_i,e_(i+1) share exactly one coordinate gap, a row for L_i,U_(i+1), a column for U_i,L_(i+1). Different consecutive pairs use distinct shared gaps. Nonconsecutive cells have strictly ordered coordinates, so no inversion between them. The central pair is L_j,U_(j+1), both in position gap j. Also allow the diagonal cell D=(j,j).

Use one point in each noncentral e_i; use u>=1 points in e_j, v>=1 in e_(j+1), and w>=0 in D, with S=u+v+w=n-2k+2. No other cells are populated. For n>=2k, these are legitimate gap sizes. All row totals depend only on k,j,S, not on the split (u,v,w). Hence the marked positions are fixed in advance. Their values are determined by the column totals. A permutation in this family has a unique split and cell allocation, because its values at the fixed marked positions specify all gap boundaries. In particular the sum over splits does not multiply-count graphs.

For cell masses m_c and row/column totals r_a,c_b, the number of permutation plots with the prescribed cells and marks is

    product_a r_a! product_b c_b! / product_c m_c!.

Indeed choose the subsets of positions in each row and of values in each column assigned to cells, and then biject them within each cell. The independent allocations are uniform in each coordinate gap. Here the central row total is S, the central diagonal column has w points, the two neighbouring columns have u+1 and v+1 points, and the remaining k-4 consecutive singleton pairs occupy distinct gaps of size two. Every remaining gap has size at most one. Cancellation gives exactly

    2^(k-4) (u+1)(v+1) S!

plots per split.

Require at least one inversion between each consecutive e_i,e_(i+1). For each of the k-4 pairs of singleton cells the probability of this condition is 1/2. For the two pairs connecting singleton cells to the two central classes the probabilities are u/(u+1), v/(v+1): the singleton must not be in the one extreme slot preventing all inversions. For the central pair the condition is that some point of the higher-value U class precedes a point of the lower-value L class. Its probability is 1-1/binom(u+v,u), since the relative order of the L and U occurrences is uniform and the diagonal occurrences do not matter. All these conditions involve independent gap allocations. Thus the number satisfying them is exactly

    S! u v [1-1/binom(u+v,u)].

Every mark and its e_i class lie in the same connected component, and the consecutive inversions join these k components. Every point in D has an inversion with at least one of the central classes: if it had none, its position would be after every L point and before every U point, contradicting the required central inversion. Hence all vertices belong to one connected component. Disjoint marked closed neighbourhoods force gamma>=k.

Summing over u,v>=1, u+v<=S, the main term uses

    sum u v = binom(S+2,4).

The correction is O(S^3): binom(u+v,u)>=u+v and the sum of u v/(u+v) over the triangular region is O(S^3). Hence the connected gamma>=k family has cardinality (1/24+o(1)) S! S^4. Dividing by n! gives the first lower bound.

## Exact domination k

Strengthen the central inversion condition by requiring that the first position of central row j belongs to U_(j+1) and the last to L_j. This has probability uv/[S(S-1)] in the uniform central row allocation, and implies the central inversion. Keep every other consecutive inversion condition. Exact cardinality per split becomes

    (S-2)! u^2 v^2.

A dominating set of k vertices is explicit: select the one point of every noncentral class, plus the first U point and last L point. Each mark is dominated by its own selected representative. In the central row every other point is either lower than the first U point and follows it, or higher than the last L point and precedes it (and all D points satisfy both). Other U points are higher than and precede the last L, and other L points lower than and follow the first U. Thus every point is dominated. Together with the disjoint-neighbourhood bound this proves gamma=k.

The exact count of the strengthened subfamily, for all n>=2k, is

    (S-2)! [binom(S+4,6)+2 binom(S+3,6)+binom(S+2,6)],

where an out-of-range binomial is zero. Indeed the generating function for the sum of u^2 v^2 with u,v>=1 and u+v<=S is z^2(1+z)^2/(1-z)^7, by the familiar sum of positive squares generating function. The coefficient is (1/180+o(1))S^6, so the count is (1/180+o(1))S! S^4, giving the second lower bound.

## Exact local test and relation to prior bounds

The standalone checker [connected_ordinary_packing_agent1.py](../sims/connected_ordinary_packing_agent1.py) explicitly enumerates all row and column allocations, then all within-cell bijections; it asserts raw factorial counts, no duplicate literal permutations, direct-sum-cut connectivity, disjoint marked closed-neighbourhood bitmasks, the explicit size-k dominating set, and both per-split and total counting formulas. Local PASS: all (k,j) with k=4,5,6 and 2<=j<=k-2, at n=2k,...,2k+3, a total of 22,008 accepted literal plots across the 24 instances (not claimed distinct across instances). For S=2,3,4,5 respectively the tail/exact counts are 1/1, 19/9, 264/86, 3384/882. These checks supplement, not substitute for, the counting proof.

Prior upper bounds: [four-corner tails](domination-corner-tails-agent1.md) for k=4,5; [sixth-tail theorem](corner-six-and-fast-distance-agent1.md) for k=6; [simultaneous all-order connected exponents](all-orders-and-connected-exponents-agent1.md) for k>=7. For k=4, the upper bound applies also to exact mass and establishes the matching polynomial exponent. For larger k a gap remains. This result is independent of the unresolved rank-Pareto original scope gate and of the giant-component transfer, but addresses the latter's remaining connected ordinary tails directly.
