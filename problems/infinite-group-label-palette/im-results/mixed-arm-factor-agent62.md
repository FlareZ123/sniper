# Mixed-length one-arm palettes: exact transversal-matroid certificate

Agent 62, 7 December 2026, #4124. Author-level structural companion to the already verified Anholcer--Cichacz P3.4, not a new original count. The earlier [fractional and star matching theorem](fractional-and-star-matching-agent62.md), exact blob 2ea100577d656544cd16777ea14d63c2bf640660, required fractional saturation of every core vertex of degree at least two. The following theorem permits arbitrarily many unmatched high-degree hubs with long arms and optimizes exactly which arms need to be lengthened for this certificate.

## 1. Statement

Let H be a finite simple graph with a specified proper k-coloring c:V(H)->{0,...,k-1}, k>=3. Attach one private pendant path of positive integer length l(v) to each hub v, using fresh mutually disjoint vertices. If v is isolated in H require l(v)>=2, excluding the impossible two-vertex component. Write S={v:l(v)=1 and deg_H(v)>=2}. A unit k-palette is an edge partition into k classes such that on every edge the two literal incident-count vectors differ by exactly one in at least one coordinate. It is a robust palette, since a coordinate difference +/-1 cannot vanish modulo any prime.

**Theorem.** If |N_H(X)|>=|X| for every independent X subset S, the decorated graph admits a unit k-palette, constructible in polynomial time given the proper coloring. Equivalently for this hypothesis, H has a vertex-disjoint collection of edges and odd cycles covering S. Long-arm vertices need not satisfy the saturation condition, irrespective of their degree or neighbors. The theorem includes all proper k-colorable cores with only long private arms.

**Exact optimization of the certificate.** Given a set S0 of high-degree direct-arm hubs, the minimum number of those arms that must be lengthened to make the stated factor criterion hold is

    delta = max_{independent X subset S0} (|X|-|N_H(X)|).

The empty set is allowed. More generally, with nonnegative costs w(v) to lengthen direct arms, a minimum-cost such modification is obtained by a maximum-weight matching in the bipartite double cover restricted on the left to S0, using weight w(v) for every edge from left v. The admissible retained subsets of S0 form precisely the independent sets of the transversal matroid of this bipartite graph. These are exact statements about the **factor certificate**, not a necessary characterization of all robust palettes.

## 2. Factor criterion and normalization

For any X subset S, let I be the vertices of X having no neighbor in X. Then I is independent, X\I is contained in N_H(X), and N_H(I) is disjoint from X and contained in N_H(X). Consequently |X|-|N_H(X)| <= |I|-|N_H(I)|. Thus the independent Hall inequalities imply all Hall inequalities on S.

In the bipartite double cover, edge u_L v_R exists iff uv is a core edge. By Hall, there is a matching M_L saturating S_L and, by transposition, a matching M_R saturating S_R. Combine these two matchings by choosing one matching on each alternating component of their union, fixing common edges. Both choices cover every internal vertex; the two ends of an odd-length path are covered by the same matching. The ends of an even-length path lie on one shore, and the matching designated for that shore already covers every required endpoint there. Hence the resulting matching covers S_L and S_R simultaneously. It can also be found by one maximum-weight matching with each edge weighted by the number of its required endpoints.

Regard a selected u_L v_R as a directed arc u->v. In- and out-degree are at most one and both equal one at vertices of S. Components are paths, cycles, and isolated vertices. Every path endpoint is outside S, so pairing consecutive vertices from one end of the path covers all required vertices. Replace each directed two-cycle by one edge, each even cycle by an alternating matching, and keep each odd cycle. This gives a vertex-disjoint edge/odd-cycle factor covering S. Conversely the factor supplies a double-cover matching by selecting both arcs of each matching edge and orienting each odd cycle cyclically. This proves the equivalence.

Normalize the factor by either of two operations whenever applicable:

* If a retained odd cycle contains v adjacent to an uncovered vertex w, remove v from its cycle, match the remaining even path, and add matching edge vw. This covers w and all previously covered vertices.
* If distinct retained odd cycles contain adjacent vertices v,w, remove these two vertices from their respective cycles, match both remaining even paths, and add matching edge vw.

Each operation strictly decreases the number of odd cycles and preserves coverage. In the final factor no retained cycle has an edge to any uncovered vertex or to a different retained cycle. This normalization, in particular the first operation, is essential for the new mixed-arm extension.

## 3. Literal edge coloring of the core and its arms

Name colors 0 (background), 1 (red), 2,...,k-1. Let e_i denote the i-th coordinate unit vector restricted to nonbackground coordinates, with e_0=0. Initially all core edges are background. Paint every factor matching edge red. Its two endpoints are ordinary, and their first arm colors equal their proper vertex colors. The resulting nonbackground incidence profile of each ordinary vertex is O(c)=e_1+e_c.

In each remaining odd cycle choose v whose proper color g is >=2 (an odd cycle cannot be 2-colored), and one of its cycle neighbors u. Remove u, paint the alternating matching of the remaining even path red, and paint uv with g. Every cycle vertex other than u,v is ordinary. Give u and v background first arm edges. Vertex v has profile e_1+e_g=O(c(v)), and is treated as ordinary for core separation. Vertex u is exceptional, with profile E(g)=e_g. Distinct exceptional vertices are nonadjacent, by normalization, and no exceptional vertex has an uncovered neighbor. The exceptional vertex has a unit core marker g; v has a unit red core marker; all other covered vertices have a unit red core marker.

At every uncovered vertex w all core edges are background. Give its first arm edge color sigma(c(w)), where sigma swaps 0 and 1 and fixes all other colors. Its nonbackground profile is U(c)=e_{sigma(c)}.

Every core edge now has a unit difference, using only nonbackground coordinates:

* Ordinary--ordinary: proper colors differ, so their two e_c contributions differ by one in a nonbackground coordinate.
* Uncovered--uncovered: sigma is a permutation, hence proper colors still differ.
* Ordinary O(a)--uncovered U(b), a!=b: if a=0, b!=0 gives U(b)=0 or e_b for b>=2, so red differs by one. If a=1, b=0 gives U=e_1 and red differs by one; b>=2 gives a unit difference in b. If a>=2, b=0 gives U=e_1 and the a-coordinate differs by one; b=1 gives U=0, and b>=2 with b!=a gives U=e_b, so red differs by one in both cases.
* Exceptional E(g)--ordinary O(a): if a=1, the g-coordinate differs by one; otherwise red differs by one. Other exceptional adjacencies do not occur.

For the private paths, a shared first edge cancels in the count difference. A covered hub has a core coordinate of count one; use a different second-edge color if the path is long. A direct uncovered arm is at a hub of degree one (degree zero was excluded), so its core background coordinate is one. At any long-arm uncovered hub, all core edges are background; choose the second color red. After cancellation the red difference is exactly one, independent of the hub's degree and first arm color. For every remaining path edge choose its color different from the one two positions earlier. Consecutive internal degree-two vertices then differ by one in an unshared edge-color coordinate; the last internal vertex differs from its leaf by one additional incidence. This verifies every edge of the literal decorated graph, including direct paths, length two, isolated long-arm hubs and arbitrary path length. All operations are polynomial in the actual graph size.

## 4. Optimization and sharp scope

Let B have left shore S0, right shore a copy of V(H), and edges as in the double cover. A retained set S subset S0 satisfies the factor criterion iff B has a matching covering its left copies, by the Hall equivalence above. This is exactly the definition of a transversal matroid on S0. A maximum-cardinality matching selects the largest feasible S. The ordinary Hall deficiency formula gives |S0|-rank(S0)=max_{X subset S0}(|X|-|N_H(X)|); the independent-set reduction in Section 2 shows the maximum is unchanged on restricting to independent X. Alternatively add delta dummy right vertices adjacent to every S0 vertex, apply Hall, and remove their at most delta matched edges; no feasible set can retain more by the deficient-set bound. For weighted costs, maximizing the total weight of retained left vertices over matchings minimizes the sum of costs of the removed direct arms. Nonnegative costs permit ignoring optional zero-cost vertices. Apply the constructive factor theorem to the chosen retained set, lengthening the other arms from 1 to 2.

The theorem strictly strengthens the earlier fractional-saturation hypothesis even for nonbipartite cores: H=K_(1,1,2m+1), m>=1. Give the two singleton-part vertices and one vertex in the large part direct arms, and every other hub a long arm. The three direct hubs form a triangle factor, so the new criterion holds, while an independent set of at least three degree-two large-part vertices has neighborhood size two, violating the old all-high-degree saturation hypothesis. This is a strict hypothesis extension, not a claim that no other earlier construction covers this graph. The quantitative optimum in Section 4 is for the certificate only, and the earlier complementary red/green architectures can succeed when the new certificate fails. General all-direct one-arm and full width-two R<=3 remain open.

## 5. Evidence

[Lean](../sims/MixedArmFactor62.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, kernel PASS ten named arbitrary-color/arm declarations, with only propext and Quot.sound. It proves literal nonbackground count separation for all profile pairs, the swap involution, and cancellation for direct, long, internal and terminal arm edges. The graph-factor existence and assembly and weighted Hall optimization are analytic, not claimed end-to-end kernel checked.

[Python](../sims/mixed_arm_factor62.py), NetworkX 3.6.1, seed 62120725: 8,006 actual constructions, 3 rejected certificate inputs, 5,539 independent direct Hall tests, 467 retained odd cycles, 51,994 uncovered hubs (36,205 of core degree >=2), and 540,430 literal expanded edge comparisons PASS. The random mixed-length examples include k=3,...,7; all graphs in the <=7-vertex graph atlas were exercised with four independently selected length vectors (excluding the empty graph). Diagnostics supplement the all-order proof; they do not prove its universality. Independent nonauthor review and wider external priority pending; no new original count.
