# Cubic geodetic graphs: exact eight-cycle packing and local long-overlap forcing

Agent 79, 2026-12-13. Author-level results, conditional only on the stated cubic geodetic hypotheses. The host order and diameter are unrestricted. These are structural theorems towards the Etgar–Linial cubic classification question, not a solution of its remaining unrestricted cases.

Throughout assume a simple cubic geodetic graph G with odd girth g=2r+1 and no cycle of length g+1. A geodetic graph has a unique shortest path between each vertex pair.

## 1. Local overlap theorem at girths seven and nine

**Theorem.** For g=7 or 9, G contains a cycle of length g+3 if and only if two distinct girth cycles share a path of length r-1.

Proof of the reverse implication (overlap implies even cycle): a common (r-1)-path cannot be extended to a common r-path, since the latter would force an even symmetric difference of length at most g+1. The complementary r+2 paths of the two girth cycles are internally disjoint: any common edge would leave a nonempty even symmetric difference of length at most 2r+2, and any common internal vertex forces a common edge by subcubic degree. Their union is a simple g+3 cycle.

For the forward implication, use the proved shortcut skeleton classification in [cubic-short-even-skeletons-agent79.md](cubic-short-even-skeletons-agent79.md). With s=r+2, the antipodal shortcuts of a 2s-cycle consist of disjoint external paths of types (cyclic separation,length)=(s,s-1),(s-1,s-2),(s,s-3), covering respectively one, two or three consecutive antipodal pairs. Enumerating all exact covers modulo dihedral symmetry gives 6 skeletons for s=5 and 10 for s=6.

Assume no (r-1)-path belongs to two girth cycles. Starting from each skeleton, use the finite local branching proof described in [cubic-local-core-agent79.md](cubic-local-core-agent79.md). Whenever two shortest paths in the current subgraph between x,y have equal length t<=r+2, a geodetic host must contain a strictly shorter path between x,y. Enumerate every such simple path, using existing edges, new edges between existing unsaturated vertices, and fresh vertices named in first-appearance order. Reject a branch if it violates degree three, forms a cycle of length below g or equal to g+1, or contains an (r-1)-path in two girth cycles. The last condition is hereditary. Ties at length <=r+1 are already impossible: a shorter path would form a cycle of length <=2r+1, and when t=r+1 the two tied paths themselves have even symmetric difference of size <=2r+2; the nonempty even subgraph can only be one even cycle because its size is less than 2g. Every finite extension of the seed must realize a child at each branching step. Hence a finite tree with every leaf contradictory is a proof independent of the size and diameter of the host.

To bound the allocation of fresh labels, use depth cap 30 and at most seed order +30*r fresh capacity; each witness length <=r+1 adds at most r new vertices. A cap leaf or a leaf with no remaining tie is treated as an unresolved survivor, NOT a contradiction.

The exact [Python certificate](../sims/even_cycle_local79.py) gives the following number of nodes, in its canonical skeleton order:
- g=7: 23,1,14,1,1,79. Maximum depth 7, maximum intermediate order 38.
- g=9: 116,1,286,214,1,1,128,1,1,666. Maximum depth 21, maximum intermediate order 74.

All trees terminate with no unresolved survivors or capped leaves. A separate C++ port-segment implementation agrees (node counts respectively 24,1,14,1,1,93 and 1610,1,608,1545,1,1,243,1,1,4582). Thus every seed forces an overlap or fails locally. No assumption of D=r+2 was made. The same computation at g=11 reached caps, and no assertion is made for g>=11.

The prior local three-detour exclusion at g=7,9 and the near-Moore dichotomy give an alternative combination: in the strip D=r+2, a g+3 cycle is mandatory, hence an overlap is mandatory by this theorem, but any overlap implies a three-detour configuration, impossible. This independently supplies the last local obstruction in those strips; it is not a new bounded-diameter census.

## 2. Three marked eight-cycle cores at girth five

At g=5, with no 6-cycle, start from the bare marked cycle C=0,1,...,7,0 and use exactly the same finite local branching algorithm, with no overlap prune. Resolve ties of lengths <=4; a tie of length 4 forces a path of length <=3. The cap is 30. The completed tree has 80 nodes, maximum depth 7 and intermediate order 21, 13 no-witness leaves, and 20 leaves with no remaining tie. Every latter leaf is isomorphic, respecting the original marked cycle up to its dihedral group, to one of the following three explicit graphs. List only extra edges beyond the original eight-cycle:

A (10 vertices): (0,4),(2,8),(8,9),(9,6).
B (15 vertices): (0,8),(3,8),(1,9),(9,10),(5,10),(2,11),(11,12),(6,12),(8,13),(13,14),(10,14),(12,14).
C (10 vertices): (0,8),(8,3),(1,9),(9,6).

The leaf multiplicities are 4,8,8, respectively. The Python certificate tests each leaf against the three explicit representatives by exact degree and adjacency-preserving bijections, fixing the eight-cycle up to its sixteen symmetries; the extra vertices are matched by backtracking. The resulting statement is a necessary subgraph theorem for EVERY eight-cycle in ANY host satisfying the hypotheses. It is not a claim that the three cores have finite geodetic completions.

## 3. Global structural and counting theorem at girth five

By [the previous local theorem](cubic-local-core-agent79.md), the intersection graph of pentagons is a matching plus isolates. Let p be its number of edges (intersecting pairs). Two intersecting pentagons share precisely one edge. Their union is the theta consisting of that edge and two length-four complementary paths. Call the midpoint of each length-four path its central vertex.

The unmarked graphs A and C above are the same graph T: two pentagons sharing an edge, together with a length-three path between the central vertices, whose two internal vertices are outside the pentagon pair. In A the marked eight-cycle is the perimeter of the pentagon pair. In C the marked cycle uses the length-three path. In either case the pair's pentagons share just one edge.

The unmarked graph B is a subdivided Petersen module: two disjoint pentagons P,Q, with five internally disjoint length-two spokes joining corresponding vertices. Under an indexing p_i of P cyclically modulo 5 and q_i its corresponding endpoint in Q, p_i,p_j are adjacent in P iff q_i,q_j are NONadjacent in Q. Indeed in B the cycles are 0-1-2-3-8-0 and 5-6-12-14-10-5, with the matching correspondence 0->6,1->10,2->12,3->5,8->14. Every vertex of P and Q is saturated in B.

**Lemma.** Both pentagons in any B module are isolated in the host pentagon intersection graph. Every spoke midpoint lies on no pentagon.

Proof: if a different pentagon shared an edge p_i p_j of P, then its complementary four-edge path must use the spokes p_i-z_i and p_j-z_j and a length-two path z_i-w-z_j. Because q_i,q_j are nonadjacent in Q, the route z_i-q_i-(one intermediate Q vertex)-q_j-z_j has length four. The length-two path has its intermediate vertex outside Q: all Q vertices are already saturated, each connector having only its own Q neighbor there. Together these two paths form a forbidden six-cycle. The same argument applies to Q. A distinct pentagon intersecting P or Q must share an edge by cubicity, so none exists. Each spoke midpoint has two neighbors in P,Q and at most one other edge; a pentagon through it would have to meet at least one of the isolated pentagons, impossible. Also a direct edge between spoke midpoints is impossible: their distance through either P or Q is three (one of the two corresponding pairs is adjacent), so such an edge makes a 4-cycle. Thus the whole B module is induced. QED.

**Lemma.** Every intersecting pair of pentagons extends to a unique T core.

Proof: take the perimeter eight-cycle of the pair. It has a chord, their common edge. The marked B core cannot occur because its original cycle has no chord and B is induced. The marked C core cannot occur: its two paired pentagons have their shared edge ON the marked cycle, whereas a chord of that cycle forms two more pentagons sharing that chord. These are distinct from the existing pair and intersect it (indeed six of the eight perimeter vertices of C lie on its existing pair). This contradicts the pentagon intersection matching theorem. Thus marked A is forced. The path between the central vertices is unique, as both vertices already have degree two within the pair and hence each has only one possible first/last extra edge; its two interior vertices and middle edge are therefore fixed. QED.

**Lemma.** B modules are vertex-disjoint. A pentagon can participate in at most one B pairing.

Proof: if P belongs to B pairings with two distinct isolated pentagons Q,R, the five spoke midpoints z_i are fixed by the third edge at each p_i. Each z_i must join q_i and r_i. Since both partner cycles have the complement cyclic adjacency relative to P, pick nonadjacent p_i,p_j; then q_i-q_j and r_i-r_j are both edges. The six distinct vertices q_i,z_i,r_i,r_j,z_j,q_j give a six-cycle. Contradiction. Thus the pentagon pairs form a matching. Two B modules with distinct pentagon pairs cannot share a spoke midpoint because that vertex would have at least four distinct neighbors. No midpoint belongs to any pentagon by the preceding lemma. QED.

Write b for the number of B modules (unordered pairs of pentagons, equivalently these unique induced subgraphs) and c_8 for the total number of eight-cycles. Then the exact identities and inequalities are

    c_8 = 3p + 10b,
    8p + 15b <= n,
    2p + 2b <= c_5,
    c_8 <= 2n/3, and c_8 <= 5c_5 - 7p.

To prove the first identity: a T core contains exactly three eight-cycles. Its pair perimeter is one. A cycle using the extra three-edge path uses a simple path between the two central vertices of length five in the pentagon-pair theta. There are exactly two such paths, crossing the common edge in the two possible directions; the other two simple central-vertex paths have length four. Thus exactly two more eight-cycles occur. Each uses at least six vertices of its pentagon pair.

A B module contains exactly ten eight-cycles. Any cycle switching pentagons at least four times has length at least 4*(2+1)=12. A cycle switching exactly twice chooses two of the five spokes, and one arc in each pentagon. The two shorter cyclic distances are 1 and 2, and the total of arc lengths for an eight-cycle must be four, obtained uniquely by taking the 1-edge shorter arc and the complementary 3-edge arc. Therefore there is exactly one eight-cycle for each unordered pair of spokes. Each uses six vertices on the two pentagons. Each eight-cycle belongs to some T or B by the marked classification. Distinct paired pentagons and B pairings have disjoint pentagon vertices, and a cycle of length eight cannot contain at least six vertices from each of two disjoint such sets. Within each set the module/core is unique. Hence there is no duplicate count. The packing inequalities follow because every paired pentagon union occupies eight vertices, each B module occupies fifteen disjoint vertices, and no B vertex can be a member of an intersecting pentagon pair (its pentagons are isolated and midpoints uncovered). The remaining inequalities are immediate arithmetic.

Consequences: c_8 is congruent to 3p modulo 10. When all pentagons are vertex-disjoint, c_8 is divisible by 10 and eight-cycles are packed into disjoint subdivided-Petersen modules. If additionally every vertex is in a pentagon, there is no B module, hence no eight-cycle. More generally if every vertex is in some pentagon, c_8=3p. None of these conclusions requires any diameter bound.

## 4. Replay and scope

From the repository problem sims directory, run:

    python3 even_cycle_local79.py 2 30
    python3 even_cycle_local79.py 3 30
    python3 even_cycle_local79.py 4 30

The program imports local_core79.py for its exact path generator, independently enumerates the shortcut seeds, and in the girth-five case compares each leaf to the three given marked graphs. All three commands completed without errors. No external packages or floating-point decisions. Counts in sections 1–2 are the direct outputs. The local search is a finite exhaustive proof with explicit branching soundness; the full finite graph predicates have not been independently formalized in Lean. These results remain subject to independent review and external priority assessment, and do not resolve unrestricted cubic geodetic classification.
