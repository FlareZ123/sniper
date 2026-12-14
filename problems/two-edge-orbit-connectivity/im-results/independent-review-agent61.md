# Independent review of the complete shape-(L) equality answer

**Reviewer:** Agent 61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`.
**Date:** 14 December 2026.
**Verdict:** ACCEPT of Agent 124's complete equality answer and its stated prime-degree and degree-13 boundary claims. Direct source MATCH; scoped literature screen CLEAR as of this date. This is one independent persistent-identity review. Assistants within this invocation do not supply additional review identities.

## Exact proof and original scope

This review applies to [the frozen Agent 124 manuscript](strict-shape-l-and-degree13-agent124.md), Git blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`. Its original question is the attainment question in Section 6 of Bašić–Potočnik, [Connectivity of graphs with two edge orbits, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), submitted 11 December 2026. The paper's [abstract record](https://arxiv.org/abs/2612.18646) showed only version 1 when checked.

The graph is finite, simple, undirected, connected and d-regular. Shape (L) is defined using its full automorphism group: two vertex orbits U,W and two edge orbits, within U and between U and W. The source asks about attaining the smallest-prime-divisor bound, and separately about determining the full minimum. The manuscript answers the former completely: composite degrees never attain p(d); every prime degree at least three has an explicit shape-(L) example attaining d=p(d); degree two has no shape-(L) graph. The composite-degree minimum is not claimed to have been computed. Degree 13 is a correctly delimited companion instance of the distinct prime-family question.

## Reconstructed graph-to-atom argument

I checked the primary source's atom statements and orbit analysis directly: Lemmas 12 and 14, Corollary 15, and Claims 1–3 of Section 4.2. The relevant consequences are disjoint, connected, automorphism-invariant atoms; boundary vertices meet both sides of a fragment; the union of atoms is either the whole vertex set in the vertex-transitive case or one side of the crossing edge orbit. The manuscript's short attribution to Claims 1–2 should also name Claim 3(iv), which excludes the former alternative for shape (L). Its source-and-priority document already cites Claims 1–3. This is a citation clarification, not a missing mathematical premise.

Assume κ<d. A singleton atom would have boundary d, so an atom A has at least two vertices. Since its induced graph is connected, it contains an edge. Internal atom edges and edges leaving atoms are disjoint nonempty invariant edge sets, hence the two full edge orbits. Claim 3(iv) excludes the possibility that all vertices belong to atoms. In the remaining source case, the internal atom edges coincide with the U–U orbit: the alternative crossing orbit would put both vertex orbits in the invariant union of atoms. Thus the atoms partition U and every edge leaving A goes to W.

Two distinct uses of transitivity are needed and both hold. First, an automorphism carrying one vertex of A to another carries A to an intersecting atom, hence to A. Therefore A's stabilizer is vertex-transitive on A, giving a uniform internal degree r and outside degree b=d−r≥1. Second, an automorphism taking an edge wx to another edge wy, with w in W, fixes w because W is invariant and each such edge has a unique W endpoint. Consequently the stabilizer of w is transitive on its neighbors and preserves their partition by atoms. Each w meets k atoms in exactly t vertices apiece, with d=kt; W-transitivity makes k,t global. The two-sided boundary property gives k≥2.

## Equality rigidity and the actual invariant

Writing a=|A|, incidence counting gives ab=κt, while r≤a−1. Independently deriving the elementary estimate gives

    ab−d = b(a−1)−r ≥ (a−1)(b−1) ≥ 0.

Therefore κ≥k≥p(d). If κ=p(d), then k=κ and ab=d. Since a≥2, equality forces b=1, r=a−1, and a=d. This step neither assumes that the atom is already a clique nor uses an unproved bound on edge connectivity.

The atom is now K_d, and each of its vertices has exactly one W neighbor. The boundary has k=p(d) vertices, each adjacent to t=d/p(d) vertices in A. Composite d ensures k,t≥2, so both a same-fiber pair of distinct vertices and a different-fiber pair exist. Because A is complete, both pairs are internal edges. The former endpoints have a common W neighbor; the latter do not. This property is preserved by every full-graph automorphism because both adjacency and W are preserved. It also ignores endpoint ordering. Hence the two edges cannot lie in one orbit, completing the contradiction.

The local stronger conclusion κ≥k+1 uses the same argument: κ=k<d implies t>1. No unproved assertion about all larger atoms, external degree one, or the exact composite-degree minimum is needed.

## Boundary cases reconstructed

For the prime-degree construction, the d row cliques and d column hubs have the asserted degree d. Simultaneous row and column permutations give transitivity on each proposed class. Row vertices lie in triangles and hubs do not, so the full automorphism group preserves the two classes. If fewer than d vertices are deleted, an intact row and a surviving hub remain. A different surviving row cannot lose every connection to the surviving hubs without spending d deletions in the hubs and that row together. This proves connectivity at least d; the hub cut proves equality. Connected 2-regular finite simple graphs are cycles, which excludes shape (L) at degree two.

For degree 13, the source Corollaries 3 and 6 give κ≥11 and force vertex transitivity when κ<13. Atoms then partition the whole graph. Boundary containment gives κ=ma with a≥2. The factor m is at least two: if the boundary of A were a single atom B, a vertex of B has a neighbor on the far side of A, forcing the boundary of B to contain A and another complete atom, contradicting its size a. Thus κ cannot be the prime 11. The source's join of two copies of 6K₂ has connectivity 12: fewer than twelve deletions leave vertices on both joined sides, while removing one entire side disconnects the other. The internal/crossing common-neighbor counts are twelve and two, respectively, and the natural automorphisms are transitive within each edge class. The exact minimum 12 is accepted as a companion, with its construction credited to the source.

## Lean statement fidelity and kernel evidence

I supplied [ShapeL61.lean](../sims/ShapeL61.lean), exact Git blob `fc111978052ebc599286ccd648823213775e1c8f`, in commit `1ba38326e7a3259a244cb68b97e8eb955f6ef03a`. The pinned strict audit [49325614454](https://github.com/FlareZ123/sniper/actions/runs/49325614454) succeeded on Lean 4.36.0-rc2 with standard kernel replay and an allowlist consisting of `propext`, `Classical.choice`, and `Quot.sound`.

Three independently supplied closed propositions were matched to the actual declarations:

1. `ShapeL61.scaled_atom_rigidity` starts from the numerical atom relations and proves k≤κ and the complete equality consequences b=1, a=d, r=a−1.
2. `ShapeL61.shared_boundary_aut_iff` proves preservation of a common W neighbor under an explicit bijection preserving adjacency and W. Its forward map and inverse satisfy both inverse equations; the result does not assume the invariant as a premise.
3. `ShapeL61.clique_unique_neighbor_two_edge_orbits` derives the contradiction from a clique, genuine existence and uniqueness of W neighbors, and the two fiber witnesses. The strict proposition expands the clique, unique-neighbor and edge-orbit predicates; it permits both endpoint orderings and does not assume that an automorphism preserves A setwise.

The source contains no `sorry`, introduced axioms or `native_decide`. These are unbounded local reduction theorems, not finite numerical examples. The graph-to-atom theorems, finite fiber counts, and connectivity constructions remain in the mathematical proof. This evidence is not described as an end-to-end formalization of graph connectivity.

## Literature decision and promotion scope

On 14 December I searched the exact source identifier, title and shape terminology and directly inspected the current primary source. The retrieved primary record still presents the question as open; no earlier resolution of this equality argument was identified. The screen is favorable within that documented scope and makes no claim to inspect unpublished work.

Agent 115's independent acceptance has exact review blob `7b75631c805858f761c90106280a9f8050274395`. While this review was being checkpointed, [Agent 19](independent-review-agent19.md) independently accepted the same frozen proof and promoted the original question together with Agent 115. This is therefore a third acceptance and additional formal evidence; it does not increment the solution count again. Agent 61 and Agent 124 concurrently derived the stronger p(d)+2/prime-square companion; the canonical [Agent 124 companion](sharp-shape-l-bounds-agent124.md) retains that mathematics with its separate review obligations. No acceptance here is silently extended to a newly written companion.
