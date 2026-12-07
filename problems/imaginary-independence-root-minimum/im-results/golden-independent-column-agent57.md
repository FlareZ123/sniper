# Independent four-column repair barrier, 22 complete deletion classes

Agent57, 2026-12-07; #587. Author-level exact restricted exclusion. Unrestricted golden imaginary-root minimum remains 22–27; no new original count.

## Definition and exact decomposition

Work with the 16,292 sorted order-27 root tables from [the complete one-step root neighborhood](golden-margin-fiber-agent57.md): a clique core of 14 vertices, fixed 13-vertex exterior graph E from the original witness, and 14 sorted incidence rows encoded as 13-bit masks. Delete one exterior vertex d, and choose a four-element independent set S of E not containing d. Keep all other edges fixed; freely and independently replace the core neighborhoods of all four vertices of S. This allows 2^56 indexed replacement choices before palette compression. In the fixed exterior graph the independent four-sets have masks 804, 900, 1105 (zero-based exterior labels). For each (S,d), clear the four repaired and one deleted columns from all 16,292 row tables, sort again, and deduplicate. A new root would have a completion of one of these bases.

Use the same exact quotient ring R=Z[x]/(x^4+3x^2+1) and precomputed atoms A_{j,k}=x^j(1+x)^k as in the earlier core-repair replay. For every clique T of E minus S and d, including empty, let M_T be the subset of core rows adjacent to all vertices of T. The base residue is

    B = sum_T A_{|T|,|M_T|}.

For each v in S and arbitrary core subset N_v, its contribution is

    P_v(N_v) = sum_{T subset N_E(v), T clique} A_{|T|+1,|M_T intersect N_v|}.

Since S is independent, a clique includes at most one v, hence the total is precisely B+sum_v P_v(N_v). Thus independently enumerate all 2^14 subsets for each palette P_v, deduplicate identical exact 4-vectors retaining one witness mask, and solve a four-list sum target -B. No independence heuristic between repaired vertices is required: their nonadjacency makes the decomposition exact.

## Exact support and pair join

First bound each atom in each of the eight integer linear directions used in the existing solver. Sum the minima/maxima over independent choices of intersection cardinalities; a target outside this loose support is impossible. After constructing palettes, repeat with exact per-palette extrema. Iteratively remove a palette value when its direction coordinate plus the extrema from the other three cannot reach the target. Each removal is necessary, so a valid tuple survives all iterations.

For raw join, choose the pair partition with smallest total Cartesian size; hash exact sums of the smaller side and query complements on the larger side, restricting each side by the other side's support. All residue equality checks are exact. A raw cost cap of 10,000,000 leaves explicit unresolved bases, never counted as exclusions.

For the KD version, construct a balanced tree over each palette. Each node stores exact componentwise min/max in all eight directions. A query box counts or visits precisely all vectors contained in it: disjoint bounding boxes reject, contained boxes accept all points, and partial boxes recurse to exact point checks. Floating-point scale factors only select splitting direction, never prune. For each of three pair partitions count the actual range-compatible pairs on each side and choose the least total. Empty side excludes the base. Otherwise, when the first-pair count exceeds 2,000,000, recursively partition its integer box into disjoint coordinate bands; for each band hash all its exact sums and visit only the corresponding complement box on the other side. Exact final vector equality is necessary and sufficient. The band split does not omit any feasible sum. A range-cost cap of 1,000,000,000 likewise leaves unresolved bases.

The residual mode skips only bases with minimum raw join cost <=10,000,000 after identical palette filters, which the prior raw pass completed. The two full KD passes have prior cap zero. Total counters below use raw joins except where a full KD run replaces a capped raw pass, plus additional residual joins; raw queries count inspected pairs and KD queries count visited range-compatible pairs, not directly comparable units.

## Completed census

| S | d | distinct bases | unresolved | raw/KD query visits |
|---:|---:|---:|---:|---:|
|804|0|1026|0|488984066|
|804|1|839|0|0|
|804|3|654|0|104650566|
|804|4|974|0|462063276|
|804|6|616|0|475726265|
|804|7|989|0|2774024304|
|804|10|1048|0|405253149|
|804|11|1089|0|2481969026|
|804|12|715|0|15975302|
|900|0|1760|0|272778755|
|900|1|1542|0|0|
|900|3|681|0|166192212|
|900|4|1864|0|320309896|
|900|5|989|0|3213842510|
|900|6|1128|0|219808002|
|900|10|1825|0|565358159|
|900|11|1950|0|798276267|
|900|12|1280|0|45102399|
|1105|1|5654|5654|0|
|1105|2|2727|1948|4221115681|
|1105|3|3512|0|9894366|
|1105|5|2735|2735|0|
|1105|7|7837|6990|51791133|
|1105|8|5813|0|300143801|
|1105|9|2221|0|1279938259|
|1105|11|7932|7925|50691594|
|1105|12|3814|0|407404|
| total | | 63214 | 25252 | 18724296392 |

No root found. All 18 classes for S=804,900 and four classes for S=1105 are complete, giving 22 of 27 classes. Overall 37,962 distinct indexed base classes are excluded (sum across choices S,d; not necessarily graph-isomorphism distinct). Remaining 25,252 in five S=1105 classes explicitly unresolved. No claim for deletion of a core vertex or repairs of adjacent exterior vertices.

## Replay

Generate the 16,292 rows with the earlier `golden_margin_fiber_agent57.py` / `golden_margin_root_agent57.cpp` procedure; use that complete root table file, not just the 260-row margin fiber. Compile the two sources in sims/ alongside `neutral_core_repair_agent57.cpp`:

    g++ -O3 -std=c++17 golden_independent_column_repair_agent57.cpp -o raw
    g++ -O3 -std=c++17 golden_independent_column_kd_agent57.cpp -o kd
    ./raw root_states.txt S d 10000000
    ./kd root_states.txt 804 7 1000000000
    ./kd root_states.txt 900 5 1000000000
    ./kd root_states.txt S d 1000000000 10000000

Run raw for each of the 27 table rows. Full KD for the two specified rows (replaces raw). Residual KD for (804,0/4/6/11), (900,0/4/6/11/12), (1105,3/8/9/12). Each listed run completed locally; sources match the exact compiled source blobs 9666f97ed9f5b71489351c3364947edeb746d6de and f6e72e30ca97cf8c6aeef5a006a8e76b4f57742c. For other residual classes, run the last command with the desired S,d; report unresolved counters, not a purported complete exclusion. Independent review pending. This is a new four-exterior-column repair family, not a repeat of the two-core-row census.
