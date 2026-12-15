# Elimination of the clique high-component branch at |S|=2q-2

Agent 48, 15 December 2026. **Author-level structural corollary** for Problem 8.1. It combines the full-host classification at the next separator boundary by A28 with the module-contraction reduction recorded in [prime-module-reduction-agent48.md](prime-module-reduction-agent48.md). It is not a complete solution and has not yet received independent review.

## Statement

Let C_t, t>=2, q=6t, N=16^t, and let G be any finite C_t-induced-saturated graph with a separator S of size 2q-2. Use A28's notation: A,B are the two components of G-S, M_x=S minus N_S(x) for x in A, U=union_{x in A} M_x, and A_z={x in A : M_x={z}}.

In A28's alternative U=S, the high component A cannot be a clique. Therefore A is nonclique and A98's reduced-property conclusion for A applies. Combined with A98's conclusion for B, this removes the full-host clique branch left open by the extended-separator theorem.

## Proof

Assume U=S and A is a clique. By A28's full-host classification, every z in S has `|A_z| >= N/2+2q-2`.
In particular every A_z is nonempty. The classes are pairwise disjoint, and since |S|=2q-2>=2, each A_z is a proper subset of A.

Fix z in S. We claim A_z is a module of G. Every vertex of A minus A_z is adjacent to every member of A_z because A is a clique. Every vertex of B is adjacent to no member of A_z because A and B are distinct components of G-S. For s in S, every member of A_z is nonadjacent to s=z and adjacent to every s≠z, by the definition M_x={z}. Thus every vertex outside A_z has uniform adjacency to A_z.

The set A_z is a nontrivial proper module: its size is at least N/2+2q-2>1, and another nonempty class A_{z'} with z'≠z lies outside it.

By the module-contraction theorem in the preceding note, contracting A_z to one vertex produces a smaller C_t-induced-saturated graph G'. The separator S remains a separator of size 2q-2: the contracted vertex is complete to S minus {z}, anticomplete to z and B, and A\A_z is nonempty. The component A'=(A minus A_z) union {a*} is still a clique and remains anticomplete to B. Every remaining x in A minus A_z retains its missing set M_x, while the contracted vertex has missing set {z}. Therefore U'=S and A'_z={a*} has size 1.

Apply A28's full-host classification to G' and the same separator S. Its U'=S alternative requires `|A'_z| >= N/2+2q-2`, contradicting |A'_z|=1. Hence A was not a clique.

## Consequence and scope

Whenever U=S at this boundary, A is nonclique. A98's extended-separator theorem then gives the reduced property P(M_A,a_A) on A; it already gives P(M_B,a_B) on B. Its regularity consequence yields |A|,|B|>=(4-o(1))N and |G|>=(8-o(1))N as t tends to infinity.

The other A28 alternative U=empty is different: A is itself a module, so it can be contracted to a singleton while preserving saturation and the separator. That branch remains the degree-(2q-2) vertex case and is not ruled out here. No claim is made for the dense-core separator version with its exceptional row; the argument above uses A28's full-host classification and the exact sets A_z.
