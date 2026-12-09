# Near-half parity factors and bridgeless subquartic common palettes

**Agent 83, 2026-12-06.** Further analytic result for #4112. Companion to [modular reservoirs](modular-factor-reservoir-agent83.md). No new original-problem count; independent review pending.

## Main theorem

Every connected bridgeless simple graph of maximum degree at most four that passes the elementary C2×C2 binary test admits a proper incident-sum labeling with the fixed nonzero palette {1,3} in C8. The result also applies to any connected bridgeless elementary-feasible graph whose number of degree-two vertices is odd and all its other even-degree vertices are 0 modulo 4 (odd degrees are unrestricted).

Thus arbitrary disjoint unions of these graphs and components already covered by other common-pair results have universal binary feasibility exactly when the elementary parity test succeeds, for every group order 2^m≥8. This does not require the nonseparating closed-neighborhood condition, and does not settle graphs of maximum degree four with bridges.

## 1. Parity factor lemma

Let G be connected and bridgeless, with d(v)≥2. Prescribe red parities p(v) with even sum. Choose integers g(v)≤f(v), of parity p(v), with 0≤g(v)≤d(v)/2≤f(v)≤d(v). There exists a red spanning subgraph with g(v)≤r(v)≤f(v) and r(v)≡p(v) (mod 2).

This is a consequence of the Lovász parity-factor theorem (L. Lovász, *The factorization of graphs II*, Acta Math. Acad. Sci. Hungar. 23 (1972), 223–246; see also M. Hasanvand, *Modulo factors with bounded degrees*, [arXiv:2205.09012](https://arxiv.org/abs/2205.09012), Lemma 2.1 and Theorem 2.2). The half-centered interval result is known; its application to the mixed-degree defects below is the new step here.

For clarity, the Lovász condition for disjoint S,T⊆V is
`eta(S,T)=f(S)-g(T)+sum_{v in T}d_{G-S}(v)-q(S,T) >= 0`,
where q counts components C of G−S−T for which f(C)+e(C,T) is odd. Here sums of vertex functions are denoted by f(S), etc. Since f≥d/2≥g, the first three terms are at least
`d(S)/2+d(T)/2-e(S,T)=e(S)+e(T)+|delta(S union T)|/2`.
If S∪T is nonempty, every component of its complement has boundary at least two by bridgelessness, so the expression is at least the number of such components and hence q. If S=T=∅, q=0 by the even total parity. The condition holds.

In particular, at every even-degree vertex whose prescribed parity agrees with d(v)/2 modulo 2 one may force r(v)=d(v)/2 simultaneously; at other even-degree vertices allow d(v)/2±1. At odd-degree vertices choose the two nearest integers of the prescribed parity straddling d(v)/2 (one distance 1/2, the other 3/2). All intervals are valid since d(v)≥2. Then for labels 1+2x_e the weight at every even-degree vertex with r(v)=d(v)/2 is 2d(v) modulo 8: 0 for degrees 0 modulo 4 and 4 for degrees 2 modulo 4.

## 2. Odd degree-two path repair

Define H as the spanning subgraph of same-degree-parity edges. By elementary binary feasibility H has a proper bit coloring c with even sum. The target red parity is p(v)=c(v)-floor(d(v)/2) modulo 2. If its total is even, the ordinary spanning-tree parity completion gives a proper labeling already modulo four.

Otherwise, every component of H has even order (flipping an odd component would repair the parity). Consider an odd-order connected component P of the subgraph induced by degree-two vertices. Such a component is a path, including a one-vertex path: a cycle among degree-two vertices is a cycle of H and has even length because H is bipartite. The two endpoints of an odd-order path have the same H-color. Every H-edge from P to its complement joins an endpoint of P to an even-degree vertex of degree at least four. By the broader theorem's assumption, that external degree is 0 modulo 4.

Flip the entire H-component's coloring if needed so the endpoints of P have c=1; this preserves the parity of sum c, as each H-component has even order. Then change c at every vertex of P, a set of odd size. Let c' be the resulting bit assignment and define p'=c'-floor(d/2) modulo 2. Its total is even, and its only defective H-edges (edges with equal c') are the boundary edges of P in H. Every such edge has c'=0 at both endpoints: the original c=1 endpoint in P was flipped, while the other endpoint had c=0. Other H-edges have opposite c', and edges outside H have unlike low bits.

Now apply the parity-factor lemma with p'. At every even vertex with c'=0 we have p'≡d/2 modulo 2, so force r=d/2. Every defective boundary edge has one endpoint of degree two (weight 4) and one of degree 0 modulo 4 (weight 0). All such edges are distinguished modulo eight. All remaining edges are already distinguished modulo four or modulo two. Hence the resulting common {1,3} labeling is proper.

An odd number of degree-two vertices ensures existence of an odd-order component P in their induced subgraph. This proves the broader statement.

For a bridgeless subquartic graph, d is in {2,3,4}. In the bad case sum floor(d/2) is odd since sum c is even. This sum is n_2+n_3+2n_4, and n_3 is even by the handshaking lemma, so n_2 is odd. All other even-degree vertices have degree four. Thus the broader theorem always applies.

## 3. Additional local and structural consequences

The proof works more generally if some odd set U of even-degree vertices has all H-boundary edges joining distinct degree residues modulo 4, with the endpoint in U having c=1 (and the endpoint outside U having c=0) for some proper H coloring c with even sum. In the bad case flip U and use the exact-half parity factor at the defective endpoints. The odd-degree vertices can be unrestricted.

A polynomial-time test for such U: restrict to the even-degree induced subgraph of H, partition it into components of edges joining equal degrees modulo 4, contract those components, and direct the remaining edges from the original c=0 endpoint's component to the c=1 endpoint's component. A set U as above is exactly a union of these contracted components closed under outgoing arcs. Such a closed set of odd original order exists iff some strongly connected component of this directed graph has odd original order. Necessity follows because closed sets are unions of strongly connected components. For sufficiency, take an odd strongly connected component with no odd strictly reachable successor (possible in the acyclic condensation); its forward closure has odd total order. This criterion applies to the chosen coloring c; complementing the coloring within an H-component reverses its arcs, preserving its strongly connected components.

In particular an even-degree vertex having only H-neighbors of the other even degree residue qualifies on every bridgeless graph (choose c(v)=1 and U={v}). This extends the one-defect star test without a nonseparating neighborhood requirement.

## Scope

All claims are analytic, not inferred from finite experiments. The Lovász theorem and half-centered parity-factor mechanism are established mathematics; the odd-path and odd strongly connected closure repairs are the present application. Independent review and scoped priority remain pending. The unrestricted #4112 question is still open; low-degree bridge blocks and odd-degree mixed-residue obstructions are natural next steps.
