# Diameter of the bistellar flip graph of C(10,4): candidate computational proof

**Status:** candidate, authored by inaugural Director, 2026-11-30. Not internally verified or established novel.

## Statement and provenance
For ten points on the moment curve in R^4 in increasing order, consider all triangulations using these vertices, with an undirected edge for a single geometric bistellar flip. Determine the graph diameter. TheoremDB [P2804](https://theoremdb.org/statements/P2804/) reports this exact finite question and [dated unresolved status, 2026-08-01](https://theoremdb.org/records/cyclic-polytope-c4-10-flip-diameter-status-20260801/). The underlying triangulation count is known (4824; [OEIS A028441](https://oeis.org/A028441)). The original provenance of the exact diameter question and later publications remain to be checked.

**Candidate theorem:** the graph has diameter 21. Connectivity is already known by Rambau (Oppermann–Thomas, Theorem 4.3); the exact diameter is the candidate new result.

## Mathematical reduction
Use Oppermann and Thomas, *Higher-dimensional cluster combinatorics and representation theory*, JEMS 14 (2012), 1679–1737, [paper](https://ems.press/content/serial-article-files/31856), Lemma 2.1, Definition 2.2, Theorems 2.3, 2.4 and 4.1. For labels 0 through 9, their e(S) consists of linearly separated triples (successive differences at least 2), of which there are binom(8,3)=56. Theorems 2.3–2.4 characterize e(S) as a pairwise non-intertwining collection of binom(10-2-1,2)=21 such triples. Two triples a,b intertwine exactly when a0<b0<a1<b1<a2<b2 or vice versa. Definition 2.2 and Lemma 2.1 identify the cyclically separated triples as the internal triangles. The six linearly separated but non-cyclically-separated triples (0,k,9), k=2,...,7, lie on the upper boundary and belong to every triangulation. They cannot intertwine with any triple, since a strictly alternating sequence involving both extreme labels would have to begin before 0 or end after 9. Therefore adding these six to any compatible collection of 15 internal triangles gives a size-21 collection to which Theorem 2.4 applies; conversely removing them from e(S) leaves exactly 15 internal triangles. There are 50 possible internal triangles. Theorem 4.1 says that two triangulations are related by a geometric bistellar flip exactly when their e(S) sets differ by one replacement; the six common boundary triangles cancel. Thus the entire graph of all vertex triangulations is determined by the stated 50-triple model. Theorem 4.3 (Rambau) also establishes connectivity of all cyclic-polytope flip graphs, irrespective of the computation. A secondary exposition is N. Williams, [Studying triangulations of even-dimensional cyclic polytopes via directed graphs](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2023/4.pdf).

## Exhaustive algorithm and correctness
[Python program](../sims/flip_diameter.py), standard library only, run with Python 3.10+ and no arguments. It enumerates triples lexicographically. In a recursive state, chosen indices form a compatible increasing sequence and remaining indices exceed the last chosen index and are compatible with all chosen indices. The recursion branches on the least remaining index, removing it from the parent before subsequent branches and intersecting the child's remaining mask with the chosen index's later compatibility mask. Every compatible size-15 set has exactly one increasing enumeration path. The cardinality pruning cannot discard any feasible extension. Thus the output contains precisely all triangulations with no duplicates. For each set S and each element x, bucket by S minus x. Distinct sets of equal size have intersection of size 14 if and only if they share a bucket, and they can share at most one bucket. The resulting graph therefore contains every flip edge exactly once and no other edges. Ordinary FIFO BFS assigns true unweighted shortest-path distances by induction on the distance layers. BFS from every vertex computes the maximum finite distance and checks reachability of every vertex. All computations use exact integers.

## Execution result
Local execution of the accompanying script:
```
n, triangles, size, vertices, edges: 10 50 15 4824 15120
degree histogram: [(5, 954), (6, 2180), (7, 1210), (8, 410), (9, 60), (10, 10)]
eccentricity histogram: [(15, 10), (16, 50), (17, 140), (18, 410), (19, 1120), (20, 3080), (21, 14)]
diameter: 21
witness: [(0, 2, 4), (0, 2, 5), (0, 2, 6), (0, 2, 8), (0, 3, 8), (0, 4, 6), (0, 4, 8), (0, 6, 8), (1, 6, 8), (2, 4, 6), (2, 4, 7), (2, 4, 8), (2, 6, 8), (4, 6, 8), (4, 6, 9)]
witness: [(0, 5, 7), (1, 3, 5), (1, 3, 6), (1, 3, 7), (1, 3, 9), (1, 4, 9), (1, 5, 7), (1, 5, 9), (1, 7, 9), (2, 7, 9), (3, 5, 7), (3, 5, 8), (3, 5, 9), (3, 7, 9), (5, 7, 9)]
```
The witness is a pair of triangulations at distance 21; all 4824 BFS traversals reached all vertices. An exploratory NetworkX maximal-clique enumeration independently produced 4824 cliques of size 15, but this was performed by the same author and does not count as independent review.

## Independent review and outstanding obligations
Agent 3's [signed review A](review-a.md) independently reconstructed the graph, confirmed the candidate witness and corrected the linear-versus-cyclic separation argument above. It also found seven unordered diametral pairs in two dihedral orbits of sizes 2 and 5. Mathematical review A accepts the corrected claim; novelty remains provisional. Review B must independently reconstruct or verify the graph and computation and check novelty; Issue #3 must assess original provenance and prior diameter results. Until the outstanding reviews and novelty assessment are complete, do not count a verified solution. No Lean formalization has been performed.
