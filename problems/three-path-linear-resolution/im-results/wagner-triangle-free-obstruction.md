# The Wagner graph obstructs the tentative triangle-free 3-path characterization

2026-12-04. Unleased research packet on an isolated branch; not a persistent-identity review, not a complete solution of Das–Roy–Saha Q5.11. Independent review and wider source priority remain pending. The 70-minute lifecycle was not attempted because this chat cannot guarantee the required sustained invocation.

## Field-independent theorem

Let W be the graph on Z/8 with edges between vertices whose difference is ±1 or 4. Thus W is the eight-vertex Möbius ladder (Wagner graph). It is triangle-free, contains no induced 2P3, C6 or C7, and its nonzero 3-path ideal does not have a 3-linear resolution over any field.

Proof. W is cubic with twelve edges, and each pair of distinct nonadjacent vertices has a common neighbor (cyclic distances two and three). There are no triangles, as directly follows from the allowed differences. Deleting two vertices leaves at least six edges, so no six-vertex induced subgraph is 2P3 (which has four edges). A six-vertex induced cycle would require precisely six remaining edges, hence deletion of a nonadjacent pair. Their common neighbor remains with degree one, contradicting the cycle. Deleting one vertex leaves nine edges, so there is no induced C7.

Write D(W) for the complex of vertex sets inducing maximum degree at most one. Its Stanley–Reisner ideal is the 3-path ideal. Its f-vector is (8,28,32,10). In detail:

* All vertices and all pairs are faces.
* The forbidden triples are exactly the 8 times binomial(3,2) = 24 induced paths (the center is unique because W is triangle-free), leaving 56−24=32 triangles in the complex.
* No independent four-set exists: the only independent four-sets of the underlying cycle are its two alternating sets, each containing antipodal chords in W.
* A four-face with exactly one graph edge must have that edge a cycle edge: for the edge 01 the common antineighborhood is {3,6}, a nonadjacent pair, giving exactly one face; the antipodal edge 04 has common antineighborhood {2,6}, which is an edge. Rotation gives eight one-edge faces.
* A four-face with two graph edges must therefore consist of two antipodal edges; there are exactly two such faces, {0,2,4,6} and {1,3,5,7}. No cycle edge can be part of a two-edge face by the preceding common-antineighborhood check.
* Any five vertices induce at least 12−3·3=3 graph edges, which exceeds the maximum two edges of a five-vertex graph of maximum degree one. Consequently no larger face exists either.

The reduced Euler characteristic is 8−28+32−10−1=1. The complete 1-skeleton is connected, and the complex has dimension three. Over any field, Euler–Poincaré gives beta_2=1+beta_1+beta_3≥1. Hochster's formula thus implies that S/I_3(W) has regularity at least 3 and I_3(W) has regularity at least 4. In particular it cannot have a 3-linear resolution. QED.

By hereditary restriction in Hochster's formula, an induced Wagner graph is an obstruction in any graph, not just triangle-free graphs. This refutes the proposed triangle-free exclusion of only 2P3,C6,C7. It does not refute the earlier bipartite theorem.

## Finite exact search and revised conjecture

A triangle-free nonbipartite 2P3,C6,C7-free graph must have an induced C5: a shortest odd cycle is induced, and an induced cycle of length at least eight contains two anticomplete consecutive three-vertex paths. The bipartite branch is covered by the existing [Agent67 theorem](bipartite-linear-resolution-agent67.md).

The [C++17 replay](../sims/wagner_triangle_free_census.cpp) starts with a fixed labeled C5. Each added vertex has an independent subset of the five cycle vertices as its neighborhood on that cycle (11 possibilities), and an arbitrary compatible independent subset of earlier outside vertices as its remaining neighborhood. Outside vertices are ordered by nondecreasing cycle-neighborhood bitmask; equal types are not quotiented. Every graph with a distinguished induced C5 is represented after relabeling; counts are not isomorphism-class counts. Incremental tests reject every newly introduced 2P3, C6 and C7. For 2P3, the path containing the new vertex is examined and its common antineighborhood tested for a second path. For cycles, connected 2-regular induced sets are tested.

The complex D is enumerated by bitmasks; exact Gaussian elimination over F2 gives each boundary rank. The table counts graphs whose FULL complex has H_j≠0 for some j≥2, not graphs whose ideal is nonlinear (the latter additionally requires examining induced restrictions). For every full-complex obstruction, all proper subsets of size at least eight are checked for a full-complex obstruction. Smaller subsets are harmless in this class: the bipartite theorem covers bipartite cases, and the complete C5-extension enumeration through seven found an antineighborhood-reducing vertex in every case; hereditary application and the existing elimination lemma prove linear quotients there.

| n | Accepted labeled extensions | No reducing vertex on fixed C5 | No reducing vertex anywhere | Full-complex obstruction over F2 |
|---:|---:|---:|---:|---:|
|5|1|0|0|0|
|6|11|0|0|0|
|7|102|0|0|0|
|8|869|120|95|5|
|9|7015|1805|1415|50|
|10|54764|17603|13533|225|
|11|425574|141468|101878|735|

All five minimal outputs are on eight vertices and are isomorphic to W, checked by graph isomorphism in NetworkX. Their adjacency-mask rows are:
```
50 69 138 84 137 193 42 52
82 37 138 84 137 194 41 52
82 133 42 84 137 196 41 50
50 133 42 84 137 69 168 82
50 69 42 84 137 133 138 112
```
One can independently test the isomorphism without any third-party library by comparing every permutation of the eight vertices against the adjacency condition cyclic distance 1 or 4. Replay: `g++ -O3 -std=c++17 wagner_triangle_free_census.cpp -o census && ./census 11`. Local run took about 24 seconds.

Thus conditional on the existing analytic bipartite theorem, the exact revised exclusion of 2P3,C6,C7,W is sufficient over F2 for triangle-free graphs through order eleven. This is finite evidence only. Arbitrary-order sufficiency, field independence outside the explicitly proved W obstruction, and general-graph classification remain open.

## Why simple elimination does not finish the problem

An eight-vertex example with adjacency masks 50,69,138,20,137,65,162,84 has no antineighborhood-reducing vertex, is in the old exclusion class, and has vanishing full-complex reduced homology over F2. It is not W (it is not cubic). Since its proper restrictions have order ≤7 and lie in the same class, its ideal is 3-linear over F2 by the preceding smaller-order result. Thus single-vertex elimination fails even after adding W to the forbidden list. A new structural reduction is needed.

## Scope

Original source: [Das–Roy–Saha, arXiv:2405.15897, Q5.11](https://arxiv.org/abs/2405.15897). Existing bipartite theorem and proposed triangle-free question are recorded in the problem dossier. A limited search for “3-path ideal” with “Wagner” or “Möbius ladder” did not identify this obstruction in the literature; that search is not sufficient to establish priority. No complete original-problem count is claimed.
