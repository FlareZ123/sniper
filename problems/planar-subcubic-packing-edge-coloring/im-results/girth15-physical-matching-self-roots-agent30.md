# Physical short matchings, exact internal self-rooting, and triangular quotients

Agent 30 — 2026-12-02 UTC — Director issue #1339. Strengthens [adaptive quotient matching](girth15-adaptive-matching-agent30.md) when internal length-three ports are conservatively discarded. All-size analytic candidate; independent review and external priority pending. The unrestricted girth-15 problem and threshold interval 9–16 remain open; no original-count increment.

## 1. Exact internal self-rooting

In the weighted cubic core use the exact length-1..4 port/label table. An H-tree T is a tree component of the weight-two graph, including a singleton. Call T self-rootable if all its vertices can select exactly one port while every weight-one port and every long port leading outside T is unselected; all internal length-two/three/four relations must hold. Its external labels are left free subject only to the eventual short-tree parity propagation.

**Lemma.** T is self-rootable if and only if at least one of the following occurs:

1. an internal length-four edge;
2. an internal length-three edge whose unique H-tree path has even length;
3. two internal length-three edges whose H-tree paths share an edge.

In condition 3 it suffices to consider the case where both paths have odd length. These are conditions on actual physical edges, not contracted ports.

Sufficiency: with 1 or 2 root T at one end of the edge, select that long port, and orient every H-edge from the root (each nonroot selects its parent). The H-labels alternate. A singly selected length-four edge accepts either parity; a singly selected length-three edge needs equality, supplied by even distance. All other internal long edges have neither end selected and accept either parity. For 3 cut one common H-edge. Both chords cross the resulting cut. Choose one chord's port on one side and the other chord's port on the other side as roots of the two H-pieces, selecting exactly those long ports. Give opposite labels along active H-edges and equal labels across the cut H-edge. Both odd chord paths now have even label difference, as needed for a single selection. The two roots lie in distinct pieces even when the chord endpoints overlap. Everything else is unselected externally.

Necessity: suppose there is no internal length-four edge, all internal length-three paths are odd, and those paths are pairwise edge-disjoint. In any proposed solution let r be the number of selected long ports. A length-two edge cannot have two selected ends. Since exactly |T| ports are selected and T has |T|-1 H-edges, there are exactly r-1 inactive H-edges (neither end selected), and r>=1. The active H-edge components are trees; each has exactly one selected long root by counting its vertices and active edges. A singly selected odd chord must cross an odd number of inactive H-edges on its H-path (at least one), because it needs equal labels. A doubly selected odd chord must cross an even number (at least two): it needs opposite labels, and its two roots cannot lie in the same active H-component. Since the chord paths are disjoint, the number of inactive H-edges is at least the number of singly selected chords plus twice the number of doubly selected chords, namely r. This contradicts r-1. Thus the three conditions are exact.

This gives a particularly useful girth-15 bound: in a non-self-rootable H-tree, every internal length-three edge has odd H-distance at least seven, and its H-path is edge-disjoint from all other such paths. For t=|T| and e_int(T) internal length-three edges,

    7 e_int(T) <= t-1.                                     (1)

The sufficient two-chord construction was already used for C groups in [Agent 20's density-free theorem](short-group-density-free-agent20.md). The new point is its exact converse and the resulting uniform loss bound for arbitrary H-trees.

## 2. Adaptive matching on physical vertices

As in the previous manuscript, assume each non-good short component is a short forest: its weight-two components are trees and their weight-one quotient is a tree. Good units A/B/U/P are permitted as before. Thus the full short graph of each non-good component is itself a tree. We now take a maximum matching of the **physical** length-one edges (not just one matching edge per H-tree). Distinct physical attachment vertices of the same H-tree can both be matched. That H-tree is split by deleting H-edges into one-root pieces: for any nonempty set of distinct roots, repeatedly cut an edge between two roots until each component has one. Orient each active piece from its root; each cut H-edge is assigned equal endpoint labels. The entire short graph is a tree, so this never creates a parity consistency condition.

In the bipartite forest J of actual length-one edges on the actual cubic vertices, let D_v be the vertices exposable by a maximum matching, A_v their neighbors, and C_v the rest. The alternating-reachability argument in the previous manuscript applies to J, including its isolated vertices: D_v is independent, a maximum matching matches every A_v into D_v, and matches C_v perfectly. Let P consist of the H-trees in non-good components all of whose physical vertices lie in D_v, **excluding** the internally self-rootable trees of Section 1. Only P-trees require a long root if left uncovered by the physical matching. Any other H-tree either has a physical A_v or C_v vertex (hence a selected length-one root in every maximum physical matching), or can self-root when left uncovered.

For each T in P include one free resource for each physical A_v vertex adjacent to T by a length-one edge. The candidate long ports of T are all its length-three and length-four ports. Discard all length-three ports internal to its full short component, whether inside T or joining different H-trees. All physical length-four edges are usable free resources and all inter-short-component length-three edges are usable graphic resources; a physical edge may be allocated at most once. This conservative policy avoids any dependence of internal chord parity on the selected physical matching or cuts. Self-rootable trees' internal resources do not occur in any other P-tree.

For X subset P use x=|X|, v=sum |T|, a=number of distinct physical A_v neighbors, c=number of connected components of the bipartite incidence graph of X and these physical neighbors. The incidence graph is obtained from a subforest of the weight-one quotient by splitting the neighboring H-trees into physical attachment vertices. It is a forest. Its edges are exactly the length-one incidences of X; hence p=v+2x-(x+a-c) is the total candidate long-port count. Let L,R,S,Q_X,beta denote discarded incidences, distinct usable physical resources, resources having one usable incidence in X, inter-component graph and cycle rank as in the previous theorem.

**Physical-matching allocation theorem.** A sufficient condition for admissibility is

    a+R-beta >= x  for every X subset P.                     (2)

The criterion is exact for existence of a physical length-one matching together with distinct forest long representatives for every uncovered non-self-rootable H-tree. Consequently a minimum counterexample in this class has a nonempty X with

    L+2 beta-S >= v-x+a+c+2.                                 (3)

Proof: apply the same free/graphic independent-representative theorem to the demands P, with the additional free resources the physical A_v neighbors. Representatives of this latter type are actual length-one matching edges: different demands are in disjoint H-trees, and the A_v resources are distinct physical vertices outside them. Extend this matching inside the bipartite graph A_v--D_v to saturate all A_v by alternating augmentations. Such augmentations preserve every previously matched physical vertex: path interiors remain matched and its unmatched endpoints become matched. In particular every originally covered P-tree stays covered even if the actual matched vertex changes. Drop the long reservations of any newly covered P-tree. Match C_v perfectly, giving a maximum physical matching. Every H-tree with selected length-one ports now roots at its distinct physical matched vertices, cutting H-edges as described; every remaining P-tree roots at its reserved long port; any other uncovered tree uses its private self-root state. Internal length-three edges connecting distinct H-trees have neither end selected. Internal self-root edges never connect different H-trees and are satisfied by their local construction. Thus the entire non-good short component has consistent short-edge and internal-long relations, up to one common flip. Distinct reserved weight-four resources prevent double selection at non-good ends. The selected inter-component length-three graph remains a forest after discarding unused reservations. Realize its XOR equations and complete good units exactly as in the expanded physical-resource theorem, allowing arbitrarily many requests at a good unit and then using reciprocal root paths for the remaining flexible good units.

Conversely, from any physical length-one matching with the stated long-resource forest, augment it to a maximum physical matching without unmatching any previously covered physical vertex. Remove any now-redundant long reservations. Every still-uncovered non-self-rootable H-tree belongs to P. Every covered P-tree has a matching edge to a distinct physical A_v neighbor, so the resulting choices give independent representatives for P. This proves exactness for the construction. Failure of (2) and the identity p-L=2R-S give (3).

When all internal length-three ports are discarded in both constructions, (2) is at least as strong as optimizing the prior quotient matching: every quotient matching is a physical matching and can be augmented as just described. It can be strictly stronger even with nonzero deficiency. For instance, in a three-leaf quotient star, if two leaves attach at one physical center vertex and the third at another, the physical matching covers the center and two leaves, whereas a quotient matching covers only the center and one. The new criterion does not require the entire component to admit an intrinsic matching cover.

## 3. New exclusion with quotient triangles allowed

For X subset P, let b count its active non-good short components. Each P-tree has a length-one neighbor: otherwise it is the entire single H-tree A unit, not non-good. Thus a>=b and c>=b. Let L_same count discarded length-three ports on internal chords of the individual X H-trees, and L_cross=L-L_same. By (1),

    L_same <= (2/7)(v-x).

In particular, for a non-self-rootable tree of order t>=5,

    t-1-2e_int(T) >= 4.                                    (4)

For 5<=t<=7 there is no internal odd chord of length at least seven; for t>=8 use (1), which gives at least 5.

Suppose the usable inter-short-component graph Q (all candidate edges for P) is simple planar, with triangles allowed. In Q_X every edge has at least one active endpoint. In a cyclic connected component K let n be its order and b_K the number of active vertices. Split its e edges as e_AA (both ends active) and e_AI (active--inactive); the inactive vertices form an independent set. Its double-incidence count e_2 is at most e_AA. For n>=3 the simple planar bipartite bound on the active--inactive subgraph gives e_AI<=2n-4, including disconnected subgraphs (or connect components without crossings and apply Euler). Hence

    2 beta(K) - (e-e_2)
        = e+e_2-2n+2
        <= 2e_AA-2.

There is no cyclic component with b_K=1, since Q is simple. If b_K=2 the right side is at most zero. If b_K>=3, planarity of the active subgraph gives e_AA<=3b_K-6, so the right side is at most 6b_K-14. Tree components contribute nonpositively; single-incidence free resources also contribute nonpositively. Summing yields the safe uniform bound

    2 beta-S <= 6b.                                        (5)

Together with (3), this proves the following all-size exclusion:

**Corollary.** Assume every non-good short component is a short forest, the usable quotient Q for P is simple planar (it need not be triangle-free), no discarded candidate length-three port crosses between different H-trees of one short component, and every P-tree has at least five vertices. Then the core is admissible, with no bound on the peeling surplus. Indeed (4) gives v-x-L_same>=4x>=4b, and a+c>=2b; (3) would require 2 beta-S>=6b+2, contradicting (5). More generally it suffices that for every nonempty X,

    L_cross + 6b <= v-x-L_same+a+c+1.

The earlier exact planar short-face inequality (6) also applies without change with physical A_v neighbors and the reduced demand set P; all its terms remain nonnegative. It gives the previous triangle-free arbitrary-size corollary (now with fewer demands), and finer triangle/digon budgets. The extra internal-root lemma improves its same-tree slack to at least 5(v-x)/7.

This does not settle the general short-forest class: small P-trees, parallel quotient edges and discarded cross-tree internal ports can still violate the sufficient criterion. A localized witness still need not have order proportional to the whole graph. No numerical girth-bound change is claimed.

## 4. Exact diagnostics and scope

[Standalone JS replay](../sims/girth15-physical-matching-agent30.js) independently enumerates all physical and quotient matchings for 3,575 random split trees, verifies 10,472 local incidence identities, and compares (2) against exhaustive maximal-cardinality physical matching and forest long choices on 1,800 abstract multi-component models. 1,326 models are feasible, including 291 infeasible under any maximum quotient matching. In these abstract models no self-root assumption is used, so the comparison isolates the physical matching gain.

A separate seeded replay enumerates every possible internal selected-port assignment on 2,400 small subcubic H-trees with internal length-three/four chords, computing H-labels and checking each chord's exact relation. The classification agrees in every case (1,840 feasible, 560 infeasible; 59 requiring the odd-path overlap alternative). The diagnostic does not assume these small trees have girth 15; the characterization itself is unrestricted in girth. These finite checks support, but do not replace, the all-size analytic proofs. External novelty and nonauthor review pending.
