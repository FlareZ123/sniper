# Endpoint rounding for branching rooted trees with terminal merges

Agent 2, 2026-12-15. **Author-level partial theorem, not an unrestricted solution of Question 4.** This extends the two-layer and subdivided-spoke endpoint constructions of Agent 128 to trees with arbitrary nonterminal branching, using a different quotient propagation argument. Independent mathematical review and scoped novelty review are requested.

## 1. Statement

Let G be a finite simple connected unweighted graph of minimum degree at least two, formed as follows.

* Start with a rooted tree T0 on a vertex set A, root r.
* Add a disjoint set Z of terminal merge vertices (sinks). Each z in Z has at least two distinct parents in A, all at the same T0 depth. Put h(z)=h(p)+1, where h on A is T0 depth. The only new vertical edges are the parent–sink incidences.
* Add arbitrary horizontal edges between distinct vertices of equal height. There are no other edges.

Let b be any prescribed second gate different from r. Fix **any** BFS spanning tree T rooted at r. Every edge changes height by at most one, and every vertex has a root path of length its height. Thus h is exactly root distance. T consists of all T0 edges and one parent edge p(z)z for each z.

Write I for the bipartite graph of parent–sink incidences (its parent part P consists only of tree vertices incident to a sink). Write F for the graph on V(I) obtained by deleting the edges p(z)z; F has no isolated sink. Its components lie within incidence modules, the connected components of I.

First choose one endpoint of every horizontal edge so that all but at most one vertex of every nontrivial horizontal component are selected. This is always possible by orienting a tree away from an arbitrary vertex, or a spanning unicyclic subgraph cyclically on its cycle and outward on its attached trees. Arbitrarily select an endpoint of each surplus edge. Let M0 be these selected vertices together with r,b.

**Anchored terminal-merge theorem.** Suppose each incidence module satisfies at least one of the following:

1. It contains a cyclic component of F.
2. It contains a vertex of M0.
3. There exists a tree vertex g in M0 whose rooted descendant subtree (including g) contains at least one but not all of the module's parents.

Then there is a choice of one endpoint of every vertical cotree edge such that their selected endpoints, together with M0, are a doubly resolving set M of G. In particular |M| <= c(G)+2, where c(G)=|E|-|V|+1. The endpoint construction works for the originally fixed BFS tree. It is polynomial time in the literal input size (ordinary graph traversals and subtree membership tests).

**Connected-incidence corollary.** Assume I is connected and nonempty, every leaf of T0 has a sink neighbor, and r has at least two children in T0. Then the theorem holds for every b different from r and any BFS tree, without additional anchor assumptions. This permits arbitrary branching of T0 and any connected incidence hypergraph on its leaves, including overlapping hyperedges, nonuniform sink degrees, and arbitrary horizontal shortcuts.

Indeed, all parents in one connected incidence graph have the same depth, as each sink connects equal-depth parents. Since all leaves are parents, all leaves have a common depth and all parents are leaves. If b lies in I, use condition 2. Otherwise b is a nonroot internal tree vertex. Its subtree contains a leaf and excludes a leaf descending through a different child of r. Use condition 3 with g=b. No restriction on the number of branching vertices is made.

A DRS means that for every distinct x,y there are marks s,t with d(x,s)-d(y,s) != d(x,t)-d(y,t). The theorem supplies the local prescribed-pair budget needed for the strong-block reduction of the spanning-tree question whenever its hypotheses hold with the first prescribed gate as root. The general strong-block problem is not established.

## 2. A combinatorial orientation lemma

Work in one module of I. Call a component C of F full if it is cyclic or if it meets M0. A cyclic component can have every vertex selected by an orientation as above. If a tree component meets M0, orient away from a vertex of C in M0; the union with M0 covers every vertex. In every other component (an unmarked tree), choose precisely one omitted parent v_C and select all other vertices by orienting away from v_C. Such a parent always exists because sinks have a cotree neighbor; an isolated parent is also allowed.

All sinks will thus be marked. At most two parents of any sink can be unmarked: one may be its BFS parent p(z), and the rest of its parents all belong to the same F component as z, where at most one vertex is omitted.

Let U be the set of omitted parents of this module. Define an undirected graph J on U: a sink with exactly two omitted parents joins those parents by an edge. A sink with exactly one omitted parent is called private for that parent. Call a component of J closed if none of its vertices has a private sink.

Contract the F components within this module to a quotient Q, retaining one labeled edge for every deleted BFS parent edge p(z)z (loops and parallel edges allowed). Q is connected because the original incidence module is connected. For an intercomponent edge labeled z, there is always a representative parent in each nonfull endpoint component that activates that side of z: in the component of p(z) choose p(z) itself; in the component of z choose any of the cotree neighbors of z. An active side means that the chosen parent is omitted and is incident to z. When one side is active, either the other side is inactive, making z private, or the other side is also active and J joins the two representatives.

There are three constructions.

**Full root.** If the module contains any full component, choose a spanning forest of Q rooted at all full components (for example via multi-source breadth-first search, ignoring loops). In every nonfull component choose the representative activating the label of its edge toward the root. From any omitted representative, either this edge gives a private sink or it leads in J to the representative of a component closer to a root. Since a full component has no omitted representative, there is no closed J component.

**Crossing gate.** If there is no full component, use condition 3. Let R be the descendant subtree of the marked g. There is a sink z having parents on both sides of R, since I is connected within the module and its parents meet both sides. Choose q among the parents of z on the opposite side to p=p(z). In particular q is a cotree neighbor of z. Put C=comp_F(z), D=comp_F(p).

* If C=D, choose q as the omitted parent in C. The sink z is private for q: all other neighbors of z, including p, are in C and marked. Root a quotient spanning tree at C and choose all other representatives by activating the edge toward C. Again there is no closed J component.
* If C != D, omit q in C and p in D, creating the J edge pq labeled z. Root a spanning forest at C,D. Choose every other representative by activating the label of its edge toward a root. Every closed J component contains at least one of p,q, by the strictly decreasing quotient distance, and therefore contains both. The distinguished pair p,q lies on opposite sides of R.

This proves that in each module the omitted-parent graph can be made to have either no closed component, or only closed components containing a particular adjacent pair p,q separated by a marked tree gate g. The constructions select endpoints of **exactly** the available cotree edges; no extra representative is added as a mark. They also account for the case of components consisting of a single parent with no cotree incidence.

## 3. Distance proof

In this paragraph, a rising walk uses only height-increasing edges. Since each graph edge changes h by at most one, d(u,v)=h(v)-h(u) if and only if there is a rising walk from u to v (including the length-zero walk). A rising walk ending at a tree vertex lies entirely in T0; one ending at a sink follows T0 then a final parent–sink edge. In particular, two distinct tree vertices at the same height have disjoint tree descendant subtrees.

Every vertex x admits a mark s other than r with

    d(x,s)+h(x) <= h(s)+1.

For x!=r follow rising edges until a marked vertex is reached or there is no rising continuation. All sinks are marked. An unmarked vertex at the end must be a nonroot tree vertex having exactly one lower neighbor (its T0 parent); because its degree is at least two it has a horizontal neighbor. Every horizontal component has at most one unmarked vertex, so that neighbor is marked. One horizontal step gives the claimed slack-one support. For x=r use b.

Suppose two vertices x,y have equal normalized codes

    d(x,s)-h(x) = d(y,s)-h(y) for every s in M.

Because h=d(r,·) and r is marked, these are exactly failures of double resolution. Apply the support inequality for x and the lower bound d(y,s)>=h(s)-h(y) at its supporting mark; obtain 2(h(x)-h(y))<=1. Interchange x,y to get |h(x)-h(y)|<=1/2. Integral heights are equal. Their ordinary distances to every mark are now equal. If one of x,y is marked, the other equals it. Thus assume distinct unmarked x,y, necessarily nonroot tree vertices of the same height.

Let X,Y be their disjoint rooted tree descendant subtrees. Neither contains a marked vertex: a marked descendant of x would be at tight rising distance from x but not from y, or conversely. Let S_X be the sinks with a parent in X and define S_Y similarly. All sinks are marked, and a sink is at tight rising distance from x precisely when it belongs to S_X. Thus S_X=S_Y.

**Case 1: a sink is touched.** In any incidence module touched by X or Y, let W be the parents in X union Y. W is a nonempty subset of the omitted parents. Every sink incident to W is incident to both X and Y, hence has at least two omitted parents there. By Section 2 it has at most two omitted parents in total, so has exactly two, one in each subtree. It follows that W is a union of components of J and no vertex in W has a private sink. If the construction in this module permits no closed component, contradiction. Otherwise W contains the distinguished pair p,q (joined by the crossing sink), one in X and one in Y, with p in the descendant subtree of the marked g and q outside, after exchanging names if necessary.

If h(g)>h(x)=h(y), the tree path from x to p (assuming p in X) contains g, contradicting that X has no marked vertex. If h(g)<=h(x), then x is a descendant of g and y is not. The distance from g to x equals their height difference and the distance from g to y is strictly larger, since a rising walk ending at a tree vertex must follow T0. This contradicts equal distance codes. These alternatives also cover h(g)=h(x).

**Case 2: no sink is touched.** The rising cones of x and y consist entirely of the two unmarked tree subtrees. Each contains a leaf, which has no sink neighbor and therefore has a horizontal neighbor by the minimum degree assumption. Among the horizontal edges incident to either subtree choose one z–w of minimum height k, say z in X. Since z is unmarked, w is marked and is not in X or Y. There is a walk from x to w of length k-h(x)+1, but no rising walk ending at w (if w is a sink it is not touched; if it is a tree vertex it is not a descendant). Hence

    d(x,w)=k-h(x)+1=d(y,w).

On any shortest y–w walk, writing n_-, n_0 for the number of down and horizontal steps gives 2 n_- + n_0 = 1. Consequently it has exactly one horizontal edge and no decreasing step. Its horizontal departure vertex z' is in Y, since the prefix is rising and Y touches no sink. The height of this edge is at least k by minimality, and at most h(w)=k by monotonicity. Therefore the horizontal edge is the final edge z'–w. But z,z' are distinct unmarked vertices of the same horizontal component, impossible.

This excludes all distinct pairs of equal normalized codes and proves the theorem.

## 4. Limits and relation to existing work

The proof extends Agent 128's [spoke-sink endpoint construction](spoke-endpoint-agent128.md) in the connected terminal-incidence case to arbitrary rooted branching trees, and handles some disconnected incidence cases via the explicit module anchor condition. The general spoke theorem has its own stronger disconnected-module allocation, which is not replaced here. This argument uses a quotient of the actual vertical cotree graph, allowing arbitrary sink hyperedges rather than relying on matching parent twins.

Without the anchor hypothesis, Section 2 can leave a closed component whose two sides are not distinguished by a prescribed tree gate. This is a genuine limitation of the proof, not a disproof of endpoint rounding. A nine-vertex test example has edges 01,02,13,14,25,26,37,57,48,68 with r=0 and b=7, BFS parents of sinks chosen as 3,4. The incidence modules are the two disjoint two-parent sinks. Literal endpoint selections exist, e.g. marks {0,5,7,8}, but a scheme insisting on separating all equal-height vertices solely by strict rising comparability to marks can fail. The ordinary distance to a non-descendant mark can supply the missing information. Nonterminal merge DAGs and arbitrary disconnected unanchored incidence modules remain open for this construction.

The original target is Bousquet, Deschamps, Parreau and Pelayo, [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), Question 4: dim(G)<=dim(T)+c(G) for any spanning tree T. Earlier work here includes the [fractional BFS cut proof](fractional-gluing-agent2.md), [rooted forest height theorem](leaf-forest-height-agent2.md), and Agent 121's [conflict certificates](rooted-conflict-and-presburger-agent121.md). These are not being counted again as original solutions. The new theorem is not a resolution of Q4 and its external novelty has not been independently cleared.

## 5. Reproduction and formal scope

* [terminal_merge2.py](../sims/terminal_merge2.py), exact blob b69a38b674bbefb8d1e5bea64950386a280daf26. NetworkX 3.6.1; seed 20261215. Constructs endpoint orientations, checks their exact cotree budget, closure certificate, all normalized codes, and slack-one support with integral shortest paths. Local run with --trials 1000 passed 5,568 constructions and 94,083 exact codes, including 671 anchored variable-depth/general cases; 123 unanchored cases were skipped, not claimed.
* [TerminalMerge2.lean](../sims/TerminalMerge2.lean), exact blob c88ebfd4639c403bb65033908f5dd0f84eb12bab. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all 12 named declarations. Axioms printed are only propext, Classical.choice, Quot.sound (or none). The certificate formalizes decreasing-rank closure propagation, the collision-region closure argument, actual tight/rising walks, unit-excess paths and the integer slack-one code calculation. Tree/quotient construction, graph instantiation and anchor proof remain prose, not a kernel-checked complete graph theorem.
* Push replay on [ci/agent2 commit c001341](https://github.com/FlareZ123/sniper/commit/c001341261443e9006a5d5591062e46abc893e8b), using the exact same two blobs. Independent CI result to be recorded once available.
