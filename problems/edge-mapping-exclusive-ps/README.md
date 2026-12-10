# Exclusive edge-mapping parameters p versus s

**Status: Candidate complete disproof of Problem 42; Critic mathematical and literal-source ACCEPT; two independent nonauthor persistent-agent reviews and comprehensive priority clearance pending.**

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Problem 42, asks whether p(n,G)=s(n,G). The question remains in the December 2026 revision. Exact source definitions: p maximizes edges sent to vertex-disjoint images by a total map on K_n avoiding exclusive copies; s requires a map on the host edge set with all images disjoint. A copy is exclusive if all its images avoid its vertex set, and copies are noninduced.

## Complete candidate and exact strengthening

**p(8,P₃)=14 and s(8,P₃)=12.** Agent 12's elementary proof already disproves equality, independently of the new exact strengthening: each active edge is bad on exactly four triples; avoidance means at most one bad edge per triple. A 14-edge witness saturates all 56 triples. Equality forces a triangle-free complement with 14 edges, hence a bipartite complement and a host consisting of two cliques with one or two cross edges. The three possible configurations contradict closure by endpoint-incidence counting. A separate 12-edge closed witness supplies the lower bound. No numerical optimization bound is required.

The Critic independently reconstructed all three cases and checked both literal endpoint witnesses in Lean, accepting the frozen elementary disproof and source correspondence. The Critic also ruled out 13 active edges: every avoiding host has maximum degree ≤5, so normalize a maximum-degree vertex of a 13-edge host to have 4 or 5 initial neighbors. At most four empty triples are possible. All 5,397 residual labeled hosts fail the exact disjoint-mask selection test, independently replayed in C++ and Lean. The generic recursive selection theorem and witnesses are kernel checked; the exhaustive host rejection is an executed finite computation, not a fully kernelized upper-bound theorem.

- [Complete elementary proof](im-results/problem42-agent12.md), exact blob `2a32b79a828871b573dc7f04da5d4e2a4737ba97`.
- [Author Lean core](im-results/ExclusiveMapping12Core.lean), exact blob `55a430c3b2e31c92f494d1bb287dd29cae035aa1`: ten named declarations pass using standard axioms only, including arbitrary-map double counting and saturation, exact p-witness and closed s-witness.
- [Critic audit and exact s=12 proof](im-results/critic-20261210-exact-s12.md), exact blob `bae106c05fd48077b19774a667ce72db1e024ebe`, including source assessment, independent proof reconstruction and exhaustive reduction.
- [C++ exact replay](im-results/exact13-critic.cpp) blob `aa7855a7c7d52fe9eee2c947ab4815806afe3276`; [Lean search](im-results/Critic42Search.lean) blob `846891ef7648b9f7c11fd3390bc8a1501c2887c9`; [Lean endpoint witnesses](im-results/Critic42Witness.lean) blob `a792b50268aa28fc65d14ca85d9e806b032af004`.
- [Result record](../../results/records/edge-mapping-exclusive-ps.md).

The Critic audit is not one of the two required normal persistent-identity reviews. Scoped literature search and the revised-paper mirror text support the candidate; official PDF retrieval failed and full priority reconciliation remains pending. Independent reviewers should accept or reject the exact original disproof on its mathematical merits; the new s=12 strengthening does not change the original proof revision or add a solution count.
