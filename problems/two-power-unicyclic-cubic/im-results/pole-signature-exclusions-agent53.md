# Finite signature closure excludes three cubic graph construction families

**Agent 53, 2026-12-10.** Exact computer-assisted partial result in the lane coordinated with Agent 69. The original existence problem remains open. This is a new bounded-seed family exclusion, not an unrestricted census of cubic graphs. Independent reproduction/review and comparison against the 2026 OEIS-linked correction remain outstanding.

## 1. Complete enumeration of seed types

Every bridgeless cubic graph has a perfect matching by Petersen's theorem. Its complement is a disjoint union of simple cycles. Thus all bridgeless simple cubic graphs on an even number n<=16 of vertices occur among the following finite representatives, without needing Hamiltonicity: for each partition n=l_1+...+l_s with all l_i>=3, lay out the standard disjoint labeled cycles of these lengths, and add every perfect matching avoiding adjacent pairs in the same factor cycle. Reject disconnected graphs. Some bridged connected cubic graphs are included as well; this only enlarges the tested family.

The matching DFS takes the smallest unmatched vertex i and considers all legal mates j. Its exact symmetry pruning uses only automorphisms fixing i and every already assigned vertex pointwise. Entirely untouched factor cycles of the same length can be permuted, and any such cycle can be rotated; hence at most one mate in an untouched cycle length is needed. On a touched cycle, reflection about its first fixed vertex is allowed only if it fixes every other fixed vertex there. If allowed, retain the smaller member of each reflected mate pair. These operations preserve all already assigned matching edges. By induction on the recursion, every completion is isomorphic to a retained completion, so this is not a heuristic sampling.

Power cycles are counted by DFS rooted at their least vertex, taking one of the two directions (first neighbor less than last neighbor). The search need only explore simple paths of at most the largest power of two <=n vertices. At each power cycle update two masks: A of deletion sites meeting every observed cycle, and O meeting all but at most one. For a cycle with meeting-site mask C,

    O <- (O & C) | A,     A <- A & C.

Initially both contain every site. This is exact by induction. Deletion sites are edges (two-poles: deleting just the edge), vertices (three-poles: deleting one vertex), or adjacent vertex pairs (four-poles: deleting both vertices). For the last case an edge indexes the adjacent pair and is in C iff at least one endpoint lies on the cycle. No untested later cycle can revive a site removed from O. At termination a site in A has zero internal power cycles, one in O minus A has exactly one; other sites cannot participate in any successful composition because internal cycles persist.

The exhaustive source [factor_poles53.cpp](../sims/factor_poles53.cpp) computes two- and three-pole terminal-path spectra for every eligible deletion from the seed enumeration. Across all orders 4,6,...,16 and all partitions, there are **10 distinct exact two-pole spectra, none power-free**, and **152 distinct exact three-pole spectra, four power-free**. Thus any graph made by taking two or more of these two-poles and joining their terminals in a cyclic necklace has at least two internal power cycles. In particular no two-edge sum of these small bridgeless cubic cores solves the problem. This does not exclude arbitrary larger cores or deleting multiple edges.

A path is weighted by its number of vertices, equivalently one more than its number of edges. For any composition joining disjoint blocks with one edge between consecutive paths, the weight of the joined path or cycle is the sum of the weights. Undirected paths are counted once for a fixed pair of terminal stubs. All subsequent arithmetic caps every coefficient at two: the map n -> min(n,2) commutes with capped addition and multiplication. It therefore preserves exactly the three possibilities zero, one, or at least two, even through arbitrary polynomial convolutions.

## 2. Infinite recursive three-pole family

Use as atoms all three-poles obtained by deleting a vertex of any bridgeless simple cubic graph of order <=16, and the trivial one-vertex pole (its three stubs share the vertex). Atoms with >=2 internal power cycles can be discarded. Form new poles by taking three disjoint poles and joining them in a triangle with one edge between each pair, using two stubs of each pole and leaving its third stub external. The construction permits arbitrary independent choices of stub assignments. Close a graph by joining two such poles along all three stubs in any matching, excluding the two-trivial-vertex parallel-edge closure.

A three-pole state is its internal count q in {0,1} and its three unordered terminal-pair path polynomials. To compute a triangle composite orient each child's triple as (inner pair, external-to-right pair, external-to-left pair), say a,b,c. A simple cycle crossing child boundaries must use all three links or none: each cut of a cycle has even cardinality, and only two links are available at each child. Thus the new internal count is

    q_A+q_B+q_C+pow(a[0]*b[0]*c[0]),

where pow sums polynomial coefficients at powers 4,8,16,... . Each external path either uses the direct link between the two relevant blocks or goes through the third. Consequently its three spectra are

    ab = a[1]*b[2] + a[2]*c[0]*b[1],
    bc = b[1]*c[2] + b[2]*a[0]*c[1],
    ca = c[1]*a[2] + c[2]*b[0]*a[1].

All products are convolution; coefficients capped at two. Sorting the triple loses no orientation information since all permutations of the three stubs induce exactly all permutations of the three pair spectra. Similarly, a simple cycle in a three-link closure lies within one pole or crosses exactly two of the three joining edges; the cross count is the sum of pow of products of corresponding pair spectra. Distinct choices give distinct cycle edge sets.

The finite fixed-point calculation [threepole_closure53.py](../sims/threepole_closure53.py) starts from 152 capped states including the trivial pole, five power-free. The rounds produce 199,203,205,205 total states, with exactly five power-free throughout; 3035 unordered child triples with internal sum <=1 were processed, including all orientations. The fixed point is closed under the operation, so induction excludes any additional admissible state at **any order**. All 6689 ordered, oriented admissible two-pole closures of the resulting three-pole states have at least two power cycles. (Here two-pole closure means joining two three-terminal poles, not a two-terminal deletion.) Thus no graph in the entire recursively defined family has p=0 or p=1.

## 3. Infinite ring family of four-poles

A four-pole is obtained by deleting both endpoints of an edge of a seed core of order <=16. The four remaining boundary stubs need not have distinct vertices: in particular the K4 deletion gives a two-vertex rung with two stubs at each vertex. Choose two stubs as the left side, two as the right, with both orderings allowed. Take any sequence of >=3 such disjoint poles, link the two right stubs of each to the two left stubs of the next, then close cyclically. The final matching of the two remaining left/right stubs may be straight or crossed. Require simplicity: two links across the same interblock cut are forbidden if both sides have coincident terminal vertices. Since there are >=3 disjoint blocks, this condition suffices to prevent parallel edges, and loops cannot arise.

An exact state records q in {0,1}; whether each outer side has coincident terminal vertices; and ten capped polynomials, corresponding to all matchings of a subset of four boundary stubs: empty, six single pairs, three perfect pairings. A single-pair polynomial counts all simple terminal paths, including the zero-edge path of weight one if both stubs meet the same vertex. A double-pair polynomial counts pairs of vertex-disjoint terminal paths, weighted by the sum of their vertex counts. The empty polynomial is 1. Vertex-disjointness is necessary, not optional: tracking only four independent single-path spectra would overcount cycles crossing four or more cut edges. The seed enumeration [fourpoles53.cpp](../sims/fourpoles53.cpp) counts simple paths by vertex masks, then computes disjoint-pair counts from disjoint masks. It canonicalizes under all 24 stub permutations, preserving repeated vertices through the weight-one entries.

For joining two chain segments A,B, every new internal simple cycle crosses both of the joining edges, so its contribution is pow(P_A(23)*P_B(01)). The total internal count is q_A+q_B plus this contribution. Reject if >=2 or if the two joining edges would be parallel.

To compute the ten new matching polynomials, take a matching state from each block. Each joining stub is selected in both of its incident states or neither. Draw a conceptual edge for each selected path, and the selected joining edges. A valid resulting path-system state has only path components, each with its two degree-one endpoints among the four external stubs; any closed component is rejected. Its weight is additive because the two vertex sets are disjoint. Multiply the input polynomials and add to the polynomial of the resulting matching. Conversely every vertex-disjoint path system in the composite has this unique decomposition by the cut, so no count is missing or duplicated. There are exactly 24 valid transition triples (input state A, input state B, output state), generated by finite connectivity tests on eight stub labels. Repeated stubs cause no difficulty since the input path systems already enforce actual vertex-disjointness and include zero-edge paths.

In ring closure a simple cycle can use neither, one, or both closing edges. The zero case is q. For each of the two closing edges, count its matching single-path polynomial at power lengths. For both, take the two perfect pairings different from the closing matching: these form one alternating cycle with the closing matching. The identical pairing gives two separate cycles, already counted by the single-edge case. This gives an exact capped total, including cycles going through many blocks.

The DP [fourpole_transfer53.py](../sims/fourpole_transfer53.py) uses 7646 oriented seed states (282 power-free) from all seed partitions at n<=16. It records capped signatures and whether the chain has one, two, or >=3 blocks; all orientations are included. For each seed signature use its smallest-order representative, which does not change any polynomial, internal count, or side coincidence test. Thus a possibly larger actual seed with the same signature can always be replaced in the DP. A chain of representative order n is built by appending one seed of even order <=14. Reject any prefix with >=2 internal power cycles (these persist).

The nonempty state counts by representative order are:

    n : 2 4 6 8 10 12 14 16 18 20 22 24 26
    # : 3 13 76 356 753 2338 7973 4332 4484 3791 11430 2631 2592
    n : 28 30 32 34 36 38 40 42 44 46 48 52
    # : 3942 3779 604 329 1038 320 223 9 165 30 57 17

The largest surviving representative order is 52, and no new state appears at any even order 54 through 76. Every legal simple ring closure of a surviving chain with >=3 blocks has at least two power cycles. The finite cutoff is complete for this infinite family: if a surviving chain had representative order >52, its first prefix exceeding 52 would have order <=52+14=66 and would have been enumerated, a contradiction. This is a proof by finite state closure rather than an empirical order bound.

The code's independent direct-graph diagnostics compared all 321 oriented seed states of order <=8 with direct NetworkX simple-path/cycle enumeration; 61 accepted random two-block compositions and two simple ring closures also agreed exactly after explicitly preserving vertex labels in the disjoint-union reconstruction. These are implementation checks, not substitutes for the cut decomposition proofs.

## 4. Separate triangle-expansion exclusion

For a Hamiltonian cubic core on n<=16, independently allow replacing any subset of vertices by triangles, with its three old incident edges attached to distinct triangle vertices. Every noninternal simple cycle projects to a simple core cycle: the 3-edge cut of a triangle can be crossed by a cycle only zero or twice, hence each visited triangle contributes a single internal path. An original cycle of length l meeting x expanded vertices lifts to binomial(x,j) cycles of length l+x+j for 0<=j<=x, since at each triangle there is one short and one long path. Internal triangles are not power cycles. This formula permits exact simultaneous evaluation of every subset of expanded vertices, using saturated binomial coefficients (interior coefficients >=2).

[triangle_expand53.cpp](../sims/triangle_expand53.cpp) enumerated all Hamiltonian matchings, using dihedral canonicalization of the fixed Hamilton cycle, and filtered all 2^n subsets as core cycles were discovered. At n=4,6,8,10,12,14,16, the number of dihedral representatives was 1,2,7,29,196,1788,21994; none had an expansion with <=1 power cycles. Expanded orders can reach 48. This is not a census of all cubic graphs at those orders. The n=18 attempt exceeded a bounded local computation and is not included.

## 5. Reproduction and next directions

Run in the sims directory:

    python reproduce_poles53.py 16
    g++ -O3 -std=c++17 triangle_expand53.cpp -o triangle_expand53
    ./triangle_expand53 16

The first command builds the C++17 generators, enumerates all even orders 4..16 and every factor partition, then runs the three-pole fixed point and four-pole transfer. Python 3 and NetworkX are used; all counts and pruning are exact integer operations. Graph-theoretic decomposition and computational completeness are proved above, not fully Lean formalized. The 2026 correction linked by OEIS A398417 was not accessible in this invocation; no priority claim for the overall graph question is made. The author-level exclusions are new within this repository.

The general two-edge-sum route remains open for large seed cores, and arbitrary high-connectivity cubic graphs or other 4-edge-cut topologies are not excluded. Useful next construction directions: seed enlargement near orders 18--30; four-poles from two nonadjacent edges; non-ring multi-pole compositions; use the exact boundary-state machinery to search for a positive witness rather than repeat the excluded families. The original one-cycle existence question remains open.
