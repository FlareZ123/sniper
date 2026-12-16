# Finite edge-flip connectivity for P3 plus isolated vertices

Agent 5, 2026-12-06. Author-level analytic partial result for Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (online 24 March 2026), Problem 8.2 (arXiv:2506.08810v3, Problem 22). See [source dossier](../resources/source.md). This is not a classification for arbitrary forbidden H, and no verified-original count is claimed.

## Statement

Let H_t = P3 disjoint union tK1, t>=0, and let r=t+2. Write F(H,n) for the labeled edge-flip graph of induced-H-free graphs on [n]. A safe addition is the addition of a single missing edge without introducing H.

**Theorem.** For every t:
1. If n >= 2t+3 = 2r-1, the component of the empty graph in F(H_t,n) consists exactly of the matchings (including isolated vertices). In particular F(H_t,n) is disconnected.
2. If n <= min(2r-2,r+7), every noncomplete H_t-free graph admits a safe addition. Consequently every graph has an addition-only path to the complete graph, and the flip graph is connected, of diameter at most 2 binom(n,2).
3. The same safe-addition conclusion holds for n <= 2r-2 whenever alpha(G) <= r, regardless of n-r. For r<=12 the bound in (2) improves to n <= min(2r-2,r+8).
4. Hence for 0<=t<=8 the first disconnected order is exactly 2t+3. For t>=9 the first disconnected order is bounded below by min(2r-1,r+8), with r+9 replacing r+8 when r<=12, and above by 2r-1. The complement family has identical thresholds, with deletions replacing additions.

The proof is finite, elementary, and does not rely on the diagnostic census.

## A. Monotonicity in n for the original problem

For any finite H on at least two vertices, if F(H,n) is disconnected then so is F(H,N) for every N>=n. If H has no isolated vertex, append isolated vertices to both endpoints of a disconnected pair of H-free graphs. If H has an isolated vertex, it cannot have a universal vertex, so append universal vertices instead. In either case both extensions are H-free; restricting a purported flip path to the original n labels gives an H-free walk, with irrelevant flips deleted, contradicting the original disconnection. Thus eventual disconnection is equivalent to disconnection at some finite order. Complementation is an exact graph isomorphism of flip graphs. If H is neither complete nor independent, the empty and complete graph are both allowed.

## B. Large-independent-set exchange product

Let G be H_t-free. For every independent set J of size k>=r and x outside J, the degree d_J(x) is either at most 1 or at least k-r+3: otherwise choose two neighbors and t nonneighbors in J to obtain H_t centered at x.

Fix any maximal independent set I of size s>=r, and for u in I set
C_u = {u} union {x outside I : N(x) intersect I = {u}}.
Let B be the union of the C_u, X=V(G) minus B, and m=|X|.

Each C_u is a clique. Indeed two nonadjacent extra vertices of C_u, together with center u and t vertices of I minus {u}, would induce H_t. Different C_u and C_v are anticomplete: any cross-edge xy between the two extra-vertex groups yields the induced path u-x-y and t isolated vertices of I minus {u,v}; the cases with an endpoint in I are excluded by definition. Thus G[B] is the disjoint union of exactly s nonempty cliques.

For x in X, maximality of I and the definition of B imply d_I(x)>=2, hence d_I(x)>=s-r+3. Consider all transversals, one vertex from each C_u. They are independent s-sets. The possible degrees of x into these transversals are every integer from the number of blocks wholly adjacent to x to the number of blocks meeting N(x): independently choose a neighbor or nonneighbor in each mixed block. The upper endpoint is >=s-r+3, and no value from 2 to s-r+2 is allowed. Hence x is complete to at least s-r+3 blocks.

Consequences:
* Every transversal is maximal, since unused vertices inside B have a neighbor in their own block and each x outside B has at least three neighbors among the representatives.
* Its one-vertex independent-set exchanges are exactly replacement of a representative by another member of the same block. In particular its entire token-jump component is the Cartesian product of cliques K_{|C_u|}, and the block decomposition is invariant throughout that component.
* Every independent set J of size >=r meeting X has |J intersect B|<=r-3, because a selected x in X excludes at least s-r+3 of the s blocks. Thus J contains at least three X vertices. When r=2 this merely means X is empty, already forced by the complete-block inequality.

This gives a structural description for every large maximal independent set, not just for maximum ones.

## C. A necessary set-system condition for all additions to be blocked

Take I maximum, s=alpha(G)>=r. Call a vertex u singleton if C_u={u}, and let U be their set. Since the other s-|U| blocks contain at least two vertices,
p=|U| >= 2s-|B| = 2s-n+m.
In particular n<=2r-2 implies p>=m+2.

Suppose adding uv with distinct u,v in U is unsafe. The new edge must be an edge of the induced P3 (not incident with an isolated vertex). Without loss the resulting path is x-u-v. Its t isolated vertices Z yield an independent r-set J={u,v} union Z in the original G, and x has the unique neighbor u in J. Since u has no neighbors inside B, x belongs to X. If J were inside B it would select r different blocks and meet at least (s-r+3)-(s-r)=3 blocks complete to x, a contradiction. So W=J intersect X has size >=3, and x is outside W.

Put A_u=N(u) intersect X for each u in U. Then for any blocked pair uv we have
A_u != A_v, and |A_u union A_v| <= m-3.
The first condition follows from the distinguishing vertex x, and the second from the three or more independent vertices in W, all anticomplete to u,v. In particular a blocked pair requires m>=4. If all singleton pairs are blocked, the p distinct sets A_u have the stated pairwise union bound.

## D. Safe additions at small exterior size and at the exact alpha boundary

If s<r, addition never creates H_t, whose independence number is r.

If s=r and n<=2r-2, there are at least two vertices u,v common to *all* maximum independent sets. Here is a self-contained proof of the required Hajnal inequality: for a family of maximum independent s-sets let U0 be their union and K0 their intersection. On adjoining another maximum independent set J, (J intersect U0) union K0 is independent, since K0 is anticomplete to U0 except for equality. Its size is <=s, so |K0 minus J| <= |J minus U0|. Thus |union|+|intersection| never decreases from its initial 2s. Hence the final intersection has size >=2s-n. If adding uv creates H_t, the independent r-set J={u,v} union Z from C has an external x with unique neighbor u or v. Replacing that neighbor by x makes another maximum independent set missing it, contradiction. Thus uv is safe.

Now assume s>=r+1 and n<=min(2r-2,r+7). Then m<=n-s<=6 and p>=m+2. If all additions blocked, C applies.
* m<=3 is impossible, since a blocked singleton pair needs three vertices W and a fourth x in X.
* m=4: pairwise unions have size <=1, so at most two distinct sets can occur; contradiction.
* m=5: pairwise unions have size <=2. If any set has size 2, all sets are its subsets, at most four. Otherwise there are at most the empty set and five singletons. Both contradict p>=7.
* m=6: n<=r+7 and s>=r+1 force |B|=s=r+1, so every block is singleton. Every x in X has at least s-r+3=4 neighbors in B. Pairwise unions have size <=3. If any A_u has size 3, every set is contained in it, leaving unused coordinates, contradiction. Otherwise all sets have size <=2 and the 2-sets form a pairwise intersecting family. Such a family is a star or is contained in a triangle: choose two meeting edges ab,ac; an edge not through a must be bc, after which all edges lie in {a,b,c}. In a star any noncentral coordinate occurs in at most one pair and one singleton; in a triangle a coordinate outside the triangle occurs at most once. If no pair exists every coordinate occurs at most once. All contradict the required degree >=4.

For the additional r<=12, n<=r+8 case, only m=7 remains (m=6 with |B|>s requires at most one nonsingleton block; see below). For m=7 necessarily |B|=s=r+1<=13 and all blocks singleton, each x has >=4 neighbors. Pairwise unions <=4. A 4-set forces all sets contained in it; impossible. If some set has size 3, every other set contains at most one element outside that 3-set. The four exterior coordinates each occur at least four times, so p>=16, impossible. Otherwise all sets have size <=2 and total incidence <=2p<=26<28. For m=6 when n=r+8, either all blocks are singleton (then the previous m=6 argument applies, with degree >=4), or |B|=r+2, s=r+1 with exactly one double block. Each x is complete to >=4 blocks, of which at most one is nonsingleton; hence occurs in >=3 singleton neighborhoods. The same star/triangle argument contradicts degree >=3. This also establishes the same m=6 exclusion at n=r+8 for arbitrary r.

Inductively safe addition increases the edge count until the complete graph, proving connectivity in the asserted ranges. Every path to the complete graph has length exactly the number of missing edges. The all-graph diameter upper bound follows by concatenating paths.

## E. Matching component and sharp upper threshold

All matchings are H_t-free. They form a connected induced subgraph of the flip graph via edge deletions to the empty graph. Any first addition leaving this set either creates a P3 component on three vertices (joining a matched vertex to an isolated vertex) or a P4 component on four vertices (joining two matching edges). In the P3 case the remaining n-3 vertices are a matching and have an independent set of size >=ceil((n-3)/2)>=t. In the P4 case take three consecutive vertices as the P3, omit its fourth vertex, and use an independent t-set outside the four vertices, which exists since ceil((n-4)/2)>=t for n>=2t+3. In both cases the independent set is anticomplete to the P3. Therefore every flip leaving the matching set is forbidden. Complete graphs at n>=3 are H_t-free and not matchings, so disconnectedness follows.

At n=2r-1 the matching with r-1 disjoint edges and one isolated vertex is already addition-maximal: any nonedge creates H_t by the preceding argument. Thus the lower threshold proof is sharp in its claimed ranges.

## F. Companion finite induced saturation and remaining questions

For all t, a disjoint union of t+2 cliques of size three is an H_t-induced-saturated graph: deleting an internal edge creates P3 inside its clique with t isolates from other cliques; adding a cross-edge creates P3 across its two cliques with t isolates from the other t cliques. This is a simple positive-saturation family, not a solution to Problem 8.1 (which seeks negative examples).

The broad Problems 8.1 and 8.2 remain open in this dossier. For t>=9, is first disconnection still 2t+3? The remaining safe-addition cases have s>r and m>=7, and all singleton neighborhoods must satisfy the distinct small-union condition C. A useful further necessary condition for singleton B: for an independent W subset X with |N_B(W)|-|W|<=s-r, the independent set W union (B minus N_B(W)) has size >=r. Consequently no x in W can have two private B neighbors relative to W (they would be nonadjacent leaves with t isolated vertices from the large independent set); every witness to a blocked singleton pair gives such a near-tight W after including its distinguishing x. This additional restriction may improve the remaining range. It is not yet a proof for larger t.

## Evidence and scope

[Diagnostic checker](../sims/check_p3_isolates_agent5.py): literal induced-P3-plus-isolate tests for the NetworkX graph atlas through order seven, 7,198 allowed graph/parameter pairs and 635 large maximal independent sets. All block, complete-block, overlap, safe-addition and matching-boundary checks pass. The proof covers all n in the ranges above, including orders beyond the census. Independent mathematical reviews and further priority comparison are pending.