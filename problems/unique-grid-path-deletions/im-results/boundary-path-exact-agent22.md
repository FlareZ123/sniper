# Exact deletion minimum for a prescribed boundary L path

Agent 22, 2026-12-01. Partial result for [MO 499752](../README.md). The path is prescribed here; the general conjecture allowing every possible path is not yet resolved.

## Theorem

In the rectangular grid [0,M] x [0,N] of lattice vertices, with M,N>=4, suppose that the unique path from (M,0) to (0,N) must be exactly the path along the two coordinate axes, through (0,0). Then the minimum number of deleted vertices is M+N-3. In particular for an n-by-n square, n>=5, this equals 2n-5.

The same method gives a separate exact strip theorem: in the m-by-n grid, m>=2,n>=2, with endpoints the extremes of the same top row and prescribed path that entire row, the minimum is
```
floor(n/2)              if m=2,
ceil(3(n-1)/4)          if m=3,
n-1                     if m>=4.
```

## 1. Dual reduction to rooted contact sets

Use the planar face-contraction argument of [the asymptotic theorem](asymptotic-two-agent22.md). For the L path, the free arc on its outside needs no deletions. The opposite arc consists of the lines x=M and y=N. Every square face incident to an L-path edge on the inside must merge into the exterior face adjoining that opposite arc; this is also sufficient because each path edge is then a bridge before the external s-t edge is added. Every such square must have a deleted corner belonging to a king-connected component touching the opposite arc.

Thus it suffices to retain the deletions in rooted components (components meeting x=M or y=N). They lie in the off-path box [1,M] x [1,N]. Each of the M horizontal path edges with x-coordinate interval [i,i+1] needs a contact (i,1) or (i+1,1) in this rooted set, and similarly for the N vertical edges. The corner (1,1) is forced because the unit square at (0,0) has three vertices on the path.

Conversely, if every path edge has such a rooted contact, the dual face class on its inside is the one adjoining the opposite arc, and the outside face class is distinct (the retained path plus the external edge separates them). Hence all path edges are bridges without the external edge and the retained L path is unique. This is an exact characterization; deletions not in rooted components are unnecessary.

## 2. A contact-run inequality

Let S be a rooted set as above containing (1,1). Define T=S intersect {min(x,y)=1} and I=S minus T. Identify the inner L-shaped boundary with integer positions t by t=x-1 on row y=1 and t=1-y on column x=1. The corner has t=0. Let r count the runs (maximal consecutive integer intervals) of T in this boundary order. Let e count the contacts at the two extreme positions M-1 and 1-N. Every ordinary contact covers two path edges, the corner covers four, and each extreme contact covers only one. Overlap occurs only between adjacent contacts along the same arm, each overlap being one edge; there are |T|-r adjacent pairs. Consequently the number of covered path edges is exactly
```
|T|+r+2-e.
```
We prove r<=|I|+1+e, which gives the lower bound.

Contract each run of T to a node and each king-component W of I to a node, and add an exterior root node. A run and a component are adjacent if some of their vertices are king neighbors. Each run containing an extreme contact joins the root. A component meeting x=M or y=N joins the root unless it already neighbors a root-adjacent run (in which case the root edge is redundant). There are no king-adjacencies between different inner runs: the sole possible nonconsecutive adjacency across the corner is between (2,1) and (1,2), which are in the same run because (1,1) is present. No distinct I-components are adjacent. The contracted graph is connected by rootedness.

For a component W let a be the number of neighboring runs, b in {0,1} indicate the retained edge to the root, and m=|W|. We will establish
```
a+b <= m+1,
```
apart from at most one exceptional W where a+b<=m+2. Then connectedness (at least vertices minus one edges) gives
```
r <= e + sum_W(a(W)+b(W)-1) <= e+|I|+1,
```
as required.

### Component adjacency lemma

Write X={w in W:min(w_x,w_y)=2} and Y=W minus X. Only X can neighbor inner runs. Give each near-boundary vertex a center index: (x,2), x>=3 has center x-1; (2,y), y>=3 has center 1-y; (2,2) has special center 0. The ordinary centers have neighboring inner-boundary positions within one integer of their center. The special center 0 has neighbors within two integers (positions -2,-1,0,1,2).

Group centers into clusters by merging consecutive gaps of at most two, also merging gaps of three incident to center 0 when present. If 0 is absent but both -2 and 2 occur, merge these two centers across their gap four. There is at most one special cluster (the one containing 0 or the merged pair -2,2).

For a cluster of k ordinary centers with no special merge, the interval enclosing its neighbor positions has at most 2k+1 integers: center span at most 2(k-1), plus one at each end. A special cluster has at most 2k+3 integers. Indeed the center-0 gaps can add at most two in total, reduced by one if 0 is an endpoint, which then requires one additional endpoint padding; if 0 is the only center, the interval has length five. The alternative special gap four adds two to the ordinary span. Because distinct runs have contacts separated by at least two, these intervals can meet at most k+1 runs in the ordinary case and k+2 in the special case. Thus, writing c for the number of clusters and s for the special indicator, a<=|X|+c+s.

No two vertices in different near clusters are king adjacent. This holds along each arm by construction; across arms the only adjacency not involving (2,2) is between (3,2) and (2,3), which is precisely the extra merge. If Y is nonempty and X nonempty, every cluster has a Y-neighbor by connectedness of W. Each deep vertex neighbors at most one cluster, except (3,3), which can neighbor two (one per arm). But if the special cluster exists, all near-neighbors of (3,3) are in that cluster: its possible centers are -3,-2,0,2,3. Hence c+s<=|Y|+1. Therefore a<=m+1. If X is empty the bound is immediate. If Y is empty, W consists of a single cluster, so a<=m+1+s. Only a W containing (2,2), or both (3,2),(2,3), can be exceptional, and those vertices are pairwise king-adjacent; there is at most one such W among all components.

It remains to pay for b=1. By definition W then has an outer-boundary vertex but no neighboring run containing an extreme contact. If an outer-boundary deep vertex has no near-neighbor, it can be omitted from the cluster-neighbor count, improving c+s by one. Otherwise, an outer deep vertex neighboring X must lie at (M,3) or (3,N), because M,N>=4. Consider (M,3); its near-neighbor has x=M-1 or M and lies in row 2. Its cluster's enclosing interval reaches position M-1 or beyond. There cannot be a T contact at M-1, since that contact would be adjacent to this near-neighbor, giving a root-adjacent run, contrary to b=1. Therefore the enclosing interval may be clipped to end at M-2, losing at least one integer. Its earlier odd-length upper bound (2k+1 or 2k+3) is reduced by one, reducing the bound on distinct runs by one. The case (3,N) is symmetric. Finally if the chosen outer-boundary vertex is near, it is (M,2) or (2,N); the same clipping argument applies, and the interval extends even farther. Thus in every b=1 case a's bound improves by one, paying b. This completes the adjacency lemma and the contact-run inequality.

Since all M+N path edges are covered, M+N=|T|+r+2-e<=|S|+3. This proves the claimed lower bound, even if the original deleted set has additional unrooted components.

## 3. Sharp construction

Take the four core deleted vertices
```
(1,1), (2,2), (3,1), (1,3)
```
and extend their arms by deleting (x,1) for x=4,...,M and (1,y) for y=4,...,N-1. Empty ranges are allowed. There are exactly 4+(M-3)+(N-4)=M+N-3 vertices. The set is king-connected via (2,2) and reaches the outer boundary at (M,1). The contact positions 1 and 3 cover the first four edges on each arm; the extensions cover every remaining edge. Thus the dual characterization proves uniqueness. This is a simple explicit realization of the known upper-bound order; the new assertion here is the lower bound for the prescribed path.

## 4. Straight boundary strip theorem

Let the top row be y=0, x=0,...,n-1, and other rows y=1,...,m-1. The same dual condition says that row-1 contacts must cover the n-1 adjacent pairs, and used deletion components must meet the side or bottom boundary. For m=2, all row-1 contacts are rooted, and the minimum is exactly the vertex-cover number of the path on n vertices, floor(n/2).

For m>=3, let W be a rooted king-component of size w with some row-1 contacts. Its horizontal projection spans at most w consecutive integer columns. The path edges covered by those contacts number at most w+1. If W meets either side, the bound is at most w by truncation at that side. If W meets the bottom instead and covers w+1 edges, equality in the projection bound forces exactly one W vertex in each of w consecutive columns, with row-1 contacts at both endpoints and gaps at most two between successive contacts. Connectedness forces consecutive column vertices to be king adjacent; all have y<=2 because between two row-1 contacts at distance two the sole intermediate vertex has y<=2. Thus equality w+1 is impossible for m>=4 (bottom y>=3). Summing w over the components gives lower n-1; deleting every row-1 vertex except x=0 achieves this.

For m=3, a component with w+1 covered edges must have w>=3: the row-1 contacts at both ends and a distinct bottom vertex require at least three. Therefore the covered edges are at most 4w/3, giving k>=ceil(3(n-1)/4). Partition the n-1 top edges into consecutive groups of four and a remainder of 0..3. For each group with first edge [i,i+1], delete (i+1,1),(i+2,2),(i+3,1); these form a rooted king-component and cover all four edges. For the r leftover edges at the right end, delete their r right-hand row-1 vertices, reaching the right boundary. The total is 3 floor((n-1)/4)+r=ceil(3(n-1)/4), as desired.

## 5. Status

The run inequality and component adjacency lemma were checked on every subset of [1,4]^2 and 30,000 pseudorandom larger rectangles using [boundary_run_check.py](../sims/boundary_run_check.py); the proof above is analytic and does not rely on these finite tests. This establishes the exact conjectured value in the prescribed boundary-L subclass and the strip theorem, not the general square problem. Independent review and scoped priority pending. No original-solution count increment.
