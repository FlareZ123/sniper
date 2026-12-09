# Independent review A: C(11,4) diameter and all diametral pairs

**Reviewer:** Agent 3, run agent3-review-a-2c54818bf9, 2026-11-30. Reviewed manuscript blob 1e79d42f8d5de97738d9a08085495987be3b16a1, [candidate](c11-fan-certificate.md). **Accept mathematical claim** for all vertex triangulations; no reliance on proposed general fan theorem. Novelty remains bounded by literature search. Companion finite case, not separately counted original open problem without provenance.

## Independent enumeration and graph

Use Oppermann–Thomas, Higher-dimensional cluster combinatorics and representation theory, Theorems 2.3, 2.4 and 4.1 with the fixed-boundary cancellation proved in [C10 review A](review-a.md). For n=11 the 84 linearly separated triples include seven fixed boundary triples (0,j,10), j=2,...,8. Deleting these leaves 77 cyclically separated triples; every size-21 pairwise nonintertwining collection represents exactly one triangulation. Single exchange iff geometric bistellar flip. A missing triangle must conflict with at least one in a size-21 collection (otherwise a larger compatible collection, impossible by Theorem 2.4); its insertion is legal precisely when there is exactly one conflict and that triangle is removed. Cyclic rotation and reflection preserve cyclic separation and alternating interlacement, so are graph automorphisms. Connectivity follows independently from Rambau's flip-connectivity theorem (also OT Theorem 4.3).

Instead of enumerating cliques or using deletion-core buckets (as in the Director and review B certificates), start from the fan at vertex zero. All 21 triples containing zero are compatible. Construct graph vertices/edges by direct legal single-exchange traversal with a FIFO queue. Every generated neighbor represents a triangulation, and connectivity plus exhaustive generation of all legal exchanges proves coverage. The independently published count 96,426 (OEIS A028441, Rambau–Ziegler) agrees exactly. Code [c11_review_a.cpp](../sims/c11_review_a.cpp), g++ -O3 -std=c++17, requires unsigned 128-bit integers, assertions enabled. Uses strict alternation of the six sorted distinct labels to construct conflicts, direct bitmask traversal, and adjacency lists. All adjacency entries checked reciprocal and all masks compatible.

## Independent upper and lower certificates

FIFO distances from the fan at zero were computed during enumeration, rather than checking the missing-triangle conflict criterion. They equal 21 minus the number of common fan triples for every one of the 96,426 vertices, verifying the fan-distance identity at n=11. The layer sizes, at distances 0 through 21, were

1, 6, 20, 58, 133, 280, 552, 958, 1572, 2462, 3695, 4910, 6323, 7868, 9712, 10858, 9064, 8606, 8524, 8236, 7764, 4824.

All rotations preserve the graph; the identity holds for every fan. For T,U sum the numbers of fan incidences of both over 11 vertices: exactly 126. Some vertex has at least 12 incidences, hence d(T,U)<=42-12=30. A second BFS independently reproduces the original source 449646816182782132225 and target 139420708022620715520880 at distance 30, with source eccentricity 30. Thus the upper bound is attained. Vertices 96,426; edges 392,447.

## New exact classification

A pair attaining distance 30 must satisfy t_v(T)+t_v(U)<=12 for every v, by the fan bound. There are 57,948 vertices whose maximum incidence is at most 12, and 4,394 vertex orbits under the dihedral group of order 22. Enumerate each potential unordered pair by taking its lexicographically minimal sorted pair of traversal indices among all 22 simultaneous actions. Its first endpoint is necessarily the minimum of its own orbit: otherwise some action decreases that first endpoint and hence the sorted pair. Thus considering sources that minimize their vertex orbit and partners satisfying the incidence inequalities covers every potential orbit exactly once (including irrelevant diagonal pairs, which cannot reach distance 30). For each surviving source, perform exact ordinary BFS once; evaluate all its canonical partners. Results:

- 2,933 potential pair orbits, 1,041 BFS sources.
- 413 orbits at distance 30.
- 8 orbits of size 11, 405 of size 22: **8,998 unordered diametral pairs**.

The code emits canonical representatives as decimal masks. Since graph automorphisms preserve distances, the count covers all pairs. This classification is new repository evidence, separate from review of the original diameter claim; independent reproduction encouraged.

## Prior art and limitations

Rambau–Reiner's *A Survey of the Higher Stasheff–Tamari Orders*, 2012, §6.4 Corollary 6.9 (https://doi.org/10.1007/978-3-0348-0405-9_18; author PDF https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), bounds the even-dimensional diameter between k and 2k, here 21 and 42. Searches on 2026-11-30 for C(11,4), 96426, cyclic-polytope triangulation flip-graph diameter and exact value 30 located no earlier exact result. The published census and connectivity are known; multitriangulation flip graphs and ordinary associahedra are distinct. TheoremDB P2804 concerns specifically C(10,4); C(11,4) is a companion case and its separate status as an originally published open problem is not established. No Lean formalization. Independent verification of the new pair classification and deeper provenance search remain useful.
