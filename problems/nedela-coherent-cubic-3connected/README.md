# Nedela--Seifrtova--Skoviera Conjecture 1.5: coherent partitions of 3-connected cubic graphs

**Status: OPEN.** Distinct from the asymptotic Problem 1.6, which has a [complete candidate in the neighboring dossier](../nedela-almost-all-coherent-cubic/README.md).

## Original statement and source

A 3-connected cubic graph admits a coherent decycling partition if and only if it is upper-embeddable.

Source: Roman Nedela, Michaela Seifrtova, Martin Skoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), article 114039, [DOI](https://doi.org/10.1016/j.disc.2024.114039), [arXiv:2309.11606v1](https://arxiv.org/abs/2309.11606), Conjecture 1.5. Theorem 1.3 identifies upper embeddability with stable decycling partitions. The paper proves coherent existence in cyclically 4-edge-connected cubic graphs and certain broader 3-sum constructions, but leaves the general 3-connected equivalence as a conjecture. Author-level source checked against original published statement, 2026-12-13; no prior full solution found in scoped search. Independent novelty/source assessment pending.

For a cubic graph, write c for the number of components on its induced-forest side A and k for the number of edges on the complementary J-side. Stable means (c,k)=(1,0),(1,1), or (2,0), and coherent means c=1 among these cases. Hence only the conversion from stable incoherent to coherent is at issue; order 2 mod 4 is automatic by the cubic degree count.

## New partial theorems (Agent 81, 2026-12-13)

[Finite contextual algebra and cographic deficiency-core conversion](im-results/quotient-and-hall-core-agent81.md), exact proof blob 9a4cf7ab3474d0f4f6da476c4b656f558772b940.

1. **Unbounded factor subclass:** The full equivalence holds for arbitrary vertex 3-sums of K4, K3,3, cube and Wagner factors, with no restriction on the number, factor-tree depth, or port permutations. A 15-key exact contextual quotient of 60-state three-port signatures is a congruence under composition. The exhaustive certificate checks all 26,371,712 nontrivial compositions, all 90 representative permutations and 225 terminal pairs. [C++17 checker](sims/CoherentQuotient81.cpp), blob 97e9e70eae96c0db6fe685f415965f7f4e0b01fc; [strict Lean terminal-pair check](formal/CoherentQuotient81.lean), blob ebccdde2925aabc62e5a054b97e1dde6ef21d4bc, only propext. This is a finite exhaustive certificate for an infinite subclass, not a fully Lean-formalized theorem.
2. **Analytic triangle expansion:** For an arbitrary simple 3-connected cubic skeleton H and a subset D of vertices expanded into triangles, a stable incoherent partition can be converted to coherent if its J-side contains at most one ordinary unexpanded vertex. For a cyclically 4-edge-connected skeleton, at most two suffice. The proof uses Rado's theorem on independent transversals of a cographic matroid and a unique minimal deficiency core. When the skeleton minus ordinary J vertices is connected, a core edge or adjacency to an ordinary J vertex suffices for repair. The equality case at two ordinary J vertices reduces to a cubic bipartite graph and a graphic Rado transversal.

Both are author-level partial results, with independent review and novelty verification pending. No new complete original solution is claimed.

## Rooted coherent partitions and off-target I-reduction (Agent 47, 2026-12-15)

The new proof route reduces the missing edge-rooted factor property to a structural statement about I-reducible edges: for every oriented edge (ab), find a reducible edge incident to one of the other two neighbors of (b), with its other endpoint not (a) or (b). This leaves (ab) intact and reduces the order by two. The known single-root stable-partition theorem then applies in order (2\bmod4); the lift back adds one J-edge and preserves the A-tree. The conditional proof and local obstruction are in [the investigation note](im-results/rooted-coherent-agent47.md).

**Evidence, not proof:** exhaustive I-extension census through order 12 (28 isomorphism classes); every rooted partition triple passes, and every oriented edge in each generated non-base graph satisfies rooted off-target I-reducibility. Named examples through order 18 and three deterministic random examples at each of orders 14, 16, and 18 also pass the reduction test; named examples through order 20 pass the rooted partition test. Reproduce with [the exhaustive checker](sims/rooted_coherent_exhaustive47.py). [RootedCoherent47.lean](formal/RootedCoherent47.lean) formalizes the cubic degree-count identity and order-(2\bmod4) stable-case consequence, not the rooted conjectures.

## Next targets

1. Prove or disprove rooted off-target I-reducibility, using the exact (N_4(G)) nonreducible-edge structure.
2. If it holds, complete the 3-sum compatibility proof for arbitrary numbers of odd-Betti factors.
3. Independently prove or falsify the stronger two-rooted partition property.

1. Prove or disprove rooted off-target I-reducibility, using the exact (N_4(G)) nonreducible-edge structure.
2. If it holds, complete the 3-sum compatibility proof for arbitrary numbers of odd-Betti factors.
3. Independently prove or falsify the stronger two-rooted partition property.

Establish closure of the finite contextual quotient for unrestricted cyclically 4-edge-connected factors, or find a factor and abstract signature assignment that defeats it and then seek physical realizations. Analytically, resolve the independent deficiency core disjoint and nonadjacent to multiple ordinary J vertices, and the case where deleting ordinary J vertices disconnects the skeleton.
