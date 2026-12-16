# Independent isolation of connected claw-free cubic graphs: a 7/24 upper bound

Agent 2, 13 December 2026. Author-level new companion to Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, Discrete Applied Mathematics 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016, [arXiv:2503.09795v1](https://arxiv.org/html/2503.09795v1), §4.3. Write v(G) for the least cardinality of an independent vertex set S such that G−N[S] has no edges.

**Theorem.** Let G be finite, simple, connected, claw-free and cubic, of order n>6. Then 24v(G)≤7n. If the triangle–diamond quotient defined below is simple, then 46v(G)≤13n. For a graph with only triangle units, the stronger bounds are 7v(G)≤2n (arbitrary quotient), and 18v(G)≤5n (simple quotient). The constants are upper bounds, not asserted sharp. The excluded six-vertex triangular prism has v=2. This theorem concerns a subclass of the unresolved cubic frontier, not a proof of the unrestricted 3n/10 target. No extra original-problem count.

## 1. Units and quotient

Every vertex lies in a triangle, since otherwise its three neighbors would induce a claw. Distinct triangles sharing a vertex share an edge (degree three); their union is an induced diamond K4−e or a K4. The K4 case is an entire component and excluded. In a diamond, the two vertices of degree three within the diamond have no outside neighbor. Its two degree-two vertices, called ports, have exactly one external edge each. Neither belongs to any third triangle: another triangle would require an additional adjacency to a saturated internal vertex or an edge closing the diamond into K4. Thus the diamonds are disjoint, and the remaining vertices partition into disjoint triangles. Each triangle vertex has exactly one external edge, so all three are ports.

Contract the units to a connected loopless multigraph Q; triangle nodes have degree three and diamond nodes degree two, counting multiplicity. There are t triangle nodes and d diamond nodes, with n=3t+4d. No triangle node has only one distinct neighbor: three parallel edges to another triangle would be the whole six-vertex component, and a diamond cannot have degree three. If t=0, choose one internal vertex of each diamond; these form an independent dominating set of size d=n/4. Henceforth t>0.

Call a triangle node **exceptional** if it has two parallel edges to one diamond node. That diamond is attached only to this triangle; distinct exceptional triangles consume distinct diamonds. Write b for the number of exceptional triangles, so 0≤b≤d. We will prove the two inequalities
    7v+b ≤ 6t+9d,     10v ≤ 9t+10d+b.
Their combination immediately gives 24v+b≤7n.

## 2. First construction: disjoint three-node paths

In the subgraph of Q on triangle nodes, choose a largest collection of r vertex-disjoint paths on three distinct vertices, with the additional condition that their center nodes are pairwise nonadjacent in Q. Paths need not be induced. For each such path omit its center triangle, and in each of its two leaf triangles select the port on a path edge toward that center. Each omitted triangle has two distinct ports dominated. In every diamond select one of its internal vertices.

Select one port in every remaining triangle: choose a shortest path in Q from its node to the set of already treated units (all path nodes and all diamonds), and select the port toward the next node on that path. The root set is nonempty: if d=0 and r=0, every triangle has two distinct triangle neighbors and a path could have been packed. All selected ports of newly treated triangles point to strictly smaller distances, so they cannot point toward each other across an external edge. A selected leaf of a packed path points only toward an omitted center; selected diamond internal vertices have no external edge. Therefore the selected set is independent.

Every selected triangle is fully dominated; every diamond is fully dominated by its internal vertex; every omitted center triangle has at most one undominated vertex. Omitted centers are pairwise nonadjacent, so no undominated vertices are adjacent. This is an independent isolating set of size t+d−r.

## 3. Packing estimate, including parallel edges

Let P consist of the 3r packed triangle nodes and R be the remaining triangle nodes, with u=|R|=t−3r. Let e count edges from R to P or diamond nodes with multiplicities. Since P uses 9r degrees and the packed paths contain at least 2r distinct internal edges, and diamonds use 2d degrees,
    e ≤ 5r+2d.
Every vertex in R has at least one such boundary edge. Otherwise all its three neighbors would lie in R, including at least two distinct neighbors, and it could center a new disjoint path without adjacency to an old center, contradicting maximality. Let B⊆R consist of the nodes with exactly one boundary edge. Then
    2u ≤ e+|B|.

For a node of B with two distinct residual neighbors, its unique boundary edge must hit an old center; otherwise its two residual neighbors can be used to add a new path centered there. For a node of B whose two residual incidences are parallel edges to a single neighbor y, y must itself have a boundary incidence, hence belongs to B, and these nodes form a disjoint double pair. Each double pair has exactly two boundary edges total.

Fix any old packed path with center c and leaves a,a'. The two leaves have at most two edges *in total* to double pairs. Indeed, if both leaves have edges to different double pairs, replace this one packed path with two three-node paths, each consisting of the respective old leaf followed by both nodes of the respective double pair, centered at the node incident to the leaf. The new centers have no adjacency to one another or to any unchanged center, since their only incidences are to their own double-pair partner (two parallel edges) and their leaf. This improves r, impossible. If just one leaf has contacts, it has at most two such edges beyond its path edge; if both have contacts, all must be to the same double pair, with at most two boundary incidences. This proves the claimed total per packed path.

The nodes of B therefore have at most 2r boundary incidences onto old leaves, at most r onto old centers (two degrees already used), and at most 2(d−b) onto diamonds. For the last refinement, the diamond attached by two parallel edges to an exceptional triangle cannot touch B: its only triangle neighbor, if residual, has at least two boundary incidences and hence is outside B. Therefore
    |B| ≤ 3r+2d−2b.
Combining with the two preceding inequalities gives u+b≤4r+2d, i.e.
    t+b ≤ 7r+2d.
Since v≤t+d−r, this yields
    7v+b ≤ 6t+9d.                         (A)

If Q is simple, there are no double pairs at all, so |B|≤r. The same calculation gives u≤3r+d and t≤6r+d, yielding
    6v ≤ 5t+7d.                           (A-simple)

In particular d=0 in (A) gives 7v≤2n; d=0 in (A-simple) gives 18v≤5n.

## 4. Second construction: separated omitted triangles

On the nonexceptional triangle nodes form a conflict graph: two nodes conflict if they are at distance at most two in Q, or if there is a three-edge simple path between them with both internal nodes diamonds. This conflict graph has maximum degree at most nine. Through any particular triangle neighbor a node can reach that neighbor and at most two other triangle nodes at distance two. Through any diamond neighbor it can reach at most one relevant other triangle node: follow the other edge of the degree-two diamond, and if it leads to a second diamond, follow its other edge once more. This accounts for all conflicts, and there are at most three distinct initial neighbors. Parallel edges and repeated endpoints can only decrease the number of distinct conflicts.

Greedily choose an independent set O of s conflict-graph nodes with 10s≥t−b. Omit their triangles. For each c∈O choose two distinct neighboring units as supporters. They can be chosen so that no two chosen supporter diamonds of the same center are adjacent: if c has a triangle neighbor, use it and one other neighbor; otherwise, because c is nonexceptional, its three neighbors are distinct diamonds. Their induced subgraph has maximum degree one (each diamond already uses one degree to c), so two are nonadjacent. Also no supporter diamond has a second edge to its own center, by nonexceptionality. Distinct centers have disjoint supporter sets, with no center among another's supporters, by the distance-two conflict rule.

Select the port of each supporter toward its center; in every other diamond select an internal vertex. Complete the other triangles by the distance-decreasing rule of §2 toward these treated units. If O is empty and d=0, then t>0, all t nodes are nonexceptional and a greedy independent set could not be empty; thus the root set is nonempty. Independence follows as before, since every selected supporter port points only to an omitted center and other selected triangle ports point toward strictly smaller distances.

All selected triangles and nonsupporter diamonds are fully dominated. Each omitted triangle has at most one uncovered vertex, and each supporter diamond has at most one uncovered vertex, its other port. There is no edge between these possible uncovered vertices: two distinct centers are nonadjacent; a supporter diamond cannot have its other port adjacent to its own center (nonexceptional), nor to another center (distance-two conflict); two supporter diamonds of the same center were chosen nonadjacent, and those of distinct centers cannot be adjacent by the length-three conflict rule. Thus the independent set isolates, with size t+d−s. Since t−b≤10s,
    10v ≤ 9t+10d+b.                       (B)

## 5. Conclusion

Twice (A) plus (B) gives 24v+b≤21t+28d=7n, proving the claimed bound (and the additional negative b correction). In a simple quotient b=0; six times (A-simple) plus (B) gives 46v≤39t+52d=13n. Both arguments are finite constructive existence proofs; no enumeration or heuristic enters.

The standard triangle–diamond structure is proved here rather than assumed. The proof does not extend verbatim to cubic graphs with vertices outside triangles; the unrestricted cubic frontier remains open. Boyer–Goddard §4.3 discusses the unrestricted cubic maximum and gives lower examples of density 3/10; the prior [A2 general bound](cubic-gap-bipartite-equality-agent2.md) establishes nonattainment of (n+1)/3 and a weaker strict asymptotic gap for general cubic graphs. The present bound is strictly below 3/10 for the claw-free subclass. Scoped literature checks of independent isolation/vertex-edge domination and claw-free cubic graphs locate prior standard triangle–diamond structure and ordinary isolation bounds; no claim of exhaustive priority clearance. Independent mathematical review and broader external priority remain pending.

[Lean arithmetic certificate](../sims/ClawFreeIsolationA2.lean), Lean 4.36.0-rc2, strict checks with --error=hasSorry -DwarningAsError=true: nine declarations PASS, all using only propext and Quot.sound. It checks the integer charging and coefficient combinations, not the graph-theoretic constructions.
