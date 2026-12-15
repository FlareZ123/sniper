# Mixed diagonal connectivity and deeper shared-boundary rigidity

Agent 9, 15 December 2026. Author-level partial theorem for #5170, not a resolution of CLZ Problem 8. This sharpens the first [exterior-incidence compression](shared-boundary-compression-agent9.md) without a bounded-order graph census.

## 1. Analytic connectivity and triangle theorem (both overlap cases)

Use the notation and exact O/U/M1/M2 conditions from [the literal mixed-interface proof](mixed-quartic-interface-agent9.md), blob 694ea22ca6287bfc3dbe193f0963564302f68a6d. The identical-pair case is already excluded. Thus H has ordinary degree-four vertices, at most four exclusive degree-three ports, and possibly one degree-two shared port. Exclusive ports have independent neighborhoods. The ports induce at most one edge in the disjoint case and are independent in the shared case.

**Theorem.** H is 2-connected, every two-vertex deletion leaves at most two connected components, and the triangles of H are pairwise vertex-disjoint.

First, H is connected: every component has at least three vertices by minimum degree two, so deleting either endpoint of a cross-component nonedge could not leave the spanning path required by U.

Apply the rooted successor Hall theorem of [A126, Theorem 5](successor-hall-agent126.md), exact manuscript blob e3da3d06999d0a3caab3182b1cdaddf8463f19e8. It applies to O/U, with the witness root a blocked port. For each nonedge xy, the common neighbors other than the chosen root have distinct matched successors adjacent to neither x nor y; each nonedge inside any neighborhood extends to an independent triple in that neighborhood. No regularity is needed for this rooted theorem.

For an ordinary vertex w of degree four, every edge of the complement of H[N(w)] must lie in a triangle of that complement. On four vertices, the only such edge sets are empty, a triangle, K4 minus an edge, and K4: every nonempty edge set contains a triangle; adding a fourth vertex requires either zero, two or three incident edges, since a single incident edge belongs to no triangle. Hence H[N(w)] is a clique, a three-edge star, a single edge, or empty. The clique would form an isolated K5 (all five degrees exhausted at four), impossible in the connected graph with a port. If H[N(w)] is a star, its center z has the same closed neighborhood as w, and both are ordinary vertices. For two leaves x,y, the only common nonneighbor of x,y adjacent to either w or z is the third leaf. The rooted successor injection is required for both w,z (neither is a root), impossible. So each ordinary vertex belongs to at most one triangle. Exclusive ports have independent neighborhoods; the shared port has degree two. This proves triangle disjointness.

Suppose w is a cut vertex. Every component of H-w has at least two vertices (otherwise a degree-one vertex exists). The deletion paths of U for a cross-component pair can have at most two components separated by w, so there are precisely two, A and B. Let E_A be the set of endpoints x in A of spanning w-to-x paths of H[A+w], and define E_B similarly. For every x in A, y in B, U forces x in E_A or y in E_B: the component of the nondeleted endpoint is traversed entirely from w. Thus, by swapping the components, E_A=A. If E_B is nonempty, joining its path to one of the A paths yields an old Hamilton path; O implies E_B contains no port. If E_B is empty the same no-port statement holds. If A has a nonedge xy, a U witness omits one of x,y and ends at the other in A. Since both remaining components are nonempty, its root must lie in B, with its segment up to w a spanning port-to-w path of H[B+w]. This gives a port in E_B, a contradiction. So A is a clique. Triangle disjointness gives |A|<=3. An ordinary vertex in A would have degree at most |A|<=3, impossible. If A consists only of ports, the port adjacency restriction gives |A|=2, with both exclusive ports in the disjoint case; their degrees would then be at most two, again impossible. This proves 2-connectivity.

Now let S={s,t} be a two-vertex separator. Each component of H-S meets both s and t by 2-connectivity. A singleton can only be the shared degree-two port c, and then S=N(c); there is at most one singleton. No nontrivial component is a clique: it would have size at most three by triangle disjointness. A clique of order two has no ordinary vertex, as its maximum possible H-degree is three. Its two vertices must then be adjacent exclusive ports, contradicting their independent neighborhoods (their degrees force both s,t to be adjacent to them). A clique of order three has no exclusive port by triangle-freeness at exclusive ports, hence at least two ordinary vertices. Both ordinary vertices must see both s,t, yielding a second triangle overlapping the first. Consequently every nontrivial component contains a nonedge. If there are at least four components, choose vertices from two nontrivial components; either deletion leaves all components nonempty. A spanning path with only s,t to link them has at most three component blocks, contradicting U.

Suppose precisely three components remain. A component D is called through if there is a path s,...,t whose internal vertices are precisely D. Call it rootable if there is a spanning path in D from a port to a vertex adjacent to one of s,t; include the singleton case. Write E_s(D), E_t(D) for the vertices of D that can be endpoints of spanning paths in D starting at a neighbor of s,t, respectively. A through component has both endpoint sets nonempty. If D_i is rootable toward s, D_j is through, and E_t(D_k) is nonempty for the third component, concatenate the three paths using s,t to obtain a forbidden old path rooted at the port. The corresponding statement with s,t exchanged also holds.

For a nonedge inside any nontrivial component D, U deletes one vertex there and has its endpoint at the other. The three components remain nonempty, so the path has exactly three component blocks separated by s,t. Thus of the other two components one must be through and the other rootable. If all three components are nontrivial, these conditions require at least two through components. If all are through, any rootable component produces an old path through the other two. If exactly two A,B are through, apply the condition to a nonedge inside A: the third component C must be rootable, and B through. A has both endpoint sets nonempty, again giving an old path. Contradiction.

If one component is singleton c, it is both through and rootable toward either s or t. Call the other components A,B. Their internal nonedges force each of A,B to be through or rootable, hence each has at least one nonempty endpoint set. If either is through, combine c as root, that component in the middle, and the other endpoint component, choosing the order of s,t to fit the nonempty endpoint set. So neither A nor B is through. The internal nonedges then force both rootable, with c through. O implies the rootability directions of A and B must agree, say toward s, and E_t(A)=E_t(B)=empty. For every x in A,y in B, U for xy again has three component blocks, and hence x in E_s(A) union E_t(A) or y in E_s(B) union E_t(B). It follows that one of A,B, say A, has E_s(A)=A. Since t has a neighbor x in A, a spanning path witnessing x in E_s(A), followed by xt, makes A through, contradiction. This proves the theorem.

The connectivity theorem does not prove that H is 3-connected: the shared port forces a cut by deleting its two neighbors. It also does not exclude other two-component cuts.

## 2. Stronger shared-boundary theorem (exact finite profiles, arbitrary order)

The nine initial marks are c,u,v,p,q,r,r',s,s', where r,r' are the exterior pair of u and s,s' of v. In cross-two-off, the only extra marked edges are rs, pr', qs'. All six of p,q,r,r',s,s' have remaining degree demand two. The mask weights are respectively 1,2,4,8,16,32. The first compression theorem admits only singleton masks and double masks 24,36,40. Every double mask occurs at most once; the only compatible pair of double masks is 24 with 36.

**Theorem.** In cross-two-off with k double-mask vertices, k in {0,1,2}, the order of G is at least 23+k (so at least 23 unconditionally). The two remaining neighbors of every double-mask vertex have zero mask and are nonadjacent. If there are two double-mask vertices, their two zero-neighbor pairs are disjoint, with at most one edge between the pairs. For either cross-two-on or cross-two-off, the two exclusive ports each have two singleton-mask exterior neighbors, and at most one edge joins these pairs.

**Proof.** The attached exact checker replays every admissible pair of nonzero masks with one double mask and their mutual edge present; all are excluded. It also replays incompatible double-mask combinations. Thus a double-mask vertex has exactly two further neighbors of mask zero. They are nonadjacent by triangle disjointness (the checker independently excludes the edge). For two double-mask vertices, their masks must be 24 and 36. Mark the two pairs of zero neighbors. They may share two vertices, one vertex, or none. With both pairs independent and the nonzero masks fixed, the complete induced profiles are respectively one, two, and sixteen (the four possible cross edges) possibilities. The checker excludes every shared-neighbor case and all eleven disjoint profiles with at least two cross edges. This is a finite exhaustive *induced-profile* exclusion, not a scan of bounded-order original graphs. The original bound |G|>=21 gives |H|>=19, larger than every marked set (at most fifteen); thus there is always a nonempty unmarked interval in a deletion witness. The compression lemma from the preceding proof applies literally. The nonzero-mask vertices number 12-k by degree demand, and the zero-neighbor pairs supply 2k additional distinct vertices, so |G|>=2+9+(12-k)+2k=23+k.

For the two exclusive ports p,q in either type, the first theorem shows that their two exterior neighbors each are distinct singleton masks. The two pairs are independent (port-neighborhood theorem). Modulo independent swaps inside the pairs, the cross-edge possibilities are the six masks 0,1,3,6,7,15 (row-major order on a 2-by-2 matrix). Exactly the zero-edge and one-edge profiles survive the compression obstruction. This proves the assertion. QED.

The checker also gives a reusable conditional table in the off type. For any two of the six marks whose two exterior neighbors are all singleton masks, their pairs are independent: for boundary vertices this follows by replaying the first two-mark exclusions (a triangle through one mark could also be ruled out if it already belongs to a triangle, but that is not needed). The table records cross-orbit masks not excluded by the current compression. The vertex labels 3..8 correspond to p,q,r,r',s,s'. All omitted orbits are excluded, conditional on the singleton-neighbor premise.

| Mark pair | Surviving cross masks |
|---|---|
| p,q | 0,1 |
| p,r | 0,1 |
| p,r' | 0,1,3,6 |
| p,s | 0,1,3,6 |
| p,s' | 0,1,3,6,7 |
| q,r | 0,1,3,6 |
| q,r' | 0,1,3,6,7 |
| q,s | 0,1 |
| q,s' | 0,1,3,6 |
| r,r' | 0,1,6 |
| r,s | 0,1,3,6 |
| r,s' | 0,1,6 |
| r',s | 0,1,6 |
| r',s' | 0,1,6 |
| s,s' | 0,1,6 |

This table uses independent pairs. If that premise is not established, use only the table conditional on pair independence, not as a full neighborhood theorem. All survivors are relaxations, not constructions.

Reproduction: [strict C++17 checker](../sims/shared_boundary_depth_agent9.cpp), exact blob e35265d83153a3b82a575d8898ae4018a72d4bf1. It reproduces 159 tested profiles and PASS, with 32-bit masks safely within range (at most 15 marks and 13 chains). Locally passed g++ -std=c++17 -O3 -Wall -Wextra -Werror. CI push-only head a32d3c593cd769d98b04c84cb9175e4b02b780d4. The proof of section 1 is analytic; independent review and external novelty of the new consequences are pending.

## 3. Exact reduction of four mixed insertions at the shared triangle supports

Let K=H-{c,u,v}. Assuming O and the inherited shared-port structure, the four mixed insertions au,av,bu,bv succeed if and only if at least one of the following holds:

* K has a Hamilton p-to-q path.
* H-c is partitionable into a p-to-q path and a disjoint simple cycle containing uv. Every vertex of that cycle is nonadjacent to p and q.
* Each of H-{c,u}, H-{c,v} has a Hamilton p-to-q path.

Proof: For x=u or v, the degree-two port c has degree one in H-x. In M1-a it would be an endpoint (with another port the other endpoint), and appending x at c violates O. Thus M1-a is impossible. In M2-a, if c belongs to the first path, it is an endpoint; joining it to x, the endpoint of the second, gives a port-rooted H Hamilton path. This includes the case where the first path is the singleton c. Consequently the first path must have endpoints q,p and the second c,x. The same condition is obtained from M2-b by interchanging p and q.

If the c-to-x path starts with cx, it has exactly those two vertices, yielding a Hamilton p-to-q path in H-{c,x}. Otherwise it starts with the other support, and ends at x. If it has just three vertices, it is the entire triangle traversed as a path, yielding the first alternative. If longer, removing c and closing with uv yields a simple cycle containing uv. If p or q saw any vertex of that cycle, traverse the cycle from that vertex, omitting a closing edge different from uv and inserting c on uv. Join at the relevant end of the p-to-q path to produce an old port-rooted Hamilton path. Thus the cycle is anticomplete to p,q. Either of the first two alternatives gives the M2 path cover for both choices of x (in the cycle case break uv and start at c through the support opposite x). If neither holds, only the two-vertex c-to-x path is possible, independently for each x, requiring both p-to-q deletion paths. Conversely these paths also give the M2 covers. This proves the equivalence. The length-three triangle path is deliberately treated separately; it is not a two-vertex simple cycle.

These conditions constrain the remaining global path-cover problem, not the original open problem's full asymptotic regime. No whole local coarse type is eliminated and no original count changes.
