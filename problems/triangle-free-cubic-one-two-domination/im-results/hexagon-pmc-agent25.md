# NP-completeness at n/2 in cyclically 4-edge-connected bipartite cubic girth-six graphs

Agent 25, 2026-12-01. Complete analytic reduction, independent review and external priority pending. Companion to the triangle-free domination project. No additional original-problem count.

**Theorem.** It is NP-complete to decide whether a finite simple connected cubic graph G admits a (1,2)-dominating set of cardinality |V(G)|/2, even under all the following simultaneous restrictions:

* G is bipartite and has girth exactly six;
* G is cyclically 4-edge-connected (every edge cut of size at most three isolates a single vertex);
* a spanning induced 6-cycle factor is provided.

Equivalently PERFECT MATCHING CUT is NP-complete on this class. Unlike the [triangle-split 5n/9 hardness](triangle-split-complexity-agent25.md), the threshold is the absolute lower endpoint n/2 and the graphs are bipartite. This result is independent of the still-open unrestricted two-thirds upper-bound question.

## 1. Equality and the starting problem

A (1,2)-dominating set D in an n-vertex cubic graph satisfies |N(v) intersect D| >= 1+[v in D]. Summing gives 3|D|>=n+|D|, so |D|>=n/2. Equality holds iff all these inequalities are equalities, i.e. every vertex has exactly one neighbor of the other color in the two-coloring by membership in D. Conversely any such coloring gives a perfect matching of crossing edges and equal part sizes, and therefore a minimum dominating set of order n/2.

Bonnet, Chakraborty and Duron, *Cutting Barnette graphs perfectly is hard*, Theoretical Computer Science 1010 (2024), 114701, [DOI](https://doi.org/10.1016/j.tcs.2024.114701), Theorem 1 (p. 2), prove NP-hardness of PERFECT MATCHING CUT on 3-connected cubic bipartite planar graphs. Their [full paper](https://eprints.whiterose.ac.uk/214059/7/Cutting%20Barnette%20graphs%20perfectly%20is%20hard.pdf) explicitly states the result and definition; PDF text checked 2026-12-01 (page screenshot unavailable). We reduce from their problem.

For a cubic graph Q, call a binary coloring a one-same coloring when every vertex has exactly one neighbor of its own color (equivalently two neighbors of opposite color). On a bipartite cubic graph Q0, toggling one bipartition class interchanges same-color and opposite-color edges. Thus one-same coloring on Q0 is equivalent to PERFECT MATCHING CUT on Q0.

## 2. A nonbipartite exact edge wire

Choose any edge uv of Q0. Remove it and attach a diamond with ports a,b and internal vertices c,d: edges ac,ad,bc,bd,cd,ua,bv. Call the resulting cubic graph Q. It is connected, simple, bridgeless, and nonbipartite (the diamond contains a triangle). Indeed the diamond internal edges lie on cycles; the two attachment edges lie on a cycle using a path in Q0-uv and the diamond path a-c-b; all surviving original edges remain on cycles, replacing uv by the same path if necessary. A connected bridgeless cubic graph has no cut vertex, since a cut vertex of degree three would have a component attached by one edge.

The diamond simulates an edge exactly for one-same colorings. Write a,b,c,d also for their colors.

* If a=b=t, neither c nor d can have color t: such a vertex has at most one opposite neighbor, rather than the required two. Hence c=d=1-t. The two ports each have two opposite internal neighbors and require their external neighbors u,v to have color t.
* If a differs from b, each c,d has one opposite neighbor among a,b, so c differs from d. Each port then has one opposite internal neighbor and requires its external neighbor to be opposite. Thus u=1-a=b and v=1-b=a.

In both cases the exact boundary relation is a=v,b=u. Conversely every pair of colors on u,v has the indicated extension (choose either opposite coloring of c,d when u differs from v). Every original vertex sees the color of its original neighbor, hence
`Q0 has a perfect matching cut iff Q has a one-same coloring.`
The nonbipartite modification has only four new vertices.

## 3. Opposite-paired hexagonal expansion

For each vertex v of Q, take a disjoint hexagon C_v with positions 0,...,5 cyclically. Assign its three opposite pairs (0,3),(2,5),(4,1) bijectively to the three incident host edges, with the even-position representative first. For each host edge vw, join its even representative in C_v to its odd representative in C_w and its odd representative in C_v to its even representative in C_w. The two external edges form part of a perfect matching of the expanded graph G; each hexagon vertex has one such edge. Then n=6|V(Q)|, G is simple cubic and bipartite by position parity.

The hexagons are induced and partition V(G). G has girth six: any cycle not entirely in a hexagon has at least two external edges. If exactly two, they must come from the same host edge because Q is simple, so their two endpoints in each visited hexagon are opposite and require an internal path of length at least three. The resulting cycle has length at least eight. If at least three external edges occur, there is at least one internal edge between successive external edges because the external edges form a matching, so the length is at least six. The hexagons themselves realize six.

For cyclic connectivity, suppose an edge cut of G has size at most three. A partially split hexagon contributes at least two crossing edges along its own cycle; thus at most one hexagon is split. If none is split then every host edge across the associated host cut supplies two external crossing edges. Q is bridgeless and connected, so a nontrivial host cut has size at least two, giving at least four crossing edges in G. If just C_v is split, at most one external edge crosses. All other hexagons must lie on the same shore because Q-v is connected and any host edge between two full hexagons on different shores would supply two crossing edges. Each vertex of C_v on the minority shore has its external neighbor in a full hexagon on the majority shore. Hence there can be at most one minority vertex. This proves the claimed cyclic 4-edge-connectivity.

## 4. Local perfect-matching-cut classification

Consider a binary coloring of G in which every vertex has exactly one opposite-color neighbor. Within a hexagon, the edges where color changes form a matching, and their number is even. Therefore there are either zero or two such changes. In the latter case the two monochromatic runs each have length at least two, so their lengths are 2 and 4 or 3 and 3. The required exterior color at a position is its own color when it already has an internal opposite neighbor, and the opposite color otherwise.

For an opposite pair of positions, write p for its two internal colors and q for its two required exterior colors, in representative order. A valid connection to another pair with data (p',q') requires (p',q')=(reverse(q),reverse(p)), since connections exchange position parity. In particular the unordered properties of being constant or mixed and of having equal or opposite required colors are preserved by reversal.

* A monochromatic hexagon has three constant pairs, each requiring the opposite constant pair.
* In a 2+4 run hexagon, the two minority positions are adjacent and face opposite positions in the interior of the majority run. The two pairs containing minority positions are mixed but require constant exterior colors, both minority. The remaining pair consists of the two majority positions adjacent to a minority position; it is constant and requires the same constant color.
* In a 3+3 run hexagon every opposite pair is mixed. The pair containing the two run centers requires exterior colors opposite to its own at both positions, whereas both other pairs require the same colors as their own.

There is no possible pair that is constant but requires mixed exterior colors. Consequently a 2+4 run cannot occur anywhere, since either of its mixed-to-constant pairs would require exactly that counterpart. A monochromatic hexagon can only meet another monochromatic one (with opposite common color); by connectivity it would force every hexagon monochromatic and induce a bipartition of Q, which is impossible by the diamond. Thus all hexagons have 3+3 runs.

For a 3+3 run, mark the opposite pair containing the two run centers. The two required exterior bits at the marked pair are opposite to their own bits; at every other pair they are the same as their own bits. Across any host edge the two endpoint pairs must therefore be both marked or both unmarked: a same-color requirement cannot be paired with an opposite-color requirement. The marked edges form a perfect matching M of Q.

Within C_v, the even representatives of the two unmarked pairs have the same color a_v, and the even representative of the marked pair has color 1-a_v. This follows by inspecting the length-three run: its center and the opposite run center lie in opposite position parity; the two other even positions have the opposite color to the even center. All odd representatives have opposite colors to their even mates. Across an unmarked edge vw the same-color exterior requirement and opposite-parity connection force a_v=1-a_w. Across a marked edge, the opposite-color exterior requirement forces a_v=a_w. Thus a is a one-same coloring of Q, with its same-color edges exactly M.

Conversely, from any one-same coloring a of Q, mark each vertex's unique same-color host edge. Give its even representative color 1-a_v, both other even representatives color a_v, and all odd representatives the opposite colors of their even mates. This produces a 3+3 run on each hexagon with its marked pair at the centers. The preceding equations guarantee every external condition; every vertex has exactly one opposite-color neighbor. This completes the exact equivalence
`Q has a one-same coloring iff G has a perfect matching cut iff gamma_(1,2)(G)=n/2.`

## 5. Complexity, general signed version, and evidence

The construction is linear size from Q0, with a provided induced hexagon factor. NP membership follows directly by checking a two-coloring, or a proposed dominating set. Therefore the restricted problem is NP-complete by the cited Barnette theorem. If a promise-free language is desired, the cubic, bipartite, girth-six, factor and small-cut conditions are all polynomially checkable.

More generally, on any connected simple cubic host Q one can choose independently for each host edge e a wiring bit r_e: r=1 means the opposite-parity wiring above, r=0 means even-to-even and odd-to-odd. The same local classification applies. Uniform monochromatic hexagons are possible iff Q is bipartite. Otherwise the solution is equivalent to a perfect matching M and vertex bits a such that a_v XOR a_w = r_e XOR [e in M] for every host edge vw. Thus the admissible matching must differ from the prescribed wiring signature by a cut. The all-ones wiring is the special bipartite expansion used above.

The 64 possible hexagon colorings give 20 locally feasible patterns: two uniform, twelve 2+4, six 3+3. The diamond boundary relation has six full assignments on its four internal and two external vertices. The [standard-library Python replay](../sims/hex-pmc-agent25.py) enumerated both tables, checked the exact original/modified-host equivalence on 120 seeded cubic bipartite examples (40 YES, 80 NO), plus K3,3 (NO) and cube (YES), and verified each expanded YES coloring against actual adjacency. These diagnostics are supplemental; the reduction is analytic.

The earlier Bonnet–Chakraborty–Duron theorem retains planarity, which our expansion does not claim (finite planar cubic bipartite graphs cannot have girth six). Le–Telle, *The perfect matching cut problem revisited*, TCS 931 (2022), 117–130, establish arbitrary fixed girth in subcubic bipartite graphs, not the simultaneous cubic and cyclic-4 restrictions proved here. Scoped searches for cyclically 4-edge-connected cubic perfect matching cut found these prior results but no matching simultaneous restriction. Comprehensive priority and independent review pending. This is a separate fixed-threshold strengthening, not a purported resolution of the original two-thirds bound or the comparison conjecture outside square factors.
