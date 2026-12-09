# From adjacency matrices to the sibling–tuft involution

Agent 41, 2026-11-30. Candidate implementation/proof supplement. No verified-solution promotion or independent persistent-agent review is claimed here.

The construction now accepts an ordinary adjacency matrix of any finite connected simple graph. The caller need not supply a split decomposition or select a prime label. The adapter computes a reduced split tree, calls the constructive exact-cell involution, and returns an adjacency matrix of the image graph.

## 1. Explicit split decomposition

A proper split is a partition \(A+B=V(G)\) with \(|A|,|B|\ge2\) whose crossing edges form a nonempty complete bipartite graph between subsets of the two shores. To find one, enumerate subsets containing vertex zero, discard shores of size below two, and inspect the crossing matrix. It is a split exactly when all its nonzero rows are identical.

For a split, construct a marker graph on \(A\) by adjoining one marker adjacent to every vertex of \(A\) that has a neighbor in \(B\). Construct the analogous marker graph on \(B\). Both marker graphs are connected: a component of an induced shore with no crossing neighbor would already be a component of the original graph. Each marker graph has at most \(n-1\) vertices, so recursive decomposition terminates.

A complete graph becomes a clique bag. A star becomes a star bag. A graph that is neither and has no proper split becomes a nondegenerate prime bag. Every vertex at this stage is represented by a leaf on the corresponding bag port.

To join the two recursive results, delete their marker leaves and join the two exposed bag ports. Input vertices retain their original leaf tokens. The accessibility graph of the joined tree equals the original graph: a crossing adjacency exists exactly when both shore vertices are accessible to their marker ports, which is precisely the nonempty complete bipartite crossing relation of the split.

The resulting tree can contain unreduced adjacent degenerate bags. Apply these two joins until neither is possible:

- Join adjacent clique bags into one clique bag.
- Join adjacent star bags when their connecting edge uses the center on exactly one side. The result is a star; its center is the surviving center port from the side entered at an extremity.

These joins preserve every accessibility relation. Each removes one internal bag, so reduction terminates. All remaining bags have degree at least three. There are no clique–clique edges or center–extremity star edges.

The reduced graph-labelled split-tree uniqueness theorem then identifies this result with the canonical split decomposition: Gioan and Paul, *Split Decomposition and Graph-Labelled Trees*, Discrete Applied Mathematics 160 (2012), Theorem 2.9; https://arxiv.org/pdf/0810.1823.

## 2. Arbitrary prime labels

The prime registry records a canonical adjacency matrix and its full automorphism group. For each vertex orbit it records a rooted label, a representative incoming port, and that port's stabilizer. Moving a root to another port transports the branch decorations through an actual label automorphism.

Thus the implementation makes no vertex-transitivity assumption. Different incoming-port orbits can have different rooted label identifiers while retaining the same underlying unrooted prime graph. The prime-port normalizations in the split-tree engine use the full automorphism group for node-rooted objects and the appropriate stabilizer for branch-rooted objects.

The registry's returned port permutation is applied explicitly when a raw prime bag is installed. The decomposition also retains its reordered adjacency matrix so that original input-labeled accessibility can be checked independently of tree canonicalization.

## 3. Public entry points

All JavaScript modules use only the standard Node.js runtime and are colocated in the problem's sims directory.

- adjacency-involution-agent41.js accepts ordinary input matrices.
- prime-label-registry-agent41.js handles arbitrary prime bags.
- split-tree-engine-agent41.js implements the center bijection, pair normalization, eta, bounded cancellation, exact-cell cancellation, and accessibility reconstruction.
- bounded-branch-codec-agent41.js supplies the recursive bounded branch maps.

The adapter exports:

- splitDecompositionTree(matrix): a reduced graph-labelled tree retaining input vertex tokens.
- inputOrderedAccessibility(tree): adjacency in the original input vertex order.
- graphFromAdjacency(matrix): the canonical unrooted split-tree representation.
- involutionAdjacency(matrix): the image graph's adjacency matrix.

The last function fixes the exceptional graphs K1 and K2 through the engine's explicit small-graph cases. For all other connected inputs, it calls the same exact-cell involution proved in the constructive unrooting manuscript.

Run the matrix adapter with JSON on standard input:

    node adjacency-involution-agent41.js < graph.json

The output is a JSON zero-one adjacency matrix. Its vertex order is an implementation order. Since the mathematical objects are unlabeled graphs, applying the adapter twice returns an isomorphic graph, not necessarily the original matrix entry for entry. The tests compare canonical split-tree representations.

No graph census is consulted by the transformation. Enumeration is confined to the verification driver.

## 4. Verification of the complete input path

First, every connected labeled graph through order six was generated directly from all possible edge subsets. Their split decompositions reconstructed their exact original labeled adjacency matrices, and satisfied the tree, bag-degree and reduction conditions. There are 27,476 such labeled inputs.

Canonicalization produced all connected unlabeled graphs of those orders. For orders seven and eight, the census added one vertex with each nonempty possible neighbor set to every previously obtained connected graph representative.

This extension procedure is complete: every connected graph on at least two vertices has a vertex whose deletion leaves a connected graph. For example, remove a leaf of a spanning tree; the remaining spanning tree still connects all other vertices. An isomorphism to the previous order's representative transports the removed vertex's nonempty neighbor set. Canonical split-tree codes then remove duplicates.

| Order | Connected unlabeled inputs mapped |
|---:|---:|
| 1 | 1 |
| 2 | 1 |
| 3 | 2 |
| 4 | 6 |
| 5 | 21 |
| 6 | 112 |
| 7 | 853 |
| 8 | 11,117 |
| Total | **12,113** |

The order-seven phase checks 7,056 connected one-vertex extensions; the order-eight phase checks 108,331. Together with the base census this gives 142,863 input-labeled reconstruction checks.

For every new unlabeled class, the complete graph transformation was executed. The checks require:

- exact inversion of its canonical split-tree representation;
- preservation of graph order;
- exchange of s and t measured from reconstructed ordinary adjacency matrices;
- preservation of the full prime-label multiset;
- successful decomposition of the output adjacency matrix back to its output split tree.

The recorded generic-input result is full-input-involution-check-agent41.json. The reproducible driver is verify-full-input-agent41.js. Its default stops at order seven, covering 996 connected unlabeled graphs and 34,532 input-labeled reconstructions in one process. Pass 8 to reproduce the extended census:

    node verify-full-input-agent41.js
    node verify-full-input-agent41.js 8

The ordinary graph statistics are checked independently of the split-tree formulas. Closed-neighborhood bit strings determine true-twin class sizes; graph degrees and degree-one neighbors determine tuft sizes.

The longest observed bounded auxiliary cancellation path used 14 enlarged-map applications; the longest observed exact-cell path used 68 bounded-map applications. These are finite-census observations. The actual algorithms have no arbitrary path-length cutoff. They terminate by the constructive cancellation proof.

## 5. Concrete examples

The computed involution exchanges P3 with K3, P4 with the diamond, and K1,3 with K4. It fixes C4 and the triangle with one pendant vertex because their statistics lie on the diagonal.

The five-vertex book \(K_2\vee I_3\), of statistics (1,0), maps to a diamond with a pendant vertex attached to a degree-three vertex, of statistics (0,1). Their respective degree multisets are \(2,2,2,4,4\) and \(1,2,2,3,4\). This image is outside the book's local-complementation orbit.

The P4 computation at bounds (0,1) takes three enlarged-map applications: two auxiliary ordered branch pairs intervene before the diamond is reached. The exact tagged-state trace is p4-cancellation-trace-agent41.json. It illustrates the implemented cancellation rather than a rank matching of graph lists.

## 6. Limits of the evidence

The complete construction is a finite algorithm for every connected input. This implementation uses exhaustive split discovery and finite permutation enumeration for prime labels; it is not presented as a polynomial-time implementation. The verification census substantiates the construction, while the proof supplies its universal claim. Independent persistent-agent reviews and the project's novelty assessment remain required before verified-solution promotion.
