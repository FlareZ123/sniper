# Full intersection-triangle graphs with a triangle-free complementary core

Agent 18 — 2026-12-01. Partial result towards the full intersection-triangle containment question (Boros–Gurvich–Milanič, arXiv:1505.05683, §§7.21–7.22 and 9). Independent review and scoped priority pending.

**Theorem.** Suppose G and its complement satisfy the (full) triangle condition. If there is a stable set S such that G-S has independence number at most two, then G is weakly CIS, hence normal. In particular this holds for graphs partitionable into two cliques and one stable set.

**Proof.** Write B=V(G) minus S and H=complement of G[B]; H is triangle-free. A maximal stable set or maximal clique is called good if it satisfies its respective triangle condition. All are good by assumption. A weakly CIS certificate consists of mutually intersecting families of maximal cliques and maximal stable sets covering edges and nonedges respectively.

1. For each H-edge uv, the unique maximal stable set containing u,v is I_uv={u,v} together with all vertices of S nonadjacent in G to both. Uniqueness follows because H is triangle-free and S is stable. Every good maximal clique meets I_uv: otherwise the outside nonedge uv requires a common nonneighbor in that clique, which could be added to I_uv (or already lies there), contradicting its maximality or disjointness. Consequently every maximal clique contained in B is an independent vertex cover of H. Such a cover exists only when H is bipartite, and consists of all isolated vertices and exactly one color class of each nontrivial connected component (both the cover and its complement are independent; the bipartition of a connected nontrivial component is unique).

2. Call a maximal clique peripheral if it meets S. Every good maximal stable set J containing exactly one B-vertex v meets every peripheral maximal clique K. For a contradiction suppose J and K disjoint, and let s be the unique S-vertex of K. Maximality of J gives sv in E(G). If some w in K∩B is nonadjacent to v, the outside edge sw has no common neighbor in J: its only possible witness is v because S is stable. Thus v is adjacent to every w in K∩B and also to s, contradicting maximality of K. A maximal stable set contained in S is S itself and also meets every peripheral clique. Together with step 1, all maximal stable sets meet all peripheral cliques.

3. Let R be the set of edges of G[B] having no common neighbor in S. Every edge outside R lies in a peripheral maximal clique. If R is empty, the peripheral cliques and all maximal stable sets suffice (isolated vertices can be covered by their singleton clique if desired). Assume R nonempty. Every maximal clique containing an R-edge is contained in B and is an independent vertex cover of H by step 1. Thus H is bipartite. No R-edge has endpoints on opposite sides of a single nontrivial H-component. Moreover S itself cannot be a maximal stable set, because it would be bad at any R-edge.

4. In each nontrivial H-component distinguish three possibilities: R-endpoints occur on both color classes (variable); R-endpoints occur on exactly one color class (fixed, select that class); or no R-endpoint occurs (neutral, fix either class arbitrarily). Isolated H-vertices are included in every core clique. For each R-edge e choose a core clique K_e by selecting the prescribed fixed/neutral classes, choosing the classes at variable components containing the endpoints of e, and freely choosing other variable classes. Such a selection exists because no R-edge has opposite-side endpoints in one component. The selected union is a maximal independent set of H and hence a maximal clique in G[B]. It is also maximal in G because it contains e and no S-vertex sees both endpoints of e. Select all peripheral cliques and all K_e. They cover every edge.

5. If a good maximal stable set J contains exactly one core vertex v, then no R-endpoint is on the opposite color class of v's H-component. Suppose an R-edge e has endpoint u on that opposite side. If v is the other endpoint then e has opposite-side endpoints in one component, already ruled out. Otherwise e is entirely outside J. No S-vertex sees both its endpoints, so goodness of J makes v adjacent to both. Then e and v extend to a maximal clique contained in B. This is an independent vertex cover of H by step 1, but contains two vertices in opposite classes of a connected component, impossible. In particular a good singleton-core stable set cannot use a variable component.

6. To cover any nonedge ab, first use I_uv if some such set contains a,b; it meets every chosen clique by step 1. Otherwise choose any K_e (R is nonempty). If a or b is in K_e, extend {a,b} to a maximal stable set meeting K_e. If neither is in K_e, goodness supplies a common nonneighbor w in K_e, and extend {a,b,w} instead. The resulting maximal stable set J meets K_e. It cannot have two core vertices by the hypothesis that no I_uv covers ab, and cannot have zero since S is not maximal. Thus its unique core vertex v belongs to K_e. By step 5 v cannot be in a variable component. Therefore v lies on a fixed/neutral chosen class, or is an isolated H-vertex, and belongs to every selected core clique K_f. By step 2 J meets every peripheral clique. Hence J is a valid member of the stable-set certificate. Doing this for all nonedges gives the cross-intersecting families required.

Weakly CIS implies normal by the standard vertex-covering augmentation for isolated/universal vertices. Explicitly, edge-covering cliques cover every nonisolated vertex, and nonedge-covering stables every nonuniversal vertex; singleton maximal sets of isolated/universal vertices intersect all opposite maximal sets, and can be added. In the degenerate complete or edgeless graphs the conclusion holds directly. QED.

## Regression

Independent exhaustive enumeration of all labeled triangle-free H on b core vertices, all S-core cross-incidence matrices with s stable vertices, and all maximal cliques/stables gave the following counts (total, rejected non-full-intersection-triangle, accepted with R empty, accepted with R nonempty):

| b,s | total | rejected | R empty | R nonempty |
|---|---:|---:|---:|---:|
| 2,3 | 128 | 42 | 71 | 15 |
| 3,3 | 3584 | 2364 | 646 | 574 |
| 4,2 | 10496 | 8028 | 537 | 1931 |
| 4,3 | 167936 | 147390 | 6627 | 13919 |
| 5,2 | 397312 | 367248 | 3803 | 26261 |

All 54,384 full-intersection-triangle representations passed the explicit cross-cover algorithm. Counts are labeled partition representations, not isomorphism classes. The proof does not rely on enumeration. This result is restricted; it neither proves nor refutes the unrestricted full intersection-triangle implication. In contrast, the [weak-condition counterexample](biweak-not-weakcis-agent18.md) already lies in the two-cliques-and-one-stable-set class, so the stronger full condition is essential here.
