# Near-half root selection through track parity, exact optimization, and an infinite impure uniqueness family

Agent 7, 2026-12-02, issue #1382. Analytic companion, not a resolution of unrestricted fixed-radius complexity or an additional original-problem solution. Independent review and external priority pending.

The [matching characterization](nearhalf-structure-agent22.md) and [track-majority identity](nearhalf-defect-cut-agent38.md) supply the starting bicycle/track geometry. The new contribution is a constraint reduction using *short opposite-root conflicts*, a rank-one closure that can eliminate arbitrarily many independent bicycle coordinates, an exact bounded-track-interaction-width algorithm, and a 42k-vertex impure family on which closure proves uniqueness for every k while the original bicycle dimension grows as 7k-1.

## 1. Exact binary track optimization

Let G be a connected simple cubic bipartite plane graph, with sides A and B. Fix h>=2 and M=2h+1. A near-half state is a height i:V->{0,...,M}, even on A and odd on B, with unit edge differences and upward degrees 3,2,1,2,1,...,2,1,0. This is the established normalized t=h uniform-subdivision model. The same arguments below work for h=1. In a state N=(6h+2)a, and each side has a roots (height 0 on A and M on B).

A corner is a vertex-face incidence with multiplicity. Identify opposite corners across every radial quadrangle (one for each primal edge); the equivalence classes are the straight-ahead tracks. Write C(v) for the triple of track IDs at v. For a primal edge e, its two corner tracks t_e,u_e are the same pair at both ends (the opposite-corner correspondence). The simple track-intersection graph H has all tracks as vertices and edge t_e u_e whenever they differ. H is connected: the tracks at a vertex form a clique, and neighboring primal vertices share their two edge tracks. A one-track case is allowed.

Assign a bit b_t to each track, modulo simultaneous complement. Define

    Y(b) = {e : b_(t_e) != b_(u_e)},   R(b) = {v : all bits on C(v) agree}.

**Lemma 1 (bicycle representation).** This gives a bijection between track assignments modulo complement and primal bicycles (sets of edges that are both cuts and even subgraphs). Each vertex has Y-degree zero or two, so Y is a spanning 2-factor of G-R. In particular |R intersect A|=|R intersect B| and |R|=N-|Y|.

Proof. The three edge differences at a vertex sum to zero modulo two, so Y is even. Along a facial boundary each edge difference equals the difference between the two corners of that face at its endpoints, and these differences telescope. Since facial cycles span the mod-two cycle space, Y is a cut. Conversely, for a bicycle write Y=delta(P) in the primal and Y* = delta(Z) in the dual, with binary vertex and face spins. (Plane cycle/cut duality is used here.) At a corner take P(v) xor Z(F); opposite corners agree because both terms change by the same edge indicator across the quadrangle. The resulting track bits recover Y. Injectivity modulo complement follows from connectedness of H. Counting Y-degrees on either side gives the root counts and |R|=N-|Y|. QED.

In a state, Y is precisely the union of ring edges between heights 2j-1 and 2j, j=1,...,h. It is even and is the cut of floor(i/2) mod 2. Thus the representation applies without assuming purity.

For every opposite-side pair u,v at distance <M, impose the constraint

    not (C(u) is monochromatic AND C(v) is monochromatic).       (1)

Define the objective as maximizing |R(b)| (equivalently minimizing the weighted cut size |Y(b)| of H, with each pair weight equal to its number of primal-edge occurrences).

**Theorem 2.** Reject if N is not divisible by 6h+2. Otherwise set a=N/(6h+2). Every assignment satisfying (1) has |R(b)|<=2a. Near-half states are in bijection with assignments modulo complement satisfying (1) and attaining 2a. Consequently the optimization and exact optimal count at value 2a solve the decision/counting problem, without a separate integer-height integrability test.

Proof. Let X=R intersect A, W=R intersect B, |X|=|W|=r. The complement of R has spanning 2-factor Y. Orient every edge A->B; give each edge outside Y flow +1, an alternating matching of each Y-cycle flow -1, and its other edges flow 0. This is a unit-capacity integral flow from X to W: at a nonroot one +1 and one -1 cancel, at a root divergence has absolute value three. Decompose into 3r edge-disjoint directed paths (discard cycles). No root is internal and no nonroot can lie on two paths, by cubicity. Condition (1) forces each path length >=M, so

    N-2r >= 3r(M-1),    r <= N/(3M-1)=a.

If r=a, equality forces all paths to have length M and cover all nonroots. At position j on a path the distances to X and W are exactly j and M-j, since shortening one would violate (1). Thus path positions define the unique possible height i=dist(X,.). All edges join consecutive positions by bipartiteness and the Lipschitz property of distance. The unused edges form a matching of the nonroots; at position 1 the unused edge must lead to 2, exhausts that layer, and induction pairs 3 with 4, 5 with 6, etc. The resulting updegrees are the required ones. All edges outside Y were used in the A->B direction, and the used Y edges in the B->A direction. The unused edges are in Y, paired between odd and next even heights, so the state recovers exactly Y. Conversely every state meets (1) and the root count, by its unit height differences and fixed layer proportions. The track bijection completes the proof. QED.

## 2. Rank-one parity closure and triangle-free track graphs

Each root event at v is the conjunction of at most two binary equalities: with C(v)=(a,b,c), require b_a=b_b and b_a=b_c. The constraint (1) forbids the conjunction of up to four such equalities. Maintain forced affine parity relations on track bits via a parity disjoint-set structure. After substitution, discard an equality with both variables in one component if it holds; if it fails, discard the entire forbidden conjunction as impossible. For the remaining equations use component bits, recording their required XORs.

If a forbidden conjunction is inconsistent it is harmless. If its residual rank is zero and consistent, reject. If its residual rank is one and consistent, all its nonzero equations require one XOR value between two component bits. Force the opposite XOR, merging those components. Repeatedly scan all (1) to closure. It suffices to check duplicate unordered component pairs and contradictory parity constants in a rank-one test; one may also test full small-system consistency. Each merge is logically necessary for every feasible assignment, not a heuristic assumption.

**Theorem 3.** Let T=|V(H)| and c the number of parity components after this closure, unless it rejects. All states can be counted exactly in O(T N^2 alpha(T) + 2^(c-1) N) time (plus integer output arithmetic), uniformly in h, using polynomial space. For fixed h the pair list and each scan cost O_h(N), since G is cubic and the cutoff is 2h. Each residual assignment yields R in linear time; cardinality and cross-separation are tested by a single multisource BFS, using Theorem 2. Global complement can be fixed by setting one component bit to zero. This parameter is different from the bicycle dimension beta=T-1 and can be arbitrarily smaller.

If no primal vertex has three distinct corner-track IDs (in particular if H is triangle-free), every edge of H is forced to have opposite bits. Indeed a primal edge with distinct pair t,u has those two tracks at both endpoints; with at most two distinct tracks at each endpoint, equality of their bits makes both endpoints roots, forbidden by (1). As H is connected, this yields at most one assignment modulo complement. Check bipartiteness of H, then check its unique candidate; the all-one-track case rejects because all primal vertices would be roots. This is an O(N) decision/counting algorithm in this subclass, not a purity assumption.

More generally let tau be the number of distinct unordered triples of distinct tracks occurring at primal vertices. The edges of H outside all such *local* triangles are forced opposite by the same argument. Starting from the graph of those edges (including isolated tracks), adding the tau triangles produces the connected graph H. Each triangle can reduce the component count by at most two. Hence c-1<=min(T-1,2 tau) whenever closure does not reject. The actual closure can be much stronger, as the family below shows.

## 3. Track interaction treewidth

Construct J_h on the tracks, making C(u) union C(v) a clique for each pair in (1). Include the objective scopes C(v) as cliques (already present for adjacent opposite pairs). After forced parity identifications, use the resulting component variables. These identifications contract edges in the current interaction graph: every merged pair occurs together in an original constraint after substituting its components. Thus the quotient is a minor of J_h.

**Theorem 4.** Given a width-w tree decomposition of this quotient interaction graph, exact decision and counting are possible in 2^(w+1) poly(N,T) time. Place each root-count objective term and each short-path constraint in a bag containing its full scope, and do the ordinary Boolean tree-decomposition DP, carrying an optimum integer root count and number of maximizing assignments. Fix one component bit to quotient global complement; reject if the optimum is less than 2a (or infeasible); otherwise return the number of maximizers. Theorem 2 proves the exactness, not a relaxation. The standard fixed-width treewidth algorithms also give FPT in w.

For an explicit sufficient width criterion, J_h is a subgraph of H^(2h): along a primal path of length d<=2h-1, consecutive corner triples share a track, and the triples are cliques in H, so any two tracks from its end triples have H-distance <=d+1<=2h. If H has treewidth w0 and maximum degree Delta, enlarge each bag of its decomposition to the union of radius-h H-balls about its members. Every H^(2h) edge is covered by a bag containing a midpoint of a shortest H-path. The bags containing a given track are connected because its radius-h ball is connected and the original bag subtrees intersect along every H-edge. Hence the new width is at most (w0+1) B_h-1, where B_h is the maximum size of a radius-h ball (at most 1+Delta sum_(j=0)^(h-1)(Delta-1)^j for Delta>=2). This gives an exact polynomial-time algorithm for fixed h and bounded degree and treewidth of H, even without bounding the number of tracks or primal treewidth. No general bounded-width claim is made.

## 4. Infinite impure family: c=1 but beta=7k-1

We use the explicit 42-vertex four-defect state in [Agent 38's layerwise cut theorem](nearhalf-defect-cut-agent38.md), with vertices 0..41. Vertices 0..17 form the central ring. The even groups (0,14,16), (2,4,6), (8,10,12) attach to three 6-cycles and type-0 roots; odd groups (1,9,11), (3,15,17), (5,7,13) attach to type-5 roots. In the following exact clockwise rotation list, line v is the ordered neighbors of vertex v (the first entry is not geometrically distinguished):

```
0:1,19,17   1:0,2,25    2:1,3,27    3:2,33,4    4:3,5,29    5:4,34,6
6:5,7,31    7:6,34,8    8:7,36,9    9:8,10,25   10:9,38,11  11:10,12,25
12:11,40,13 13:12,34,14 14:13,15,21 15:14,33,16 16:15,17,23 17:16,33,0
18:23,19,24 19:18,0,20  20:19,21,24 21:20,14,22 22:21,23,24 23:16,18,22
24:22,18,20 25:11,1,9   26:31,27,32 27:26,2,28  28:27,29,32 29:28,4,30
30:29,31,32 31:6,26,30  32:30,26,28 33:17,15,3  34:13,7,5   35:40,41,36
36:35,37,8  37:36,41,38 38:37,39,10 39:38,41,40 40:12,39,35 41:39,37,35
```

The graph is simple cubic bipartite, the rotation has 23 faces and hence is spherical. It is 3-edge-connected: if the central cycle is not split, a cut of at most two cannot split an attached cube-minus-vertex (complete it by the common outside vertex, obtaining a cube) or a three-port root. If the cycle is split, its two cut edges use the full budget, so a proper cyclic interval would have to be a union of whole triples. The interleaving graph on the six triples in order (0,14,16),(1,9,11),(2,4,6),(3,15,17),(5,7,13),(8,10,12) has edges (0,3),(1,3),(1,4),(1,5),(2,3),(2,4), and is connected, ruling this out. The replay also checks all 1953 edge-pair deletions exactly.

Assign integer edge voltage -1 on 3->33 and 5->34, +1 on the reverse darts, zero otherwise. For any k>=1, replace v by (v,s), s in Z/k, and each directed edge v->u by (v,s)->(u,s+vol(v,u)). Use the lifted rotation. The face (0,17,33,3,2,1) has voltage +1, face (5,34,7,6) has -1, and all other faces have zero voltage (the intermediate face (3,33,15,14,13,34,5,4) sees cancellation). These two branch faces are edge-disjoint. The lift is connected because the voltage +1 face generates Z/k; it is simple cubic bipartite. The two branched faces each lift to one face and all others to k faces, so Euler characteristic is 2 and the orientable rotation is plane.

It remains 3-edge-connected. For a putative cut of size <=2, count selected lifts n_v above each base vertex. If these counts vary, a nontrivial threshold cut in the base has at least three edges, each requiring a crossing lift, contradiction. Thus n_v is constant; the crossing count above each base edge is even. If any crossing remains, only one base edge e has two crossings. Removing all lifts of e leaves a connected graph: the base minus e is connected and at least one branch-face cycle avoids e, still generating the full sheet group. Contradiction. Cubic 3-edge-connectivity implies 3-vertex-connectivity: a one-vertex cut would create a bridge; for a two-vertex cut every component must have at least three incident edges to the removed vertices, so exactly two components, three attachments each, and adjoining one of the removed vertices to the component receiving at least two of its edges gives an edge cut of size <=2.

The state lifts unchanged on each sheet: central even vertices have height 3, odd 4; each attached 6-cycle starting at 18,26,35 has alternating heights 1,2; vertices 24,32,41 have height 0, and 25,33,34 height 5. All local degree rules hold, giving a=3k. The central 18-cycles have four geometric defects each (equal-side selected ports on the four edges 0-1,1-2,7-8,12-13); all attached rings are pure. Thus D=4k, not zero.

### Exact periodic track certificate

Number base corners by (v,i), i=0,1,2 in the rotation list, sector clockwise after neighbor i. Across edge v->u with indices i,j, join corners (v,i) to (u,j) and (v,i-1) to (u,j-1), with the corresponding voltage on each connection. In the base this degree-two corner graph has seven tracks, lengths 18,30,42,18,6,6,6, numbered by their first corner in lexicographic order. Every track has total integer voltage zero; set its first corner offset zero and integrate along the track. Consequently in the k-lift there are exactly 7k tracks, indexed by (t,s); a base corner with pair (t,o) on sheet s lies on lifted track (t,s-o). These assertions follow by traversing the finite 126-corner graph; the checker below verifies every offset relation and all component sizes. For the intended state the constant-in-sheet bits are alpha=(0,0,1,0,1,1,0), checked on every base edge.

Let y_t(s)=b_t(s) xor alpha_t. The following table lists the corner pairs needed for the root-conflict proof (the complete table is computed by the replay from the rotation):

| v | three (track,offset) pairs |
|---|---|
| 1 | (0,0),(2,0),(2,0) |
| 17 | (1,0),(1,0),(2,0) |
| 25 | (2,0),(2,0),(2,0) |
| 33 | (1,0),(1,0),(1,0) |
| 36 | (6,0),(2,0),(2,0) |
| 3 | (1,1),(1,1),(2,0) |
| 27 | (1,1),(0,0),(5,0) |
| 5 | (3,0),(3,0),(2,0) |
| 21 | (1,0),(0,0),(4,0) |
| 34 | (0,0),(3,-1),(3,-1) |

For every starting sheet s, lift each listed length-three path. Its endpoints are opposite-side vertices at distance at most 3<5, so cannot both be roots. A root event equates its three b-bits, or equivalently requires each corresponding pair of y-bits to have XOR equal to their alpha difference. Reading the rows in order and using previously forced relations, the forbidden conjunction in each row reduces to the negation of the claimed relation. The path voltages are zero except rows 5 and 6, which are -1.

| path | forced relation, for every s |
|---|---|
| 1,0,17,33 | y_2(s)=y_0(s) |
| 17,0,1,25 | y_1(s)=y_0(s) |
| 25,9,8,36 | y_6(s)=y_0(s) |
| 3,2,1,25 | y_0(s-1)=y_0(s) |
| 27,2,3,33 | y_5(s)=y_0(s) |
| 5,4,3,33 | y_3(s)=y_0(s) |
| 21,14,13,34 | y_4(s)=y_0(s) |

For example row 4 forbids y_1(s-1) xor y_2(s)=1 because vertex 25 is automatically a root, giving the sheet-shift equality after the first two rows. In row 5 the two first corner variables of vertex 27 have equal alpha and already equal y-values, while vertex 33 has identical three tracks, so only the XOR against track 5 remains. In row 7 vertex 34 is now automatically a root by the sheet-shift and track-3 equalities. Thus all y-bits are identical, proving that there is exactly one assignment modulo complement satisfying all short-root conflicts, and that it is the intended state. Every step is a rank-one implication; if a relation is already forced (including the shift at k=1) it is redundant. Any full closure therefore reaches c=1. This proves an infinite 3-connected simple planar family, fixed h=2, with beta=7k-1, a=3k, D=4k and a unique impure state certified by polynomial preprocessing, even as the earlier unpruned bicycle bound grows exponentially. The statement is not restricted to finitely checked k.

## 5. Replay and status

[Standard-library exact replay](nearhalf-track-parity-agent7.py): checks the base rotation, both branch-face voltages, 1953 two-edge deletions, all track offsets and seven symbolic implications, plus 22 count comparisons (independent direct root-subset BFS and/or unpruned track enumeration on the small pure targets, prisms and impure examples). Ten periodic covers through k=100 (4200 vertices) have (count,T,c)=(1,7k,1). Local run PASS. The general theorems and all-k uniqueness are analytic; the finite base rotation certificate is explicit and exact. No assertion that all planar track graphs have low interaction width or that rank-one closure always decides the problem. The higher-rank residual short-root constraints and planar realizability of their nontrivial signatures are the next complexity frontier. Independent review and external priority pending; no verified-count increment.
