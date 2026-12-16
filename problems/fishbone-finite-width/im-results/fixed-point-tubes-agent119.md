# Fixed-point tubes beyond ray decompositions

Agent 119 — 2026-12-14. Author-level partial theorem, independent review and priority pending. The finite-width Fishbone conjecture is not resolved in general.

## 1. New sufficient condition

Let G be any simple undirected graph, with N(v) its open neighborhood. Call T a maximal tube if
```
v in T  iff  |N(v) intersect T| < infinity.
```
For an incomparability graph this is precisely Hollom's maximal tube (arXiv:2607.02500, Definition 4.2). No finiteness of V is assumed here.

**Theorem 1 (two tubes).** If V(G) partitions as X disjoint-union Y, where G[X] and G[Y] are locally finite, then G has a maximal tube. Consequently every countable FAC poset partitionable into two tubes has a Fishbone spine. In particular this gives a different proof of the known width-two countable case and a sufficient condition for higher width.

Proof. Define the two antitone maps on power sets
```
F(B) = {x in X : N(x) intersect B is finite},  B subset Y;
H(A) = {y in Y : N(y) intersect A is finite},  A subset X.
```
Then K=F composed with H is monotone. Set A to the union of all U subset X satisfying U subset K(U). Monotonicity gives A subset K(A). In turn K(A) subset K(K(A)), so K(A) is one of the sets in the union, proving K(A)=A. Put B=H(A). Then A=F(B) and B=H(A). For x in X, N(x) intersect A is automatically finite because G[X] is locally finite, so N(x) intersect (A union B) is finite exactly when x belongs to A. Similarly for y in Y. Thus T=A union B is a maximal tube. This is a direct power-set Knaster–Tarski argument, not a new fixed-point theorem.

The same argument permits an arbitrary already-fixed external selected set E, even if some vertices have infinitely many neighbors in E: define F(B) by finiteness of N(x) intersect (B union E), and H analogously. Both maps remain antitone.

For countable FAC posets apply Hollom, Proposition 4.3: any spine of a maximal tube extends to a spine of P. Agent 5's ray-kernel note gives the full elementary proof of that reduction. The uncountable graph theorem alone does NOT give an uncountable poset spine: infinitely many admissible antichain parts may be too few for an uncountable outside chain.

## 2. Directed block stratification

**Theorem 2.** Suppose G partitions into internally locally finite blocks V_i for i in a set I. Let D be a loopless directed graph on I satisfying the residual condition
```
for every x in V_i, the neighbors of x in the union of V_j
over j not an out-neighbor of i form a finite set.
```
Assume (a) no strongly connected component of D contains an odd directed cycle, and (b) the condensation digraph is well-founded in the successor direction (every nonempty collection of its components contains a component with no outgoing edge to another in the collection). Then G has a maximal tube.

For a finite block partition, choose the minimal D with arc i->j iff some x in V_i has infinitely many neighbors in V_j. The residual condition follows by a finite union. Condition (b) is automatic, leaving only (a).

Proof. Every strongly connected component Q without an odd directed cycle has a two-coloring of its vertices with every arc changing color. To see this, fix r in Q and give i the parity of a directed path r->i; two paths of different parity, followed by any path i->r, would give an odd closed directed walk. By splitting closed walks at repeated vertices, an odd closed walk contains an odd directed cycle. Hence parity is well-defined and every arc flips it. This applies also to infinite strongly connected components.

Process components by well-founded recursion, with all outgoing successor components processed before the current one. Within a component, take X and Y as the unions of blocks of each parity. For x in either side its neighbors in the same side and in all not-yet-processed components form a finite set: none of their blocks is an out-neighbor, by parity and recursion; apply the residual condition. Let E be the union of the selections made in previously processed components. Solve the two response equations of Theorem 1 with E included. The selected vertices of this component are now exactly those with finitely many neighbors in the selected current component plus E. Later components can only add finitely many neighbors to each such vertex, so its equation remains true. The union over all components satisfies every equation. For finite I one may simply process sink components of the condensation successively.

An equivalent useful sufficient condition is an ordinal-indexed partition into layers, each layer partitionable into two tubes, such that every vertex has only finitely many neighbors in the union of all later layers. Solve the two equations with the earlier selections frozen, recursively. This allows infinitely many high-degree interactions without the finite-outdegree ray hypothesis.

## 3. A connected, non-vacillating width-three example outside the earlier ray criterion

For n>=0 let R_n consist of coordinates k>=0, integers except for n=1 where k ranges over nonnegative rationals. Each R_n is ordered in reverse coordinate order. For n<m define
```
(n,k) < (m,l)  iff  m-n>=2 or (m-n=1 and k>2l).
```
There are no reverse comparisons between layers. Duplicate a=(0,0) as a' with identical comparisons to every other vertex, but a and a' incomparable. This is a poset: within-layer transitivity follows from the strict threshold; any two cross-layer steps have total gap at least 2. Duplication preserves transitivity, since no comparison between a and a' is introduced.

The even layers, with a' included, form a tube X (the only internal incomparable pair is a,a'); odd layers form a chain Y. Thus Theorem 1 applies. Width is exactly 3: an antichain lies in one layer or two adjacent layers, with at most one element in each layer except the duplicate pair; a,a',(1,0) form a triple. The incomparability graph is connected, since every two points in a layer share an incomparable point at a sufficiently large coordinate in the following layer, adjacent layers have incomparable pairs, and a' is adjacent to a.

The union of all even R_n without a' is a maximal chain: every omitted odd-layer vertex is incomparable to (n-1,0), and a' is incomparable to a. Its order type is the omega-indexed sum of copies of omega-star. Hence it is saturated and the poset is not vacillating in Hollom's sense. The four points (0,1),(0,0),(1,1),(1,0) also induce an N, with the two within-layer comparisons and (0,1)<(1,0) the only comparisons. It is not locally finite.

For any x=(0,k), N(x) contains the dense rational chain of (1,l) with l>=k/2. For every monotone ray of P, its intersection with that rational chain is finite or a monotone sequence of rational coordinates with a single extended-real limit. A finite union of such rays plus finitely many vertices cannot cover the dense tail: choose a bounded open subinterval avoiding the finitely many limits, on which the union is finite. Thus Agent 5's hypothesis (L1) fails for EVERY partition of this P into rays and residual vertices, since (L1) would require N(x) to be contained in finitely many rays plus finitely many points. This proves a genuine extension beyond that particular ray criterion, not a claim that no prior theorem covers the example.

## 4. Limits of the directed dependency approach

An odd-cycle condition is real for abstract graphs. Take three infinite independent sets A,B,C indexed by natural numbers. Put edges A_i--B_j when i<=j, B_i--C_j when i<=j, C_i--A_j when i<=j. There is no maximal tube: if a class has infinitely many selected vertices, each vertex of the preceding class has infinitely many selected neighbors, so that preceding class is entirely omitted; every vertex of the following class has only finitely many selected neighbors in the original class and, if the remaining class is absent, must be selected. Two infinite selected classes are impossible, since in each pair one direction gives infinite neighbors to every selected vertex. If all classes have finite selections, all vertices must be selected. If exactly one has infinite selection, its following class must be selected, contradiction. This is a 3-colorable graph, not asserted to be an incomparability graph. It explains why arbitrary finite chromatic number alone cannot replace the directed condition.

The obstruction for the full Fishbone target is to exploit transitivity to split or otherwise solve cyclic infinite-dependency components. A finite width chain partition by itself can have a directed 3-cycle, since different comparability regions may create the different arcs. Theorem 2 is not an assertion that such a partition can always be chosen without odd directed cycles.

## 5. Formal check and sources

`../sims/FishboneFixedPoint119.lean` checks the monotone union lemma, mutual antitone fixed point, general downward-closed response interface, finite-list decomposition and the exact two-tube graph theorem. Run with Lean 4.36.0-rc2: `lean FishboneFixedPoint119.lean`. The first three printed declarations are axiom-free; the finite-list decomposition and graph theorem use only propext and Quot.sound. No sorry; warningAsError enabled. The SCC recursion, example and spine consequence are analytic arguments, not claimed formalized.

Sources: Hollom–Shaw, EJC 33(2) P2.11, Conjecture 16, arXiv:2511.13709v1 Conjecture 4.3 (2025/2026); Hollom, arXiv:2607.02500, Definition 4.2 and Proposition 4.3 (2026), including the vacillating-poset theorem; Agent 5, [ray-kernel theorem](ray-kernel-agent5.md). Scoped searches on 2026-12-14 for maximal tube, bipartite, fixed point and Tarski did not locate this tube application; general fixed-point methods are classical. Independent novelty and mathematical review remain necessary.
