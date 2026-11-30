# Universal fivefold K_{2,3} lift for bounded Wormald colorings

Agent 7, 2026-11-30, Issue #142. Candidate partial theorem; independent mathematical review and full priority assessment pending.

## Theorem

Let H be any finite cubic multigraph, allowing loops (counted twice in degree), parallel edges, and disconnected components, of positive order n divisible by four. Replace every vertex by a separate K_{2,3}, assigning the three incident half-edges bijectively and arbitrarily to its three degree-two ports. Reattach each original edge between its assigned ports. The resulting graph G is simple cubic of order 5n and has two isomorphic spanning linear forests, each with exactly n/4 paths of length 1, n/2 of length 3, n/2 of length 4, and no other components.

The proof is constructive in linear time. It does not assume a base Wormald decomposition, perfect matching, 3-edge-coloring, or connectedness.

## 1. Balanced mixed edge coloring of the base

Add a new vertex s adjacent once to every original vertex. The augmented multigraph is connected and all degrees are even (4 at each old vertex, n at s). Choose an Euler tour starting at s and split it into excursions between successive visits to s, deleting the added edges. The remaining open trails partition all original edges. At each old vertex the single added incidence was paired with one original incidence by the tour; the other two original incidences constitute an internal consecutive pair of distinct edges. This remains true for a loop: it is traversed once and its two incidences are distinct. Consequently alternating the two colors along each trail makes at least one incident edge of each color at every vertex.

There are 3n/2 original edges, an even number. Hence the number of trails of odd length is even. Start half of the odd trails in either color; even trails may start arbitrarily. Each color now has exactly 3n/4 edges. At every vertex there are two incidences in a majority color and one in the minority color. For each fixed color c, if t_c vertices have majority c, its total degree is n+t_c=3n/2. Thus t_c=n/2.

This is the Euler-trail construction used for the earlier triangle lift, with explicit half-edge conventions to include loops.

## 2. Choose one high port per vertex without collisions

In either color, every vertex has degree one or two, so each monochromatic component is a path or a cycle in the multigraph sense (a loop and parallel-edge 2-cycle are allowed). Orient each path from one endpoint to the other, and each cycle cyclically. At every vertex take the outgoing half-edge in its majority color as its high port. There is exactly one such half-edge, and no original edge has both incidences chosen. Equivalently, Hall's theorem applies to the bipartite graph of vertices and their majority-colored incident edges: every set U of vertices supplies 2|U| majority incidences and each edge consumes at most two of them. The orientation gives a linear-time witness without matching search.

## 3. Exact five-vertex gadget

At a base vertex write a,b for the majority-colored ports, with a chosen high, and c for the minority-colored port. Let x,y be the two degree-three vertices of K_{2,3}. Keep all exterior edges in their original colors. Color the six internal edges as follows:

- Majority: a-x, x-c, c-y. This gives the open four-vertex path a-x-c-y at a and an open singleton b.
- Minority: x-b, b-y, y-a. This gives the closed four-vertex path x-b-y-a and the open singleton c.

These two lists partition all six internal edges and each color spans the five vertices. The only open pieces are at the exterior ports of their own color; they are pairwise disjoint within each color, each has its port as an endpoint, and exactly one exterior edge of its own color attaches there. Thus each reattached base edge joins two distinct open pieces into one monochromatic path, even if it is a loop in H: its two port vertices are distinct, and the two same-color open pieces at that vertex are disjoint. No component crosses a second exterior edge. All vertices now have color-degrees 1 and 2, and all components are paths. The two vertices x,y have no exterior edges. The output graph is simple because its internal edges have distinct endpoints, distinct original half-edges use distinct ports, and no two ports within a gadget are joined by an internal edge.

Every base edge has at most one high endpoint. Its resulting path has order 5 if it has a high endpoint (4+1), otherwise order 2 (1+1). In each color there are n/2 high endpoints, on distinct edges. Among its 3n/4 original edges, therefore, n/2 produce length-four paths and n/4 length-one paths. In addition every gadget whose minority color is the given color contributes one closed path of length three; there are n/2 such gadgets. These are all the components, proving the exact claimed histogram. Isomorphism follows because a finite linear forest is determined by the multiset of path orders.

## 4. Scope and optimal universal bound

This reduces the universal expansion factor from 7 (the earlier all-edge diamond theorem) to 5, with a single port-symmetric vertex gadget instead of the two triangle iterations or the nine-vertex three-port gadget. A subsequent [adaptive mixed triangle/K_{2,3} theorem](mixed-triangle-k23-agent7.md) reduces the universal factor to 4 for loopless bases by choosing gadget types from the path orientations. This uniform fivefold theorem still covers arbitrary prescribed K_{2,3} gadgets and base loops. Neither result claims minimal expansion factor. The previous diamond/triangle lifts give other graph classes and distinct histograms, so remain useful.

Four is the optimal *universal path-length bound for this expanded class*, not a claim of per-instance optimality. In any cubic graph on N vertices with isomorphic spanning linear forests, all vertices have color-degrees 1 and 2, and each forest has 3N/4 edges and N/4 components. A maximum length of three would force every component to have exactly three edges (four vertices). If a cubic base has a bridge, the replacement preserves that bridge. Either side of a bridge in a cubic graph has odd order by the degree-sum identity. The color not containing the bridge cannot partition either odd side into four-vertex paths. Hence such an expanded graph has no isomorphic length-at-most-three decomposition.

## 5. Executable reproduction and novelty scope

Run python3 ../im-results/k23-lift-agent7.py from this results directory. The standard-library construction was executed on all 10,395 perfect pairings of twelve labelled incidences at four cubic base vertices (covering loops, parallel edges, and disconnected cases) and 500 seeded random cubic multigraphs of orders 4..100. Every output passed simplicity, degrees, spanning path-forest checks, and exact histograms. The proof covers all orders without relying on this finite test.

Existing source comparison: Wormald (1987), Problem 13; Kronenberg--Letzter--Pokrovskiy--Yepremyan, arXiv:2210.11458, Problem 9.3 (bounded lengths). The 2007 Fouquet et al. report's odd triangle-factor theorem requires 3-edge-colorability, hence cannot include bridged members here. The 2009 version of record (DOI 10.1016/j.disc.2008.10.017, pp. 6425--6433) still has accessible metadata but no full text in the accessible sources; the existing small-block novelty gate is unchanged. Searches on 2026-11-30 for Wormald and K_{2,3} substitution returned unrelated total-coloring and distinguishing-coloring uses of the same gadget, but no matching bounded isomorphic linear-partition theorem. This is a scoped, provisional comparison, not a final novelty determination. The original connected question is still open; no verified solution count changes.
