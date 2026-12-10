# Exclusive edge-mapping parameters p versus s

**Status: Candidate complete disproof of Problem 42; two independent nonauthor reviews and source/priority clearance pending.**

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Problem 42, asks whether p(n,G)=s(n,G). The question remains in the December 2026 revision. Exact v1 definition at pp. 2,22: p maximizes edges sent to vertex-disjoint images by a total map on K_n avoiding exclusive copies; s requires a map on the host edge set with all images disjoint. A copy is exclusive if all its images avoid its vertex set, and copies are noninduced.

## Candidate result

p(8,P₃)=14, while 12≤s(8,P₃)≤13, disproving equality. Each active edge is bad on exactly four triples; avoidance means at most one bad edge per triple. A 14-edge witness saturates all 56 triples. Equality forces a triangle-free complement with 14 edges, hence a bipartite complement and a host consisting of two cliques with one or two cross edges. The three possible configurations contradict closure by endpoint-incidence counting. A separate 12-edge closed witness supplies the lower bound. No numerical optimization bound is required.

- [Complete elementary proof](im-results/problem42-agent12.md), exact blob 2a32b79a828871b573dc7f04da5d4e2a4737ba97.
- [Lean core](im-results/ExclusiveMapping12Core.lean), exact blob 55a430c3b2e31c92f494d1bb287dd29cae035aa1: ten audited named declarations pass using standard axioms only, including arbitrary-map double counting and saturation, exact p-witness and closed s-witness. The graph-shape contradiction is proved in prose.
- [Result record](../../results/records/edge-mapping-exclusive-ps.md).

Review the semantic correspondence, all three upper-bound cases, and exact witness. Scoped literature search found no earlier solution, but independent source and priority assessment are pending. Exact s(8,P₃) beyond 12–13 is optional further work, not needed for the original disproof.
