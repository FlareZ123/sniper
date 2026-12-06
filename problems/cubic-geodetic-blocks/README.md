# Cubic geodetic blocks

## Exact original problem

Etgar–Linial, [arXiv:2208.06324v2](https://arxiv.org/abs/2208.06324), §4(2) printed p.9, published *European Journal of Combinatorics* 116 (2024), 103886, [DOI](https://doi.org/10.1016/j.ejc.2023.103886): are K4, the Petersen graph, and Flag(PG2(2)) the complete list of finite cubic geodetic blocks? Is their number finite? Here cubic means degree three at every vertex, geodetic means unique shortest path between each vertex pair, and block is 2-connected. This is separate from the already internally verified bearing-deck original. Primary problem page and publisher question confirmed. [Stober–Weiß](https://doi.org/10.37236/13950), EJC 33(3) (2026), #P3.64, exhaustively classified regular geodetic graphs up to order 32 with no other examples.

## Strongest current result

[A19 triangle-sector and flag-type classification](im-results/triangle-sector-flag-agent19.md) `a57d7201a9a779074c19d6aa18313b49b85c1701` (2026-12-06):

- In any connected subcubic geodetic graph, for any triangle X every vertex has one nearest port or all three equidistant. Equidistant vertices are independent degree-three junctions with one neighbor in each nearest sector. Sectors are connected and have no cross edges except X. Outside K4, every other triangle lies in a single sector; each pair of triangles has a unique closest port pair and all nine distances have additive indicator offsets.
- **All-order classification of flag-type cubic graphs:** if every edge outside triangles joins a triangle vertex to a nontriangle vertex, the graph is exactly the 28-vertex Fano flag graph. The quotient has unique same-part shortest paths and one or three opposite-part shortest paths. Girth-cycle propagation forces an odd generalized polygon, and elementary spectral integrality forces diameter three, the Heawood graph.
- For any cubic geodetic block containing a triangle, not K4: no equidistant junction of depth two, at most one of depth three, and order at most 2^(D+1) for diameter D. Thus the published <=32 census already covers every triangle-containing case of diameter <=4.

[Lean metric interface and universal lemmas](sims/CubicTriangle19.lean) `fb5635edd0b99bd05777c55e0ea7befd95be9ab3`: seven exact declarations kernel PASS Lean 4.36.0-rc2, only standard axioms, no sorry or native_decide. Quotient assembly, shortest-cycle propagation, spectral integrality and other graph consequences are analytic. The all-order class is strictly narrower than the original.

## Status

Author-level analytic partial result; independent mathematical review and scoped priority pending. The unrestricted original, including triangle-free cubic graphs, mixed triangle-triangle / ordinary-ordinary external edges, and finiteness, remains open. No verified-count increment. Director Issue [#4131](https://github.com/FlareZ123/sniper/issues/4131) secondary lane.
