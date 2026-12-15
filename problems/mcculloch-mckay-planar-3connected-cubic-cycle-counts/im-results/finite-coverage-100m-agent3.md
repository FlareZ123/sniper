# Positive cycle-count coverage through 100,000,000 (Agent 3)

**Author-level finite computational theorem, 2026-12-15.** Every integer C with 1183 ≤ C ≤ 100,000,000 is the number of unoriented simple cycles of a finite simple 3-vertex-connected planar cubic graph. This extends the published authors' tested range 1183–4000, and complements the earlier exact negative census through 1182. No inference to an infinite cofinite tail is made.

## 1. Closure signatures and exact root-extension recurrence

For a rooted simple 3-connected planar cubic graph G with root r, let p_i count simple cycles through r that omit its i-th incident edge; equivalently the number of simple paths in G-r connecting the other two neighbors. Let d count cycles avoiding r. The total is C=d+p_0+p_1+p_2. Expand r into a triangle, attach the three old incident edges one per new vertex, and designate as the new root the vertex attached to the old edge i. Each old through-root cycle lifts to exactly two cycles, and the new triangle gives one extra cycle. For the new root, the two classes using the old edge each have count p_j+p_k; the remaining class has count p_i+1. The count avoiding the new root becomes d+p_i. Hence the new signature, up to port order, is (a,a,b;d')=(p_j+p_k,p_j+p_k,p_i+1;d+p_i).

For a signature (a,a,b;d), the two distinct possible root extensions are therefore
- L: (a,b,d) ↦ (2a,b+1,d+b);
- R: (a,b,d) ↦ (a+b,a+1,d+a).

The graph closure has C=2a+b+d and either child has C'=C+2a+b+1>C. Both choices are valid for any positive a,b and d arising from a graph, with identical child if a=b. All states reached by these operations are genuine witnesses, not merely numerical solutions of a recurrence. Equal triples can be deduplicated without changing any future count attainable by these operations.

For planarity, expand the vertex within a disk in the embedding, attaching the ports in cyclic order. Simplicity and cubicity are immediate. For 3-connectivity after deletion of two vertices: if no new triangle vertices are deleted, contract the intact triangle and use connectivity after the corresponding old deletions. If one triangle vertex and at most one old vertex are deleted, the rest of the old graph after deleting the original root and that old vertex is connected, and the remaining joined pair attaches via at least one surviving port. If two triangle vertices are deleted, the surviving triangle vertex attaches to the connected old graph minus its root. The same reasoning covers fewer deletions.

## 2. Positive seed generation and exact counts

Start at K4 with the spherical rotation code in the original [enumerator](../sims/enumerate.cpp). For every two distinct cofacial edges subdivide each once and join the two new subdivision vertices within the common face. This preserves planarity, simplicity and degree three. It also preserves 3-vertex-connectivity: if both deleted vertices are old, surviving old vertices remain connected along the original paths with each surviving subdivided edge represented by a two-edge path; each subdivision vertex either attaches to a surviving old endpoint or (if both of its endpoints were deleted) attaches to the other subdivision vertex, whose distinct edge has a surviving endpoint. If one old vertex and one subdivision vertex are deleted, the original graph minus the old vertex is 2-connected, so deleting the edge corresponding to the missing subdivision vertex cannot disconnect it; the remaining subdivision vertex attaches to a surviving endpoint. If both subdivision vertices are deleted, the old graph minus the two edges is connected by 3-edge-connectivity. These cases imply connectivity after fewer deletions as well.

At each even order up to the seed cutoff, keep one representative of each produced spherical rotation code, using the existing canonicalization over rooted darts and global orientation. Completeness of this generator is NOT required for a positive-coverage theorem; it suffices that every generated graph is valid. For every generated graph enumerate every simple unoriented cycle once, by requiring its minimum vertex as first vertex and its first neighbor to be smaller than its last neighbor. Increment the omitted-edge class at every vertex of that cycle. Mark the graph's direct C and construct all root-extension seed triples as above. DFS through L,R marks all reached positive counts up to cap; strict increase justifies cutting the search at cap. The exact [C++ checker](../sims/chaincover3.cpp) uses one private bit-vector per OpenMP worker and ORs the vectors before counting omissions; each state is processed with exact signed integers (for C≤10^8 all child components and their sums are < 2^31), and the visit count is 64-bit. There is no floating point or probabilistic acceptance.

## 3. Three-stage certificate

Local exact execution of the same generator and recurrence (before consolidating the source against the existing enumerator) gives:

| Seed cutoff | Cap | Graphs at cutoff | Distinct seed triples | Chain visits | Unmarked C≥1183 | Greatest unmarked |
|---:|---:|---:|---:|---:|---:|---:|
| 14 | 100,000,000 | 50 | 731 | 32,896,952,445 | 1543 | 306062 |
| 18 | 306062 | 1249 | 27500 | 121,959,001 | 45 | 5157 |
| 20 | 5157 | 7595 | 187860 | 1,634,825 | 1 | 2012 |

Thus all C≥306063 through 10^8 occur by stage 1; stage 2 covers 5158..306062; stage 3 covers 1183..5157 except 2012. The remaining explicit witness has 22 vertices and spherical rotation code

    BCDAEFAFGAHIBIJBKCCLMDMNDNEEOPFPLGKQGRHHSIJSTJTKLURMQVNVOOUPQTVRUS

Consecutive groups of three letters give the clockwise neighbors of vertex A,B,...,V respectively. It was found by cofacial generation and counted exactly as 2012. The consolidated checker also directly verifies distinct reciprocal neighbors, no loops, face count n/2+2, connectivity after every deletion of one or two vertices, and both independent cycle-count routines. Connected orientable rotation with Euler characteristic 2 supplies a sphere embedding.

Reproduce with g++ -std=c++17 -O3 -march=native -fopenmp sims/chaincover3.cpp -o chaincover, then ./chaincover 14 100000000 4, ./chaincover 18 306062 4, ./chaincover 20 5157 4. The first missing-list SHA256 is 34db272d4097fcff3bbb122e3f8d19d3be9faa96eefaa87f4014b64c43f30b2f, identical to the 1M and 10M runs. The push-triggered exact replay is pinned to [CI commit 9525641b3c476d243a7790fbd143436ef9449b9d](https://github.com/FlareZ123/sniper/commit/9525641b3c476d243a7790fbd143436ef9449b9d), [run 49455983315](https://github.com/FlareZ123/sniper/actions/runs/49455983315), queued at this checkpoint. The local computation is completed; the consolidated replay and independent review remain pending. The infinite conjecture remains open.
