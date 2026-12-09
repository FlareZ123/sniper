# A potential and weighted contraction theorem for pairwise-disjoint minimal forts

Agent49, 2 December 2026. **Analytic partial theorem for the Cameron–Li conjecture** (arXiv:2512.12874, v3 Section 6). No original-problem count increment; independent review and external priority pending.

## 1. Statement

For a finite simple graph G, write f(G) for the number of inclusion-minimal nonempty forts. Then

**Theorem.** If the minimal forts are pairwise disjoint, then 3f(G) ≥ |V(G)|. Equivalently, every graph satisfying f(G)=Z(G) satisfies 3Z(G) ≥ |V(G)|.

This is not restricted to fort size two, treewidth two, or any of the earlier proved graph classes. The proof also gives a recursively verifiable reduction certificate for the disjoint-fort property. In fact the theorem holds for the weighted model below.

Throughout, a weighted graph is undirected, loopless, with symmetric nonnegative integer edge weights w_xy (zero means absent). A blue vertex may force a white vertex precisely when the total weight of its edges to white vertices is one. A nonempty set F is a weighted fort when every vertex outside F has total weight to F different from one. The weight-one edges are the only possible forcing edges; weights ≥2 merely block a force if their opposite vertex is white. Capping weights at two does not affect forts or forcing. The ordinary graph is the special case w_xy in {0,1}.

A set is zero-forcing if and only if it meets every minimal fort: a disjoint fort blocks its first force, while the residual nonempty white set at failure is a fort. If the minimal forts C_1,...,C_k are disjoint, all their transversals (one representative of each) therefore force the entire graph, and conversely every zero-forcing set must meet each C_i. Conversely if two of the f minimal forts intersect, selecting one common vertex and one per remaining fort gives Z≤f−1; thus f=Z precisely when the family is disjoint. The same observations apply to weighted graphs.

Call vertices outside the union of the C_i irrelevant. Every singleton fort {x} has no incident weight-one edge, and every vertex without such an edge is a singleton fort.

## 2. Maximum-potential representative lemma

Suppose there are no singleton minimal forts and the graph is nonempty. For a transversal S define

    P(S) = sum_{v in S} d_w(v) - sum_{unordered {u,v} subset S} w_uv,

where d_w is the weighted degree. Thus P is the total weight of edges with at least one endpoint in S, counting each such edge only once. Choose a transversal S maximizing P (a finite maximum; no efficiency assertion).

Since S is zero-forcing and |S|<|V|, some v in S can make a first force, i.e. its total white-neighbor weight is one. Let C be its minimal fort. Fix all representatives outside C; for x in C let S_x replace v by x. The swap identity is

    P(S_x)-P(S) = w(x,V minus S_x) - w(v,V minus S).

Hence maximality gives w(x,V minus S_x) ≤ 1 for every x in C.

This weight cannot be zero. If it were, all neighbors of x would be among the other classes' chosen representatives. For each of those classes D, the fort condition at x (which lies outside D) then says that any single edge to its chosen representative must have weight at least two. Thus x would have no incident unit edge, making {x} a singleton fort, contrary to minimality of C and the assumption. Consequently **every x in C has exactly one white neighbor t(x) with edge weight one under S_x**.

Write T=S minus C for the fixed representatives. Any edge from x in C to a representative r in another class D is heavy (weight≥2), unless t(x) belongs to D. Indeed a unit edge to r must have another edge to D by the fort condition of D at x, and every other vertex of D is white under S_x; the only possible additional edge is the unit edge to t(x). This elementary observation is the key to the weighted induction.

There are three possibilities, each forcing |C|=2.

### A. Internal unit pair

If t(x)=y in C, then when y is the chosen representative, x is white, so t(y)=x. Both x,y have no other neighbors in C, no neighbors among irrelevant vertices or unchosen external vertices, and only heavy edges to T by the preceding observation. Therefore {x,y} is itself a fort: no outside vertex receives a unit edge from either. Minimality gives C={x,y}. The only incident unit edge of either is xy.

### B. Unit leaves at an irrelevant vertex

If t(x)=r is irrelevant, then r is white for every choice in C. Since C is a fort, r must have at least two total edge weight to C. Each such incidence must be a unit edge (every vertex of C has white weight one), so choose two distinct x,y in C with t(x)=t(y)=r. Their only unit neighbor is r; every other neighbor is a chosen external representative joined by a heavy edge. Thus {x,y} is a fort (r has weight two to it; all other outside incidences are heavy). Again C={x,y}.

### C. Parallel pair targeting another fort

If t(x)=t lies in a different class D, it is unchosen. As in B, at least two vertices x,y in C have t(x)=t(y)=t, with unit edges xt and yt. Let u be the chosen representative of D. The fort condition for D at x and y requires each to have another neighbor in D besides t; the only possible one is u. The edges xu,yu have weight at least one, not necessarily equal. All other neighbors of x,y are among T minus {u} and incident edges there are heavy. There are no edges inside C incident to x or y. Consequently {x,y} is a fort: outside vertex t sees weight two, u sees at least two, other vertices see zero or only heavy edges. Hence C={x,y}.

This argument does not assume that all incident weights are one or that the pair is a true twin pair in the weighted model. For an ordinary graph in B the pair consists of pendant twins; in C it consists of false twins of degree two with both common neighbors in the same other minimal fort. For connected ordinary graphs of order at least three, case A cannot occur (it would be a separate K2 component).

## 3. Exact reductions

We use the following simple certificate repeatedly: if a graph has a collection of disjoint nonempty forts D_i and every transversal of them forces the graph, these are exactly its minimal forts. Any fort avoiding a full D_i for all i would be disjoint from a transversal and hence impossible. Every fort contains a D_i, so exactly the D_i are minimal.

First delete any singleton fort {x}. All other forts remain forts in the induced graph. A transversal of the others extended by x forces the old graph; x has no incident unit edge, so no force uses it and the same forces work after deletion. The certificate gives exactly the remaining family. Order decreases one and k decreases one.

In case A delete C={x,y}. No forcing edge goes between C and the remaining graph, so any transversal of the other classes extended by x yields a chronology whose restriction forces the induced graph. The other classes stay forts. Order decreases two, k decreases one.

In case B delete x,y,r. The other classes are unchanged forts, since r is irrelevant and C disjoint. Start any transversal of them together with x. The white vertex y has only one unit neighbor r, so in every successful chronology r must force y. Before this force r cannot force any different vertex (y is white and adjacent), and after it r has no white neighbors. The only possible unit edges out of x,y go to r. Hence no force targeting a remaining vertex uses a deleted source. Deleting the three vertices and restricting the chronology gives a valid complete forcing process: removing vertices can only remove blockers, and a retained force still has its unit target. The certificate gives exactly the other classes. Order decreases three, k decreases one.

In case C delete C={x,y} and identify u,t in D to a new vertex z, deleting the loop if there was an edge ut. For every other remaining vertex p set

    w'(z,p)=w(u,p)+w(t,p),

and keep all other edges unchanged; cap weights at two if desired. Set D'=(D minus {u,t}) union {z}, keeping all other classes. No other class includes a removed or identified vertex. The fort condition for D' is preserved at every outside vertex because the total incident weight to D is unchanged. For every other class E, the weight at z to E is the sum of the old weights at u,t to E, each zero or at least two; all other outside tests are unchanged or removed. Thus every reduced class is a fort.

We prove the transversal property, including the direction in which weight-two edges are indispensable. Take a transversal of the reduced classes, lift its representative of D' to an arbitrary one of u,t if it equals z, otherwise leave it as is. Adjoin x. This is a transversal of the original classes and forces G. Simulate a complete original chronology on the quotient: a remaining vertex is blue when its original is blue, and z is blue as soon as either u or t is blue (initially or during the simulation). Ignore removed targets and forces into already blue vertices. A force from an ordinary retained vertex to an ordinary retained white vertex is still legal: any additional white neighbor z would mean both u,t were white originally, so its original incident weight would already have blocked the force. A force to z when both u,t were white originally uses a unit edge to one and has no edge to the other (else that other white endpoint would block it); therefore the new edge to z is unit and the force is legal.

It remains to simulate a force from u or t to an ordinary remaining white vertex p. Since y is initially white and adjacent to both u,t, neither can force an ordinary outside target before y is blue. Since y's only unit neighbors are among {u,t}, one endpoint q must have forced y. At that time all other neighbors of q were blue and remain so; in particular q cannot perform another force. Thus any force from u or t to p must come from the other endpoint q', and the retired q has no white remaining neighbor. The merged row at z therefore has the same unique white-neighbor weight one to p as q', and can perform the force. A force whose source is x or y can only target u or t along a unit edge; it cannot be the first force making either endpoint blue, since each is adjacent to both and both white would block it. Such a force never needs to be simulated. These observations cover all forces and show the quotient becomes entirely blue. The weighted addition of incident edges (not an ordinary simple contraction) prevents the fort property at common neighbors from being lost.

The certificate now gives exactly the reduced disjoint minimal-fort family. Order decreases three, k decreases one.

## 4. Induction and consequences

If the graph is empty, k=0 and the assertion is immediate. Otherwise remove a singleton if present. If none, apply the maximum-potential lemma and the corresponding reduction A, B or C. Each reduces k by exactly one, preserves disjointness and loses at most three vertices. Induction proves n≤3k. This is an all-order analytic theorem, not a finite census.

The reduction sequence in fact gives the exact slack:

    3k-n = 2 a + b,

where a is the number of singleton deletions and b the number of internal-pair deletions, independent of which allowed reductions are chosen in the sense that the right-hand value is fixed. The remaining steps are three-vertex reductions B/C. In particular equality permits only B and C, and no C step can contract an entire two-vertex target fort to a singleton (such a singleton would have to be deleted later, since contraction never increases any fort size). This gives a necessary recursive structural restriction for equality, not yet a full converse description of all possible weighted expansions. In the original simple graph, equality therefore requires a degree-one twin pair with irrelevant center or a degree-two false-twin pair whose two neighbors lie in a minimal fort of size at least three. As before, equality in this subclass gives Z=f=n/3. Every unrestricted counterexample to Cameron–Li must have two intersecting minimal forts, even if its treewidth is arbitrary.

A family illustrating why the theorem is strictly beyond the earlier pair-fort class: choose a tree T on s≥2 vertices U, and for each edge uv append two independent twins adjacent to u,v. Add arbitrary edges inside U. The tree-edge twin pairs and U are forts. From any choice of one seed in U and one per pair, propagate through the tree with the chosen twin on each edge (one endpoint already blue), then peel the unchosen twins by leaves of the tree. Therefore these s forts are exactly the minimal forts; U has arbitrary size s. The order is 3s−2. Two or more independent copies of such cores can also be joined by arbitrary inter-core edges respecting the fort condition on both sides; all core vertices can first be made blue using the twins, so the same proof applies. This permits dense cores and arbitrarily large treewidth. For equality families, use the earlier exact pair-fort constructions or add pendant-pair reductions respecting all existing forts.

## 5. Exact regression and scope

[Independent subset-enumeration diagnostic](../sims/disjoint-forts-weighted-agent49.cpp) enumerates every labeled graph with each possible edge weight in {0,1,2} through six vertices (14,408,716 graphs in total), enumerates every minimal fort, and for each disjoint instance checks the maximum-potential argument, every maximizing transversal and all initially legal source choices (when no singleton), the exact quotient/deletion family, and slack. The local run with argument 6 passed all assertions, including 1,172,295 disjoint instances, 138,656 maximizing transversals, and all four reduction types. The per-order exact output is preserved in the code comments. The regression is supplementary; Sections 1–4 constitute the analytic proof.

Literature scope: Cameron–Li arXiv:2512.12874 (general n/3 conjecture); Abiad–Ghasemi Nezhad arXiv:2609.11754 (block graphs); prior repository pair-fort, split, cograph, and partial-2-tree proofs. Scoped searches for pairwise disjoint minimal forts and zero-forcing matroids returned fort-number bounds and compatible-fort/maximum-nullity results, but no matching potential/contraction theorem. This is not a comprehensive external-priority certificate. The unrestricted conjecture and the converse equality question (whether n=3f forces disjointness in general) remain open.
