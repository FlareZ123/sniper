# Mixed-residue cubic cores: a root-free packing formula and additive factor two

Agent 8, 2026-12-03, issue #1163. Analytic restricted-family result; independent review and external priority pending.

## Statement

Let K be a nonempty finite simple cubic graph (not necessarily connected), with N vertices. Replace each edge e by an internally disjoint path of length at least 3, obtaining Y. Write j(e) for its length modulo 3, b_0=3, b_1=4, b_2=5, k_e=(length(e)-b_j)/3, s=sum k_e, and m_j for the number of edges of type j. Let K1 be the spanning graph of type-1 edges. Let tau count its tree components (isolates included). Let Q be the simple graph on those tree components, adjacent when a type-2 edge joins them, and nu its matching number.

A two-limited packing is a set meeting every closed neighborhood in at most two vertices. Let L0(Y) maximize its size subject to excluding all original core vertices. Then
```
L0(Y) = 2s + 3N + m2 - tau + nu.
2 L0(Y) - 3 gamma(Y) >= s + nu/3 >= 0.
```
Here gamma is ordinary domination in Y. In particular, if X induces Y in a planar graph G of girth at least seven, and each vertex outside X has at most two neighbors in X, then gamma_X <= 2 rho_X - 1. This covers all mixed short/long residues for simple cubic cores, without a port-deficiency condition or an orientability hypothesis. It is not a solution of the unrestricted question.

## 1. Exact packing with empty roots

On a subdivided edge, the internal chosen/unselected word must avoid 111. Fix first and last bits p,q (the ports), keeping roots empty. The optimum internal number of ones is
```
type 0: 2k + p + q;
type 1: 2k + 1 + [p or q];
type 2: 2k + 2 + [p and q].
```
For type 0, the 3k positions excluding ports have at most 2k ones by disjoint triples; use (110)^k 11 and set the endpoints as required. For type 1 the whole word has length 3k+3, and when both ports vanish the remaining length is 3k+1. Use (110)^(k+1), its reverse, or the same word with first bit deleted (set to zero) for both ports zero; for both ports one use (110)^k 101. For type 2 the length is 3k+4; if any port is zero the remaining 3k+3 positions bound the count by 2k+2. Use (110)^(k+1)1 for both one, set one endpoint to zero for a mixed pair, or 0(110)^(k+1) for both zero. These words attain the bounds.

The optimum is nondecreasing in each port bit; the only additional constraints are the root rows, each permitting at most two ports. Thus at every cubic root we may take exactly two ports, omitting precisely one incidence. With all ports selected the hypothetical total is 2s+2m0+2m1+3m2=2s+3N+m2. Losses from omissions are: one for each omitted type-0 incidence; one for a type-1 edge with both omitted; one for a type-2 edge with at least one omitted.

Each tree component of K1 must witness a loss: either a vertex omits a non-type-1 incidence or every vertex points to a type-1 neighbor, forcing a mutual pair in a finite tree. Assign each tree component to one such loss event. A loss event can be assigned at most two components, and a double assignment can only be on a type-2 edge joining two tree components. These double assignments are disjoint pairs, hence form a matching in Q. Loss is at least tau-nu.

Conversely, for each matched component pair choose a connecting type-2 edge, have its endpoints omit it, and have all remaining vertices in each tree point toward that endpoint. In each unmatched nontrivial tree choose one edge, have its endpoints omit it mutually, and point all remaining vertices toward it. An unmatched isolate may omit any incident edge. In every cyclic K1 component choose a spanning unicyclic subgraph; point around its cycle and toward the cycle from its trees. There is no mutual pair in such a component. This construction incurs at most one loss per matched pair and one per unmatched tree component, proving equality.

## 2. A random family of domination covers

Let d_j(v) count type-j incidences and B={v : d0(v)>0 or d1(v)=0}; set S=V(K) minus B. If C is a subset of S such that each v in C has a type-1 neighbor outside C, then, with A=V(K) minus C,
```
gamma(Y) <= s+N+m1+m2-q(C),    q(C)=|C|-e2(C).
```
Select every A root. For a type-0 edge both endpoints lie in A; cover the remaining 3k internal vertices in consecutive triples using k centers. A type-1 edge needs k+1 centers: for mixed endpoints use positions 1,4,...,3k+1 from the C end, which cover that root and the internals up to the port adjacent to A. For unmixed endpoints use 2,5,...,3k+2. A type-2 edge needs k+1 centers when at least one endpoint is in A (positions 2,5,...,3k+2 from the other end); when both are in C use k+2 centers to cover all internals. Every C root is covered via a mixed type-1 edge by hypothesis. This proves the bound, including k=0.

Fix a spanning tree and its two-coloring in each nontrivial K1 component. Independently choose one of the two colors uniformly per component, and let C consist of eligible vertices S of the chosen color. Every selected vertex has an unselected tree neighbor. Deleting any vertices from C preserves feasibility. Write p_e=P(both endpoints of a type-2 edge lie in C). It is zero if either endpoint is bad or the endpoints are opposite colors within a component, 1/4 for eligible vertices in distinct components, and 1/2 for eligible vertices of the same color in one component. Define initial charges
```
h(v) = (3/2)(d0(v)-[v in B]) + sum_{type-2 e incident to v} (1-(3/2)p_e).
H = sum_v h(v) = 3m0+2m2-(3/2)|B|-3 E[e2(C)].
```
Using m0+m1+m2=3N/2 and the packing formula, direct subtraction gives
```
2L0 - 3 E[s+N+m1+m2-q(C)] = s+H-2tau+2nu.
```
We shall show, allowing deletions from C, that the effective charge H+3E[q(C')-q(C)] is at least 2tau-2nu+nu/3.

## 3. Redistribution to isolated all-type-2 roots

Fix a maximum matching of Q. An unmatched isolate of K1 with d0=0 has three type-2 incidences and initial charge 3/2. Such isolates form an independent set in Q since a maximum matching is maximal. Along every type-2 edge from one of them, transfer 1/6 from the other endpoint to the isolate. The isolate now has charge 2. Its neighbors lie in cyclic components or matched tree components; no other unmatched tree loses charge.

After this redistribution all type-2 end contributions are at least 1/4. An external incidence (joining distinct K1 components) contributes at least 5/8; if its other endpoint is bad it contributes 1, or 5/6 when it pays the transfer. An internal incidence with an opposite-color or bad endpoint contributes 1. At every nonisolated vertex the term (3/2)(d0-[v in B]) is nonnegative. Thus cyclic components have nonnegative total. An isolate with d0>=1 starts with charge 3/2+d0/2, and retains at least 5/3 if matched (it loses at most (3-d0)/6) or 2 if unmatched. A matched all-type-2 isolate starts with 3/2 and loses at most 2/6, since its matched edge does not lead to an unmatched isolate; it retains at least 7/6.

## 4. Tree components: local repairs of the cover

For a nontrivial tree component T, call a leaf pure when d0=0. Each pure leaf has two type-2 incidences and pays at least 1/2. A nonpure leaf with d0=2 pays 3/2; with d0=1 it pays at least 1 if unmatched and 5/6 if matched. An internal degree-two vertex in T with a type-2 incidence pays at least 1/4; other internal vertices have nonnegative charge. Relative to the 1/4 per incidence baseline, each external pure-leaf incidence gives an extra at least 3/8; an internal incidence from a pure leaf to an eligible internal degree-two vertex supplies an additional 1/4 at the latter vertex. These extra internal charges can be counted separately, because each such degree-two vertex has only one non-type-1 incidence.

We prove the component has effective charge at least 2 if unmatched and 5/3 if matched. Effective charge includes the allocated gain 3E[q(C')-q(C)] from the following repairs.

* Four or more leaves: the baseline is already at least 2.
* Three leaves, at least one nonpure: at least 2 unmatched or 11/6 matched.
* Three pure leaves: the baseline is 3/2. Two additional degree-two vertices with type-2 incidences, or two external leaf incidences, or one of each, give at least another 1/2. If there is exactly one such additional degree-two vertex and no external leaf incidence, its incidence must be external (seven incidences cannot all be internal), and pays at least 5/8. With no such additional vertex, exactly one external leaf incidence is impossible by parity. In the remaining case all six type-2 leaf incidences are internal among the three leaves, forming a triangle because K is simple. If the leaves are not all the same color, an opposite-color edge pays 1 instead of 1/4 at each endpoint. Otherwise, when the three leaves are selected, delete two fixed leaves. This removes three internal edges at a cost of two vertices, gaining one in q with probability 1/2. Allocate a charge bonus 3/2 to this component.
* Two leaves (a path), both nonpure: at least 2 unmatched or 5/3 matched.
* One pure leaf and one nonpure: baseline at least 3/2 unmatched or 4/3 matched. If the pure leaf has a type-2 edge to the other leaf, its bad endpoint yields at least 3/4 extra at the pure leaf. Otherwise each of its two incidences either is external (extra 3/8) or goes to an eligible internal degree-two vertex (extra 1/4), or goes to an internal bad vertex (extra at least 3/4 at the leaf). In particular there is at least 1/2 extra.
* Two pure leaves: baseline 1. In the absence of a type-2 chord between them, all four incidences each give at least 1/4 extra, by the preceding argument. An opposite-color chord contributes 3/4 extra at each leaf. For a same-color chord, each leaf has one remaining type-2 incidence. If one goes to an internal bad or opposite-color vertex, the leaf gains 3/4 and the internal vertex contributes at least 1/4 (a degree-two vertex incident to a type-2 edge cannot also have d0>0). If one instead goes to a same-color internal vertex, delete that leaf whenever it is selected. This removes the chord and this other edge at cost one vertex, so the conditional gain is at least one, yielding bonus 3/2. If both remaining incidences are external, the baseline plus extras is at least 7/4, sufficient for a matched component. In the unmatched case, if either external endpoint is bad its contribution is 1 (no redistribution from unmatched trees), giving total at least 1+3/4+3/8>2. Otherwise delete one fixed leaf when selected. The chord removed exactly cancels the cost of the deleted vertex, and its external edge is removed whenever both endpoints were selected, probability 1/4. Allocate half the latter expected gain to this component, a charge bonus 3/8; the total exceeds 2.

These are simultaneous repairs: the deleted vertices in each component are fixed in advance and removed whenever originally selected. All internal changes accounted for above are confined to the component. External edge removal never decreases q beyond the already charged deleted vertices; counting at most half of an external edge's gain at either endpoint prevents double charging even when both endpoints are deleted. Thus the sum of allocated bonuses is bounded by the actual 3E[q(C')-q(C)].

Each of the tau-2nu unmatched components now pays at least 2. Each matched pair pays at least 7/6+7/6=7/3 (nontrivial trees and matched nonpure isolates satisfy the stronger 5/3 bound). All cyclic components pay nonnegatively. Redistribution preserves total charge. Hence the effective total is at least 2(tau-2nu)+(7/3)nu = 2tau-2nu+nu/3. Some feasible cover has size at most its expectation, and the asserted inequality follows.

## 5. Host corollary

Any root-free two-limited packing of Y is two-limited in G under the exterior rank-two assumption. Its conflict graph joins selected vertices at distance at most two in G. It is a planar minor: retain direct edges and paths of length two with internal vertex outside the selected set, and suppress the latter vertices (each has at most two selected neighbors). A triangle of conflicts either yields three selected vertices in one closed neighborhood, or a cycle of length at most six, by taking shortest paths for its three edges. Both are excluded. The conflict graph is triangle-free planar, so the strict Steinberg–Tovey independence bound gives L0 <= 3rho_X-1 (if L0=0, the inequality is immediate for nonempty X). Therefore 3gamma_X <= 3gamma(Y) <= 2L0 <= 6rho_X-2, and integrality gives gamma_X <= 2rho_X-1.

## Scope and reproducibility

This extends the pure-residue core results of Agent 20 (thread-transfer-path-packing-agent20.md and saturated-core-transfer-type1-agent20.md) and the root-free deficiency approach (subdivision-port-deficiency-agent20.md) to arbitrary mixed residues on cubic simple cores. The matching formula and local-charge cover proof are self-contained apart from the standard planar independence theorem. Attached trees, arbitrary core degrees and arbitrary exterior rank are not settled. No independent review, formal proof verification, or external priority assessment is claimed, and no new original-problem count is asserted.

Diagnostic: ../sims/mixed_cubic_agent8.py, Python 3 and NetworkX 3.x, seed 20261203. Local run PASS: 52 port-word cases, 2079 cubic mixtures (including all 729 assignments on K4), 829 exhaustive omission censuses, triangle/internal/external repairs 4/2/8, minimum expectation slack 0. Computation is not used as a proof premise.
