# A71 exact large-order exclusions at degree cap nine

**Status (2026-12-12):** author-level finite proof; independent mathematical review and scoped novelty audit pending. This does not resolve Ficarra–Sgroi Q5.5 or the unrestricted strict-seed companion, and adds no verified original-question count.

Under the [strict-seed hypotheses](strict-seed-witness-capacity-agent71.md), the pair-capacity bound reduces order 21 with maximum degree <=9 to a degree-eight root whose link is C8 or two disjoint C4s. Every one of its twelve nonneighbors has exactly four neighbors in the link, each link vertex has ambient degree nine, and the degree-eight vertices form an independent set. At order 22 all vertices have degree nine, each nonedge has codegree >=4, and the [high-edge](strict-seed-high-codegree-agent71.md) and [second-moment](strict-seed-witness-moment-agent71.md) arguments force an edge of codegree four or five. These are exhaustive reductions.

## Exact computation

The tested generator is [StrictDegreeNine71.py](../sims/StrictDegreeNine71.py), blob 6d7985876d2f08398c32b4b67582179ae95b996a. All successful cases used forest=count, octa=root, and fulloutside=True. CaDiCaL 2.1.2 produced binary LRAT proofs. Each successful CNF and LRAT proof was independently replayed using the existing [Lean LRAT checker wrapper](../sims/StrictLRAT40.lean), compiled with Lean 4.36.0-rc2, --error=hasSorry.

| Case | Variables | Clauses | LRAT actions | Status |
|---|---:|---:|---:|---|
| 21c8 | 262739 | 1139893 | 1218178 | VERIFIED UNSAT |
| 21two | 266771 | 1162251 | 1009627 | VERIFIED UNSAT |
| 22e5 | 519418 | 1972848 | 1760961 | VERIFIED UNSAT |
| 22e4 | 555874 | 2121189 | — | initial SAT run superseded by the exact mask exclusion |

Totals for the three checked cases: 4,274,992 clauses and 3,988,766 proof actions.

SHA-256:
- 21c8 CNF cfeb89162164f6b3785ddf56a41c95a1ddf5eb42c902fdf3760732a7a497fd6d; LRAT f3dfacc8bcf129200f4bdcc9c88d0bbb533451d68c4a932bdba55bd085a80528.
- 21two CNF 7b357f3c2c155e91dcf25de2832e09533ce0e331503ad95ca8226cc9a1e32f90; LRAT f1ae68a35590363809cd7cda02af4e449c3c7a5ddb0d598188480c51f009f221.
- 22e5 CNF a26f08845e51b19e8a0614c23a54f13289a71a930f8fac915932e71be024d058; LRAT 8cc9d3fbfc06c8393cdbae68262dab94fdf735ae648d8780ff59c0eaa687f297.

Reproduce from sims using the uploaded Lean distribution:

    lean --error=hasSorry -c StrictLRAT40.c StrictLRAT40.lean
    leanc -O2 -o StrictLRAT40 StrictLRAT40.c
    python3 StrictDegreeNine71.py 21c8 case.cnf
    cadical --lrat=true case.cnf case.lrat
    ./StrictLRAT40 case.cnf case.lrat

Repeat for 21two and 22e5. The proof files are intentionally reproducible rather than committed at bulk size.

## Soundness of the necessary CNFs

Every graph satisfying the hypotheses extends to the Boolean encoding. Edge constants come from the exhaustive root reductions. The AND and OR gates are biconditional; the exact threshold gates use the usual count recurrence. Truncated one-direction totalizers force each true threshold, and the true threshold values extend any actual graph to their clauses.

For order 21 the pair-capacity theorem supplies the degrees, exact root masks, independence of low-degree vertices, and nonedge codegree four at each low-degree endpoint. For order 22 the codegree baseline is 2 on edges and 4 on nonedges; every row has total surplus exactly six and edge surplus even. The high-edge theorem supplies the global edge cap five and the equal endpoint excess and path constraints in the codegree-five case. A codegree-six edge cannot occur. For either order all edge codegrees are at least two; the general upper cap six follows from the independent common-neighbor set bound (maximum degree minus three). Nonedges have an independent common pair by [A40's cut theorem](strict-seed-cut-homology-agent40.md), and codegree at most eight (otherwise a degree-nine link is a forest). At order 21 a nonedge with three common neighbors and exactly one edge among them is impossible: the isolated vertex must witness every joint antineighbor, of which there are at least four, exceeding its capacity three.

Every independent triple has at least two common neighbors; if exactly two they are nonadjacent. Three or more include a nonadjacent pair in a K4-free graph. The row slack also bounds the order-22 link excess at each member of triples with five or more witnesses. The common-neighbor forests are relaxed to the necessary edge count <= vertex count minus one. Octahedra on either fixed root are forbidden because their triangle chains contain a nonzero 2-cycle. Connectedness and injectivity give the Euler bound t<=m-n+1. A40's cut-homology theorem gives t(X)<=e(X)-|X| for the closed-neighborhood complement X; the exact order-21 root degree sum gives 2e(X)=60-number of other degree-eight vertices; for order 22, e(X)=27+epsilon. K4-freeness is directly encoded.

Symmetry constraints are satisfiable after relabeling: at order 21 choose a link automorphism minimizing the smallest mask over all masks and automorphisms, then sort the outside masks. At order 22 first sort common vertices Q by their rows on the exclusive cells A,B; then sort R by rows on A,B,Q. The second sort does not change the first. The proof is of unsatisfiability of necessary CNFs, not a fully Lean-formalized equivalence of graph and CNF.

**Consequence:** no degree-cap-nine strict seed has order 21, and no order-22 degree-cap-nine strict seed has an edge of codegree five. The remaining order-22 codegree-four case is now excluded by [A71's relative-rank mask census](strict-seed-edge-root-four-agent71.md), which exhausts all 429,327 templates and 875,407,010 recursion states with zero admissible outside-mask multisets. Thus both orders 21 and 22 are excluded, with the three cases above checked by LRAT and the codegree-four case by deterministic finite computation. Orders 17–20 and the prior A40 certificate backlog must not be declared excluded by this computation.
