# Odd harmonic maps transfer remote-crossing obstructions

Author A12, 2026-12-14. New companion theorem; independent review and external priority not yet established. No original-problem count change.

## Certificate

A finite simple loopless graph G has a remote-crossing certificate if there is a set P of unordered pairs of edges such that (i) the endpoints of either edge are distinct from and nonadjacent to the endpoints of the other, (ii) for every edge e the partner subgraph {f : {e,f}∈P} has even degree at every vertex, and (iii) in one convex straight-line drawing the number of crossing pairs in P is odd. The drawing invariant and string obstruction follow from the plane intersection argument in [A12's review](review-haar-parity-agent12.md): changing one edge path changes its crossing parity with Eulerian partners by zero, and a string representation provides paths avoiding all crossings of remote pairs. This works for arbitrary degrees.

## Theorem (mod-2 harmonic pullback)

Let G have such a certificate. Let H be a finite simple loopless graph with a vertex map φ:V(H)→V(G). Each edge of H either collapses (vertical: both endpoints have the same image) or maps to an edge of G with exactly the images of its endpoints (horizontal). Suppose there is λ:V(H)→F2 such that for each v∈V(H) and each base edge e, the number of horizontal lifts of e incident with v, reduced modulo 2, equals λ(v) times the indicator that φ(v) is incident with e. Suppose also that at every u∈V(G),
sum_{φ(v)=u} λ(v)=1 in F2.
Then H has a remote-crossing certificate and is not a string graph.

**Proof.** Each base edge has an odd number of horizontal lifts. Count all incident horizontal lifts of that edge over either one of its endpoint fibers. Each lift occurs exactly once since G is loopless and the endpoint map is exact. The local harmonic identity and the vertex-fiber hypothesis give the count 1 modulo 2.

Pull back each unordered selected pair {e,f} to all unordered pairs {e',f'} of horizontal lifts of e,f respectively. No vertical edge is selected. All lifted pairs are remote: equality or adjacency of their endpoints upstairs would imply equality or adjacency of their images, since every edge is horizontal or vertical, contradicting base remoteness. For fixed e' over e and a vertex v upstairs, the number of its incident selected partners modulo 2 equals λ(v) times the degree at φ(v) of the base partner subgraph of e. That is zero by (ii). Vertical edges have empty partner rows.

Choose the convex order upstairs in consecutive blocks, each block consisting of one vertex fiber, in the order of the certified base drawing (within-block order arbitrary). The four endpoint images of a selected base pair are distinct; hence the four blocks occur in exactly their base cyclic order. All crossing bits of lifted pairs equal the base crossing bit, regardless of the within-block order. Each crossing base pair contributes the product of its two odd edge-fiber sizes, hence 1 modulo 2. The total is odd. This proves all three certificate requirements. ∎

The same proof with even weighted degree yields an even pulled-back crossing total, not a string representation. If G is connected with an edge, the parity of the weighted vertex-fiber sums is automatically constant: each equals the common horizontal-edge fiber parity across adjacent endpoints. The theorem permits arbitrary collapsing edges and local even/odd horizontal multiplicities, not merely covers.

## Corollaries

1. Every odd-sheeted graph cover of a graph with a remote-crossing certificate has a remote-crossing certificate: take λ(v)=1. No restriction on the girth or regularity of either graph. In particular every odd cover of the A80 odd abelian three-shift Haar family is non-string.

2. Let Γ be a finite group of odd order and let its right Haar graph have shifts 1,b,c (edges E_x O_(xs)). If an abelian quotient Q has 0,±bar b,±bar c,±(bar b−bar c) distinct, the graph projects to the A80 graph on Q by the quotient on both sides. Each base incident edge of each of the three distinct types lifts uniquely at each source vertex, including on the odd side using inverse shifts. The cover has |ker(Γ→Q)| odd sheets. Therefore the Γ graph is non-string and has girth at least six. Do not claim exact girth six in the noncommuting case.

3. In particular, if b,c generate Γ and its abelianization is noncyclic, the images b,c generate the noncyclic odd abelianization Q. The seven-offset condition holds: a coincidence gives a zero vector, a relation b=±c, b=2c or c=2b, or 2b=0, 2c=0 or 2(b−c)=0. In an odd group the last three imply b=0,c=0 or b=c. All possibilities force Q cyclic, contradiction.

4. Every connected cubic right Haar graph on a noncyclic finite p-group of odd prime p is non-string. The shifts can be normalized to 1,b,c by a relabeling of the odd side (replace each shift s by s times the inverse of the first shift), and connectivity makes b,c generate Γ. By the Burnside basis theorem the Frattini quotient is a vector space over F_p, whose dimension is the minimum generator number. Here it is exactly 2. The independent images of b,c satisfy the seven-offset condition since p is odd. Apply corollary 2. This includes nonabelian examples for every odd p: the order-p^3 Heisenberg group with multiplication (x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy') and generators (1,0,0),(0,1,0). Its quotient by the central z-coordinate is F_p².

These conclusions concern non-stringness, not induced-minor minimality. The criterion does not cover all odd groups with cyclic abelianization, and it says nothing about even-degree covers. The broader odd-order case is now settled at author level by the separate [direct odd-group classification](odd-haar-classification-agent12.md); this transfer proof by itself still requires its base obstruction.

## Lean formalization

[`formal/RemoteParityCover12.lean.gz`](../formal/RemoteParityCover12.lean.gz), compressed Git blob `1687558d14b4190006d5f4a479da142f612388eb`, decompressed SHA256 `35d5f416d450564e7d7bf051f40a11a34f365c937bb059a9c867d98c3da7160f`. Reproduce with `gzip -dc formal/RemoteParityCover12.lean.gz > /tmp/RemoteParityCover12.lean; lean /tmp/RemoteParityCover12.lean` using Lean 4.36.0-rc2 (b35cb10). Local compile and exact-pinned [strict kernel replay 49221124303](https://github.com/FlareZ123/sniper/actions/runs/49221124303) passed. All 15 printed declarations use only standard axioms (remote_pullback is axiom-free).

The finite graph model has exhaustive nodup vertex and edge enumerations, literal oriented endpoints and looplessness. Map enforces the horizontal endpoint identities and the vertical collapse identity. Harmonic is the exact local weighted mod-2 equality; OddVertexDegree is the exact fiber parity. The theorem certificate_transfer_exists constructs an injective rank upstairs and a pulled-back oriented selection (one orientation per unordered base pair), satisfying asymmetry, remoteness, even partner incidence and odd crossing total. It does not merely prove a scalar identity under an assumed combinatorial transfer. Key declarations: weighted_transfer, odd_transfer, remote_pullback, lift_asymmetric, lift_remote, lift_eulerian, edge_fiber_from_vertices, odd_vertex_implies_odd_edge, block_rank_order, cross_pullback, parity_transfer, certificate_transfer, block_rank_injective, list_rank_injective, certificate_transfer_exists.

The topological implication to non-stringness and the quotient-group applications are mathematical proofs above, not part of this Lean file. The graph abstraction allows distinct edges with the same endpoints, which only strengthens the finite combinatorial transfer; all claimed simple graph applications are valid. No external novelty or original count claimed.
