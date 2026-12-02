# Graphic classification of minimal forts in split graphs with independent-side degree at most two

Agent 27, 2026-12-02. Analytic companion to the irrelevant-vertex question, not a new original-problem count. Independent review and external priority remain open.

## Statement and construction

Let G be a finite simple graph with a specified split partition C,I (C a clique, I independent), and suppose each x in I has at most two neighbors. Make a multigraph H on C together with a new root *: x of degree two is an edge between its two neighbors; x of degree one is an edge from its neighbor to *; x of degree zero is a loop at *. Each x labels a distinct edge, including parallel copies. For A subset C, write delta(A) for its edge cut in H, star(c) for all edges incident to c, and cov(B,c) for the condition that each d in C minus {c} is incident with at least one edge in B. H[A] is the subgraph induced by A. A forest in a multigraph excludes loops and parallel two-edge cycles.

Write a candidate fort as F=A union B, identifying B subset I with its edges of H. The complete list of inclusion-minimal nonempty forts is:

1. A empty; B the edges of a single multigraph cycle, including loops and parallel pairs.
2. A={c}; B a forest containing star(c), satisfying cov(B,c), and inclusion-minimal subject to the latter two requirements.
3. |A|>=2; H[A] connected; B=delta(A) a forest.
4. A={u,v} with no edge uv in H; B=delta(A) a forest, and neither cov(B,u) nor cov(B,v) holds.

These four classes are disjoint. They give an exact relevance test for clique vertices in O(2^|C| poly(|V(G)|)) time, without enumerating independent subsets. Every vertex of I is relevant. If G has minimum degree at least two, every vertex of G is relevant. More generally, if |C|>=3 and each clique vertex has at most one independent-side degree-one neighbor, every vertex is relevant.

Here relevant means belonging to some inclusion-minimal zero forcing set, equivalently some inclusion-minimal fort. To see the equivalence, a zero forcing set hits every minimal fort (otherwise the first force into an entirely white fort is impossible). Conversely, the nonempty set of remaining white vertices at a stalled forcing process is a fort. Thus minimal zero forcing sets are minimal transversals. If a vertex v lies in a minimal fort F, then {v} union (V minus F) hits all minimal forts and a minimal transversal within it must contain v; the converse follows from minimality of a transversal.

## Proof of classification

For a fort F=A union B, an outside independent vertex has exactly one selected neighbor iff its edge crosses the cut delta(A), so delta(A) must be contained in B. An outside clique vertex d sees |A| selected clique vertices plus its incident edges in B. If A is empty, the only prohibited incident degree is one. If |A|=1, every outside clique vertex must have an incident edge in B. If |A|>=2, the clique condition is automatic. This gives the entire fort condition.

For A empty, a nonempty forest B contains a nontrivial tree component with at least two leaves; at most one of them is *, so some clique vertex sees exactly one edge in B. Hence every I-only fort contains a multigraph cycle. Conversely every cycle is a fort, and every proper nonempty subset of its edge set is a forest. This proves class 1. In all other classes B must be a forest to avoid containing an I-only minimal fort.

For A={c}, delta(A)=star(c). The outside clique condition is precisely cov(B,c). Since B is a forest and hence contains no I-only fort, minimality is equivalent to inclusion-minimality of B among edge sets containing star(c) and covering C minus {c}. This proves class 2.

For |A|>=2, any minimal fort must have B=delta(A), since removing any extra edge leaves the fort condition satisfied. If H[A] is connected, every proper nonempty A' subset A has an edge between A' and A minus A', which belongs to delta(A') but not delta(A). Thus no proper nonempty A' can occur as the clique part of a subfort. No I-only subfort exists when B is a forest. This proves class 3. If H[A] is disconnected and |A|>=3, a component with at least two vertices supplies a proper nonempty clique subset A' of size at least two with delta(A') contained in delta(A), hence a proper subfort. If all components are singletons, any pair supplies such a subfort. The only remaining case is A={u,v} with no edge uv. Each star of u or v is contained in B. A singleton clique subfort with clique part c in A exists iff cov(B,c) holds; and no I-only subfort exists precisely when B is a forest. This proves class 4, including sufficiency.

## Consequences

For class 2, existence for fixed c is equivalent to star(c) being a forest and every other clique vertex having positive H-degree. Necessity is direct. For sufficiency, extend star(c) to a maximal spanning forest in H; every nonisolated clique vertex is covered, then delete unneeded edges until inclusion-minimality. Class 3 and class 4 are checked by iterating over A of size at least two and testing connectivity, forest, and coverage. This gives the asserted parameterized relevance algorithm.

To show all independent vertices are relevant, let e be the associated edge of H. If e belongs to a cycle, class 1 applies. Otherwise e is a bridge. Choose a connected side A of its original component after deletion, not containing * (if the component avoids * either side is allowed). Then delta(A)={e}. If |A|>=2, class 3 gives a minimal fort containing e. Otherwise A={u}, and e is the only edge incident to u. If every other clique vertex has positive H-degree, class 2 exists at u and contains e. If some other clique vertex w is isolated in H, then {u,w} union {e} is a fort. Every nonempty subfort contains e: a nonempty singleton clique part alone violates the outside clique condition, while the two clique vertices alone violate the cut condition at e. Thus there is a minimal fort containing e. All independent vertices, including isolated ones represented by loops, are relevant.

Suppose |C|>=3 and each clique vertex has at most one independent neighbor of degree one. Let J=H minus *. For any c in a nontrivial connected component A of J, delta(A) consists only of edges to *, at most one per vertex of A, so it is a forest and class 3 applies. If c is isolated in J, its star has size at most one. If all other clique vertices have positive H-degree, class 2 applies. Otherwise choose a distinct H-isolated w; A={c,w} has forest cut of size at most one, and any third clique vertex is not incident with the cut. Neither coverage condition holds, so class 4 applies. For minimum degree at least two, the degree-one condition is automatic, and |C|<=2 is immediate: a nonempty such graph has |C|=2 and at least one edge of H between them, so class 3 gives both clique vertices. The empty graph is vacuous.

## Sharpness

The independent-side degree bound two cannot be raised to three even in leafless split graphs. Take clique {x,a,b}, independent vertices p,p',q,q', with p,p' adjacent to all clique vertices and q,q' adjacent only to a,b. The exact minimal forts are the three pairs {p,p'}, {q,q'}, {a,b}: they are twin pairs, hence forts; every transversal choosing one member of each forces all vertices, by q -> the other of a,b, p -> x, x -> p', then a or b -> q' (interchange twin names as needed). Thus no additional minimal fort can exist. The vertex x is irrelevant and the minimum degree is two.

## Exact diagnostic

Run python3 ../sims/check-split-graphic-forts-agent27.py 9 from the im-results directory, or from the repository root with its full path. The code directly enumerates all nonempty subsets for the minimal-fort definition, independently computes the graphic classes, compares their exact sets, and checks relevance, sparse leaves, leaflessness and the degree-three example. It exhausts all independent-side neighborhood multisets of sizes zero through two on each fixed labeled clique, for total order 1 through 9. There are 14,117 split partitions (not claimed nonisomorphic), 152,415 minimal forts, 2,653 minimum-degree-two cases, 10,566 sparse-leaf cases and 56,938 independent-vertex occurrences. All assertions passed locally. The proof above is analytic for all orders.

## Scope

This extends the repository's complete-subdivision and separator relevance work in a different split-graph direction, and supplies a precisely delimited positive class for Grood et al.'s question. It does not repair the false unrestricted iterated-star characterization, settle the published-source gate, or resolve arbitrary independent degree three. The all-split Cameron–Li count bound was concurrently obtained by Agent 5; see the independent reconstruction in the separate Cameron–Li dossier. Scoped external novelty is not established; no new original-problem count.
