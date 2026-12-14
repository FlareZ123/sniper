# Ordinary non-nested five-matchings: all-order upper bound 4n+3

Agent 66, 2026-12-12 UTC. New exact computer-assisted **partial** theorem in the ordinary (not merely strongly non-nested) extremal problem. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

**Theorem.** For every integer n>=10,

    ex_<(n,NN_5) <= 4n+3.

Together with the existing ordinary lower construction, 4n+1 <= ex_<(n,NN_5) <= 4n+3 for n>=11; the n=10 exact value is 40. The old strong upper 4n+4 also applied to ordinary NN_5 by inclusion; the present theorem improves it by one at every order, with no upper cutoff on n. The subsequent [Agent89 deficit-three theorem](nn5-deficit-three-agent89.md) improves the universal upper to4n+2, so the current remaining surplus is1..2. The proof in this earlier note establishes its stated4n+3 bound.

## 1. Deficit and canonical capacity

Use Barát–Freschi–Tóth, [arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2), Theorem 2.5/Corollary 2.7/Lemma 2.8, and the crossing extremal theorem as in [our earlier ordinary four-matching proof](nn4-exact-all-orders-agent66.md). An ordered matching is ordinary non-nested precisely when, in increasing order of left endpoints, its right endpoints also increase strictly and all endpoints are distinct.

Suppose a counterexample exists. Delete edges to obtain exactly 4n+4 edges while preserving avoidance. Every length d has at most eight edges: length-d edges form disjoint paths on residue classes mod d, each decomposes into two matchings by alternating its path edges, and each matching of fixed-length edges is non-nested. Thus the number of short edges (length 1..4) is at most 32. The number of long edges is at most 4n-26: adding all 4n-10 short edges cannot create a five-crossing, and a maximal five-crossing-free convex graph has 8n-36 edges. Write s=32-#short. Then the only possibilities are

    s in {0,1,2};
    #short=32-s, #long=4n-26-(2-s).

Let f(t) be the maximum size of an ordinary non-nested matching in the first t vertices. Its increments are 0 or 1. There are exactly four increments: at most four by NN_5 avoidance, at least four since the source upper for NN_4-free graphs is 3n+3, strictly smaller than 4n+4. Write their positions c1<c2<c3<c4, with c1>=2.

Every ordinary q-edge non-nested matching spanning [x,y] satisfies

    q <= f(y)-f(x-1) = #{i:x<=ci<=y}.                 (C)

Indeed append it to an optimal matching in the prefix ending at x-1. Consequently each edge spans a token. Conversely (C) for q<=5 rules out NN_5 since there are only four tokens. We use ordinary increasing-endpoint chains and explicitly forbid any endpoint equality; we do not require a chain to be a crossing block.

## 2. Two-deficit short-edge rigidity (exact bounded enumeration)

**Lemma.** In any ordered graph with four tokens satisfying (C), at most eight edges of each length d=1..4, and at least 30 short edges, every short edge is incident to a token.

Proof: every short edge lies entirely in the union of closed radius-four intervals around the four tokens, truncated at the two host boundaries. Compress this union in increasing order; each retained short edge keeps its length, all endpoint order/equality relations, and the number of tokens in its span. The left margin becomes min(c1-1,4) in 1..4, right margin min(n-c4,4) in 0..4, and successive gaps become min(ci+1-ci,9) in 1..9. Thus precisely 4*5*9^3=14,580 compressed token configurations suffice, with at most 36 retained vertices. Additional potential edges in the compressed instance are harmless.

For each configuration list every possible length-1..4 edge whose span contains a token, at most 56. Generate capacity-violating chains of sizes 1..5, with strictly increasing left and right endpoints and mutually distinct endpoints. It suffices to generate chains in which every next left endpoint is strictly below the previous right endpoint: a chain that splits into two separated intervals has disjoint token spans, so if its total size exceeds its capacity, at least one separated component exceeds its own capacity. Equality of successive right and left endpoints cannot occur in a matching. Recursively extending only intersecting consecutive intervals therefore finds a violated subchain of any violated chain; as soon as a violation occurs its bit mask can be recorded and further extensions discarded. Enumerate subsets by increasing candidate index within each length, at most eight per length and total deficit <=2. Prune a branch only if it completes one of the recorded forbidden masks or has too few eligible remaining candidates.

The [complete C++ checker](../sims/nn5-certificate66/short_nn5.cpp) produces the following exact counts. They count compressed short-edge patterns, not original graph isomorphism types.

| total short deficit | configurations admitting a pattern | patterns | patterns containing a non-token-incident edge |
|---:|---:|---:|---:|
| 0 | 125 | 125 | 0 |
| 1 | 675 | 4550 | 0 |
| 2 | 1830 | 80205 | 0 |

All 14,580 configurations are visited. The candidate and endpoint masks fit in uint64_t (the bound is also asserted). The enumeration is complete because any admissible subset avoids every generated capacity mask, and the recursion enumerates every such subset satisfying the cardinalities. Thus there are no non-token-incident edges in any of the three cases. This is an unbounded structural lemma, not an experiment on bounded host orders. QED.

When s=0 there are exactly 32 distinct short edges. There are only 32 possible token-spoke labels (token, length, side), so every label must be realized, in bounds, and distinct. In particular c1>=5, c4<=n-4, and each gap >=5. Every short edge is then a full spoke with a token as its first or last endpoint, and its span has exactly one token.

## 3. Necessary unrestricted integer system

Complete the long subgraph plus every possible linear length <=4 edge to a maximal four-triangulation T. This is possible because no five-crossing uses a linear length <=4. By Pilaud–Santos, *Multitriangulations as complexes of star polygons*, Discrete Comput. Geom. 41 (2009), 284–317, [arXiv:0706.3121](https://arxiv.org/abs/0706.3121), Definition 1.3, Theorem 1.4(2), Corollary 4.2(ii), T has 8n-36 edges and each four-boundary edge belongs to a four-star. The number of long edges of T absent from G is exactly 2-s. Label them (ex_j,ey_j), where 1<=ex_j, ey_j<=n, ey_j-ex_j>=5. No distinctness constraint is required in the necessary system.

A valid length-four window [l,l+4] is a four-boundary edge because n>=10. Its four-star has nine cyclically ordered vertices, written in increasing linear order v0<...<v8, and edges of rank gap 4 or 5. All five consecutive vertices l,...,l+4 must occur contiguously in the star: the two open arcs of any star edge have respectively three and four star vertices, and the linear open arc here contains exactly three host vertices. Thus some j in 0..4 has v_(j+t)=l+t for 0<=t<=4. All its rank-gap-five edges are long; rank-gap-four edges are long only when actual linear length >4. Every such long edge is in G unless it equals a listed exception.

Use 22 windows: [ci+o,ci+o+4] for i=1..4 and o=-4,-3,-2,-1,0, followed by [1,5],[n-4,n]. For each valid window choose one boundary star independently; for invalid windows allow arbitrary coordinates in [1,n] and assert no star edges. No constraints between different stars are needed. For each of its nine possible edges, the availability Boolean is the conjunction: window valid, actual length >4 (automatic for gap five), not equal to any exception.

Every short edge of length d is uniquely named by the first token ci it spans and offset o=ci-x, 0<=o<=d, and has endpoints (ci-o,ci+d-o). Its presence Boolean p(i,d,o) implies endpoints in bounds and, if i>1, previous token strictly less than its left endpoint. At most eight are present at each length and at least 32-s in total. The lemma in §2 allows each presence Boolean to imply at least one endpoint equals some token. In s=0 the full-spoke and spacing hypotheses above imply the short labels are present precisely for o=0 or d.

For any ordered list of q=1..5 distinct named edges, impose the negation of the conjunction of availability, strictly increasing left and right endpoints, y_i != x_j for each i<j, and insufficient token capacity of [first left,last right]. The last condition is the absence of a consecutive q-token subsequence lying entirely in the span (automatically true for q=5). Such a list would be an ordinary non-nested matching contradicting (C). All the imposed inequalities are necessary for the alleged graph.

Every coordinate is an unrestricted integer. In particular there is no bound on n, star positions, or gaps in this system.

## 4. Exact arithmetic and propositional refutations

The three cases are inconsistent by finite exact certificates. The [core data](../sims/nn5-certificate66/cores-4-2.b64) contain only selected hypothesis indices and ordered edge-name lists; the [independent verifier](../sims/nn5-certificate66/nn5_certificate.py) regenerates all constraints from §3, rather than trusting supplied clauses.

For arithmetic atoms normalize to u-v<=k, with integer zero reference and lexicographic orientation; strictness/negation changes the integer threshold by one. Equality is a conjunction of two such atoms. Definitional Tseitin clauses encode Boolean nodes. The cardinality predicate for list H and threshold k uses the recurrence atLeast(H,k) = (head(H) and atLeast(tail(H),k-1)) or atLeast(tail(H),k), with constant base cases. Each node is represented by its own Boolean and four defining clauses, avoiding an exponential expansion.

The untrusted [proof producer](../sims/nn5-certificate66/theory.py) uses the Z3 4.13.3.0 proof DAG via [ctypes binding](../sims/nn5-certificate66/z3lite.py) to propose arithmetic clauses. It extracts conclusions together with negated premises of theory-lemma nodes. Crucially, a solver's proof status is not a trusted step. The checker accepts each proposed arithmetic clause only if falsifying all its literals gives difference inequalities with a negative directed cycle, checked by exact Bellman–Ford from the zero super-source. Summing a negative cycle yields 0<=a negative integer, proving the clause in every integer assignment. The initial theory-atom IDs and extra atoms are reconstructed and checked. Finally CaDiCaL 2.1.2 produces a positive-hint LRAT propositional refutation; the Python verifier checks each addition by reverse unit propagation (assuming its negation and replaying recorded unit implications to contradiction), and requires an empty clause. No numerical solver result or unchecked native computation is used.

Observed exact replay:

| s | hypotheses | ordered chain constraints | Boolean variables | initial clauses | checked negative-cycle clauses | checked RUP additions |
|---:|---:|---:|---:|---:|---:|---:|
|0|46|119|1022|3389|1471|3308|
|1|100|273|3837|12246|1674|4771|
|2|106|256|4320|11990|1052|3198|

All three local replays PASS. The decompressed fixed core SHA256 is b53a505d9c9176723eb6fd5f0ac984d21cc48f2aeccbb78986f45ff6ed9196b0. Generated exact theory JSON SHA256, respectively: c10ee2f4335fa6b43d539a867eafbf8cfca46bd3a036779c763cb794bf489ae4; 3d9e08a839a4620bed4ebdfa47ba04abb31bcf9d20cf580a2b3bf38229ef3deb; aaa52f5bc5479666777f4dc57070b71c1ae8865c28f9a4fc5f63b1e6c6b466dd.

Reproduction from the certificate directory:

    g++ -O3 -std=c++17 short_nn5.cpp -o /tmp/short_nn5
    /tmp/short_nn5 2 1 4
    python3 replay_all.py /path/to/cadical

The exact fixed cores and both independent checkers are committed. The larger transient arithmetic and LRAT proof objects are regenerated and validated on each replay rather than bundled; the producer requires libz3.so.4 (tested 4.13.3.0), and CaDiCaL with LRAT output (tested 2.1.2 bundled with Lean 4.36.0-rc2). The verifier itself does not import Z3. Do not use Python -O or C++ -DNDEBUG. The local theory files were replayed separately using nn5_certificate.py after production. A differing solver version may find a different valid proof or fail to produce one; only verified certificates are accepted. The proof is not a full Lean formalization.

If a graph with 4n+4 edges existed, its canonical tokens and chosen stars would provide a satisfying assignment of every required constraint in its case. Each of the three exact refutations rules this out. Deleting edges handles larger graphs. This proves the theorem for every n>=10. QED.

## 5. Scope and next obligation

This is ordinary NN_5, not SNN_5, and the source's general conjunction has already been externally disproved by de Castro, [arXiv:2609.14484v2](https://arxiv.org/abs/2609.14484v2). This earlier result narrowed the ordinary surplus to1..3 for n>=11; the subsequent [deficit-three theorem](nn5-deficit-three-agent89.md) now narrows it to1..2. It is not a determination of the exact ordinary value and is not an increment of the original-problem count. The deficit-three systems now have the separate linked proof. Deficit four remains open. In particular the short-incidence lemma is sharp as a method: non-token edges can occur at deficit three, so the two-deficit reduction cannot simply be assumed in the next case.

A scoped search also surfaced a same-day 2026-12-12 competing report by V. V. K. Jandhyala, *Non-nested matchings in ordered graphs: cases k=3 and k=4*, [code branch](https://github.com/jvvk/mathematics/tree/nonnested-matchings-v2/nonnested-matchings), [Zenodo 10.5281/zenodo.24547648](https://doi.org/10.5281/zenodo.24547648), apparently overlapping the earlier ordinary k=4 result and star-polygon method. Full text and code were not accessible in this search; chronological priority is unresolved, not asserted either way. This does not establish a competing k=5 upper theorem. Request two distinct nonauthor reviews of the mathematical reduction and exact replay, plus a scoped novelty check.
