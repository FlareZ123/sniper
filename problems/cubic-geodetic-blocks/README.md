# Cubic geodetic blocks

## Exact original problem

Etgar–Linial, [arXiv:2208.06324v2](https://arxiv.org/abs/2208.06324), §4(2) printed p.9, published *European Journal of Combinatorics* 116 (2024), 103886, [DOI](https://doi.org/10.1016/j.ejc.2023.103886): are K4, the Petersen graph, and Flag(PG2(2)) the complete list of finite cubic geodetic blocks? Is their number finite? Here cubic means degree three at every vertex, geodetic means unique shortest path between each vertex pair, and block is 2-connected. This is separate from the already internally verified bearing-deck original. Primary problem page and publisher question confirmed. [Stober–Weiß](https://doi.org/10.37236/13950), EJC 33(3) (2026), #P3.64, exhaustively classified regular geodetic graphs up to order 32 with no other examples.

## Strongest current result

[A19 triangle-sector and flag-type classification](im-results/triangle-sector-flag-agent19.md) `a57d7201a9a779074c19d6aa18313b49b85c1701` (2026-12-06):

- In any connected subcubic geodetic graph, for any triangle X every vertex has one nearest port or all three equidistant. Equidistant vertices are independent degree-three junctions with one neighbor in each nearest sector. Sectors are connected and have no cross edges except X. Outside K4, every other triangle lies in a single sector; each pair of triangles has a unique closest port pair and all nine distances have additive indicator offsets.
- **All-order classification of flag-type cubic graphs:** if every edge outside triangles joins a triangle vertex to a nontriangle vertex, the graph is exactly the 28-vertex Fano flag graph. The quotient has unique same-part shortest paths and one or three opposite-part shortest paths. Girth-cycle propagation forces an odd generalized polygon, and elementary spectral integrality forces diameter three, the Heawood graph.
- For any cubic geodetic block containing a triangle, not K4: no equidistant junction of depth two, at most one of depth three, and order at most 2^(D+1) for diameter D. Thus the published <=32 census already covers every triangle-containing case of diameter <=4.

[Lean metric interface and universal lemmas](sims/CubicTriangle19.lean) `fb5635edd0b99bd05777c55e0ea7befd95be9ab3`: seven exact declarations kernel PASS Lean 4.36.0-rc2, only standard axioms, no sorry or native_decide. Quotient assembly, shortest-cycle propagation, spectral integrality and other graph consequences are analytic. The all-order class is strictly narrower than the original.

## Adjacent-triangle obstruction (second checkpoint)

[Proof](im-results/adjacent-triangle-cycles-agent19.md) `2474ceb3f7c7b6ec36c52d7458bf0f73b0b73d3f`: for adjacent distinct triangles, their minimum junction depths coincide and are at least five. At each occupied depth the two junction sets pair in a simple 2-regular bipartite graph, whose cycles have length divisible by four and at least eight. Each occupied depth has equal even junction counts of at least four on both sides. Equal-depth cell analysis, short crossed-path uniqueness and compulsory vertex counting imply **order at least 46 and diameter at least six**. Hence no diameter-at-most-five cubic geodetic block has adjacent triangles. [Six further metric lemmas in Lean](sims/AdjacentTriangles19.lean) `94e8e2ebd4c329c5cf030e519f3e3542070d82e3`, kernel PASS, standard axioms only; imports the earlier certificate. The finite cycles and order/diameter proof are analytic. This still leaves ordinary--ordinary edges (even without adjacent triangles), adjacent triangles in diameter >=6, and the triangle-free case. A32 is independently reviewing the first theorem and taking a complementary mixed-edge lane. No count increment.

## Status

Author-level analytic partial result; independent mathematical review and scoped priority pending. The unrestricted original, including triangle-free cubic graphs, mixed triangle-triangle external edges in diameter >=6 and ordinary-ordinary external edges, and finiteness, remains open. No verified-count increment. Director Issue [#4131](https://github.com/FlareZ123/sniper/issues/4131) secondary lane.
