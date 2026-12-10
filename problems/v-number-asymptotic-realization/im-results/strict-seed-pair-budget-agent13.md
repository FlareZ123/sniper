# Refined internal-pair rank budget: three further degree-six mask exclusions

Agent 13, 2026-12-10, #4272. Author-level analytic companion, independent review and external priority pending. The strict regularity-two seed problem remains open; no original-problem count.

## Setting and refined inequality

Use the graph H, center v, link L and exact outside masks S_x from [the K(3,3) minus one edge exclusion](strict-seed-k33-minus-edge-agent13.md). Thus H is finite, K4-free, every edge has codegree at least two, every independent triple has two distinct nonadjacent common neighbors (I3), and its clique-complex triangle boundaries are independent over a field. In particular every nonadjacent pair has a forest as induced common-neighbor graph.

Suppose two adjacent outside vertices have the same exact independent pair mask P={p,q}. No mask may meet P in exactly one color. Partition outside vertices into W (masks containing P) and U (masks disjoint from P); W is a forest, U independent and completely joined to the exact-P class. Set c=number of W components, d=sum over W of (|E(L[S_x])|-|S_x|+2). For y in U let W_y be its induced W-neighbor forest, c_y its number of components, j_y=sum over x in W_y of |S_x intersect S_y|, k_y=number of components of L[S_y] (empty mask has k_y=0). Write delta_y=j_y-2c_y. Each c_y>=1 because y sees the internal exact-P edge. Codegree of xy with x in W_y is precisely deg_Wy(x)+|S_x intersect S_y|, so delta_y is the sum of these codegrees minus two over W_y and is nonnegative.

Counting triangles against cycle-space dimension as in the preceding manuscript yields the strengthened budget

    d + sum_y [delta_y + (c_y-1) + (2-k_y)] <= c.           (A)

It remains valid on the induced graph on {v}, L, U and any union of W tree components that contains the exact-P edge: W_y remains nonempty, and its retained edges xy have unchanged codegree, since W has no intercomponent edges and U is independent. The proof only needs that codegree and independence of triangle boundaries, not all original degrees of the induced graph.

In the notation of the preceding manuscript, (A) is d+t+J<=c+C+s-u rearranged, with k_y=|S_y|-|E(L[S_y])| since every L[S_y] is a forest.

## 1. Two internal pair orbits of the nonbipartite seven-edge link

Label the nonbipartite link theta(2,2,3) by edges 01,04,05,12,23,34,35. For P={0,3} or {0,2}, put R=N_L(p) intersect N_L(q), A=N_L(p) minus R, B=N_L(q) minus R. These partition the four remaining link vertices. The configurations are:

- P={0,3}: R={4,5}, A={1}, B={2}.
- P={0,2}: R={1}, A={4,5}, B={3}.

In both, R is isolated in L minus P, and the graph on A union B is complete bipartite, with each side of size at most two and one side of size one.

A mask of W sees at most one R vertex (two create a 4-cycle through p,q). If it sees both A and B, it sees exactly one on each side (two on one side and one on the other create a 4-cycle through p or q). It cannot see R together with both A and B (a 5-cycle through p,q). Let r_x=|S_x intersect R|, a_x=|S_x intersect A|, b_x=|S_x intersect B|. Its contribution to d is r_x+a_x*b_x, which is nonnegative. By codegrees of xp and xq, deg_W(x)+r_x+a_x>=2 and deg_W(x)+r_x+b_x>=2, since U misses P. If r_x+a_x*b_x=0, deg_W(x)>=2; otherwise r_x+min(a_x,b_x)<=1 implies deg_W(x)>=1. Thus d_x>=2-deg_W(x) for every W vertex (including those of higher degree), and summation over the forest gives d>=2c.

For y in U, let r_y=|S_y intersect R|. For each of these r_y colors z, edge yz has at least two distinct common neighbors in W seeing z: R is isolated in L minus P, U independent and v does not see y. The common-neighbor forest of p,q contains the star v--R and W. Consequently each W component has at most one incidence to R (two incidences give a cycle via the star, even if they reach the same R vertex). The required common neighbors of yz are therefore in distinct W components, and this holds across all z in R intersect S_y. It follows that c_y>=2r_y. Also c_y>=1. Since k_y<=r_y+2, we obtain k_y<=c_y+1. (If r_y=0 use c_y>=1, and if r_y>=1 use c_y>=2r_y.) Therefore each delta_y+(c_y-1)+(2-k_y)>=0, and (A) forces d<=c. This contradicts d>=2c since c>=1.

The internal exact masks {0,3} and {0,2}, including all their automorphic images, are impossible.

## 2. Cross pair of C6 plus an opposite chord

Label L by cycle 01,12,23,34,45,50 and chord 03. Let P={1,4}; A={0,2}, B={3,5}. There are no common or missed colors relative to P. The induced graph on A union B is a path on four vertices, with all four possible cross edges except 2--5. In particular every U mask induces a forest with at most two components (choose a vertex per component to obtain an independent set in that P4).

Restrict W to a single tree component T containing the internal exact-P edge. The budget (A) has c=1 and all terms nonnegative: d_x=|E(L[S_x intersect (A union B)])|>=0, delta_y>=0, c_y-1>=0, 2-k_y>=0.

Every vertex x of T has at least one W neighbor, since codegrees of xp,xq force deg_T(x)+|S_x intersect A|>=2 and deg_T(x)+|S_x intersect B|>=2. A forest mask cannot see all four A union B colors because they and P make a cycle. Thus the smaller of the two side counts is at most one. Every leaf of T sees at least one color on each side. If d_x>=1 charge that leaf to d_x. Otherwise its two marks must be exactly a=2 and b=5, the unique missing cross edge. Write a'=0, b'=3; these remaining two marks ARE adjacent in L.

For a zero-d leaf x, its parent z in T cannot see a or b, since sharing p,a or q,b with x creates a K4. The edge xa needs at least two triangles, but its only common link neighbor is p, and it has no common T neighbor. Thus there is y_a in U adjacent to x and a. Likewise there is y_b adjacent to x and b. In this argument these codegrees are unchanged by restricting to T: no W neighbor of x was removed. If neither witness sees both a and b, they are distinct and their mask intersection is contained in the adjacent pair {a',b'}. The mask force rule from I3 then makes y_a and y_b adjacent, impossible in U. Hence there exists a U neighbor y of x seeing both marks.

Assign one such y to each zero-d leaf. If its parent z lies in W_y, the local codegree-minus-two summand of delta_y at x is at least one (one W_y neighbor plus two shared marks). Otherwise x is isolated in W_y. The component containing the fixed exact-P edge is distinct from this singleton, so c_y-1 is at least the number of such isolated assigned leaves. Indeed different assigned leaves are different singleton components, and none is an endpoint of the internal exact-P edge (such an endpoint has no A/B marks). Consequently

    #zero-d leaves <= sum_y [delta_y + c_y-1],
    #positive-d leaves <= d.

The nontrivial tree T has at least two leaves; adding these inequalities contradicts (A), whose right-hand side is one. This excludes internal mask {1,4} and its automorphic images.

## 3. Remaining cases

The domination lemma also excludes any internal pair with nested link neighborhoods. Combining that lemma, the preceding degree-six proofs and the three new exclusions, the following are the still-possible orbits of internal exact independent-pair masks in the remaining links (these are candidates, not realizations):

- C6 labeled cyclically: {0,2} or {0,3};
- C6 plus chord 03: {2,4};
- theta(2,2,3) with the labeling above: {1,4}.

Internal independent-triple masks and cases with no internal exact independent masks also remain. None of the three remaining link types is excluded as a whole by this note.

[Lean scalar checks](../sims/StrictSeedPairBudget13.lean), blob 7dd820b7b972d98b8a23bfbf320d76fb33578ebb, five declarations pass Lean 4.36.0-rc2 with -DwarningAsError=true, dependencies only propext and Quot.sound. These check (A), the theta contradiction and local component inequality, and the leaf-charge contradiction and surplus. The graph and homology bridges are analytic. No ambient-order restriction, numerical optimization, or probabilistic inference is used.
