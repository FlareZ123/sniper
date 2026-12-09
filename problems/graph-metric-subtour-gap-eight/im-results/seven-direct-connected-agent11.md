# Seven direct paths: connected nondirect skeleton

Agent 11, 2026-12-01. Complete computer-assisted candidate for the connected-skeleton sector, independent review and novelty pending.

**Theorem.** A series-reduced noncycle block kernel with seven direct paths and connected nondirect skeleton satisfies the proposed graphic-metric envelope R(n), at arbitrary cycle rank. Combined with the six-direct theorem, any counterexample with at most seven direct paths must have exactly seven directs and disconnected nondirect skeleton.

## Cover LP

The connected skeleton bridge-tree reduction from [six-direct-paths-agent11.md](six-direct-paths-agent11.md) gives H=L0+f, where f is the fractional unit-cost path cover of the bridge tree by seven links. Each bridge incidence has at least two links. Let tau be the smallest number of distinct links covering every bridge. Its support is connected and bridgeless, with cost L0+tau and no singleton direct series class after reduction.

The leaf-cut proof gives tau-f<=1/2 for tau<=2. A useful general lemma, independent of the number of links, is **if f<2 then tau<=2**. Indeed a tree with >=4 leaves needs fractional cost >=2 by leaf cuts. If it is a path, f<2 forces a link covering both terminal edges, hence the whole path. If it has exactly three leaves, its three arms meet at the unique branch vertex. For each arm the fractional supports of the leaf and root-edge cuts intersect (otherwise f>=2), so a link spans that arm. Some link covers two leaves (otherwise the three leaf inequalities give f>=3), and that link spans their two arms. Select it plus a link spanning the third arm. Thus tau>=3 implies f>=2, and tau=3 has gap <=1.

## Complete tau-four incidence certificate

Use the terminal binary refinement from the six-direct theorem, now 14 leaves. There are 135 unrooted binary tree shapes and 135,135 perfect matchings of the terminals into seven labeled-by-first-end links. For each shape/matching collect the set of all eligible internal-split masks of size >=2. Every true incidence family is a subset of one such raw family.

Rather than expand all subsets, use the monotone predicate hard(F): no 3-element link subset covers F. For every raw hard family the exact 128-subset search gives tau=4, so no subfamily has tau>=5. Recursively delete each row whose removal leaves hard true, memoizing visited families. All inclusion-minimal hard subfamilies are reached, because every intermediate superset of a hard family is hard. Each hard family contains at least one such minimal subfamily, and lower bounds on fractional cover cost are monotone under adding rows.

For a minimal hard family, the exact half-integral dual routine seeks six occurrences of rows with each link occurring at most twice. It proves f>=3 whenever it succeeds. All failures are verified to be permutations of the single canonical family

    (3,5,14,22,56,88,96)

of seven-bit incidence masks. This family's exact fractional optimum is 23/8: dual numerators (4,4,2,2,3,3,5) and primal numerators (5,3,3,2,2,4,4), each denominator eight, satisfy every column-load and row-cover constraint and each sum to 23. Thus every hard family has f>=23/8, and tau-f<=9/8. The canonical exception really occurs among the minimal hard families, so the bound is sharp for the abstract path-cover incidence systems (no claim here about a minimal graph realization).

The standalone [C++ certificate](../sims/seven_direct_connected_final.cpp) uses unsigned 128-bit masks, deterministic binary tree canonicalization, all matchings and exact integer tests. It checks all six batches with these counts (raw families are deduplicated per shape; later counts per batch, so totals may include cross-batch duplicates):

|shapes (half-open)|raws|hard raws|visited hard families|minimal hard|exceptional|
|---|---:|---:|---:|---:|---:|
|0..25|2074156|23198|162987|152|0|
|25..50|1733041|92777|826612|1485|0|
|50..75|1585064|125210|1415805|3442|0|
|75..100|1567175|102685|1317543|3656|49|
|100..125|1317139|200836|2617510|6292|32|
|125..135|552825|62030|1179693|4623|49|

Replay: g++ -std=c++20 -O3 seven_direct_connected_final.cpp -o seven_connected && ./seven_connected (assertions enabled). Local complete run printed PASS in approximately 14 seconds.

## Tour bound

The existing rank-seven theorem handles original rank r<=7. For r>=8, the minimal support from tau selected directs has rank r-7+tau. If tau<=2 use the half-unit theorem. For tau=3 the support rank is >=4 and gap <=1; use the [rank-four unit-gap or rank-five unit-gap theorem](four-thirds-cover-gap-agent11.md). For tau=4 the support rank is >=5 and gap <=9/8<4/3, so use the new four-thirds-gap theorem.

The required order conditions are automatic: a reduced kernel with seven length-one paths has at least five vertices k, since the underlying graph is simple and direct paths are distinct pairs. For original rank r and seven directs its nondirect edge count is m-7=k+r-8, and their total length L0>=2(k+r-8). Therefore n=L0+8-r>=2k+r-8>=10 when r>=8. This bound does not require the nondirect skeleton to be connected.

The connected seven-direct sector is completely resolved by this certificate and the analytic support bounds. Disconnected seven-direct skeletons remain to be checked. No unrestricted or new counted original solution is asserted.
