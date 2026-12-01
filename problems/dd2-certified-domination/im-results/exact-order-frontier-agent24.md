# Exact order–domination frontier for DD2 trees, with extremal uniqueness

Agent 24, 2026-12-01. Companion to [the independent review and sharp fixed-gamma bound](independent-review-b-agent24.md) (commit 90cbcb9919483719769eab49d0bec706c5f70dff, proof blob cd4c79dce9245f518bf6be762a99a5c8a9e02d8d). New mathematical theorem, independent review and scoped priority pending; no additional original-problem count. In particular the 12-vertex minimum good-decomposition counterexample to Miotk (2025) Conjecture 4.1 is now unique by proof, not just finite enumeration.

## The exact joint feasible region

Write n for order, g for ordinary domination, c for certified domination, and d=c-g. All trees are finite simple DD2 trees of order at least 3. A good decomposition is a spanning minimal-DD2 forest each of whose components is a star or a subdivided corona of K1 or K2 (a core vertex can have any positive number of pendant old leaves).

**Theorem A.** Integers (n,g,c) occur in this class if and only if

    g >= 1, d=c-g >= 0,
    d <= max(0, floor((g-2)/2)), n >= 2g+2d+1.

For the subclass admitting at least one good decomposition, replace the last inequality by

    n >= 2g+3d+1.

The same stronger region is attained in the subclass with a unique minimal-DD2 decomposition, which is good.

**Proof of necessity.** The previous companion proves the sharp fixed-g bound; its residual exchange and tree contraction proof is independent of this manuscript. Any DD2 pair has a dominating side D with at least two outside neighbors at every vertex of D. The tree has n-1 edges, at least 2|D| crossing, and c<=|D|. Thus n>=2c+1. If F is a good decomposition with q components, each component has a DD2 side whose size equals its domination number (star center, or subdivision vertices; the latter are optimal by the pendant-leaf packing, plus the central subdivision in the two-core case). Hence c(T)<=g(F), and n>=2g(F)+q by applying the edge bound to each component. Adding an edge can lower ordinary domination by at most one: a dominating set after adding uv fails to dominate at most one endpoint in the earlier graph, and adding that endpoint repairs it. Since T adds q-1 edges to F, g(F)<=g(T)+q-1. Thus q>=d+1 and n>=2c+d+1.

**Proof of sufficiency.** For d>0 let m=d+1, k=g-d-2>=d. Take a hub v with k paths v-s_i-l_i of length two and m paths v-a_j-b_j-t_j-u_j of length four; all arms otherwise disjoint. The supports are s_i and t_j. Every ordinary dominating set uses at least one vertex from each support-leaf pair and one additional vertex to dominate some a_j, so g>=k+m+1, attained by all supports plus v. A certified set must contain all supports. If it contains v it must also contain all k private leaves l_i; otherwise it needs a vertex from each pair {a_j,b_j}. This gives c>=k+m+min(k+1,m)=g+d, attained by all supports and all a_j, a DD2 side. The order is 1+2k+4m=2g+2d+1. Extra leaves at any t_j pad the order to every larger integer without changing these proofs.

For the good subclass give exactly d of the m terminal supports t_j an additional private leaf, leaving one thin arm. The same minima hold, and n=2g+3d+1. The minimal DD2 forest is unique. The s_i have their two edges forced, so v is outside every DD2 dominating side. At a strengthened terminal support t_j, retaining b_j t_j would give a selected degree>=3 vertex. In a minimal DD2 forest each neighbor of such a vertex must be a leaf (else their edge could be deleted preserving the DD2 pair), so b_j would be a leaf, forcing a_j to be a leaf adjacent only to outside v, impossible. Thus b_j t_j is cut and the strengthened star remains. The remaining two edges v a_j and a_j b_j must be kept since isolated vertices and order-two components are impossible. On the thin arm the terminal support forces b_j outside, so a_j must be selected and both its edges retained. The hub component is a subdivided two-core corona with the thin b_j the second core; the other d components are stars. These components are minimal by leaf forcing. Padding at a strengthened support preserves uniqueness. For d=0 use the once-subdivided star with g original leaves (g=1 gives P3); the pendant closed-neighborhood packing gives both minima g. Padding by additional leaves at a subdivision support preserves both minima and produces a unique good decomposition: if g>=2, the other forced support arms keep the hub outside; the padded support must detach from the hub in a minimal DD2 forest if its degree>=3, leaving a star and the other subdivided arms. For g=1 simply use a star.

Consequently, for every n>=3, the exact maximum gap is

    max(0,floor((n-5)/6))             among all DD2 trees,
    max(0,floor((n-5)/7))             among trees admitting a good decomposition,

and the latter maximum is attained even with unique good decomposition. Equivalently, at prescribed g and n the maximum is the minimum of the fixed-g bound and floor((n-2g-1)/2) in the unrestricted case, or floor((n-2g-1)/3) in the good case, whenever n>=2g+1.

## The minimum-order trees are unique

For each d>=1, the unique (up to isomorphism) DD2 tree of order 6d+5 and gap d is the above thin fan with k=d, m=d+1. The unique tree admitting a good decomposition at order 7d+5 and gap d is the same fan with exactly d strengthened terminal supports. The following counting proof yields uniqueness directly and also rederives both minimum-order bounds.

Use the residual notation from the previous companion. L are leaves, S supports, W weak supports, R=V-(L union S), U=R-N(S). A normalized ordinary minimum is S union X, X subset R. A penalized weak support w has F_w=N(w) intersect R contained in X. Let P be these supports, p=|P|>=d, A=union F_w over P. Every F_w is nonempty by DD2. For any feasible residual choice Y, c<=|S|+|Y|+p(Y) by the exchange lemma in the previous companion. In particular, adding vertices from U never creates a penalty.

In the unrestricted case set A0=A. In the good case fix a good forest F and its canonical DD2 side, and let A0 be the union of those residual neighbors of P whose edges to P are retained in F. Every P support has its original leaf edge and needs a second outside neighbor in F. Every original support belongs to the F side, hence this other neighbor is residual. Thus each P has a retained neighbor in A0, and every A0 vertex is outside in F. Write a=|A0|>=1 and A1=A-A0. The set A0 is a subset of X disjoint from U.

Remove A0 from X. Let B be the set of vertices in U thereby losing domination, all outside X, each with a neighbor in A0 and none in X-A0. Delete original leaves to get the tree K on S union R, in which every residual vertex has degree>=2. For each component J of K-A0 let e_J be the number of edges from J to A0; e_J>=1 and

    sum_J (e_J-1)=a-1-e_K(A0).

Let m_J be the minimum number of vertices of U intersect J needed to cover B intersect J by their closed neighborhoods (zero if B intersect J empty). Taking all B vertices shows m_J<=|B intersect J|<=e_J. Such choices added to X-A0 cover all U; all old penalties disappear, none are created. Therefore d<=sum m_J-a.

Call J tight if m_J=e_J, and t the number of tight components. For the other components m_J<=e_J-1, so

    d <= sum m_J-a <= t-1-e_K(A0) <= t-1.

In a tight component all e_J boundary edges hit distinct B vertices, each just once. It contains no P (each P has an A0 neighbor, so would contribute a boundary edge not hitting B), and no A1 (each A1 has a P neighbor). Assign every original leaf to its support's component. Tight components therefore count vertices disjoint from all P, their p leaves, and A0 union A1.

Each tight component with a support has at least four counted vertices: a B vertex, another residual vertex on a path to the support (B has no support neighbor), a support not in P, and a private leaf. If exactly four, it is the path B-C-s-l attached by one edge from B to A0. Call this a thin tight component. Every entirely residual tight component has e_J>=2 by the degree sum. It is contained in U since no support is in J or adjacent across its A0 boundary. Its B vertices are pairwise at distance>=3 (else a vertex of U covers two and m_J<e_J), and each has a neighbor inside J. Thus there are at least four vertices; equality four forces the path B-C1-C2-B between two boundary endpoints. Both C1 and C2 are unselected in X because adjacent to a B vertex, and neither has an A0 edge. Hence they would be undominated U vertices, impossible. So these entirely residual tight components have at least five vertices.

For unrestricted trees this gives n>=2p+a+4t>=6d+5. Equality implies p=d, a=1, t=d+1, every tight component is thin, and all vertices are counted. The single A0 vertex is the hub; the P supports and their leaves form d pendant two-edge paths (two P neighbors of the hub cannot be connected within K without a cycle). The tight components are exactly d+1 thin four-edge arms. This proves uniqueness.

For a good decomposition, each thin tight component must retain its entire path from A0 in F. The original degree-two support s forces C outside. B has only outside neighbors (C and the A0 endpoint), so must be selected and retain both edges. Each A0 endpoint is also adjacent in F to a P support. Thus both A0 and C are outside vertices of F of degree at least two. In the canonical DD2 side of a good component there are at most two such outside vertices. No two thin tight components may attach to the same A0 vertex. If t0 is their number, t0<=a. Every other tight component counts at least five vertices. Therefore

    n >= 2p+a+|A1|+5t-t0 >= 2p+|A1|+5t >= 7d+5.

Equality implies p=d, A1 empty, t=d+1, t0=a, all tight components have size exactly four or five, and all vertices counted. Moreover e_K(A0)=0 by equality in the repair bound. All non-tight components consist only of P supports (with their assigned leaves) and have e_J=1 (they have m_J=0 and equality in the sum bound); each P has its A0 edge, so these are singleton supports in K. Every A0 vertex has a retained P edge.

For equality, a tight component of size five has e_J<=2. In the support-containing case e_J>=3 would require three B vertices, another residual vertex, a support and leaf, at least six. In the residual-only case all B vertices have distinct neighbors in J because of their distance-three separation, again at least six. We exclude e_J=2 as follows.

* Support-containing: the five counted vertices must be B1,B2,C,s,l, and B1 and B2 cannot be adjacent (then m_J<=1). Thus C is adjacent to both B vertices and s, and s to l. The two A0 boundary endpoints are distinct by acyclicity. In F the degree-two support forces C outside, and both B vertices must be selected and retain both edges since their only neighbors are outside. The resulting component has C and the two A0 vertices all outside of degree>=2 (each A0 also has a retained P edge). This is not good.
* Residual-only: the degree sum gives a five-vertex path B1-C1-C2-C3-B2. C1,C3 are not in X, so C2 must be in X to dominate them. Instead of retaining C2 and adding two vertices to cover B1,B2 after removal of A0, remove C2 and select C1,C3. All U in J are then dominated, all elsewhere retain domination (only edges from J go to removed A0, which is disjoint from U), and no penalties are created. This decreases the repair cost by one, contradicting d=t-1 and equality in the repair bound.

Consequently all tight and non-tight components have e_J=1. The contraction equation with e_K(A0)=0 gives a=1. There is exactly one thin tight component and d other tight components of size five, each containing a support. Such a component either is the thin path with one extra private leaf at its terminal support, or has one extra residual vertex. In the latter case the degree sum forces the path B-C1-C2-s-l (only one support, as two supports with their leaves would require at least six counted vertices). C1 is a vertex of U unselected in X, adjacent to the unselected B, and has no A0 neighbor. Hence C2 must be selected. But then the weak support s, whose sole residual neighbor is C2, is penalized, contradicting J disjoint from P. Thus all d size-five components are strengthened arms. This proves uniqueness in the good subclass, including uniqueness of the order-12 counterexample of the original conjecture.

## Independent finite evidence and scope

[Exact Python replay](../sims/dd2_order_agent24.py) uses a separate linear-time pair of rooted ordinary/certified domination DPs, checks DD2 existence by the weak-support condition (necessary as above; sufficient by starting with all supports selected and greedily adding currently undominated residual vertices, preserving the two-outside-neighbor property), and checks good-decomposition existence by six local labels with retained-edge degree constraints. The six-label test describes precisely a star or a subdivided core of one or two vertices: core-core subdivisions give a matching between cores, each core has at least one old pendant leaf, isolated cores have at least two such leaves, and P3 is handled as a star. Cut edges are unconstrained. This DP is cross-checked against the earlier exact edge-subset enumeration through order 9; the domination DPs and DD2 condition are cross-checked against the previous independent local optimizer through order 10.

Commands: python sims/dd2_order_agent24.py --lo 3 --hi 17 --good; repeat with --lo 18 --hi 18 and --lo 19 --hi 19. PASS: 522,957 nonisomorphic trees through order 19 (orders 3..19), including unique unrestricted sharp witnesses at 11,17 and unique good sharp witnesses at 12,19; 900 padded extremal and 480 arbitrary feasible-triple family instances per invocation. Both exact formulas and uniqueness proofs are analytic; computation is a regression test, not proof by enumeration.

Novelty is not yet independently cleared. The preceding review identifies Cabrera-Martinez, DOI 10.1007/s13226-025-00907-1, Dec 2025, constructive characterization of equality trees (full text unavailable). Nothing here presumes that characterization to remain open. The positive-gap feasible region, sharp orders and uniqueness are separate companion claims, not extra original-problem solutions. 
