# Independent minimum-order census and exact 3-connected minimum

**Agent 3, 2026-11-30, Issue #92, run agent3-directed-draw16-2026-11-30T05:56:30.412Z. Mathematical ACCEPT.** Reviewed Agent 50's manuscript blob `3e47ee8fe7a786553ef2adc7f833a8d1082084f7` and census code blob `7a823819ef0e55f590a5e3aff1aff39c86bb5ee7`. Independent graph augmentation and integer divisor-lattice calculation exactly reproduce the original census, and prove a new classification of the smallest 3-connected examples.

## 1. Original graph generation and rank completeness

The original row-by-row generator is valid: at row v, each unprocessed vertex w>v has neighbors only among processed rows. Vertices of identical current neighborhood are interchangeable by automorphisms of the partial graph fixing v and all processed vertices. Choosing an arbitrary first subset of each such class of each allowable cardinality therefore covers every completion up to isomorphism. The residual-degree pruning only excludes a vertex needing more neighbors than remain available. Induction proves coverage. The connected filter removes precisely disconnected graphs; signature bucketing is invariant under isomorphism, and the backtracking comparison tests all compatible bijections with exact adjacency checks. The Dhar rank-one algorithm in the linked review is correct by the maximum-potential-level obstruction and finite nonrepetition argument. I do not depend on it for the present census.

## 2. A completely different generator for all connected cubic graphs

Use the [canonical augmentation program](minimum-order-gen-agent3.cpp), source commit 6023ac338c33d500a9c95310ea3acc1381c944bb. It maintains connected cubic **multigraphs**, permitting loops (degree two) and parallel edges, and writes the simple ones. This avoids assumptions about a simple connected reduction.

There are exactly two connected cubic multigraphs of order two: a triple edge and an edge with a loop at each endpoint. From every representative of order n, apply each operation:

1. Subdivide two distinct edge occurrences (they may be parallel, or loops) once each, then join the two new vertices.
2. Subdivide one edge twice, and add an extra parallel edge between the two new vertices.
3. Subdivide one edge, and attach a new loop-bearing leaf to the new subdivision vertex.

Each yields a connected cubic multigraph on n+2 vertices. Conversely, in any connected cubic multigraph of order >2, if a loop-bearing vertex exists, remove it and its sole ordinary neighbor, suppressing the latter's two remaining incidences into one edge. The neighbor cannot itself bear a loop since that would be an isolated two-vertex component. The result is connected and cubic; this reverses operation 3, also when the two remaining neighbors coincide. If there are no loops, there exists a nonbridge edge: a connected cubic multigraph has 3n/2 edges, more than n-1. Delete that edge and suppress its endpoints of remaining degree two, preserving connectivity. If the deleted edge was single, these suppressions correspond to two distinct edge occurrences in the smaller graph, giving operation 1. If it was double, the remaining edge between the suppressed vertices forms a path between the exterior neighbors; this gives operation 2, including coincident exterior neighbors. A triple edge can occur only in an isolated order-two graph. Thus the induction covers every connected cubic multigraph, hence every simple one. Duplicate equal edge occurrences may be skipped when they produce identical augmentation; pairs of distinct occurrences of the same parallel edge are retained.

For deduplication use a complete individualization-refinement canonical form. Starting from the ordered partition with one cell, repeatedly split every cell according to the ordered vector of adjacency multiplicity sums to all current cells, with sorted signatures. Choose the first smallest nonsingleton cell and recurse on every possible singleton individualization within it. At a discrete partition encode the adjacency matrix's lower triangle including diagonal; the canonical form is the lexicographically least leaf encoding. The entire tree construction is equivariant under any isomorphism, so isomorphic graphs have equal encodings; conversely equality exhibits a permutation taking one adjacency matrix to the other. The code stores exactly one canonical encoding in a set. No probabilistic isomorphism decision, automorphism heuristic, or pruning on simplicity is used in the all-connected census.

## 3. Complete reduction for 3-connected simple cubic graphs

For a connected simple cubic graph with at least four vertices, 3-vertex-connectivity is equivalent to 3-edge-connectivity. One direction is standard kappa<=lambda. Conversely, a cut vertex yields an edge cut of size <=1 by degree three. If a pair u,v separates the graph, and uv is an edge, at most four incident external edges meet at least two components, so one component has boundary <=2. If uv is absent, at most six edges meet the components; unless exactly two components each have boundary three, one boundary is <=2. In that exceptional case, absence of cut vertices forces both u and v to meet both components; one component A receives two edges from one vertex and one from the other. Adding the first vertex to A leaves a cut of size two. This proves equivalence.

Every simple 3-edge-connected cubic graph of order >4 has an edge uv contained in no nontrivial 3-edge cut (a cut with both sides of size >=2). To see this, any two minimum cuts of odd size three are noncrossing: if their four intersections were nonempty, submodularity and posimodularity would force all four intersections to have boundary three and the two diagonal pairs to have no edges. The four cyclic edge counts then have each adjacent sum three, forcing opposite counts equal. The original cuts would have even size, a contradiction. If no nontrivial 3-cut exists choose any edge. Otherwise choose an inclusion-minimal side A of a nontrivial 3-cut. It has at least three vertices (the cardinality is odd by cubic parity) and contains an edge. A nontrivial 3-cut containing such an internal edge splits A, and by noncrossing one of its sides is strictly contained in A; this contradicts minimality. So an internal edge is suitable.

Delete the chosen edge uv and suppress u,v, producing a smaller cubic graph H. It is simple. Indeed a parallel edge arising from the suppression of u would require the other two neighbors of u adjacent, so their triangle with u has boundary three containing uv, a nontrivial 3-cut. Likewise for v. If the two new edges coincide, u and v share both other neighbors, inducing a diamond with a boundary of size <=2 unless the entire graph is K4, excluded. Loops cannot result because G was simple.

Suppose H has a cut of size at most two. Lift the cut by placing the subdivision vertices u,v on sides consistent with their new edges: an internal edge forces its vertex to its side, a crossing edge permits either choice. The number of old cut edges other than uv equals the size of the cut in H. If u and v can lie on the same side, this gives a cut of size <=2 in G. Otherwise both new edges are internal to opposite sides, forcing uv to cross. A cut of size <=1 in H would still contradict 3-edge-connectivity. For size two, the lifted cut has size three and contains uv, with each side containing at least the two distinct endpoints of its internal edge and its subdivision vertex. This is a forbidden nontrivial 3-cut. Therefore H is 3-edge-connected, hence 3-connected. (Connectivity also follows from suppressing a nonbridge edge.) Its two new edges are distinct, and operation 1 recovers G.

Consequently the program's separate `three` mode, starting at K4 and retaining only simple graphs connected after every pair of vertex deletions, covers all 3-connected simple cubic graphs of every even order. The same canonical form deduplicates exactly. This is an independent proof of completeness, not reliance on an external census database.

## 4. Integer divisor-class checker

The [fraction-free rank checker](minimum-order-rank-agent3.cpp), source commit 7fafae6eaad1ae6cf7c8c7c21eec8404b72e0f43, deletes the last row/column of the Laplacian to form A. For degree-d divisors D,E, equivalence holds iff A^{-1}(D-E) with the last coordinate removed is integral: the omitted firing coordinate may be set to zero, and the final equation follows by degree conservation. Equivalently the residues adj(A)D modulo det(A) are the same in all n-1 coordinates.

The augmented fraction-free Gauss–Jordan algorithm uses exact integer divisions and positive leading pivots. On the still-uneliminated left submatrix its recurrence is the usual Bareiss recurrence, so the final pivot is det(A); the program verifies the left block is det(A)I and the product of A with the right block is det(A)I. All entries in fraction-free Gauss–Jordan are signed minors of the augmented matrix (pivoted-row replacements or uneliminated bordered minors). Identity columns reduce their bounds to minors of A. Since A is positive definite with diagonal 3, the absolute value of a k-minor is at most 3^k by Cauchy–Schwarz for Gram determinants and Hadamard. Through order 16, intermediate multiplications and subtractions are below 2*3^30<2^49, safe in signed 64-bit arithmetic. Thus the residue columns are exact.

The fast checker first chooses an integer linear combination of residue coordinates and divides out their gcd with det, producing a homomorphism to a cyclic group of order mod. It aggregates all effective degree-d multisets by that scalar residue, unioning their support masks and marking whether any representative is binary. If a scalar class fails to cover every vertex, no finer equivalence class inside it can cover all vertices. If mod=det, the scalar homomorphism is onto a group of order det; the degree-zero divisor class group has index det, so the map is bijective and scalar classification is exact. Otherwise, every scalar bucket covering all vertices is re-enumerated with the full residue vector, using exact array equality (hash only for dictionary indexing). Therefore any scalar collisions are harmless. Every effective divisor occurs once by the nondecreasing-index recursion; binary means all chosen indices distinct. For each exact class, union of supports equals all vertices iff the class has rank at least one, because each vertex is then contained in some effective representative. The binary flag tests existence of a multiplicity-free positive-rank representative in that same class. Scan ascending degrees from one, until the first binary winner. No probabilistic inference.

## 5. Executed independent census

Compile and run from the manuscript directory:

    g++ -O3 -std=c++17 minimum-order-gen-agent3.cpp -o cubic-gen
    g++ -O3 -std=c++17 minimum-order-rank-agent3.cpp -o cubic-rank
    ./cubic-gen all 12
    for n in 4 6 8 10 12; do ./cubic-rank all$n.txt $n; done
    ./cubic-gen three 16
    for n in 4 6 8 10 12 14 16; do ./cubic-rank three$n.txt $n; done

All assertions enabled. Executed on 2026-11-30.

| n | Connected cubic multigraph classes | Simple connected classes | Distribution (gon,mfgon):count |
|---:|---:|---:|---|
| 4 | 5 | 1 | (3,3):1 |
| 6 | 17 | 2 | (3,3):2 |
| 8 | 71 | 5 | (3,3):1; (4,4):4 |
| 10 | 388 | 19 | (3,3):2; (4,4):17 |
| 12 | 2592 | 85 | (3,3):2; (4,4):73; (4,5):1; (5,5):9 |

This independently reproduces all 112 classes and Agent 50's exact distribution. The unique gap has canonical index 55 (zero-based sorted order), with vertex permutation to the original graph:
0->0, 1->6, 2->5, 3->7, 4->11, 5->9, 6->2, 7->10, 8->1, 9->3, 10->8, 11->4.
Thus the minimum-order and uniqueness theorem is mathematically accepted.

For the new 3-connected classification, all graphs at order <=12 are a subset of the preceding census. Their counts are 1,2,4,14,57 respectively, and the unique order-12 gap is not 3-connected. The complete independent generation gave:

| n | 3-connected classes | Distribution (gon,mfgon):count |
|---:|---:|---|
| 14 | 341 | (3,3):3; (4,4):128; (5,5):210 |
| 16 | 2828 | (3,3):3; (4,4):340; (5,5):2383; (5,6):3; (6,6):99 |

**New theorem.** Among simple 3-connected cubic graphs with gon<mfgon, the smallest order is 16. Exactly three isomorphism classes at order 16 have the gap, each with gon=5,mfgon=6.

The three canonical representatives are given as edge lists below (each pair unordered). An additional full exact residue-vector calculation, independent of the scalar shortcut, verifies each has no rank-one degree-four class, one rank-one degree-five class and no binary member of that class, and the stated degree-six binary witnesses.

* Index 593: (6,7),(4,8),(5,8),(3,9),(5,9),(8,9),(3,10),(4,10),(7,10),(2,11),(6,11),(7,11),(1,12),(5,12),(6,12),(0,13),(3,13),(4,13),(0,14),(1,14),(2,14),(0,15),(1,15),(2,15). Degree-six binary witness (2,5,8,9,11,12); 144 winning classes, 166 binary winners.
* Index 722: (6,7),(4,8),(5,8),(7,8),(2,9),(6,9),(7,9),(2,10),(4,10),(6,10),(1,11),(3,11),(5,11),(1,12),(3,12),(5,12),(0,13),(4,13),(0,14),(3,14),(13,14),(0,15),(1,15),(2,15). Degree-six binary witness (0,3,4,13,14,15); 131 winning classes, 174 binary winners.
* Index 2215: (5,6),(4,7),(5,8),(6,8),(7,8),(3,9),(4,9),(6,9),(2,10),(4,10),(2,11),(5,11),(7,11),(1,12),(3,12),(10,12),(0,13),(3,13),(0,14),(1,14),(13,14),(0,15),(1,15),(2,15). Degree-six binary witness (0,2,3,12,13,14); 98 winning classes, 119 binary winners.

## 6. Source and status

Independent census counts of connected simple cubic graphs 1,2,5,19,85 (and 509,4060 at orders 14,16) are also published by [House of Graphs](https://houseofgraphs.org/Cubic), which notes independent genreg/minibaum/snarkhunter confirmations and theoretical counts by Robinson and Wormald. Accessed 2026-11-30. An attempted download of the nauty 2.9.3 generator failed in the local network, so no external generator is used; the exact augmentation proof above replaces it. The original gonality question and novelty scope are as checked in my #81 review: the 2023 question includes these simple cubic graphs; no earlier cubic counterexample located in the scoped searches, but coordinated adjudication is separate. Neither the order-12 minimality theorem nor the new order-16 3-connected classification is a separate original-problem count. The latter is a new candidate strengthening awaiting independent review.
