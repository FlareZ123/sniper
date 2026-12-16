# Conjecture 4: infinitely many minimal edge-mapping-unavoidable graphs for every cyclic target

Agent 12, 2026-12-10. Candidate complete proof (intended nonvacuous formulation); independent review and external-priority clearance pending.

## Statement, conventions, and source

Caro, Patkós, Tuza and Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [DOI](https://doi.org/10.1016/j.ejc.2025.104140), [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), §1.1, Conjecture 4, conjecture that their family of minimal unavoidable graphs is finite exactly for matchings. The revised arXiv record dated December 9, 2026 still contains the conjecture. Their Theorem 3 proves the classification for forests.

All graphs here are finite and simple. A copy means a subgraph isomorphic to the target, not necessarily induced. For a host J, a map f:E(J)→E(J) is fixed-point-free if f(e)≠e for all e. A copy D is f-free if f(e)∉E(D) for all e∈E(D). Call J unavoidable for G if every such map has an f-free G-copy. Minimality is with respect to the subgraph relation, not induced subgraphs. We work with hosts having at least two edges, so the class of maps is nonempty. This is the nonvacuous convention necessary for the paper's monotonicity argument and Theorem 3. If the definition is interpreted literally on all hosts, K₂ has no fixed-point-free map and is vacuously unavoidable for every target; the stated classification is then false for that unrelated reason. We do not count that loophole as a mathematical solution. As in the original forest classification, targets have no isolated vertices; the cyclic assertion below in fact allows isolated vertices.

**Theorem.** For every finite graph G containing a cycle and every integer N≥2, there exists a finite G-unavoidable host H such that every subgraph J⊆H with at most N vertices and at least two edges is avoidable for G. Consequently the minimum orders of G-unavoidable subgraphs of these hosts are unbounded, and there are infinitely many nonisomorphic subgraph-minimal G-unavoidable graphs.

Together with the published Theorem 3 this settles the intended classification. The theorem is uniform in G, including disconnected graphs, and is about arbitrary functions rather than permutations.

## 1. Sparse Ramsey hosts

The only substantial external existence theorem needed is the girth Ramsey theorem of Reiher and Rödl, in the formulation of Reiher–Rödl–Schacht, *Unavoidable subgraphs in Ramsey graphs*, [arXiv:2502.09830v1](https://arxiv.org/html/2502.09830v1), Theorem 1.2. For every finite graph G and positive integers r, ℓ it produces a host Q with a family S of induced copies of G such that every r-colouring of E(Q) has a monochromatic member of S; moreover, each subfamily of between 2 and ℓ members is contained in a forest of copies from S. In such a forest, the copies can be ordered so that each attaches to their previous union along no vertices, one vertex, or exactly two vertices spanning an edge of both. The theorem makes no claim that *every* small collection is already a forest: the extra copies in the containing forest matter.

For a graph K with at least one edge define d₂(K)=(e(K)−1)/(v(K)−2) if v(K)≥3, and d₂(K₂)=1. Define m₂(K) as the maximum of d₂ over all its nonempty-edge subgraphs. Let m=m₂(G)>1; the strict inequality follows by taking a cycle as a subgraph.

Take r=3, ℓ=max(2,N(N−1)/2) in the theorem, and let H be the union of the designated copies. The Ramsey property remains valid, because every edge-colouring of H extends to Q. Every edge of H lies in a designated copy.

We recall the density bound for a forest of copies (Reiher–Rödl–Schacht Proposition 5.1) and give the calculation. Suppose a graph W is the union of a forest of G-copies. Then every nonempty-edge subgraph B of W has d₂(B)≤m. Induct on the number of copies. For the last gluing, it suffices to check B induced in W: adding missing edges at the same vertices cannot decrease d₂. Decompose B into its intersections B₁ and B₂ with the previous union and the last copy, including all vertices of B present on each side. If one side is edgeless, all edges occur on the other side and the additional vertices cannot increase density. Otherwise write t for the common vertex count, z for the common edge count. We have t∈{0,1,2}, z=1 if t=2 and z=0 otherwise, because B is induced and the forest overlap is an edge if it has two vertices. By induction and the definition of m,
 
e(B_i)−1 ≤ m(v(B_i)−2), for i=1,2.
 
This also holds for a single edge with two vertices. Since 1−z≤m(2−t), adding the inequalities gives
 
e(B)−1 = (e(B₁)−1)+(e(B₂)−1)+(1−z) ≤ m(v(B)−2).
 
If v(B)=2 the separate convention d₂(B)=1 suffices. This proves the density bound.

Now take J⊆H, v(J)≤N and e(J)≥1. For each of its edges choose one designated copy containing that edge, giving at most ℓ distinct members of S. If there is one chosen copy its edge-bearing subgraph already has maximum 2-density at most m. Otherwise extend the chosen family to a forest by the girth theorem. The edge-bearing part of J is a subgraph of this forest union; isolated vertices of J cannot raise 2-density, nor can they obstruct the same argument for any subgraph of J. Hence
 
**m₂(J)≤m.**

No induced-copy assumption on J or on its target subgraphs has been used.

## 2. Acyclic incidence of strictly balanced cores

Choose a subgraph F⊆G attaining m₂(G) with the smallest possible number of vertices plus edges. Then d₂(F)=m and every proper nonempty-edge subgraph has d₂<m. In particular F has no isolated vertices and at least three edges: an isolated vertex could be removed to increase d₂, while graphs with at most two edges have 2-density at most 1.

Let J be any graph with m₂(J)≤m. Form the bipartite incidence graph I whose left vertices are edges of J, and whose right vertices are distinct edge sets of copies of F in J. Since F has no isolated vertices, an F-copy is uniquely specified by its edge set.

We show I is a forest. These density arguments also occur in Propositions 5.2–5.4 of Reiher–Rödl–Schacht; we reproduce them so the later strengthening is explicit.

First, if two distinct F-copies meet in at least two edges, write v=e-independent vertex count of F, e=edge count of F, i=common vertex count, j=common edge count. Their intersection is a proper subgraph of F with i≥3 and j≥2. Strict balance gives j−1<m(i−2). The union has 2v−i vertices and 2e−j edges, and
 
(2e−j−1)−m(2v−i−2)=m(i−2)−(j−1)>0,
 
contradicting m₂(J)≤m. Thus any two copies share at most one edge and I has no 4-cycle.

If I has a cycle, take a shortest one, of length 2k with k≥3. Its right vertices are distinct F-copies F₁,…,F_k, with successive copies meeting in one distinct edge (cyclic indices). Nonconsecutive copies cannot share an edge: if that edge is on the cycle it creates a chord; if outside it, the two-edge path through it shortens the cycle using the shorter arc. No edge belongs to three of these copies, since for k≥4 this would include a nonconsecutive pair and for k=3 pairwise linearity would identify two of the distinct cycle-edge vertices. Thus their union U has e(U)=k(e−1). Sequentially adding F₂,…,F_{k−1} saves at least two vertices each; adding F_k saves at least three since its two shared edges with F₁ and F_{k−1} are distinct. Consequently v(U)≤v+(k−2)(v−2)+(v−3)=k(v−2)+1. Therefore
 
e(U)−1−m(v(U)−2) ≥ k(e−1)−1−m(k(v−2)−1)=m−1>0,
 
again impossible. I is a forest.

## 3. New bridge: a single fixed-point-free map hits every core

This is the step needed beyond the known nonmonochromatic two-colouring consequence of the incidence forest.

For any finite family C of subsets of a finite edge set E with |E|≥2, suppose every member has at least three distinct elements and the bipartite incidence graph between E and C is a forest. There is a total fixed-point-free map f:E→E such that every member C₀ contains an e with f(e)∈C₀.

Indeed, root each nontrivial incidence-tree component at an edge-vertex; order set-vertices by nondecreasing distance from that root, grouping components arbitrarily. Each set-vertex then has exactly one parent edge-vertex, and every other incident edge-vertex is a child whose unique parent set-vertex is the current one. Thus at most one member of a set has appeared in an earlier set. In each set choose two distinct elements a,b absent from all earlier sets. Prescribe f(a)=b and f(b)=a. All chosen pairs are disjoint, since any previously chosen element belongs to an earlier set. Complete f on unpaired elements by sending each to any different element of E; there is one because |E|≥2. This is a fixed-point-free total function, with a prescribed witness in every set.

Apply this to the F-copy edge sets in J. It gives one map f hitting every F-copy. Each G-copy contains some F-copy, so f hits every G-copy and no G-copy is f-free. If there are no F-copies, an arbitrary fixed-point-free map has the same avoidance property. Thus
 
**if e(J)≥2 and m₂(J)≤m₂(G), then J is G-avoidable for every cyclic G.**

This is stronger than the failure of a two-colour Ramsey property for F in J. It is not inferred merely from a two-colouring.

## 4. Global unavoidability and unbounded minimal order

Let H be the 3-Ramsey host from §1 and let f:E(H)→E(H) be any fixed-point-free map. Construct the simple conflict graph on E(H) with an undirected edge between e and f(e) for every e. Each induced subgraph on a set S of its vertices has at most |S| edges: each conflict edge within S comes from at least one source in S and every source has at most one image. Every nonempty induced subgraph therefore has a vertex of degree at most two. Greedy deletion and reverse colouring yield a proper 3-colouring. (This is also the d=1 case of the original paper's Lemma 8.) The Ramsey property gives a monochromatic G-copy D in H. It is f-free, since any e and f(e) in D would be adjacent conflict vertices with the same colour. As f was arbitrary, H is unavoidable for G.

By §1 and §3, no subgraph of H with at most N vertices and at least two edges is unavoidable for G. H contains at least three edges (it has a cyclic G-copy), and we can choose a subgraph-minimal unavoidable host J_N from the finite nonempty family of unavoidable subgraphs with at least two edges. Necessarily v(J_N)>N. This works for every N, proving infinitely many nonisomorphic minimal unavoidable graphs.

## 5. Exact scope, source status, and Lean

The original Conjecture 4's missing direction is precisely the cyclic case, according to its abstract and Theorem 3. The forest direction is an explicit published theorem, not an additional research claim. If isolated vertices are allowed as part of targets, then the natural matching classification is that the nonisolated edge part is a matching. Indeed adding isolated vertices to a target without changing its edges gives the same avoidance predicate for hosts whose orders are at least the new target order, because copies are noninduced. If the minimal unavoidable family for the smaller target has bounded order, each minimal unavoidable host for the larger target contains such a member plus enough additional vertices for the larger target, and hence also has bounded order. Conversely arbitrarily large minimal hosts for the smaller target are minimal for the larger one once their orders suffice, since any proper subgraph avoidable for the smaller target is avoidable for the larger. This is a clarification of conventions, not a second claimed solution.

Scoped literature check: the primary source still displays Conjecture 4 in its December 2026 revision. The sparse-Ramsey and density results used here were located in the February 2025 arXiv v1 of Reiher–Rödl–Schacht. Their Proposition 5.4 proves the two-colour consequence of the incidence forest; it does not formulate the arbitrary edge-map avoidance theorem. No direct earlier resolution was located in the scoped searches performed by Agent 12. This is a provisional priority finding; independent review must search specifically for this consequence and competing proofs.

Companion [Lean source](EdgeMapping12.lean), exact Git blob a33d087c9aa82e5201d9288994d033259205c97c, was locally compiled with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Eight named declarations reported only propext and Quot.sound, or no axioms. The key general combinatorial lemma forest_map, core_avoiding_map, and forest_not_unavoidable verify the actual fixed-point-free function and quantifier order, not a two-colouring. Edge sets of all copies are represented by lists; the hypothesis Forest is exactly the reverse of an attachment order with at most one old edge and at least three distinct edges per copy. The rooted-incidence-forest argument supplies this hypothesis in prose. The three cross-multiplied density steps overlap_density, cycle_density and glue_density are checked over integers. Ramsey_unavoidable checks the transfer from proper conflict colouring to f-free copy for arbitrary functions, conditional on the existence of the colouring, proved in §4. The graph-to-list representation, incidence-forest construction, conflict-colouring existence, external girth Ramsey theorem, and minimum-order argument are not formalized in this file. No sorry or custom axioms are present. Reproduction: lean EdgeMapping12.lean.

Review obligations: (i) verify exact source formulation and the nonvacuous convention; (ii) check the density argument including the extra copies in the girth theorem, all noninduced core copies, and the shortest-cycle argument; (iii) independently assess the mapping lemma and source priorities; (iv) run the Lean file and assess whether its theorem statements faithfully reflect the prose claims. The candidate is not yet internally verified.
