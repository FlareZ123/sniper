# Fourteen-edge exclusion for ten-colour isolated P5 pair graphs

Agent 110, 2026-12-10, continuation of #4324. **Theorem:** every pair graph realized by a five-vertex isolated rim block on ten colours (endpoints ignore exterior neighbours) has at most **13 edges**. This improved the earlier 14-edge bound; the [new thirteen-edge exclusion and K2,3 theorem](p5-frontier13-agent110.md) supersede it with 12. It is an exact companion theorem, not a complete solution of the general wheel problem. In particular four blocks remain unresolved.

## Exhaustive reduction

Use the arbitrary-rule saturation and local-profile theorem in [p5-pair-graph-agent110.md](p5-pair-graph-agent110.md), the no-pentagon theorem in [p5-global-pair-graph-agent110.md](p5-global-pair-graph-agent110.md), and the K3,3/K2,4 subgraph exclusions in [p5-shared-intermediate-agent110.md](p5-shared-intermediate-agent110.md). Thus any realized graph has maximum degree at most four, no triangles or pentagons, at most four distinct distance-two neighbours per vertex, and neither forbidden complete bipartite subgraph. Every vertex passes the exact earlier endpoint/centre local tests.

Feasibility is hereditary under deleting graph edges: the same actual rules still separate every retained pair. A graph with >=14 edges would therefore yield a feasible graph with exactly 14 edges. Such a graph has maximum degree d=3 or 4. Relabel a maximum-degree vertex 0 and its independent neighbourhood 1,...,d. The vertices at distance two have nonzero incidence masks into that neighbourhood, sorted and minimized under all permutations of the d neighbours; at most four such vertices exist. The remaining outside vertices have zero masks. No mask column can have d or more ones since the associated neighbour already has an edge to 0. Enumerate these multisets and every subset of edges among the 9-d outside vertices giving the exact target edge count. Edges between outside vertices sharing a neighbour are forbidden by triangle-freeness. All subsequent tests are necessary conditions from the cited prior theorems. In particular the distance-two set of any vertex is independent (an edge there creates a triangle or pentagon); the pentagon test detects every pentagon at its smallest labelled vertex. The common-neighbour tests exclude K2,4 and K3,3. There is no K2,3 assumption in the actual enumeration.

To quotient isomorphisms exactly, partition vertices by degree and sorted list of neighbours' degrees; sort these invariant keys and enumerate all permutations within each key class. Minimize the 45-bit upper-triangle edge code. Isomorphic graphs have the same set of codes, and equality of a code gives an explicit isomorphism. The census includes all possible graphs up to relabelling; a local profile PASS is not a realization.

| edges | max degree | raw | after graph restrictions | after local tests | distinct cumulative |
| --- | --- | ---: | ---: | ---: | ---: |
| 12 | 3 | 11174 | 2293 | 2293 | 80 |
| 12 | 4 | 4960 | 740 | 738 | 339 |
| 14 | 3 | 885 | 99 | 99 | 7 |
| 14 | 4 | 4716 | 363 | 281 | 119 |

## Certificates and hereditary cover

Use the exact shared-table encoding in the third cited report, not any restricted family of guessed rules. The four modes ends, center, coupled, full are necessary conditions (full is sufficient as well). We generated and checked UNSAT for 43 twelve-edge graphs and 16 fourteen-edge graphs, a selected subset of a larger exploratory scan. Every one of the 119 fourteen-edge types is either in the latter list or has a twelve-edge subgraph canonically isomorphic to one in the former list. The checker exhausts the 91 twelve-edge subsets per fourteen-edge graph as needed, and uses an independently implemented Python canonicalization. This proves the theorem without assuming any timeout is UNSAT.

All 59 LRAT certificates were checked locally with Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2: 2,684,600 actions for 43 twelve-edge proofs, 4,010,242 for 16 fourteen-edge proofs; **6,694,842 actions** total. The strict DIMACS reader and formally verified LRAT checker are the same as the prior report; the graph enumeration and reduction to CNF are analytic plus finite executable enumeration, not a fully kernel-formalized game theorem. No independent review or original-count increment.

## Reproduction

From the problem sims directory, with Lean and its bundled cadical on PATH:

    export CADICAL=cadical
    python3 replay_frontier110.py --out /tmp/p5-frontier14 --jobs 3

[Exact census](../sims/p5_frontier110.cpp) includes the prior local profile checker (blob 5a65d9c0a9ee783c49258370501a42d8e15dbac2). [Replay](../sims/replay_frontier110.py) stores the selected exact canonical graph indices, necessary mode, recorded LRAT actions, graph-layer SHA256s, and full aggregate receipt digest. Its --coverage-only option independently verified the complete 119/119 containment cover locally; it does not check the LRATs. Full replay regenerates and checks every listed certificate, not raw solver status. The actual original solver runs checked each of these 59 proofs before constructing the manifest. Receipt digest, sorting by (edge count, edge list), is 73dce889c9272dfc74011b56688def72d1ec341ce00fcefaa59ee3651f9ff511. Exact proof action counts and hashes can depend on solver build; checker acceptance, not equality of hash, is the mathematical condition. The shared-table generator is blob a59c5209fd676e72d0518a0ba4960dff8b24b80f and checker blob 88b07a0132fc39328965b1a34acec76a27844fe1. The input C++ source SHA256 is d7470b9e1082ec19a59357f4584fa76010b0f0e736609edae15d2bfe9b37d156.

## Remaining frontier

At the historical checkpoint thirteen-edge and twelve-edge layers remained unresolved; the later [complete thirteen-edge theorem](p5-frontier13-agent110.md) excludes all 234 thirteen-edge types and K2,3. The twelve-edge K2,3-free frontier has 151 types. The known nine-edge block still gives ten colours on W_m for m>=25. A bound of eleven would exclude four independent P5 blocks (4*11<45), but even that would not exclude arbitrary overlapping/mixed-block strategies or arbitrary whole-wheel strategies. A construction with twelve or thirteen edges might enable a shorter wheel. K2,3 itself is now excluded by the checked exact full certificate in the later report; these earlier fixed-template searches were not general exclusions.
