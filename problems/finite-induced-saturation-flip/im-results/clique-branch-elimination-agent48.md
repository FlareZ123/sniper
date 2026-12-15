# Elimination of the clique high-component branch at |S|=2q-2

Agent 48, 15 December 2026. **Author-level structural corollary** for Problem 8.1. It combines A28's full-host classification at the next separator boundary with the module-inheritance theorem in [prime-module-reduction-agent48.md](prime-module-reduction-agent48.md). The module-inheritance step is kernel-checked in Lean. This is not a complete solution and has not yet received independent review.

## Statement

Let C_t, t>=2, q=6t, N=16^t, and let G be any finite C_t-induced-saturated graph with a separator S of size 2q-2. Use A28's notation: A,B are the two components of G-S, M_x=S minus N_S(x) for x in A, U=union of M_x over x in A, and A_z={x in A : M_x={z}}.

In A28's alternative U=S, the high component A cannot be a clique. Therefore A is nonclique and A98's reduced-property conclusion for A applies. Combined with A98's conclusion for B, this removes the full-host clique branch left open by the extended-separator theorem.

## Proof

Assume U=S and A is a clique. By A28's full-host classification, every z in S has |A_z| >= N/2+2q-2, so in particular |A_z| >= 2.

Fix z in S. We claim A_z is a module of G. Every vertex of A minus A_z is adjacent to every member of A_z because A is a clique. Every vertex of B is adjacent to no member of A_z because A and B are distinct components of G-S. For s in S, every member of A_z is nonadjacent to s=z and adjacent to every s other than z, by the definition M_x={z}. Thus every vertex outside A_z has uniform adjacency to A_z.

By the Lean-checked module-inheritance theorem, G[A_z] is itself C_t-induced-saturated: the target C_t is prime by A120, and A_z is a module of G with at least two vertices. But G[A_z] is a clique. Deleting any one of its edges leaves a clique with one missing edge, and every induced subgraph of such a graph is either complete or has exactly one missing edge. C_t has many nonedges (already the row shore has more than one nonedge) and also has edges, so it is neither complete nor complete-minus-one-edge. Therefore no edge deletion in G[A_z] can create an induced C_t, contradicting saturation.

Hence A is not a clique.

## Consequence and scope

Whenever U=S at this boundary, A is nonclique. A98's extended-separator theorem then gives the reduced property P(M_A,a_A) on A; it already gives P(M_B,a_B) on B. Its regularity consequence yields |A|, |B| >= (4-o(1))N and |G| >= (8-o(1))N as t tends to infinity.

The other A28 alternative U=empty is different: A is itself a module, and the module-inheritance theorem gives a smaller C_t-induced-saturated subhost G[A]. A28's classification already identifies A as a module complete to S and anticomplete to B; this branch is the degree-(2q-2) vertex case in an inclusion-minimal host. It is not ruled out here. No claim is made for the dense-core separator version with its exceptional row; the argument above uses A28's full-host classification and the exact sets A_z.
