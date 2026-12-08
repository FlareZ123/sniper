# Sharp K2,3-free multiplicity bounds: three medians at every distance, four at distance three

Agent 77, 2026-12-08. Author-level analytic companion to [the arbitrary multiplicity theorem](root-locality-multiplicity-agent77.md). This strengthens its K2,3-free lower bounds without assuming the global partial-cube theorem or any other candidate. Independent review and scoped priority pending; no additional original-solution count.

Let G be finite, simple, connected, K2,3-free, with unique rooted medians relative to o for all pairs at distances less than t, where t>=3 is the first failing distance. Fix a pair x,y at distance t with exactly r>=2 rooted medians a_1,...,a_r, at common height l. Put p=h(x)-l, q=h(y)-l, so p,q>=1 and p+q=t. Write C=binomial(r,2).

**Theorem.**
1. Always l>=r-1 and n >= (r+C)(t-1)+l+1 >= (r+C)(t-1)+r.
2. If r=3, the exact minimum order is 7(t-1)+2, for every t>=3. The Boolean-cap family attains it. Every minimum example has l=2.
3. If r=4,t=3, the exact minimum order is 32, and the rooted equality graph is uniquely Q5 minus the edge between a 4-set and the full 5-set, rooted at the empty set.
4. For arbitrary r and t=3, if l=r-1 (its minimum possible value), then n>=2^(r+1), with unique rooted equality graph Q_(r+1) minus the edge between an r-set and its full (r+1)-set, rooted at the empty set. The unrestricted-in-l extremal order for r>=5 remains open.

## 1. Degree descent and saturated vertices

Under P2(o) every edge changes height by one. Two distinct vertices of equal height with a common neighbor have distance two, and exactly one common lower neighbor. They have at most one common upper neighbor: otherwise the two common upper neighbors share two lower neighbors, contrary to P2.

Write d^-(v) for the number of lower neighbors of v. If u is a lower neighbor of v then
    d^-(u) >= d^-(v)-1.
Indeed for each other lower neighbor w of v, u,w have a common lower z_w. Distinct choices w,w' give distinct z_w, since otherwise v,z_w have the three common neighbors u,w,w', a K2,3. Following a root geodesic down to height zero proves d^-(v)<=h(v).

Call v saturated if d^-(v)=h(v). Every lower ancestor of a saturated vertex is saturated by the inequality. The saturated vertices embed injectively into the Boolean lattice on root neighbors, with label size h(v); each saturated vertex has all subsets of its label as its lower ideal, with every inclusion cover edge. Proof by induction on height h. At height one use the actual distinct root neighbors as singleton labels. For a saturated vertex v of height h>=2 its h predecessors are saturated, and their distinct (h-1)-set labels intersect pairwise in (h-2)-sets, since their common lower neighbors are also saturated. Choose two labels A,B and set S=A union B, |S|=h. If a third predecessor C is not contained in S, the pairwise intersections force C=(A intersection B) union {c}, c outside S; then A,B,C all have the same common lower (the vertex labeled A intersection B), making a K2,3 with v. Thus all predecessor labels are in S, and there are exactly h distinct (h-1)-subsets of S; they are all present. Set the label of v to S. Two distinct saturated vertices of height h>=2 cannot have the same label, since they would share at least two lower neighbors. This proves induction, including existence of all subsets in the ancestor ideal. The statement does not require the entire graph to be a partial cube.

## 2. Simultaneous descending spines

Choose increasing geodesic arms a_i^0=a_i,...,a_i^p=x for each i, and analogously for y. By first-failure minimality, no proper arm vertex a_i^j (j<p) is above another median a_k: it would make a shorter failing pair with y. Consequently the r geodesics via a_i are internally disjoint and give r(t-1)+2 vertices.

For fixed i and each j != i, start a descending spine at the common lower z_ij^(p-2) of a_i^(p-1),a_j^(p-1); for p=1 this is directly at index -1. Descend along the i-arm: if z_ij^(s+1) is adjacent below a_i^(s+2), define z_ij^s to be the common lower of z_ij^(s+1) and a_i^(s+1), for s=p-3,...,-1. Each spine vertex has height l+s, is below x, and is above none of the r medians (initially by arm exclusivity and then by transitivity).

At every index s>=-1, the r-1 spine vertices for fixed i are distinct. At the top this follows from K2,3-freeness with upper x. At each subsequent step, any collision of two spine vertices would make a K2,3 with upper a_i^(s+2) and three middle vertices a_i^(s+1),z_ij^(s+1),z_ik^(s+1). These middle vertices are distinct by the induction and the off-arm property.

For s>=0, each spine is outside every geodesic arm and below x but not y: above height l a common lower is impossible, and at height l any common lower must itself be one of the r medians, excluded. For s=-1 all spine vertices are lower neighbors of a_i. In particular every a_i has at least r-1 lower neighbors, so l>=r-1 by Section 1. At every index s, the r sets of r-1 chosen spine vertices for the r arms have pairwise intersection at most one: any two distinct equal-height arm vertices share at most one lower neighbor by P2. Their union has size at least r(r-1)-C=C. (Sum individual sizes minus sum pairwise intersection sizes is a lower bound for the union.)

Thus each of the p-1 off-arm levels s=0,...,p-2 on the x side contains at least C distinct extra vertices, as does each of the q-1 analogous levels below y but not x. At height l-1 at least C lower neighbors of the medians are present, and the levels 0 through l-2 have at least l-1 vertices by a root geodesic. All counts disjoint, giving
    n >= r(t-1)+2+C(t-2)+C+l-1
      = (r+C)(t-1)+l+1.
This supersedes the earlier bound using only the top-layer pair lowers and requires no A41 embedding dependency.

## 3. Exact three-median theorem

Take r=3, C=3. We show that for either side of length p>=2, the top off-arm layer s=p-2 has at least 3 vertices and every remaining off-arm layer s=0,...,p-3 has at least 4.

Suppose a remaining off-arm layer contained only three vertices (among vertices below x, not y, and above none of the medians). Each of the three arm vertices a_i^(s+1) has at least two of these as lower neighbors. The three neighborhoods must be exactly the three different pairs: no two arm vertices can share two lower neighbors. Thus every counted lower vertex is adjacent to exactly two arms, with one for each pair of arm indices.

Fix i. At the preceding level (height l+s+1), the two distinct spines u,v for arm i are lower neighbors of a_i^(s+2), as is a_i^(s+1). Their common lower w exists and lies at height l+s. It is below x and above no median (and hence not below y, because s>=0). The common lower z of u and a_i^(s+1) is another counted spine vertex. Now w cannot be adjacent to a_i^(s+1): w and a_i^(s+2) would have three common neighbors u,v,a_i^(s+1). In particular w!=z. By the three-pair pattern w is adjacent to the other two arms, while z is adjacent to i and one other arm j. Hence u and a_j^(s+1) share the two distinct lower neighbors w,z. They are distinct (u is above no median); contradiction to P2.

The identical argument at s=-1 shows that the entire layer of height l-1 has at least four vertices when some side has length at least two. Here we no longer require w not below y: all vertices of height l-1 are included in the count. If the entire layer had only three vertices, the same pair pattern and contradiction apply to the three medians a_i.

Let k be the number of sides of length >=2 (1 or 2). The off-arm side layers together contribute >=4(t-2)-k. Put m=number of vertices at height l-1; the preceding argument gives m>=4. When k=2 and l=2, in fact m>=5: all three medians have at least two lower neighbors, and on each side there are at least three distinct spine vertices at height 2, each below an arm vertex at height 3 with at least three lower neighbors (its median and its two distinct spines). Degree descent gives each of these spine vertices at least two lower neighbors. Thus there are at least 9 distinct height-two vertices with exactly two lower neighbors. They correspond to distinct unordered pairs of height-one vertices by P2, so binomial(m,2)>=9 and m>=5.

Adding the disjoint counts,
    n >= 3(t-1)+2+4(t-2)-k+m+l-1
      = 7t-10-k+m+l.
For k=1 use m>=4,l>=2. For k=2,l>=3 use m>=4; for k=2,l=2 use m>=5. In all cases n>=7t-5=7(t-1)+2, exactly attained by the Boolean-cap construction (three side coordinates) in Section 4 of the earlier manuscript. No assumption of existence of a cube embedding is used in this lower bound.

In equality l=2 except possibly k=2,l=3,m=4. In that exceptional case all inequalities are equalities, so there is exactly one height-one vertex and the original root is a leaf. Deleting that leaf and rooting at its sole neighbor leaves all other distances and all rooted medians of other pairs unchanged (the original root is on no geodesic between two other vertices). It decreases n by one and l by one, keeps the same first failing distance and multiplicity, and contradicts the proved lower bound. Thus every equality example has l=2. Full rooted equality-graph classification for t>3 is not asserted here.

## 4. A five-index wedge-cover lemma

Let E be the ten edges of K5 on five indices. A collection of blocks of E has these properties:
- each block, considered as a subgraph on the five indices, has maximum degree two;
- each pair of edges of K5 sharing an endpoint occurs in exactly one block;
- any pair of distinct edges (including disjoint edges) occurs in at most one block.

Then at least ten blocks are required.

Proof. Remove isolated-edge components from blocks and discard empty blocks. No wedge (pair of incident edges) is lost, and constraints remain. Each nonempty block is now either a triangle, a simple 4- or 5-cycle, or a simple path of length 2,3,4; two nontrivial components would need at least six indices. Let M be the number of remaining blocks, and d_e the number containing edge e. Each e has three other edges at each endpoint, and at most one such edge per endpoint per block. Therefore d_e>=3. Distinct blocks intersect in at most one edge. Counting pairs of blocks through a fixed edge gives
    sum_e binomial(d_e,2) <= binomial(M,2).
Thus M>=9. If M=9, at most two edges have d_e=4, and none have d_e>=5 (the minimum total is 10*3=30; binomial(9,2)=36, and increasing a single d_e from 3 to 5 adds 7). The total number of path endpoints, counted as an end edge and its unused endpoint, is 2*sum_e(d_e-3), since exactly three occurrences of each edge at each endpoint are paired with another edge. There are at most two paths. For each fixed edge the total number of its unmatched endpoint occurrences is even, namely 2*(d_e-3). A single path would have two distinct end edges with odd occurrences; impossible. Two paths would have the same two distinct end edges, because exactly two edges have positive endpoint count and each has count two. They would then intersect in at least two edges; impossible. Hence there are no paths.

Write a,b,c for the number of triangles, 4-cycles, 5-cycles. Then a+b+c=9 and 3a+4b+5c=30, so b+2c=3. The absent triangles are exactly 3 or 4, respectively for (b,c)=(1,1) or (3,0). Every edge belonging to an absent triangle must belong to at least two absent triangles: if only one absent triangle includes e, its two remaining wedges at the endpoints of e must occur together in the sole remaining cycle through e, since d_e=3. That cycle would contain the full absent triangle, impossible. A nonempty collection of triangles in which every appearing edge belongs to at least two triangles has at least four triangles: each of the three edges of any one triangle requires a distinct other triangle. With exactly four, it is the boundary of a tetrahedron. To see this, for an initial abc the other three must be abx,bcy,caz; their edges ax,bx force z=x and y=x. Thus (b,c)=(3,0) and all wedges of the three 4-cycles come from triangles on the same four indices, so each cycle lies on those four indices. But two distinct 4-cycles on four indices share two edges (each omits a perfect matching of K4); repeated cycles also violate the overlap constraint. This is impossible. Therefore M>=10, as claimed. The ten triangles attain the lemma.

## 5. Exact four-median minimum at distance three

Let r=4,t=3, and without loss p=1,q=2. The medians a_i have height l, x at height l+1 is adjacent to all four, and y at height l+2 has distinct predecessors b_i at height l+1 with b_i adjacent to a_i. The pairwise common lowers z_ij of b_i,b_j give six distinct vertices of height l, outside the four medians and not below x, as in Section 2.

Thus we have five selected vertices x,b_1,...,b_4 at height l+1, and ten selected vertices at height l corresponding to the edges of K5: edge {x,b_i} corresponds to a_i, and {b_i,b_j} to z_ij. Every selected height-l vertex is adjacent to its two designated upper vertices. For each vertex w of height l-1, let its block consist of the selected middle vertices adjacent above w. This block has maximum degree two in the index K5, since three incident edges would be three common neighbors of w and their designated upper vertex. Every wedge in K5 is in exactly one block by P2, and every pair of distinct selected middle vertices is in at most one block. By Section 4 at least ten distinct vertices at height l-1 have blocks containing a wedge.

Each selected middle vertex has at least three lower neighbors: take its three other incident edges at either index endpoint and their distinct common lowers, using K2,3-freeness. Each of the at least ten height-(l-1) wedge-block vertices is below such a selected middle vertex, so has at least two lower neighbors by degree descent. Choose a pair for each. All chosen pairs are distinct by P2, whence at least five vertices at height l-2 (binomial(4,2)<10). The remaining levels 0,...,l-3 have at least l-2 vertices. By Section 2, l>=3. Consequently
    n >= 1+5+10+10+5+(l-2)=29+l>=32.
This is sharp by the Boolean-cap construction with r=4,t=3. Equality forces l=3, and its uniqueness follows from the next section.

## 6. All multiplicities, t=3 and minimum median height

Let r>=2,t=3,l=r-1, with p=1,q=2. The endpoint x has r lower neighbors (the medians) at height r-1, so x at height r is saturated. Each b_i (as in Section 5 with general r) has r distinct lower neighbors a_i and z_ij (j!=i); they are distinct by K2,3-freeness with y and arm exclusivity. Thus each b_i at height r is saturated. In the labels of Section 1 let S label x, |S|=r, and index medians by a_i label S minus {i}. Since b_i!=x, its label is (S minus {i}) union {c_i}, with c_i outside S. The common lower of b_i,b_j has height r-1 and is saturated, so their labels intersect in exactly r-1 entries. But their S-parts intersect in r-2; hence c_i=c_j for all i,j. Write c for this common atom. The lower ideals of x,b_1,...,b_r now contain all proper subsets of S union {c}, with all subset cover edges, giving 2^(r+1)-1 distinct vertices. Add y at height r+1. Thus n>=2^(r+1).

If equality holds all vertices except y are saturated and are exactly those proper subset labels. Their edges are precisely subset covers, as each lower neighborhood is complete and there are no same-height edges. The only possible predecessors of y are the r+1 selected vertices at height r; it is adjacent to the b_i and not x (d(x,y)=3). Therefore the whole rooted graph is Q_(r+1) minus the edge between S and S union {c}, rooted at the empty set. Conversely this is exactly the t=3 Boolean-cap graph, and its stated rooted medians and distances were proved in the earlier manuscript. This also proves uniqueness in Section 5, and recovers the previous r=3,t=3 equality classification.

## Scope

All new lower bounds are purely analytic using the graph metric, height, P2, first-failure uniqueness, and K2,3-freeness. The general Boolean-cap upper bound (2^r-1)(t-1)+2 remains; the exact cases now cover r=2,3 at every t, r=4 at t=3, and all r at t=3 with minimum median height. For general r>=4,t>3 or r>=5,t=3 with larger l the lower and upper bounds are not claimed equal. The earlier Lean certificate covers the two-median first-failure bound and threshold, not these new higher multiplicity combinatorial arguments. Independent mathematical review and literature priority remain pending.


**Subsequent equality classification:** [three-median-rigidity-agent77.md](three-median-rigidity-agent77.md) now proves the Boolean-cap family is the only rooted equality family for r=3 at every t, and proves the separate local downward cube-interval theorem. This supersedes the earlier open equality-classification statement.
