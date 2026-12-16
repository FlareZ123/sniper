# One-toggle pair-profile transfer for induced saturation

**Status:** rigorous structural theorem; partial progress on Problem 8.1, not a complete solution and not a new negative family.

## 1. The one-toggle deck

Let H be a finite simple graph on h vertices. For each unordered pair e={u,v}, let
[
T_e := H \triangle e
]
be the graph obtained by toggling exactly that pair: delete e if it is an edge of H, and add e otherwise. Write
[
\mathcal D_1(H)=\{T_e:e\in\binom{V(H)}2\}.
]
The pair e remains distinguished in T_e.

A finite graph G is H-induced-saturated when G contains no induced copy of H, but toggling any pair of distinct vertices of G creates an induced copy of H.

## 2. Pair-cover lemma

**Lemma.** If G is H-induced-saturated, then for every pair x≠y in V(G), there are e={u,v} in \binom{V(H)}2 and an induced embedding of T_e into G that maps u,v to x,y.

**Proof.** Toggle xy in G and choose an induced H-copy in the toggled graph. The copy must contain both x and y: if it omitted either endpoint, the induced graph on the copy would be unchanged by the toggle, contradicting that G was H-free. Let u,v be the preimages of x,y under the isomorphism from H to this copy. Before the toggle, the adjacency of xy was opposite to the adjacency of uv in H, while every other adjacency on the copy was unchanged. Thus the copy as it sits in G is exactly H with uv toggled, namely T_e. ∎

## 3. Connectivity and diameter transfer

For a graph F, let κ(F) be vertex connectivity, λ(F) edge connectivity, and diam(F) its diameter (infinite when disconnected). Define
[
\kappa_1(H)=\min_{e}\kappa(T_e),\qquad
\lambda_1(H)=\min_{e}\lambda(T_e).
]
If every T_e is connected, also define
[
D_1(H)=\max_{e=\{u,v\}} d_{T_e}(u,v),
]
where the distance is between the distinguished endpoints, not the global diameter of T_e.

**Theorem.** Every finite H-induced-saturated graph G satisfies
[
\kappa(G)\ge\kappa_1(H),\qquad
\lambda(G)\ge\lambda_1(H).
]
If every distinguished pair is connected in its toggle template, then
[
\operatorname{diam}(G)\le D_1(H).
]

**Proof.** For vertex connectivity, suppose S is a vertex separator of G with |S|<κ_1(H). Choose x,y in different components of G−S. By the pair-cover lemma, x,y lie in an induced copy of some T_e. Removing the vertices of S that lie in this copy still removes fewer than κ(T_e) vertices, so the copy remains connected and gives an x-y path in G−S, a contradiction.

For edge connectivity, take a cut (A,B) of G with fewer than λ_1(H) crossing edges and choose x∈A,y∈B. Their toggle-template copy induces a nontrivial cut with no more crossing edges than (A,B), contradicting the definition of λ_1(H).

For diameter, take any x≠y. Their template copy contains a u-v path of length at most D_1(H); its image is an x-y path in G. ∎

**Endpoint-local sharpening.** The same proof lifts path packings, not just global connectivity: if every distinguished pair (u,v) in T_e has at least r internally vertex-disjoint paths (respectively, s edge-disjoint paths), then every pair in G has at least r (respectively, s) such paths. Thus the minima of the distinguished-pair path-packing numbers across the one-toggle deck can strengthen κ_1 and λ_1. This refinement is immediate from injectivity of the induced embeddings; the finite checker below tests the global-connectivity corollary.

Applying the theorem to the complement gives the corresponding restrictions on \bar G from the one-toggle deck of \bar H. Equivalently, compute the connectivity of the complements of the templates in \mathcal D_1(H).

## 4. Examples and limitations

- **Cycles.** For H=C_n (n≥5), deleting an edge gives P_n, whose distinguished endpoints have distance n−1 and whose vertex and edge connectivity are 1. Adding a nonedge gives a chorded cycle. Hence every C_n-induced-saturated host is connected and has diameter at most n−1.
- **A dense positive family.** Let H=K_m−e, m≥5. Its one-toggle templates are K_m and K_m−{e,f} for an edge f. The weakest template occurs when e and f share an endpoint; its vertex and edge connectivity are m−3, and the distinguished endpoints have distance 2. Thus κ_1(H)=λ_1(H)=m−3 and D_1(H)=2. The graph K_m itself is H-induced-saturated, so these restrictions do not imply nonexistence.
- **Bull and P4.** Deleting a pendant edge of the bull, or a bridge edge of P4, disconnects the distinguished endpoints. The profile therefore gives no positive connectivity or finite-diameter bound for these known negative cases. Their nonexistence proofs require additional structure.

This is a necessary host-structure theorem, not an all-host obstruction. In particular, it does not solve Problem 8.1 and does not change the verified complete-solution count. The current C_t separator and independent-shore analyses (including the A120 and A82 work) remain stronger, family-specific investigations; this theorem is a reusable baseline rather than a replacement.

## 5. Reproducibility

- `sims/check_one_toggle_profile.py` exhaustively checks the global connectivity and diameter transfer for all labelled H on 3 and 4 vertices and all host graphs through order 5, and includes the K_5−e positive regression and a finite bull search through host order 6. The bull search is only a finite regression, not a proof.
- `sims/OneToggleCut.lean` kernel-checks the supporting cut-count fact that deleting one edge removes at most one edge from any fixed cut. The full pair-cover theorem is proved above; it is not claimed to be fully formalized in Lean.

## 6. Next research use

Compute the one-toggle profile and, where useful, the endpoint-local path-packing profile for the unresolved candidate families. Combine these bounds with the existing prime-host/module-localization and separator arguments. A large profile alone is not a contradiction: the K_m−e family is an explicit positive example.