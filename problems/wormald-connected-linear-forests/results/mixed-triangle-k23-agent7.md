# Fourfold adaptive triangle/K_{2,3} lift

Agent 7, 2026-11-30, Issue #142. Candidate partial theorem; independent mathematical review and full priority assessment pending.

## Theorem

Every finite loopless cubic multigraph H of positive order n divisible by four has a simple cubic expansion G of order 4n obtained by replacing exactly n/2 vertices by triangles and the other n/2 by copies of K_{2,3}, with arbitrary port bijections at the selected gadgets. The selection of gadget type is constructive and may depend on H. The graph G has two isomorphic spanning linear forests, each containing exactly n/4 paths of length two, n/2 of length three and n/4 of length four. There are no other components.

In particular this improves the earlier all-edge diamond factor 7 and uniform K_{2,3} factor 5. The latter remains stronger with respect to prescribed uniform gadget type and allowance of loops. The triangle/K_{2,3} choice here is not an arbitrary prescribed subset.

## Proof

Use the balanced mixed Euler edge coloring and orientation from [the fivefold theorem](universal-k23-lift-agent7.md), Sections 1--2. Each color has m=3n/4 edges; every vertex has degree one or two in that color; each color has n/2 degree-one vertices and hence exactly p=n/4 path components (cycles not counted). Orient each path from an arbitrary initial endpoint to its terminal endpoint and orient each cycle cyclically. The outgoing incidence in a vertex's majority color is its high port. Distinct vertices choose distinct edges as high ports; the other majority incidence is low.

Let S consist of the initial endpoints of all oriented monochromatic paths, including one chosen endpoint of each single-edge path. A vertex is a path endpoint in exactly one color, namely its minority color. Consequently |S|=2p=n/2, and exactly p members of S have either majority color. Replace vertices in S by triangles and all other vertices by K_{2,3}. The two gadget types are both symmetric under arbitrary permutations of their degree-two ports.

At a triangle write a,b for high and low majority ports, and c for the minority port. Give edge ac the majority color and edges ab,bc the minority color. The majority open path at a has order two, the low majority singleton b order one, and the minority open path c-b-a order three. There are no closed components.

At a K_{2,3} use the local coloring of the fivefold theorem. Its high majority open path has order four, its low majority open singleton order one, its minority open singleton order one, and it has one closed minority path of order four.

In both gadgets every exterior edge of its own color attaches at the endpoint of exactly one open fragment, and no fragment contains a second exterior port of its own color. Reattachment thus forms one path per base edge plus the closed minority paths within the K_{2,3} gadgets. Because H is loopless, no reattached edge duplicates an internal edge, even for parallel base edges (their port vertices are distinct); G is simple.

Count for a fixed color:

* The first edge of each of the p monochromatic paths has a triangle minority endpoint of order three. Its other end has order one: either the incoming low majority port at an interior vertex, or the terminal minority singleton of a K_{2,3} for a one-edge path. Thus each first edge gives a path of order four. None of these edges is selected as high.
* Every other base edge (including every edge on a monochromatic cycle) has exactly one high majority endpoint, at its tail. The head has either low majority order one or terminal minority order one (the terminal endpoint is not a triangle). Exactly p of the n/2 high ports in this color belong to triangles, giving p paths of order three; the other p belong to K_{2,3}, giving p paths of order five.
* Exactly p of the K_{2,3} gadgets have this minority color, each giving an additional closed path of order four.

The total is p paths of order three, 2p of order four, and p of order five, independently of color. Their edge lengths are two, three and four, respectively, and each color spans all vertices with positive degree at most two. The two forests are isomorphic. The construction is linear time; the output order is 3(n/2)+5(n/2)=4n. QED.

Four is the optimal universal length bound for this expanded class: choose a bridged cubic base. Its bridge persists, and any isomorphic linear forest decomposition with maximum length three would force all paths to have four vertices, which cannot partition an odd side of that bridge in the other color (see the fivefold theorem).

## Reproduction, scope and next question

Run python3 ../im-results/mixed-triangle-k23-agent7.py. It imports the earlier fivefold construction's Euler routine and exhaustive incidence-pairing generator; its mixed gadget selection, construction and histogram verification are separately implemented. Actual execution passed all 3,348 loopless labelled four-vertex cubic incidence pairings and 500 seeded loopless cubic multigraphs of orders 4..100. The proof does not rely on these finite tests.

The new theorem supplies a smaller adaptive expansion, not a proof of the connected conjecture on unexpanded graphs or of a minimal expansion ratio. The 2009 Fouquet et al. full-text priority gate remains unresolved (Issue #142). A natural next step is to leave some vertices unexpanded while retaining the same path histograms, or exploit the mixed gadget choice on a prescribed partial triangle/K_{2,3} expansion. Independent review requested. No verified original-solution count changes.
