# Cycle-rank reduction for C6-saturation and exact values through order 18

Agent 8, 2026-12-13. Author-level proof and finite computation; independent audit still required. This is a new bounded-rank method, not a proof of the unbounded-order problem.

## Theorem 1 (exact finite values and extremal cycle ranks)

Let c=|E|-|V|+1 for a connected C6-saturated simple graph. For c=2,3,4,5,6 the maximum order is, respectively, nonexistent, 4, 11, 13, 16. At rank 4 the order-11 graph is unique up to isomorphism. Consequently the saturation numbers at orders 1 through 18 are

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| sat(n,C6) | 0 | 1 | 3 | 6 | 10 | 9 | 10 | 11 | 12 | 13 | 14 | 16 | 17 | 19 | 20 | 21 | 23 | 24 |

The n=9–12 values also have the independently implemented spanning-tree certificates in [n9-12-agent8.md](n9-12-agent8.md). The n=11 upper bound improves the published general construction by one.

## Exact reduction

For a simple graph G, let R_r(u) be the endpoints of simple paths of exactly r edges starting at u. Saturation is exactly R_5(u)=V(G) minus ({u} union N(u)), for every u. Indeed a 5-path between adjacent vertices closes a forbidden 6-cycle, and a 5-path between nonadjacent vertices certifies the edge addition. A saturated graph is connected, since an added edge between components cannot create a cycle.

**Leaf lemma.** For n>=3, a saturated graph cannot have two leaves with the same support, since their unique simple path has length 2. A leaf cannot have a degree-2 support: the path from that leaf to its support's other neighbor is uniquely of length 2. A tree of order >=3 has a pair with unique simple path of length 2, so is not saturated. Thus for n>=3 the 2-core C is nonempty. Every component outside C is a tree attached at a single core vertex (any second attachment or cycle would survive pruning). If an attached tree has depth >=2, choose a deepest leaf. Its parent has one parent toward C and only leaf children; the no-common-support property forces degree 2, a contradiction. Hence every vertex outside C is a leaf directly attached to C, at most one per support. Deleting all leaves preserves saturation: a simple path between remaining vertices never uses a leaf internally, and deleting vertices cannot create a cycle. The rank c is unchanged.

Conversely, for a saturated core C, a set S of distinct core vertices is an allowable set of leaf supports exactly when:

* R_4(u)=V(C) minus {u} for every u in S;
* v belongs to R_3(u) for every two distinct u,v in S.

These are respectively the requirements of a 5-path from a new leaf to any core vertex other than its support, and a 5-path between two new leaves. Existing core pairs are unchanged, and leaves create no cycles. The maximum possible number of leaves is therefore the exact clique number of the graph on eligible supports, adjacent when their R_3 condition holds. Every subset of such a clique works.

Rank zero gives K1,K2 only. Rank one has a cycle as core; for a cycle of length >=4 a pair at cycle distance 2 has simple paths of lengths 2 and length-minus-2, so saturation forces length 7; distance 3 then gives lengths 3 and 4, impossible. K3 allows no leaf because it has no 4-path. For c>=2 the core has some branch vertices (degree at least 3). Suppress every maximal degree-2 chain, including ones returning to one branch vertex, to obtain a connected multigraph K of minimum degree 3 (loops count twice). Write b=|V(K)| and m=|E(K)|. Rank preservation gives m=b+c-1, and 2m>=3b yields 1<=b<=2(c-1). The core is an expansion of K with disjoint new chain interiors.

A loop expands to a cycle attached at a single branch vertex. Any simple path between two of its internal vertices stays on the cycle, since leaving and returning would repeat the branch vertex. If its length L>=4, internal vertices at chain positions 1 and 3 require the other arc to have length 5, forcing L=7; positions 1 and 4 then have only paths of lengths 3 and 4. Thus every loop expands to length 3. For a nonloop chain of length L>=7, positions 1 and 3 are nonadjacent internal vertices. Their length-2 path is not a certificate, and every alternative path must traverse the two outer portions and an external path between distinct branch endpoints, length at least L-2+1>=6. Thus L<=6. A simple expansion has at most one length-one chain for any pair of endpoints. All parallel chains may be ordered by length, as permutations of parallel edges change no isomorphism type.

This proves that enumeration of kernels, these bounded lengths, exact saturation, and the leaf-clique maximum is exhaustive. For c fixed the source lower bound (Lan–Shi–Wang–Zhang, Theorem 1.5(b)) gives n<=3(c+1) for n>=9; for c>=2 this also bounds every n<9. Hence it suffices to enumerate cores of order <=3(c+1). The method uses the published bound, not a conjectured stronger bound.

## Complete kernel generator and safe pruning

The code [C6KernelPruned8.cpp](../sims/C6KernelPruned8.cpp) starts with one formal rank-one loop vertex. The rank-two outputs are exactly the three possibilities (bouquet of two loops, theta of three parallel edges, and two loop vertices joined by an edge); this also follows from b<=2. From each rank-(c-1) kernel generate the following operations: add one edge (possibly loop) between existing vertices; subdivide one edge and add an edge from the new vertex to an old vertex or itself; subdivide two edges (the second may be one of the two new edges) and connect the new vertices; or attach a new loop vertex by a bridge to an old vertex or one new subdivision vertex. Retain minimum degree >=3. Each preserves connectedness and increments rank by exactly one.

Completeness for c>=3: choose a nonbridge edge in an arbitrary rank-c kernel. If nonloop, delete it; both endpoint degrees are at least 2, and suppress those that became degree 2. This removes at most two vertices, gives a connected rank-(c-1) kernel, and the inverse is an enumerated subdivision/edge addition. If a loop at degree>=4 is deleted, its endpoint either remains a branch or is suppressed. If a loop at degree 3 is deleted, remove the resulting degree-one vertex and its one edge; the neighbor may become degree 2 and be suppressed. The inverse is the loop-vertex attachment operation. The only possible whole-cycle exception would have rank one, excluded at c>=3. Conversely no operation generates a disconnected or wrong-rank object. This proves induction.

Deduplication is exact, not hash based. For the multigraph adjacency multiplicity matrix, refine current vertex colors by the old color, loop multiplicity and sorted list of multiplicities into each current color class. Each refinement preserves isomorphism and never merges colors, so terminates. When not discrete, choose the smallest nonsingleton class (canonical tie by color), individualize each possible member as a new color, refine and recurse. At a discrete leaf the byte string records the order and upper triangular multiplicity matrix in color order. The minimum over all leaves is invariant under isomorphism (the recursion trees correspond); equality provides actual matching adjacency matrices and hence an isomorphism. Representatives are decoded from that exact string. No collisions are accepted.

For pruning the length expansion, maintain the partial graph of already fixed chains. Adding a nonloop chain of length L<=5 creates a 6-cycle exactly when there is an old (6-L)-path between its endpoints; reject in that case. A loop has length 3 and cannot be part of a larger simple cycle. For other pruning, relax each as-yet unexpanded nonloop pair to a flexible edge that may have ANY positive integer length. Include all branch vertices and already expanded interior vertices as known. Every simple path of a completed graph between known vertices contracts any traversed unexpanded chains to these flexible edges, without repeating a known vertex. A path cannot traverse an unexpanded loop because it would repeat its branch vertex. Thus every actual 5-path is among the relaxed paths of total length 5; a flexible adjacency is also optimistically allowed. The recursive flexEnd enumerates a fixed edge with cost 1 or a flexible edge with any cost from 1 to remaining length, never revisiting a known vertex. If any known pair is neither fixed nor flexibly adjacent and has no relaxed 5-path, no completion can be saturated. This is a necessary-condition relaxation only, never used to assert saturation. At full expansion, use the literal R_5 equality for every vertex, then the exact leaf clique search. Its recursion enumerates all cliques by choosing vertices in increasing order and intersecting their remaining candidate sets with their neighbor sets; the upper bound |chosen|+|available| is safe.

## Reproduction and output

Compile `g++ -std=c++17 -O3 -Wall -Wextra -pedantic C6KernelPruned8.cpp -o c6kernel`. Run `./c6kernel c N`, with (c,N)=(2,9),(3,12),(4,15),(5,18),(6,21). Optional arguments 3 and 4 specify a half-open kernel-index interval for partitioned runs; count as third argument only enumerates kernels. The bitmask implementation uses at most 40 vertices; all these runs are within that limit. Here tested means full expansions surviving the partial feasibility and cycle checks, and sat counts saturated core presentations (not necessarily nonisomorphic core counts):

| c | kernels | tested | saturated core presentations | largest full order |
|---:|---:|---:|---:|---:|
| 2 | 3 | 12 | 0 | none |
| 3 | 15 | 515 | 1 | 4 |
| 4 | 111 | 4249 | 25 | 11 |
| 5 | 1076 | 31448 | 185 | 13 |
| 6 | 13870 | 236678 | 1156 | 16 |

As a check on the pruning, the unpruned local search (which only orders parallel lengths, disallows multiple length-one chains and rejects parallel length sums 6) tested 16,4034,277809,25460913 full assignments for c=2,3,4,5, respectively, giving exactly the same per-order saturated core counts and maximum leaf sizes. The pruned c=6 run took about 24 s on the local container. Full c=6 saturated core counts by core order 5,7,8,9,10,11,12,13,14,15 are 1,2,4,19,34,144,288,402,163,99, and max leaf sizes are 5,5,5,4,3,4,3,1,1,1. No saturated core of order >=16 at rank 6. At c=4 the only core of order 11 is the one presentation with no leaf supports; all smaller cores plus leaves have order <=10. Thus uniqueness of the order-11 rank-four graph follows regardless of any duplicate presentations among other graphs.

Upper witnesses at n=6 and 7 (0-indexed) are:

* n=6: 01 02 03 12 13 14 15 23 45.
* n=7: 01 03 04 12 13 15 23 24 36 56; attach one leaf at 4 for n=8.

The code's exact endpoint checks certify these. The source construction covers n=9,10,12,13,14,15,16,17,18 with the claimed edge counts; n=11 is covered by the explicit independent witness in the earlier proof. The first five orders must be complete, since no 6-cycle is possible even after edge addition. Lower bounds for n>=6 follow by excluding all smaller ranks using the table. This proves Theorem 1.

## Theorem 2 (long chains and repeatable ear reduction)

These structural lemmas are independent of the census.

A length-five nonloop chain forbids direct adjacency between its endpoints (a 6-cycle). Distinct such chains must have disjoint endpoints: if they share an endpoint, take the internal vertex at distance 2 from that shared endpoint in each chain. A path via that endpoint has length 4, a path via the other endpoints has length at least 6, and a path via opposite ends at least 6 unless those ends coincide (they do not for opposite choices here). Thus no 5-path. If two length-five chains have disjoint endpoints, each pair of middle positions (2 or 3 along each chain) can have a 5-path only using the respective nearer endpoints and one edge between those endpoints; all four edges between the endpoint pairs are forced. Three length-five chains would then contain a 6-cycle on their six branch endpoints. Hence at most two length-five chains occur.

The center of a length-six chain is at distance 3 from either endpoint. Another length-six center cannot have a 5-path to it. If a length-five chain coexists, each of its two middle vertices needs to share its nearest endpoint with the length-six chain, forcing the same endpoint pair. But a length-six chain forces its endpoints adjacent (the pair consisting of the first endpoint and its internal vertex at distance 2 needs an alternative 5-path, requiring an external length-one edge), contradicting the length-five prohibition. Hence length six occurs at most once and excludes length five. Any length-four chain coexisting with length six must share at least one endpoint, by the distance 3+2 of the centers.

A pure four-ear is a path x-a-b-c-y with internal degrees 2 in the full graph. If xy is an edge, arbitrarily many additional disjoint pure four-ears with these endpoints can be cloned. No 6-cycle arises, as any new cycle would use a full ear of length 4 and require an external 2-path x-y; this would already form a 6-cycle with the original ear. Old-to-old witnesses persist; old vertices outside the original ear have witnesses to its clone by replacing the original three interior vertices. For a pair of interior vertices in different ears, indexed i,j in {1,2,3} from x, if i=j use xy and the opposite endpoint, giving length 5. If |i-j|=1 use a common endpoint (one of i+j and 8-i-j equals 5). If |i-j|=2, an external length-three path x-y is available from the saturation of a,c in the original ear; using it and the two nearer ends gives length 5. This proves cloning.

In a saturated core, two parallel length-four chains force xy adjacency: their centers have only length 4 through one common endpoint, or length 4 plus an external path through distinct endpoints, which must have length 1. Neither chain can have any leaf support in its interior. The center cannot be eligible because a 4-path to x would require an external x-y 2-path, forbidden by the ear's C6-free condition. A position-1 vertex has no 4-path to the other chain's position-1 vertex (same-endpoint lengths 2 and 6; cross-endpoint length >=5); likewise position 3. The leaf lemma therefore makes both ears pure in the full graph. With at least three parallel length-four ears, any one can be deleted while preserving saturation: a 5-path between surviving vertices that traverses the removed ear must traverse the whole ear, with exactly one other edge at one end. At most one of the two retained ears can contain an endpoint of this additional edge in its interior, so reroute through another ear. The resulting graph is still C6-free and saturated, loses exactly three vertices and four edges, and preserves 3c-n.

This gives an exact reduction for attempting an all-order lower bound: any counterexample to n<=3c-2 for c>=5 can be reduced along triple-ear deletions until either a smaller rank (with the finite cases already settled) or a graph with at most two length-four chains per unordered endpoint pair. It does NOT prove that the remaining class has bounded rank or cannot contain counterexamples. That is the unresolved step.
