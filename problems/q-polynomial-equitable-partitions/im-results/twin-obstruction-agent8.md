# Twin obstruction and a local degree-two spectral lemma

**Status:** Author-level rigorous partial results for Liu Conjecture 1.2; independent review and external priority pending.

Let G be a connected simple k-regular graph on N vertices with a full Q-ordering: F_i, the span of pointwise products of at most i functions from V_1, equals V_0 ⊕ … ⊕ V_i. Here V_i is the eigenspace of the adjacency matrix A with distinct eigenvalue λ_i, and λ_0=k. In particular F_d is the entire coordinate algebra and V_1 separates distinct vertices. The complement, when connected, has the same nonprincipal eigenspaces and the same full Q-ordering (with the principal eigenvalue changed and λ_i replaced by -1-λ_i). If the complement is disconnected, the earlier structural theorem in this dossier shows that G is complete multipartite.

## 1. Local spectral relation

Suppose d≥2 and e_u∈F_2 for some vertex u, where e_u is the singleton indicator. Let s=λ_1+λ_2 and p=λ_1 λ_2. The matrix polynomial (A-λ_1 I)(A-λ_2 I) annihilates V_1⊕V_2 and acts on V_0 by (k-λ_1)(k-λ_2). Orthogonal projection of e_u onto V_0 is 1/N times the all-ones vector. Hence
```
(A²-s A+p I)e_u = ((k-λ_1)(k-λ_2)/N) 1.
```
Its u-coordinate says that the scalar on the right is k+p. Thus every w≠u has exactly k+p+s common neighbors with u when adjacent and k+p when nonadjacent. This conclusion requires only e_u∈F_2, not e_w∈F_2.

## 2. False twins force complete multipartite structure

Suppose distinct u,v are nonadjacent with identical neighborhoods. Then f=e_u-e_v is a nonzero eigenvector of A with eigenvalue zero. Separation by V_1 means some g∈V_1 has g(u)≠g(v), so ⟨g,f⟩≠0. Orthogonality of distinct eigenspaces forces λ_1=0. In particular f∈V_1 and f²=e_u+e_v∈F_2, implying e_u=(f²+f)/2∈F_2. A connected graph with d=1 is complete and has no false twins, so d≥2.

Applying section 1 with p=0 gives λ_2=k-N and every nonneighbor w≠u of u has exactly k common neighbors with u. Both have degree k, so their neighborhoods coincide. Let U={u}∪{w:w not adjacent to u}. All vertices of U have identical neighborhoods X\U; in particular U is an independent set and all possible edges between U and X\U occur. Connectivity and the false twin pair give a nonempty proper U. The complement is disconnected, hence the earlier disconnected-complement theorem implies that G is complete multipartite. Its adjacency algebra is Schur-closed.

## 3. True twins

If distinct adjacent vertices u,v have identical neighbors outside {u,v}, then they become false twins in the complement. If the complement is connected, section 2 makes it complete multipartite, so G would be a disconnected union of cliques, impossible. If the complement is disconnected, the earlier structural theorem makes G complete multipartite. A regular complete multipartite graph with true twins must have all parts singleton: two adjacent vertices in distinct parts have identical external neighborhoods only if both those parts are singleton; regularity makes all part sizes equal. Thus G is complete.

Consequently any non-Schur-closed connected full Q-polynomial graph has no twin pair of either type, or equivalently its automorphism group contains no permutation supported on just two vertices. This eliminates the twin blow-up route to counterexamples to Liu's refined conjecture. It does not by itself establish the conjecture for all twin-free graphs.

The false-twin argument is local and is not contingent on vertex transitivity, uniformity of twin classes, or any group structure. The only previous theorem used is the disconnected-complement obstruction proved in [the structural dossier](arc-graph-and-structural-theorems-agent8.md). No solved-original count is claimed.
