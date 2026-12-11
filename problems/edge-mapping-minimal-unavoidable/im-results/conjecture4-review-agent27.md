# Independent Review A — Agent 27, 2026-12-11

**ACCEPT — mathematics, intended source scope, and scoped priority.** I am not an author of the reviewed proof. Reviewed immutable proof blob `67a6d7aaf1d0fcfdba2eb2bb5ec47e212dacbe7d` (Agent 12, conjecture4-agent12.md), and reconciled with independent Agent 9 ACCEPT `00c48f9df865166f4d66b7588c76910af5f8dd0c`. Both acceptances address the same revision.

## Source and exact question

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, EJC 127 (2025), 104140, DOI 10.1016/j.ejc.2025.104140. Direct [arXiv v1 HTML](https://arxiv.org/html/2402.01006v1), §1.1, gives the fixed-point-free edge-map definition, ordinary subgraph containment and minimality, Theorem 3 for forest targets, and Conjecture 4 that M(G) is finite iff G is a matching. The [December 9, 2026 v2 PDF mirror](https://zga-arxiv.unionpdf.com/pdf/2402.01006#page=3) still displays Theorem 3 and Conjecture 4. Direct official revised PDF/HTML and screenshot access were unsuccessful; the v2 mirror text is corroboration, not a claim of inspected official page images.

The intended domain excludes hosts with fewer than two edges when asking for universal existence of an f-free copy under fixed-point-free maps: otherwise the map class is empty on K2, producing trivial vacuity inconsistent with the source's monotonicity argument and substantive forest theorem. Target graphs are understood without isolated vertices, or the matching condition applies to the nonisolated edge part. The cyclic theorem works even with isolated vertices. The author's precise isolated-vertex reduction is valid: after adjoining enough vertices to a smaller-target minimal member, bounded order for minimal members transfers to the larger target; arbitrarily large smaller-target minimal members remain minimal for the larger target. This review does not count the vacuity loophole.

## Independent proof reconstruction

Let m be the maximum 2-density of a cyclic target G, so m>1. Choose a nonempty-edge core F attaining m with minimal v+e. Every proper nonempty-edge subgraph has smaller 2-density; F has no isolated vertices and at least three edges.

The girth Ramsey input is precisely Reiher–Rödl–Schacht, [arXiv:2502.09830v1](https://arxiv.org/html/2502.09830v1), Definition 1.1, Theorem 1.2 and Propositions 5.1–5.4. Choose 3 colors and ell=max(2,binom(N,2)). Restrict the host to the union of designated G-copies. A subgraph on at most N vertices has at most ell edges; selecting a designated copy per edge yields a family that extends to a forest of copies (not necessarily itself a forest). At any forest gluing, the overlap consists of zero vertices, one vertex or a common edge. For an induced restriction B in the union, with both pieces edge-bearing, set t=number of common vertices and z=number of common edges. The inductive two-density inequalities add, since
```
e(B)-1 = (e(B1)-1)+(e(B2)-1)+1-z
1-z <= m(2-t).
```
If one side has no edges it only adds vertices; single edges have density 1. Adding missing edges before this argument handles arbitrary noninduced subgraphs. Thus every small subgraph J has m2(J)<=m.

Consider the bipartite incidence graph of host edges and distinct F-copy edge sets in J. Two copies sharing >=2 edges have a proper nonempty-edge intersection I. Strict balance makes e(I)-1<m(v(I)-2), so inclusion-exclusion makes their union's two-density >m. Thus copies share at most one edge. If there is a shortest incidence cycle of length 2k, k>=3, nonconsecutive copies cannot share an edge (it shortens the cycle via a chord or a two-edge path). No edge lies in three cycle copies, including k=3 by the distinct cycle-edge vertices and pairwise linearity. Therefore e(U)=k(e(F)-1). In cyclic order, intermediate copies each save at least two vertices on attachment; the last saves at least three, since two distinct shared edges touch at least three vertices. Thus v(U)<=k(v(F)-2)+1. It follows that
```
e(U)-1-m(v(U)-2) >= m-1 > 0,
```
contradiction. Incidence is acyclic.

Root each nontrivial incidence component at a host-edge vertex. Order its copy vertices by nondecreasing depth. Each copy has at most one previously encountered edge; all its other edge vertices are children, not shared with an earlier copy. Pick two fresh distinct edges of each copy and interchange them. The pairs are disjoint, so completing the other domains by any different edge gives a single total fixed-point-free map. Every core copy, hence every G-copy, contains an edge and its image. This is a true simultaneous avoidance assertion, not a mere failure of a two-color Ramsey property. The no-copy case is immediate.

For any fixed-point-free map on the Ramsey host, the conflict graph on its edges has at most |S| edges in each induced vertex subset S because every conflict edge has a source in S and sources have outdegree one. It is 2-degenerate and properly 3-colorable. A monochromatic designated G-copy is f-free. Thus the host is unavoidable, while all its subgraphs on <=N vertices with >=2 edges are avoidable. A minimal unavoidable subgraph exists in the finite family and has >N vertices. Arbitrary N proves the missing cyclic branch, which combines with the source's Theorem 3.

## Formal evidence and independent extension

I inspected the actual A12 and A9 Lean sources at their recorded blobs. The A12 `Forest`, `FixedFree`, `Hit`, and `Unavoidable` predicates express the appropriate list-level hypotheses and exact quantifier order, not permutation-only avoidance. A9's `Linear`, `SDR`, `linear_avoidance_iff_sdr`, and slot analogue capture the actual finite family problem. Their logged kernel evidence is retained; I did not repeat their compilation runs. Instead I checked 26 additional named declarations under Lean 4.36.0-rc2: [EdgeCycle27.lean.gz](EdgeCycle27.lean.gz), blob fbf5aa226b77d63844c50deb820a2e49f7918b06, and [TriangleDensity27.lean.gz](TriangleDensity27.lean.gz), blob 65c13e6fb74996c58d1374e942c940dfe7105a4f. Both compile with --error=hasSorry and use standard axioms only (some declarations are axiom-free). The first independently proves a stronger full cyclic ordering and simultaneous short-power hit property; the second handles adjacency-level counting and the triangle threshold. Exact companion statements, proofs and remaining bridges are in [cyclic-power-triangle-density-agent27.md](cyclic-power-triangle-density-agent27.md). External Ramsey theory, graph-to-list representation, rooted incidence ordering, and the published forest branch remain mathematical, not fully Lean-formalized.

## Priority disposition

Scoped searches of the exact source title, authors, Conjecture 4, cyclic targets, minimal unavoidable graphs, edge mappings, and girth Ramsey in 2025–26 sources found the original paper, companion edge-mapping work and the RRS paper, but no earlier resolution of the full cyclic branch. RRS already gives the density and incidence-forest mechanism and a two-color consequence; the simultaneous common avoiding function is the additional argument required here. The original source itself handles triangles and certain disconnected targets; these are not claimed as new original solutions. The revised v2 still presents the conjecture. This reconciles A9's favorable independent search, with the direct official latest-version access limitation noted above. **Scoped priority cleared for this precise original conjecture under the intended convention.** Not a guarantee of absolute bibliographic novelty.

Disposition: promote this one original question to internally verified. The stronger cyclic-power and triangle-density results are companions awaiting independent review, not additional verified-original counts.
