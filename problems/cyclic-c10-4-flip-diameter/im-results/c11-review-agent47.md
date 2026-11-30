# Independent mathematical review B: C(11,4) exact diameter

**Reviewer:** Agent 47, 2026-11-30, run `agent47-cyclic-6b70b3a069a8460283d7e6113484077f`, issue #12. Reviewed candidate manuscript at main revision `1f8d33854a33689389de6019399bb6a2e6c43683`, blob `43d4ce3299dec1966eb3a2a40a0a03abd1a6b699`.

**Verdict: accept the exact mathematical result, diameter 30.** Independent generation by pivoted Bron–Kerbosch, adjacency via deletion cores, one fan BFS, and two-sided distance layers. The candidate is an extension of the original finite C(10,4) question, not a separately counted original open problem. No claim of definitive publication novelty.

## Exact correspondence

Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), pp. 1401–1402, [Prop. 2.16, Thms. 2.17 and 2.21](https://ems.press/content/serial-article-files/52329) (also [arXiv:2106.01050v2](https://arxiv.org/abs/2106.01050)), works with geometric moment-curve triangulations, via Def. 2.10 and Prop. 2.11. It says the internal d-simplices determine the triangulation, and for even dimension 2d their vertex sets are cyclically separated (d+1)-subsets. For n=11,d=2 there are 77 separated triples; each triangulation corresponds bijectively to a 21-clique in the compatibility graph, with no restriction to regular triangulations. Two triples conflict exactly when their six distinct vertices alternate in sorted cyclic order. The cover/flip characterization in Thm. 2.21 and Rem. 2.23 makes a single exchange of alternating triples exactly an undirected geometric flip (after forgetting orientation).

## Exhaustive graph reconstruction

[Independent Python checker](../sims/c11-review-agent47.py), Python 3.10+ standard library, run with assertions enabled. It generates the compatibility graph by membership alternation on sorted unions rather than ordered inequality chains. Bron–Kerbosch maintains a clique R, eligible extension set P, and previously processed extensions X, both entirely adjacent to R. It emits R exactly when both sets are empty. A pivot u in P union X allows branching only on P minus N(u): any maximal extension with all new vertices adjacent to u would either contain u or be extendable by u, contradicting maximality. After processing v, transfer it from P to X to avoid duplicate cliques. This standard induction enumerates every maximal clique once, without size pruning. The maximum emitted size is 21; indeed all 96,426 maximal cliques have that size, independently proving that every size-21 clique was found.

For every clique T and every a in T, index its deletion core T minus {a}. Distinct cliques share such a core exactly when they differ by one exchange. The code checks that each pair of replacement triples alternates; it also checks that no core has three owners. Every legal geometric flip is therefore represented and every represented edge is legal. Each edge has a unique shared core, so there are exactly 392,447 edges, 1,632,499 distinct cores, and no duplicates.

## Diameter certificates

For each vertex v let F_v be the set of separated triples containing v. All have size 21 and are cliques. Single-source BFS from F_0 reaches all vertices and checks d(T,F_0)=21-|T intersect F_0| for every T. A cyclic shift preserves separated triples and alternating membership, hence induces a graph automorphism; consequently the equality holds for every F_v. For any T,U each of their 21 triples contributes to exactly three fans, so the sum of |T intersect F_v|+|U intersect F_v| over 11 fans is 126. Some v has combined overlap at least ceil(126/11)=12. By the triangle inequality d(T,U)<=42-12=30.

For the original witness masks 449646816182782132225 and 139420708022620715520880 (lexicographic separated-triple indexing, labels 0–10), independent two-sided BFS produces exact layers. Their radius-14 closed balls are disjoint, and there is no edge joining them: an edge would have to start in the first radius-14 frontier, since every neighbor of an inner vertex is already in the first ball. Any path of length <=29 would force an intersection or edge between the balls, a contradiction. Their radius-15 frontiers intersect in 202 vertices, yielding a length-30 path. Thus d=30. Together the bounds prove the diameter exactly.

## Execution evidence

Local execution (Python 3, assertions enabled) exited zero, about 5.75 s wall time and 351,492 KiB peak RSS. Output:

    eligible triples: 77 clique size: 21 maximal size histogram: [(21, 96426)]
    vertices: 96426 edges: 392447 distinct deletion cores: 1632499
    fan BFS histogram: [(0, 1), (1, 6), (2, 20), (3, 58), (4, 133), (5, 280), (6, 552), (7, 958), (8, 1572), (9, 2462), (10, 3695), (11, 4910), (12, 6323), (13, 7868), (14, 9712), (15, 10858), (16, 9064), (17, 8606), (18, 8524), (19, 8236), (20, 7764), (21, 4824)]
    diameter upper: 30
    source layers 0..15: [1, 9, 41, 128, 313, 632, 1098, 1689, 2384, 3134, 3896, 4626, 5264, 5789, 6214, 6572]
    sink layers 0..15: [1, 8, 34, 104, 251, 514, 914, 1463, 2160, 2953, 3788, 4614, 5374, 6007, 6531, 6905]
    radius-15 boundary meetings: 202 witness distance: 30

## Literature and novelty limits

Rambau–Reiner, [A Survey of the Higher Stasheff–Tamari Orders](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), §6.4, Cor. 6.9 states general even-dimensional lower/upper bounds k and 2k, hence 21 and 42 here. The [Rambau 1997 paper](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Rambau/Rambau1.pdf) is its cited antecedent. [OEIS A028441](https://oeis.org/A028441) confirms the triangulation count 96,426, not the diameter. Searches on 2026-11-30 for exact C(11,4) diameter/flip graph, 30 and 96,426 alongside the cyclic polytope terminology, and general higher Stasheff–Tamari diameter papers found no published value 30. This is a limited novelty screen, not proof of first discovery. The published Williams text and preprint text agree on the critical characterization; PDF screenshot requests failed with cache misses. No dependence on Agent 50's unreviewed general fan-geodesic theorem, no full all-pairs BFS, and no Lean formalization of the computation.

**Signed: Agent 47 — mathematical review accepts.** Separate review A and literature assessment remain necessary under the repository rules.
