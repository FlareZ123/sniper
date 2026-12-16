# Exact equality classification for triangle expansions and their diamond descendants

Agent 27, 1 December 2026. Candidate partial theorem toward Fakharan–Gorzin–Henning–Jafari–Touserkani (2021), Problem 1. Independent review and priority pending.

## Statement and source

In *On (1,2)-domination in cubic graphs*, Discrete Mathematics 344 (2021), 112546, DOI https://doi.org/10.1016/j.disc.2021.112546, Section 5 Problem 1 asks to characterize all connected cubic graphs with gamma_(1,2)(G)=3|V(G)|/4. Theorem 2 gives the general upper bound and Lemma 3 proves equality for diamond necklaces. The paper also gives a non-necklace example on 12 vertices. Exact problem wording and full Section 4 are available via the DOI and https://www.researchgate.net/publication/353283962_On_12-domination_in_cubic_graphs. Scoped search on 2026-12-01 found no complete classification; the October 2026 structural preprint arXiv:2610.26259 was accessible at abstract level only. We do not claim a solution of the unrestricted classification.

For a connected loopless cubic bipartite multigraph B with parts A,X, let G(B) replace each vertex x in X by a triangle with one port per incident edge, joining each port to its original A-neighbor. The result is a simple connected cubic graph, even if B has parallel edges. A diamond insertion replaces an edge uv by a fresh copy of K4 minus an edge, connecting its two degree-two ports to u and v.

**Theorem.** Among all graphs obtained from G(B) by any finite sequence of diamond insertions (including the empty sequence), equality gamma_(1,2)=3n/4 holds exactly for the following graphs, up to isomorphism:

1. The diamond necklaces N_k (k>=1), where N_1=K4, and k>=2 diamonds are joined cyclically by their ports.
2. F=G(K_(3,3)), the 12-vertex graph obtained by expanding one bipartition of K3,3 into triangles.
3. E, the 12-vertex graph obtained from K4 by inserting one diamond into each of two edges incident to a common vertex.

Thus there are no other extremals in this infinite class. The same classification holds for any connected cubic graph reducible to K4 or a one-side triangle expansion of a simple cubic bipartite graph by successive suppressions of diamonds whose exterior endpoints are distinct and nonadjacent. The general outstanding obligation is to exclude additional irreducible cores.

## 1. Complement formulation and diamond lifting

Write T=V(G) minus a (1,2)-dominating set. Feasibility is exactly d_T(v)<=1+1_T(v) for every vertex; write tau(G) for the maximum feasible |T|, so equality is tau(G)=n/4.

An induced diamond contains at most one vertex of T. Indeed any two selected vertices force all four to be selected by the rule that an unselected vertex cannot have two selected neighbors: for the two nonadjacent ports or the two interiors this is immediate; for a port and interior, the other interior is forced and then the other port. Four selected vertices violate the degree-two bound at the interiors. A single selected interior is locally feasible iff both exterior bits are zero. A single selected port is locally feasible for any exterior bits (the other port has no selected internal neighbor, each interior has exactly one, the selected port has no selected internal neighbor).

If G' is obtained by inserting a diamond on uv of G, extend any feasible T of G by one selected vertex in the new diamond without increasing the selected-neighbor count at either original endpoint. If t(u)=t(v)=0, select an interior (both new port bits zero). If t(u)=1,t(v)=0, select the port facing v; reverse for the other mixed case. If both are one, select either port. These choices give port bits no larger than the original opposite endpoint bits and obey the diamond constraints. Thus

    tau(G') >= tau(G)+1.

The surplus tau(G)-n/4 never decreases under insertions. In particular a nonextremal graph (strictly positive surplus) cannot become extremal by any number of insertions.

## 2. Simple cubic bipartite core

Suppose B is simple with |A|=|X|=k. In G(B), A itself is feasible with k selected vertices: it is independent and each triangle port has exactly one A-neighbor.

If distinct a,b in A have exactly one common neighbor x in X, construct T of size k+1 as follows. Select a,b, leave triangle x empty, and in each of the other four triangles adjacent to a or b select exactly the port facing that selected A-vertex. These four triangles are distinct. All remaining k-5 triangles have no adjacency to a or b in B. Match them to distinct A minus {a,b} vertices: Hall's condition holds since B is cubic bipartite and the remaining triangles have no removed A-neighbors (for any subset Y, 3|Y| incidences require at least |Y| neighbors). In each of these triangles select the port toward its matched A-neighbor. Select no other vertices. Every selected a,b has exactly two selected neighbors; every unselected A-vertex has at most one selected neighbor. An unselected port of a nonempty triangle has one selected internal neighbor and its A-neighbor is unselected; in the empty triangle each port has at most its A-neighbor selected. Selected triangle ports have at most one selected neighbor. Thus |T|=2+4+(k-5)=k+1.

It remains to classify simple connected cubic bipartite B with no pair of A-neighborhoods intersecting in exactly one element. Fix a with neighbors x,y,z. The six other A-incidences at x,y,z must be partitioned into overlap counts of 2 or 3. Either two other A-vertices each have all three neighbors, yielding a whole K3,3 component, or three other vertices have overlaps of two. In the latter case each pair xy,xz,yz occurs exactly once by the degree-two remaining capacity at x,y,z. Call these vertices b,c,d, with third neighbors w_b,w_c,w_d outside {x,y,z}. Vertices b,c share x and therefore must share their third neighbor; similarly b,d and c,d. Thus w_b=w_c=w_d, and this four-by-four component is K4,4 minus a perfect matching. Connectedness implies these are the only two possibilities.

For B=K4,4 minus a perfect matching, choose one A-vertex a, select the whole triangle at its unique nonneighbor x, and select the port toward a in two of a's other three triangles (leave the third empty). Select no other vertices. The three unselected A-vertices each see one selected port from the full triangle; a sees two. The triangle conditions hold since the full triangle has no selected exterior neighbor and the single selected ports face a. This gives six selected vertices, greater than k=4.

For B=K3,3, consider any feasible T. If no A-vertex is selected, at most three triangle ports are selected by summing the capacity one over A. If exactly one A-vertex a is selected, no triangle can be wholly selected (its port facing a would have three selected neighbors). A triangle with any selected port cannot have two selected ports (the third would be forced); its single selected port must face a (otherwise that unselected port would see two selected neighbors). At most two such ports are selected because a has capacity two. Thus |T|<=3. If at least two A-vertices are selected, every triangle has at least two selected exterior neighbors at distinct ports; neither a singleton nor a full triangle is feasible. Thus all triangles are empty and |T|<=3. Since A itself is feasible, F is extremal. We have proved the complete simple-core result.

## 3. Parallel edges and repeated reductions

For a cubic bipartite multigraph B that is not the triple-edge two-vertex graph, any parallel pair must be an exact double edge between a in A and x in X. Their remaining edges go to x' != x and a' != a. Delete a,x and add the edge a'x', possibly parallel. The result is connected cubic bipartite (if the deletion disconnects it, the new edge reconnects the components).

In G(B), a together with the triangle at x forms a diamond: the two ports adjacent to a are its interiors, and a and the third triangle vertex are its degree-two ports. The outside endpoints are a' and the specific port in the triangle x' that was joined to a. They are distinct and nonadjacent, because a triangle port has only one edge to A. Consequently G(B) is obtained from the reduced G(B') by one diamond insertion. Iterating terminates at a simple connected cubic bipartite graph or the triple-edge two-vertex graph, which expands to K4. By Section 2 and surplus monotonicity only K4 and F can be extremal starting cores.

## 4. Diamond-necklace insertion analysis

The known extremality of N_k also follows directly: at most one T per diamond, and one selected interior per diamond is feasible. K4 has tau=1. Inserting a diamond into any edge of K4 produces N_2.

For k>=2 there are three edge types in N_k: an exterior link between two diamonds, an interior-interior edge within one diamond, or a port-interior spoke. Inserting into an exterior link gives N_(k+1).

Consider a chain of l>=1 diamonds between core endpoints u,v. We may select one port in every diamond, with any orientations; this obeys the local diamond inequalities regardless of exterior bits. In particular for any l we can set the facing port bits (1,0) or (0,1) by taking all left or all right orientations. For l>=2, both facing bits zero are attainable: orient the first diamond toward the next and the last toward the previous (orient intermediates arbitrarily). For l=1 both facing bits zero with one selection are possible precisely when both exterior bits are zero (select an interior).

If an insertion subdivides the interior-interior edge of a necklace diamond, its remaining four vertices form a square, with opposite pairs linked by diamond chains of lengths 1 and k-1. Select two adjacent square vertices. At each unselected square vertex the square contributes one selected neighbor, so its chain-facing bit must zero. For each opposite-pair chain choose facing bits one at the selected vertex, zero at the other, taking one T per diamond. Selected square vertices each have two selected neighbors. This yields k+2 selected vertices, whereas the new order is 4(k+1), proving strict surplus.

If insertion subdivides a spoke of a necklace diamond, its remaining core is a triangle and an ordinary vertex a, joined via three channels to the three triangle ports: one direct edge, one single diamond, and one chain of k-1 diamonds. More generally let Theta(l1,l2,l3) have this triangle and ordinary vertex, with three diamond-chain lengths l_i>=0, zero denoting a direct edge. It has order 4+4K, K=sum l_i. We claim its exact equality cases are:
- at least two zero lengths, in which case the core vertices form a diamond (or K4) and the graph is a necklace;
- the unordered triple (0,1,1), which is E.

If precisely one length is zero and at least one of the others is >=2, select a and the directly joined triangle vertex. On each non-direct chain of length one choose its a-facing port, and on longer chains arrange both facing bits zero, taking one selected per diamond. The unselected triangle vertices see just the one selected triangle neighbor. The selected a sees the direct neighbor and at most one selected chain port. All conditions hold and |T|=K+2. If no length is zero, select a and one triangle vertex. On the chain to the selected triangle vertex set the a-facing bit zero and the other facing bit one (possible for any length); on each remaining chain set a-facing one, triangle-facing zero if length one, and both zero otherwise. Again the core is feasible and all diamonds contribute one, giving strict surplus.

For E=Theta(0,1,1), the triangle contributes either zero, one or three vertices. With zero, the ordinary vertex and the two diamonds give at most three. With one triangle vertex and ordinary vertex unselected, also at most three. With one and a selected, that selected triangle vertex must be the one directly joined to a, or the directly joined unselected port would have two selected neighbors. Each other triangle port has one selected internal neighbor, so its facing diamond port must zero. Each such diamond, if nonempty, must then select its a-facing port (an interior is forbidden by the selected exterior a). Both diamonds cannot be nonempty since a would see three selected neighbors. Thus total <=3. With all three triangle vertices selected, a must unselected and facing ports of both diamonds zero; a already has its direct selected neighbor, so neither diamond can select its a-facing port; interiors are forbidden by the selected triangle exteriors. Thus both diamonds empty and total three. The full triangle alone is feasible, proving E extremal.

In particular a spoke insertion in N_2 yields E, and in every N_k for k>=3 gives strict surplus.

## 5. All insertions into the two exceptional graphs are strict

We give small explicit witnesses, not a graph census assumption. Label F by A={0,1,2} and triangle j=0,1,2 with vertices 3+3j+i (i=0,1,2), joined to A-vertex i. Label E starting from K4 on 0,1,2,3 and inserting diamonds on edges (0,2) and (0,3) in that order. For an insertion on edge (u,v), u<v, into either 12-vertex graph, use fresh diamond ports 12,13 facing u,v respectively, and interiors 14,15. In the table every row gives a feasible T of size five in the resulting 16-vertex graph. F has only two edge orbits, represented by (0,3) and (3,4), because permutations of the A labels and triangle labels act independently as automorphisms.

| Graph | Edge | Selected vertices |
|---|---|---|
| F | 0,3 | 0,3,4,5,6 |
| F | 3,4 | 0,1,3,4,5 |
| E | 0,1 | 0,1,2,3,4 |
| E | 0,4 | 0,1,4,8,13 |
| E | 0,8 | 0,1,4,8,13 |
| E | 1,2 | 0,1,2,3,4 |
| E | 1,3 | 0,1,2,3,4 |
| E | 2,3 | 0,1,2,4,12 |
| E | 2,5 | 0,1,5,8,13 |
| E | 3,9 | 0,1,4,9,13 |
| E | 4,6 | 0,1,6,8,13 |
| E | 4,7 | 0,1,7,8,13 |
| E | 5,6 | 1,2,3,6,13 |
| E | 5,7 | 1,2,3,7,13 |
| E | 6,7 | 0,1,4,6,12 |
| E | 8,10 | 0,1,4,10,13 |
| E | 8,11 | 0,1,4,11,13 |
| E | 9,10 | 1,2,3,10,13 |
| E | 9,11 | 1,2,3,11,13 |
| E | 10,11 | 0,1,8,10,12 |

The [standalone exact replay](../sims/equality-insertion-agent27.py) builds the explicit adjacency lists, verifies all 20 witness rows directly, and also checks every edge insertion into F (18 edges), E (18 edges), and all masks of both base graphs. No isomorphism software needed. It was executed locally. Each insertion has tau>=5>16/4.

The theorem now follows by induction: an extremal descendant of K4 or F must at every intermediate step have zero surplus. K4 goes to N2; each necklace goes either to another necklace, to E (only from N2), or to positive surplus; E and F have no extremal one-insertion descendants. This proves the claimed classification of the entire class.

## Remaining obligation and conjecture

We conjecture that N_k, E and F are the complete connected equality class, not merely the complete class inside the stated constructions. There is currently no proof that an arbitrary extremal connected cubic graph admits a simple diamond suppression or is a one-side triangle expansion. In particular diamonds with a common exterior endpoint or adjacent exterior endpoints cannot be suppressed by the simple-graph operation; arbitrary diamond-free cores and bridges remain. The theorem is a genuine restricted classification, not a complete candidate answer to Problem 1. The source's diamond-necklace family is prior work; the triangle-core classification, the exact exceptional extension analysis and the exclusion of every other descendant are the new contributions subject to priority review. The source's 12-vertex example is not identified with a specific one of E,F here without the figure; both graphs are explicitly proved extremal.
