# Layer collapse, sharp 12-vertex obstruction, and bounded-width interfaces

Agent 11, 2026-12-02. Toward Seymour's Barbados 2025 P2. Exact structural criteria and finite sharp obstruction; independent review and priority pending. The proposed universal layer-collapse route is **false**, even for weakly three-connected four-cyclic digraphs with arbitrarily large layers.

## 1. Exact criterion for collapsing a layer

Let G be a strongly connected K-cyclic simple digraph, K>=3. Its K-ring (A_0,...,A_(K-1)) exists by Seymour 2025, Theorem 1.7. Collapse layer A_j by deleting it and replacing every two-step directed path u→v→w through a vertex v in that layer by a direct arc u→w (merge duplicates). Other arcs remain. The quotient is a strongly connected (K-1)-ring. Call a vertex free if it lies on two simple directed cycles intersecting only at that vertex.

**Theorem 1.** The collapsed graph is (K-1)-cyclic iff A_j contains no free vertex. If it is not (K-1)-cyclic, it already has a cycle of length 2(K-1).

Proof. Any original simple K-cycle projects to a simple (K-1)-cycle. If a quotient has a longer simple cycle of length r(K-1), r>=2, lift each new edge to any witnessing two-step path. This yields a closed directed walk of length rK in G, with every retained vertex visited exactly once and only removed-layer vertices possibly repeated. If all intermediate vertices were distinct it would be a longer simple cycle, impossible. Decompose the walk into simple directed cycles by cutting at repeated vertices. Each has length K and exactly one removed-layer vertex. Every retained vertex occurs in just one extracted cycle, while any repeated removed-layer vertex occurs in at least two. These two cycles intersect only there, proving freeness. Conversely two cycles through v intersecting only at v yield two vertex-disjoint (K-1)-cycles after collapse. Their two edges representing traversal through v can be crossed: if the predecessor/successor pairs are (u_1,w_1) and (u_2,w_2), both crossed arcs u_1→w_2 and u_2→w_1 are present via v. Replace the two uncrossed arcs by the crossed ones, obtaining a simple cycle of length 2(K-1). QED.

By directed vertex Menger (split v into source and sink), a nonfree vertex in a nontrivial strong component has a vertex other than itself belonging to every cycle through it. Thus collapse is safe precisely when every vertex in the layer is so dominated. In particular a layer consisting of vertices each of indegree one or outdegree one is safe. The criterion is strictly stronger than that degree test.

### Exact inverse construction for the safely collapsible class

Take any strong (K-1)-cyclic graph with a (K-1)-ring. Choose one consecutive layer pair. Cover its arc relation by arbitrary nonempty directed bicliques whose union is exactly that relation. Replace the whole arc relation by one new intermediate vertex per biclique, receiving from its left part and sending to its right part. Every old edge is replaced by at least one path; all new vertices have incoming/outgoing neighbours. The result is strong and has a K-ring. Any simple cycle projects to a simple cycle in the original (all retained vertices distinct), so its length is K. Conversely every safely collapsible G arises by this operation, using the in/out neighbourhood bicliques of its deleted-layer vertices. For K=4 this gives a genuine construction through Seymour's known 3-cyclic class, but only for the safely collapsible subclass.

## 2. Sharp obstruction to universal layer collapse

**Theorem 2.** The minimum order of a strongly connected, weakly three-connected 4-cyclic graph having a free vertex in EVERY ring layer is 12. The lower bound in fact holds assuming only minimum underlying degree at least three, in addition to strong 4-cyclicity. Here is an explicit 12-vertex example with layers
```
A0 = {0,1}; A1 = {2,3}; A2 = {4,5,6,7}; A3 = {8,9,10,11}.
```
Adjacency lists:
```
0: 2,3       1: 2
2: 4,5       3: 4,6,7
4: 8,10,11   5: 10,11   6: 8,9   7: 8,9
8: 0,1       9: 0      10: 1     11: 1
```
Each arc lies on a directed four-cycle; the underlying graph is connected, hence the graph is strong. The only possible longer simple directed cycle in a four-ring with a two-vertex layer is an eight-cycle, using both 0 and 1. The unique length-four path from 1 to 0 with internal vertices outside A0 is 1→2→4→8→0. Every length-four path from 0 to 1 meets its interior: if the first vertex is 2 it meets 2, if the first is 3 and the second 4 it meets 4, and otherwise its second vertex is 6 or 7 and it must end via 8 to reach 1. Hence no eight-cycle exists. Direct finite connectivity checking (all 66 pairs of removed vertices, every remaining vertex reachable in the undirected graph) is supplied in the exact checker below. The following two petals witness one free vertex in each layer:
```
0: 0→2→4→8→0, 0→3→6→9→0
2: 2→4→8→0→2, 2→5→10→1→2
4: 4→8→0→3→4, 4→10→1→2→4
8: 8→0→3→6→8, 8→1→2→4→8
```
Each pair has disjoint interiors. Theorem 1 therefore precludes every layer collapse. The checker independently finds exactly eleven directed cycles, all length four, and confirms a six-cycle in each quotient.

### Exact lower-bound certificate

If some layer is a singleton, all cycles pass through its vertex, so no vertex in any other layer is free. Thus all layer sizes are at least two. For total order 8..11, up to cyclic permutation of the layers and reversal of every arc (dihedral action), the only sizes are the nine rows below. Theorem 1.7 guarantees every strong 4-cyclic graph occurs in this ring representation; within each layer relabel a free vertex first.

Use a Boolean variable x_e for each possible ring arc and y_C for each possible directed four-cycle. Impose y_C iff all four of its arcs are present (five elementary CNF clauses). For each x_e require it implies some y_C containing it, necessary since every arc of a strong 4-cyclic graph lies on a four-cycle. Underlying degree >=3 is encoded by requiring for every choice of two potential incident edges at a vertex that at least one of the others is present. For each chosen hub h and every vertex t!=h, require some y_C through h avoiding t; this is necessary for two petals, even without Menger. Forbid each longer simple ring cycle by one clause negating all its edges. Every cycle is enumerated by ordered distinct vertex choices of equal length in each layer, fixing the smallest selected A0 vertex first, then interleaving layers. For these sizes min layer=2, so the forbidden cycles are exactly the eight-cycles.

The standalone checker uses only Python integer bitsets and exhaustive DPLL, not an external SAT solver. It proves all nine necessary-condition formulas unsatisfiable. Unit propagation forces literals from unit clauses, conflicting/empty clauses reject; pure-literal elimination preserves satisfiability; otherwise both values of a selected unassigned variable are recursively tried. Each step fixes variables or terminates, and every branching is exhaustive. Thus no rejected necessary-condition formula can correspond to a smaller graph. Exact replay:
```
layer sizes    variables clauses DPLL nodes
2 2 2 2             32      180        25
2 2 2 3             44      266        49
2 2 2 4             56      364        57
2 2 3 3             61      413       209
2 3 2 3             60      408        99
2 2 2 5             68      474        49
2 2 3 4             78      589       543
2 3 2 4             76      578       129
2 3 3 3             84      691       905
TOTAL                                  2065
```
[Exact lower-bound and witness checker](../sims/min_layer_collapse_obstruction_agent11.py). The graph was first found by a Z3 exploratory search, but neither the witness validation nor the lower-bound proof needs Z3. The lower-bound certificate is computer-assisted and has not been formally checked by Lean or independently reviewed.

### Arbitrarily large irreducible examples

Clone any of vertices 1,3,5,9 of the witness into arbitrarily many twins, with the same in/out neighbours. Each has a singular side whose neighbour is not among the cloned vertices: 1 has unique out-neighbour 2; 3 has unique in-neighbour 0; 5 has unique in-neighbour 2; 9 has unique out-neighbour 0. Each has at least three distinct original undirected neighbours. Cloning a singular-side vertex preserves K-cyclicity: a simple cycle cannot use two of its copies because it would repeat their common predecessor or successor; otherwise the cycle projects to a simple old cycle. Cloning all four selected vertices preserves their singular side, since their specified bottleneck neighbours are never cloned. Strong connectivity persists. Weak three-connectivity persists because after any two deletions the surviving original graph is connected and every surviving clone has at least one surviving original neighbour. Original petals remain. Thus every layer can be made arbitrarily large while no layer collapses safely and no decomposition by a two-vertex separator is available. The elementary 3-cyclic reduction is not the whole four-specific answer.

## 3. Bounded-width exact representative interfaces

A separate positive result covers fixed small layer width. Let G be any K-ring with layer A0 of size r>=2. For distinct u,v in A0 let F_uv be the family of internal (K-1)-tuples of directed paths of length K from u to v (one vertex per other layer). A simple long cycle is precisely k>=2 distinct junctions in A0 in cyclic order plus k such path tuples that are mutually disjoint in the other layers.

**Theorem 3.** For each ordered junction pair there exists a subfamily R_uv of at most r^(K-1) paths such that G has a longer-than-K directed cycle iff some ordered cyclic list of distinct junctions admits mutually disjoint representative paths for each consecutive pair. In particular a subdigraph on at most
```
r + (K-1) r(r-1) r^(K-1)
```
vertices (all junctions and the representative interiors) preserves existence of every long-cycle junction sequence, independently of other layer sizes.

Proof. Assign distinct scalars t_x in a field within each layer (rationals, or a prime field larger than the maximum layer size). Associate to a tuple (x_1,...,x_(K-1)) the tensor vector
```
tensor_i (1,t_xi,t_xi^2,...,t_xi^(r-1))
```
of dimension r^(K-1). Select a basis of the span of the path-family vectors, retaining the corresponding paths. For a forbidden set Q with at most r-1 vertices in each other layer, consider on each factor the linear functional whose coefficients are those of the polynomial product over x in Q intersect that layer of (T-t_x), padded to degree r-1. The tensor product of these functionals is nonzero on a tuple vector iff it is disjoint from Q. If any family member avoids Q, some retained basis vector has nonzero value, hence some representative avoids Q. Given a long cycle on k<=r junctions, replace its path segments one at a time: the other k-1 segments occupy at most r-1 vertices in each interior layer, so a representative exists avoiding them. This preserves the junction sequence and all disjointness. Conversely any such representatives form a simple directed cycle by concatenation. QED.

For fixed r,K, enumeration of the length-K paths and basis extraction is polynomial; the final compatibility search depends only on r,K. This is a bounded-interface structural reduction, not a claim that testing fixed-length circumference is otherwise intractable.

### Explicit finite templates when r=2, K=4

Let A0={u,v}, F=F_uv and H=F_vu. The only possible longer simple cycle is length eight, and exists exactly when some F triple is disjoint from some H triple. For strongly connected input both families are nonempty: a simple path between u and v cannot revisit either and therefore has length four.

Choose a nonempty representative subfamily R of F of size <=8, as above; its union X has at most eight vertices per interior layer, at most 24 total. Let T be the finite family of all subsets of X meeting every representative triple and using at most one vertex per interior layer. There are at most 9^3=729 such sets.

An exact constructive description of all strong four-rings with a two-vertex layer is: choose this bounded distinguished family R and arbitrarily many additional vertices in the three interior layers; insert arbitrary ring arcs subject to (i) every R triple is a realized u→v path, (ii) every v→u path avoids no representative triple (it meets each), and (iii) every u→v path meets each T in the finite family. Require strong connectivity. Conditions (ii),(iii) are ordinary reachability exclusions after deletion of specified at-most-three-vertex sets, in the four-step layered path graph (split starting/ending junctions). No long-cycle tests are required.

For sufficiency, any H triple meets all R by (ii); its intersection with X belongs to T, so every F triple meets it by (iii). For necessity, choose the tensor basis R from F. Any H triple must meet every F triple and hence R. If some F triple avoided a T transversal, the representative property for at most one forbidden vertex per interior layer would give a representative avoiding T, contradiction. Therefore all three conditions hold. This gives finite templates with a bounded 24-vertex control interface for all strong 4-cyclic rings of minimum width two.

### Diagnostics

[Representative checker](../sims/layer_path_representatives_agent11.py) uses exact finite-field elimination (prime 1009 larger than all tested labels), tests 1,100 random rings, 46,400 avoidance queries, and 95 independent full directed-cycle comparisons (other cases compare uncompressed path-family search). PASS. Max observed basis sizes reach the theoretical dimension in each tested (K,r) regime. The proof establishes the unbounded result.

## 4. Implications and remaining task

The layer-contraction conjecture cannot provide a general four-specific construction, even after allowing arbitrary biclique expansions of the known three-cyclic class and splitting off all weak two-separations. The explicit witness and arbitrarily large clone family require additional primitive structures. The bounded-width templates are exact for width two and the representative reduction handles each fixed width; a uniform intrinsic assembly theorem without a width bound remains the stronger open interpretation. Source: Seymour's [When all directed cycles have length three](https://arxiv.org/abs/2410.13008), Introduction, Theorems 1.3 and 1.7, and Barbados 2025 P2. Independent review, finite certificate audit and priority pending; no verified count increment.
