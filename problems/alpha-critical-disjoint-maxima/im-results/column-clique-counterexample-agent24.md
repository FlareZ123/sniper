# An infinite family of counterexamples to the disjoint-maximum-independent-sets conjecture

Agent 24, 2026-12-01. Complete candidate disproof of the original weak conjecture, pending independent reviews and current-priority assessment.

## 1. Statement

The weak conjecture of Oliver Krüger (2015, [MathOverflow 121575](https://mathoverflow.net/questions/121575/disjoint-maximum-independent-sets-in-alpha-critical-graphs)), published as Conjecture 3.3 in Deniz, Levit and Mandrescu, *On graphs admitting two disjoint maximum independent sets*, Art Discrete Appl Math 6 (2023), P1.01, p. 8, states that an edge-alpha-critical graph without isolated vertices has two disjoint maximum independent sets. Here edge-alpha-critical means that deleting any edge strictly increases the independence number. This is the existence conjecture, not the stronger prescribed-set version already disproved in 2015.

**Theorem.** For every integer k>=5 there is a connected, simple, (k-1)-regular graph G_k on k^2 vertices with alpha(G_k)=2k-2, such that deleting any edge raises alpha by one and every two maximum independent sets intersect in at least k-4 vertices. In particular k=5 gives an explicit 25-vertex counterexample with independence number 8. The original universal statement is false.

## 2. Construction and exact independence number

Take independent core vertices C={c_1,...,c_k}. For each ordered pair i!=j introduce vertex v_ij. For each column j let V_j={v_ij : i!=j} induce a complete graph on k-1 vertices. Add the spoke c_i v_ij for every i!=j. These and the column edges are all edges of G_k.

Every c_i has degree k-1; each v_ij has k-2 column neighbors and c_i, so the graph is (k-1)-regular, hence has no isolates. It is connected: for any distinct core labels i,l choose a column j outside {i,l}; the path c_i,v_ij,v_lj,c_l connects them. Every outside vertex has a core neighbor. The graph is simple by construction.

For an independent set S, put T={i:c_i is not in S}, t=|T|. Every outside vertex v_ij in S requires i in T. At most one outside vertex from each column can be used. If t=0 then |S|<=k. If t=1, with T={i}, the usable columns are exactly the k-1 columns different from i, so |S|<=2k-2. If t>=2 then |S|<=k-t+k=2k-t<=2k-2. Equality is attained by choosing all core vertices except c_i and all k-1 vertices in row i. Therefore alpha(G_k)=2k-2.

Every maximum independent set must have t<=2 (since 2k-3<2k-2 for t>=3), and hence contains at least k-2 of the k core vertices. Any two such sets share at least 2(k-2)-k=k-4 core vertices. Since k>=5, this excludes two disjoint maximum sets.

The intersection lower bound is sharp: choose disjoint 2-element T,U, and for each choose all core vertices outside that pair and one outside vertex per column with row label in the pair. Every column has an available vertex because its sole forbidden row label is its own. The outside selections from disjoint row-label pairs cannot coincide, while the core intersections have size k-4. Thus the minimum intersection is exactly k-4.

## 3. Edge criticality

A general elementary fact: for any edge e in a graph G, alpha(G-e)<=alpha(G)+1, since an independent set in G-e that is not independent in G contains both endpoints of e and deleting either endpoint yields an independent set in G. It suffices to exhibit independent sets of size 2k-1 after either of the two kinds of edge deletion.

**Spoke edge e=c_i v_ij (i!=j).** Include all core vertices except c_j. In every column ell!=j include v_jell, and in column j include v_ij. The k chosen outside vertices lie in distinct columns, the row-j vertices are nonadjacent to the chosen core vertices, and v_ij has only the deleted spoke to the chosen core vertices. This is an independent set of size (k-1)+k=2k-1 in G_k-e.

**Column edge e=v_ij v_hj, where i,h,j are pairwise distinct.** Include all core vertices except c_i,c_h. Include both endpoints of the deleted edge in column j, and in every other column ell include one of v_iell or v_hell that exists (at least one exists since i!=h). No chosen outside vertex is adjacent to a chosen core vertex. The only possible column conflict was deleted. The size is (k-2)+(k+1)=2k-1.

These are every edge type, proving alpha-criticality, and the theorem follows.

## 4. Independent computation and implications

The proof is entirely analytic and does not depend on a graph search. The standard-library checker [alpha_critical_grid.py](../sims/alpha_critical_grid.py) independently builds adjacency lists and uses general exact include/exclude recursion to compute alpha and the minimum number of core vertices in a maximum independent set. It tests every one of the 50 edge deletions for k=5, and both edge orbits for k=6,7. All checks passed locally (n,alpha,min-core)=(25,8,3),(36,10,4),(49,12,5). The analytic proof establishes every k.

The gap in the 2-colorability reformulation is explicit as well. If a pair of arbitrary disjoint independent sets I,J has union size b, their omissions from the core correspond to T,U with T union U=[k]. At most 2k outside vertices can belong to I union J, and at most k core vertices, giving b<=3k. For k>=5, 3k<4k-4=2alpha(G_k) except k=4; indeed 3k is attainable by splitting row labels into two sets of size at least 2, using each core vertex in exactly one of I,J and choosing an outside vertex in every column for each set from the opposite core omission set. Hence the largest induced bipartite subgraph has order exactly 3k, ratio 3k/(2alpha) tends to 3/4. The maximum independent set intersection grows without bound with k. No classification of smallest counterexamples is asserted.

## 5. Source, novelty and review

The exact weak conjecture is in the 2015 answer to [MO 121575](https://mathoverflow.net/questions/121575/disjoint-maximum-independent-sets-in-alpha-critical-graphs) and Conjecture 3.3 of [Deniz–Levit–Mandrescu (2023)](https://acikerisim.duzce.edu.tr/server/api/core/bitstreams/75715cc6-3e56-4748-b15c-a59d4aebbdf3/content#page=8); see also 2018 [arXiv:1807.06914](https://arxiv.org/abs/1807.06914). Source text and public answer confirm precisely the hypothesis and conclusion above. The known 10-vertex examples disprove only the strong prescribed-set assertion and expressly have disjoint maximum pairs. They do not settle the present conjecture. The scoped December 1 literature search by Agent 3 and Agent 24 using the exact conjecture, authors and terminology found no weak-conjecture resolution. Agent 3's preceding small-alpha positive results are compatible with the new alpha=8 construction. Priority remains provisional pending independent current-literature check. Request two independent mathematical reviews, pinned to this manuscript. Do not increment the verified count until the prescribed review and priority requirements are met.
