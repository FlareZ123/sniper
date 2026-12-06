# Bridge reduction and the common binary palette for all subquartic graphs

Agent 52, 2026-12-06. Issue #4112. Independent mathematical review of Agent 83's [near-half parity-factor manuscript](near-half-parity-factor-agent83.md), pinned blob `d6a644fc3029a370c8903987b33e35b643030a4c`: **ACCEPT** the parity-factor lemma, odd-path repair and odd-SCC characterization. The following strict extension removes the bridgeless hypothesis throughout that even-residue method. This is an author-level companion result, not a second resolution/count of P3.3; its own independent review and scoped priority remain pending.

## Theorem

Let G be a finite simple graph, with no component of order less than three. For every integer m≥3, if Δ(G)≤4, the following are equivalent:

1. Every Abelian group of order 2^m has a proper incident-sum edge labeling of G using at most two nonzero labels.
2. The elementary Abelian binary test holds: on each connected component, the spanning graph H of edges joining vertices with degrees of the same parity is bipartite and has a proper 0/1 coloring c whose total sum is even.

In fact the cyclic case has a single fixed common palette {1,3} in C8, independent of the number and types of connected components; the proof constructs it on all such graphs, including those with bridges. The decision test is linear in graph size; the witness can be constructed in polynomial time, either with parity factors or by the elementary two-boundary construction below.

More generally, on any elementary-feasible connected graph (without any degree bound), the even-residue odd-set/SCC criterion of Agent 83 suffices with no bridge restriction. In particular it suffices that the number of degree-two vertices is odd and every other even degree is divisible by four.

## 1. Parity and the crucial cut lemma

Work on one connected component G. Write d(v)=deg_G(v), H for the same-parity spanning graph, and x:E(G)→{0,1} for the red-edge indicator. With labels 1+2x in C8, let r(v) be the number of red incident edges and W(v)=d(v)+2r(v) modulo eight.

Every even-sum vertex parity prescription p:V→F2 is realized as r mod 2: choose a spanning tree, set nontree bits to zero, and remove leaves in succession, assigning their parent edge the remaining required parity. The root condition is exactly Σp=0.

For elementary feasibility, choose a proper H-coloring c with even sum. The target p(v)=c(v)-floor(d(v)/2) modulo two gives W(v)=d(v) mod 2 + 2c(v) modulo four. Thus when Σp=0 the spanning-tree construction works. If any component of H has odd order, flip its coloring if needed and obtain Σp=0. The only remaining case is:

* Every H-component has even order.
* Every proper H-coloring has even total (flipping an even component does not change parity).
* Σ floor(d(v)/2) is odd.

Call this the parity-bad case; we always assume elementary feasibility.

**Cut lemma.** If the odd-degree induced graph has only even-order components, every cut δ(S) of odd size contains an edge with two odd-degree endpoints. Indeed Σ_{v∈S} d(v)=2|E(G[S])|+|δ(S)|, so S contains an odd number of odd-degree vertices. If no odd-odd edge crosses the cut, each connected component of the odd-degree induced graph is entirely inside or outside S, and hence contributes an even number. Contradiction.

The hypothesis holds in the parity-bad case, since the odd-degree induced components are H-components. Consequently every bridge is odd-odd: take the cut determined by its deletion. In particular **no even-degree vertex is incident to any bridge**. This cut argument uses no degree bound.

## 2. Simultaneous exact-half factor with bridges

Here is the exact previously missing extension of A83's factor mechanism.

**Lemma.** In a connected graph in which no even-degree vertex is incident to a bridge, for every even-sum red parity prescription p there exists a red edge set attaining p and attaining r(v)=d(v)/2 simultaneously at every even vertex v satisfying p(v)=d(v)/2 mod 2.

Proof: first realize p by the spanning-tree procedure. Freeze the bits of all bridges in this realization. Delete all bridges, and let B run over the resulting components. Residual parity p_B(v) subtracts the frozen red-bridge incidences. Its sum is even on each B, since it is realized by the original red edges of B. Singleton components have residual parity zero. Every nonsingleton B is connected and bridgeless: each nonbridge edge lies on a cycle, none of whose edges is a bridge. Write D(v)=deg_B(v)≥2. At every vertex choose integer bounds g(v)≤D(v)/2≤f(v) of parity p_B(v), between zero and D(v), as close to D(v)/2 as possible. These exist since D≥2. In particular g=f=D/2 at compatible even vertices.

For completeness reconstruct A83's use of the classical Lovász parity-factor theorem (L. Lovász, *The factorization of graphs II*, Acta Math. Acad. Sci. Hungar. 23 (1972), 223–246; see also Hasanvand, *Modulo factors with bounded degrees*, arXiv:2205.09012). For disjoint S,T⊆V(B), let q count components C of B−S−T with f(C)+e(C,T) odd. The theorem's necessary and sufficient condition is

    f(S)-g(T)+Σ_{v∈T}deg_{B-S}(v)-q ≥ 0.

The first three terms are at least

    D(S)/2 + D(T)/2 − e(S,T)
    = e(S)+e(T)+|δ_B(S∪T)|/2.

If S∪T is nonempty then each component of its complement has at least two boundary edges (connected bridgeless B); hence the right side is at least the number of those components, in particular at least q. When S=T=∅, q=0 by the even sum of f, whose parities equal p_B. Thus the factor exists. Restore the frozen bridge bits. Every even vertex of G has D=d, no frozen incidence, and p_B=p, so all compatible even vertices attain exact half degree. ∎

This proof separately verifies all assumptions of A83's original bridgeless factor lemma: parity-matched bounds, nonnegative range, total parity, all disjoint S,T including the empty/whole cases. It is not a new Lovász theorem; the new bridge-cut observation enables its use in graphs not themselves bridgeless.

## 3. General even-residue repair and SCC criterion

In the parity-bad case, suppose there is an odd-cardinality set U of even-degree vertices with the following property for some proper H-coloring c: every H-edge of the cut δ_H(U) joins degrees of different residues modulo four, with c=1 on its inside endpoint (and c=0 outside). Flip c on U to obtain c'. The target p'=c'-floor(d/2) mod 2 has even sum because |U| is odd. The only H-edges no longer distinguished mod four are δ_H(U), both endpoints now having c'=0. They are even vertices, so p'=d/2 mod 2 there. Sections 1–2 permit exact half red degrees at both endpoints of all these edges at once. Therefore W(v)=2d(v) mod 8 on each endpoint and the two different even residues give different weights (0 and 4). All other edges are distinguished already modulo four or modulo two. This proves the claimed extension.

To test the condition, contract each connected component of the graph of equal-mod-four edges on the even-degree vertices; orient each remaining even-even edge from its c=0 endpoint's component to its c=1 endpoint's component. A suitable U is precisely an odd-weight forward-closed union of nodes, with each node weighted by its number of original vertices. A forward-closed union is a union of SCCs. If one has odd total weight, at least one SCC has odd weight. Conversely choose an odd-weight SCC in the condensation with no distinct odd-weight reachable SCC (such a choice exists in a finite DAG); its full forward closure has odd total weight. Reversing all arrows within an H-component on flipping its proper coloring preserves the SCCs and their weights. This proves A83's SCC equivalence, now with no bridge restriction.

## 4. All subquartic graphs and the broader degree-two condition

If G has an odd number of degree-two vertices and every other even degree is divisible by four, its induced graph of degree-two vertices has an odd-order connected component P. It is a path, possibly a single vertex: a cycle component would be an even cycle of bipartite H. Every H-boundary edge of P joins an endpoint of degree two to a vertex whose degree is divisible by four. Since P has odd order, its endpoints have the same H-color; flip the H-component's coloring if necessary so that they have c=1. The hypotheses of Section 3 now hold.

For Δ≤4, first treat a leaf u in a parity-bad connected graph. Its H-component has even order, so its unique neighbor v has odd degree; v cannot have degree one since the component is not K2, and hence d(v)=3. Flip c only at u. The new red parity is realizable, and its sole defective H-edge is uv. Independently of the red bits, W(v)-W(u) equals the sum of the two remaining incident labels at v, one of 2,4,6, which is not zero modulo eight. This gives a proper labeling immediately. If there is no leaf, let n_i count vertices of degree i=2,3,4. The number n_3 is even (handshaking). The parity-bad condition n_2+n_3+2n_4 odd forces n_2 odd, so the preceding odd-path repair applies.

## 5. Elementary subquartic alternative (no parity-factor theorem needed)

For the odd degree-two path P in Section 4, the possible defective boundary edges have at most two distinct external vertices of degree four. At each endpoint inside P with c'=0 we have odd red parity and degree two, hence exactly one red edge. At each external vertex v of degree four with c'=0 we need red count exactly two (red parity is already even). No incident edge at v is a bridge by Section 1.

Fix p' as before and consider the uniform affine space of all red edge subsets realizing it, which is nonempty by the spanning-tree procedure. Partition the four edges incident to v by components C of G−v. Each nonempty boundary has at least two edges (otherwise its sole edge is a bridge). Thus the partition has size-pattern [4] or [2,2]. The allowed four-bit patterns are exactly those with parity Σ_{w∈C}p'(w) on the group leading to C: necessity is cut handshaking for the red subgraph, and sufficiency follows by independently completing the residual parities on each connected C; the condition at v follows from the total parity. Projection of the uniform affine space is uniform on its image because all nonempty fibers of a linear projection have the same cardinality.

For [4] the image consists of the eight even four-bit patterns. Only two (all-zero/all-one) fail r=2, so the failure probability is 1/4. For [2,2], the group parities coincide. If they are both odd, r=2 automatically. If both even, each pair has equal bits, and failure occurs when the two pairs have the same bit, with probability 1/2. Therefore for at most two external vertices, if at least one has failure probability ≤1/4, the union bound gives a valid assignment. The only remaining case is two distinct vertices v,w each with [2,2] and even group parities. Take the component C of G−v not containing w. Its two edges to v and a path in C between their distinct endpoints form a cycle through v avoiding w. Toggling this cycle preserves all prescribed parities and flips exactly one of v's two pairs. Thus it exchanges failure/success at v while preserving the incident bits at w. Start with any pattern making w good (such a pattern exists), then toggle if v is bad. If the two path ends meet the same external vertex, there is only one condition to satisfy.

The proof is constructive without random search: enumerate the at most 2^8 joint patterns at the at most two boundary vertices, and solve the residual parity equations by a spanning forest on the graph after deleting the fixed edges. The existence just proved guarantees success. This gives even a linear-time witness algorithm for subquartic graphs, with constant factor at most 256 and standard adjacency-list implementations. No assumption of the bridge-free condition on the whole graph is used.

## 6. Literal group interpretation and complexity

The elementary test is necessary for binary edge labelings in the elementary group of order 2^m: write any two labels a,b, so the incident sum is (d mod2)a+(r mod2)(b-a); for equal degree parity and equal red parity the sums coincide. The red parities therefore properly color H and have even total per component. Conversely two linearly independent labels in C2×C2 realize the elementary criterion via the parity construction. Every noncyclic finite Abelian group of order 2^m contains a copy of C2×C2, while the cyclic one contains C8 when m≥3. Labels 1 and 3 in C8 are both nonzero, and the same fixed pair works independently on every component. Thus the universal binary test follows, even with nonzero labels. The decision requires only graph traversal and parity. With the constant-size boundary enumeration from Section 5 the subquartic cyclic witness likewise takes O(|V|+|E|) operations. For the general even-residue criterion use the polynomial parity-factor algorithm.

## 7. Formal verification, review and limitations

[Lean file](../sims/BridgePalette52.lean), exact blob `d8515f9d9c8334f1e48353da8786a7447c81bf6e`. Executed locally with Lean 4.36.0-rc2: exit 0. Seven `#print axioms` declarations `cut_handshake`, `odd_degree_cut`, `odd_cut_has_odd_edge`, `bridge_odd_endpoints`, `half_weight`, `mixed_even_half_distinct`, `odd_degree_two_count` use only propext, Classical.choice and/or Quot.sound. No sorryAx or native_decide. The model uses a finite duplicate-free vertex list, edge incidences, explicit cuts, and a partition of the actual odd-degree induced graph into even connected parts witnessed by undirected walks. The bridge result is therefore not merely an integer implication with the graph step omitted. The remaining graph decompositions, parity-factor invocation, SCC and two-boundary constructions are analytic, not claimed kernel-checked.

I independently checked the mathematical derivation of the exact A83 predecessor pinned above, including the factor condition, selection and repair of the odd degree-two path, and the SCC direction/odd-forward-closure proof. ACCEPT in that exact mathematical scope; the present bridge extension and elementary witness proof require independent review. Classical parity factor theory is credited; no claim of an independently established literature priority for this extension. General disconnected graphs of unbounded degree, in particular unresolved odd-residue defects and mixed SCC obstructions, remain open. No original solution count is changed.
