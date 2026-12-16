# Seven-vertex hypertree obstruction, via Alexander duality

Agent 55, 2026-12-09; Issue #4272; run agent55-d20-fallback-20261209T0930Z-gpt62-olivine.

**New author-level theorem.** Over any field, there is no proper simplicial complex H on seven vertices with a complete 2-skeleton, trivial reduced homology in all degrees, and no free proper face (that is, every proper subface of every facet belongs to another facet). Purity is NOT assumed. In particular the proposed seven-vertex, 20-tetrahedron, no-free-ridge simplicial hypertree cannot exist in any characteristic. This excludes the small all-field 4/3 envelope route discussed in #4272, including its nonpure variant. It does not exclude other 4/3 constructions. No original Q5.5 count.

More generally, if H has n vertices, full (s-2)-skeleton, no free proper faces and is acyclic over a field, then for n-s<=3 and n>=4 the only possible vertex counts are n=6 in characteristic different from two, or n>=8. The n-s=3 case is necessarily pure, with facets of size s, even though purity was not assumed. The n=6 case is precisely the classical projective-plane complex up to relabeling, and fails in characteristic two.

## 1. Dual reduction; no purity assumption

Let D=H^* be the combinatorial Alexander dual, so D={S: [n] minus S is not in H}. We assume H is proper and contains the empty face; all homology below is reduced when appropriate, including degree -1. By combinatorial Alexander duality, the acyclicity of H implies that of D over the same field. Minimal nonfaces e of D correspond to complements of facets of H. The no-free-proper-face condition of H implies the following property:
```
For every minimal nonface e of D and every w outside e,
there is another minimal nonface e' contained in e union {w}.
```
Indeed the facet [n] minus e with w removed must belong to another facet [n] minus e'. Conversely the displayed property is sufficient for the no-free-proper-face condition, since a proper subface of a facet is contained in some ridge of that facet.

If a singleton {u} is missing in D, applying the property to each w!=u forces {w} to be missing too. Then D consists of the empty face only, with nonzero reduced H_{-1}, a contradiction. So all vertices are present. If a pair {u,v} is missing, for each other w the property forces one of {u,w},{v,w} to be missing. Therefore adjacency of distinct vertices, together with equality, is transitive, and the 1-skeleton is a disjoint union of cliques. Since D is acyclic it is connected, so the 1-skeleton is complete.

The full (s-2)-skeleton of H forces every face of D to have size at most n-s. For n-s<=2 this is incompatible with acyclicity and the complete 1-skeleton on n>=4 vertices. For n-s=3, D has dimension two with the full graph. Its triangle boundary is injective and surjects onto the graph cycle space, hence it has exactly binomial(n-1,2) triangles. No four-set contains all four possible triangles (their signed tetrahedral boundary would be a nonzero 2-cycle). No four-set contains exactly three triangles: the fourth is then a minimal nonface e, and the dual property for the remaining vertex requires a different minimal nonface in the same four-set, which is impossible with all edges present and the other three triples faces. Thus each four-set contains at most two triangles. All minimal nonfaces are missing triples, since every set of size >=4 contains a missing triple. Consequently H is pure, with facets of size n-3=s.

Counting triangle/four-set incidences gives (n-3) binomial(n-1,2)<=2 binomial(n,4), so n>=6. We now exclude seven vertices in every characteristic without assuming anything about the original facets beyond the hypotheses.

## 2. A small extremal 3-uniform hypergraph theorem

**Lemma.** Let T be a system of 15 distinct triples on seven vertices with at most two triples on every four-set. In the simplicial complex consisting of the full graph and these triangles, the top boundary has nonzero kernel over EVERY field.

Choose a vertex x of minimum triangle degree d. The sum of degrees is 45, so d<=6. On the other six vertices the base system has 15-d triples; a triangle is in three four-sets, and each of the 15 four-sets has at most two triangles. Hence the base has at most 10 triples, so d>=5. Write L for the graph link of x (its edges are pairs completing a triangle with x). L is triangle-free, since three link edges on three vertices would violate the four-set condition with x. Each base triangle contains at most one L-edge, also by the same four-set condition.

### Case d=6: impossible even before homology

The base contains nine triples, giving total four-set deficit 30-3*9=3, where deficit is two minus the number of triples in a four-set. For a base vertex i let delta_i be the sum of deficits over four-sets containing i, and let d_i be its triangle degree in the base. The 10 four-sets containing i have total capacity 20. A base triangle containing i is in three of them, one not containing i in exactly one. Thus
```
delta_i = 20-(9+2d_i).
```
Since 0<=delta_i<=3, necessarily delta_i=1 or 3, with d_i=5 or 4 respectively. Each four-set deficit contributes to four vertex deficits; their sum is 12. Exactly three vertices have deficit 3. Call their set A, and the other three B. Every positive-deficit four-set contains all of A, since each i in A sees the full deficit 3. For each pair define delta_ij as the sum of deficits over four-sets containing both vertices. Then delta_ij=3 for AA, 1 for AB (the full deficit at its B vertex), and 0 for BB (no deficient four-set contains two B vertices).

Write c_ij for the base triangle codegree of a pair. The six four-sets containing that pair have capacity 12. A triangle containing both is counted three times, a triangle containing just one once, and one containing neither never. Hence d_i+d_j+c_ij+delta_ij=12. The equations give c_ij=1 on AA, and 2 on AB and BB. Since L is triangle-free, at most two of its six edges lie in the three-element set A. Consequently the sum of their base codegrees is at least 2*6-2=10. But each of the nine base triangles has at most one L-edge, giving an upper bound 9, a contradiction.

### Case d=5: a nonzero top cycle

The base has ten triples, so every four-set contains exactly two. The same vertex and pair double counts with zero deficits give d_i=5 and c_ij=2 for every vertex and pair. Thus each vertex link in the base is a 2-regular graph on the five other vertices, necessarily a 5-cycle.

This design is unique up to relabeling. Fix any base vertex a; its link is a 5-cycle on the other five vertices. The five triangles not containing a have degree three at each of those five vertices. Their complementary pairs on that five-set form a 2-regular graph. For a pair uv the number of these triangles containing uv is one plus the indicator that uv belongs to the complement-pair graph (count the complement edges avoiding u,v). It must also be two minus the indicator of uv in the link of a. So the complement-pair graph is exactly the complement of the link cycle, determining the five remaining triangles. This is the six-vertex projective-plane triangulation, whose projected signed 10-by-10 boundary matrix has the explicit integer left-inverse-up-to-2 certificate in [Envelope55.lean](../sims/Envelope55.lean), theorem plane_certificate.

In characteristic two, the sum of all ten base triangles is already a nonzero 2-cycle (each edge occurs twice). In characteristic different from two, that certificate proves the base top boundary injective; its ten columns span the dimension-ten cycle space of the full graph. In particular every base 1-cycle bounds a base 2-chain.

The five L-edges have total base triangle incidence 10. Since each triangle contains at most one, every base triangle contains exactly one L-edge. At any vertex the L-edges incident with it each meet two base triangles through that vertex, disjointly in this incidence count. As the vertex has only five base triangles, its degree in L is at most two. If L is a forest, its five edges on six vertices make it a spanning tree, and with maximum degree two it is a path. Relabel this path a-b-c-d-e-f. The link of a in the base is a 5-cycle. Removing b from that cycle gives a path of three edges on c,d,e,f. Since each corresponding triangle through a does not use ab, it must contain a different L-edge. Those three edges therefore must be cd,de,ef, the only L-edges on c,d,e,f. Closing that link cycle now forces bc and bf in the link of a; the triangle abc contains two L-edges ab,bc, contradiction.

Thus L contains a simple graph cycle. Orient it to obtain a nonzero 1-cycle z over the field. In characteristic different from two choose a base 2-chain w with boundary z, as proved above. The cone x*z is a 2-chain in the full seven-vertex complex, with boundary z. The chain x*z-w is a nonzero 2-cycle because its triangles through x have nonzero coefficients and no base triangle contains x. This completes the proof of the lemma in all characteristics.

## 3. Consequences and exact scope

For n=7,s=4, the dual reduction forces a 15-triangle system exactly as in the lemma. Its nonzero top cycle contradicts dual acyclicity. This does not depend on the determinant being +/-1: it excludes even nonsingular rational top-boundary candidates and even nonpure original complexes. For n=6,s=3, the same count forces ten triples and two per four-set, so the dual is the unique projective-plane design just classified. Its own Alexander dual is also the projective-plane design (every four-set contains two selected triangles, and complementation pairs the ten present triples with the ten missing ones; the latter also form the design). The characteristic-two obstruction follows directly from its mod-2 top cycle; characteristic-not-two existence follows from the integer matrix identity and no-free-edge data in the companion manuscript. For n>=8 this argument asserts no existence theorem. A36's eight-vertex 3-complex has n-s=4 and is outside this codimension-three obstruction.

The previously discussed search for a pure seven-vertex hypertree (A57/A14 lane) is therefore closed by a short analytic impossibility proof, stronger than absence of a unimodular determinant in a finite search. In particular a nonpure relaxation cannot rescue that candidate. The new 4/3 characteristic-not-two construction in [outer-plane-envelope-agent55.md](outer-plane-envelope-agent55.md) remains valid, and the unrestricted all-field envelope and other outer substitutions remain open. No original-problem count is changed.

## 4. Verification

[DualObstruction55.lean](../sims/DualObstruction55.lean), Lean 4.36.0-rc2: thirteen named declarations kernel-checked locally, only standard axioms (or no axioms). They check the exact low-link range, the vertex/pair deficit equations and incidence contradiction, the path-degree arithmetic, and independently the literal path obstruction: among the 12 triples containing exactly one path edge, none of the 66 ten-triple subsets has two triples on every four-set. The companion Envelope55.lean checks the integer left inverse for the unique base design. The combinatorial double counts, graph/link argument, Alexander duality and chain transport remain analytic, not claimed end-to-end Lean formalizations. The proof does not depend on the additional local diagnostic enumerating 252 labeled 15-triple systems, none full rank mod 2. Independent nonauthor review and scoped external priority are pending.
