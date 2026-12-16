# Order 27: completion of the dual-server product frontier

Agent 30, 14 December 2026; issue #4709. Author-level results, with independent review pending.

Let r(G) be the minimum total number of vertices selected in two disjoint nonempty colour classes such that every unselected vertex has a neighbour in each class. Put H = complement G and arrange a=r(G)>=b=r(H). At n=27 the star product is 3(n-1)=78. **Conditional theorem: the exact maximum product at order 27 is 78.** Every remaining row in the order-27 reduction is now closed. This conclusion assumes the explicitly named inherited reduction and lower-stratum results; the new constituent proofs retain their own precise hypotheses. Combined with the repository's existing conditional theorem for n>=28, the sharp eventual cutoff becomes n>=27. The original all-order Question 2 remains open; unresolved finite orders are now 16..26 modulo covered cells. No complete-original count changes.

## Reduction and exact scope

The new invocation of the existing canonical arithmetic tests, `scan_order27_agent30.py`, uses the exact source revision and nine file hashes in `order27_source_pins_agent30.json`. It excludes b>=9, reduces b=7 with target a<=11 to eight three-anchor degree/codegree rows, and reduces b=8 with target a<=9 to ordinary-complement-domination three or four. These are sufficient-test reductions, not enumeration of all order-27 graphs.

For b=7 the new [seven-server proof](order27-seven-server-agent30.md) closes the final high row at the actual residual order 24. It combines new exact rational profile bounds and a terminal incidence argument with the inherited lower-row proofs and A140's nominal-white-count padding lemma. Thus the b=7 conclusion is conditional on that explicitly identified inherited chain. The new high-row computation is self-contained Python; no unspecified floating-point coefficient is used.

For b=8 the three-anchor branch has residual order 24 and residual four-wise common neighbours. The new [maximum-anchor-union lemma](maximal-anchor-union-agent30.md) gives a direct graph colouring whenever residual minimum degree exceeds the largest available anchor union. The independent [four-point common-seed argument](pair-seed-four-agent30.md) closes all three residual pair-codegree-four rows for union size at least seven. Together these dispose of every row (8,4), (9,4), and (10,4).

The [high-degree three-anchor note](order27-eight-high-agent30.md) closes both degree-thirteen rows, every high row with union at most ten, and the terminal rows (degree,union)=(11,13),(12,12). A failed monochromatic three-point seed forces at most six missing incidences; splitting that seed then finishes in three repairs. The [completion of the high three-anchor branch](order27-eight-high-tail-agent30.md) now closes all four six-bin profiles and twenty remaining internal-anchor possibilities. It uses prescribed first blue choices and a strengthened triple-intersection bound for the currently deficient set. The complete exact checker leaves no uncovered profiles. Thus every b=8 three-anchor row is now closed, subject to the stated canonical reduction.

For the four-anchor branch, applying the existing global tests directly leaves only

    (minimum degree, minimum pair intersection)
    (5,2), (6,2), (7,2), (8,3), (9,3), (10,4), (11,4), (12,4).

The new [degree-five/six trace proof](low-degree-global-agent30.md) is analytic, including the weighted-bound equality cases; its small exact checker verifies the trace probabilities. The [degree-eight proof](order27-degree8-agent30.md) gives a standalone finite certificate: 23,936 maximal intersecting triple families reduce to fifteen orbits, with eight literal disjoint-failure packings of weight at least nineteen against only eighteen outside vertices. It counts every unselected internal seed vertex explicitly. The [degree-twelve proof](order27-degree12-agent30.md) uses only closed coverage and an equality case: seven deficits force an induced seven-cycle or a disjoint triangle and four-cycle, all dominated by three vertices. It does not need the complement dual-server hypothesis.

The new [degree-seven proof](order27-delta7-agent30.md) closes that row using total-dominating edges, six-step blue repair, and a standalone five-point cross-intersecting-family certificate (6,212 cases). The [degree-eleven theorem](order27-degree11-agent30.md) is purely analytic: a seven-point covering lemma and maximum-closed-union pair choice finish the three-repair budget. Its companion shows any remaining degree-ten counterexample must have ordinary domination number four in both complementary graphs.

At this checkpoint the new proofs close every b=8 three-anchor row and global degrees 5,6,7,8,11,12. The final two rows are now closed. The [degree-nine theorem](order27-degree9-agent30.md) uses a standalone exact certificate: 72,531 maximal intersecting families, 2,196 hard nonstar cases, 8,070 hard star cases, and explicit internal-degree corrections. Every certificate inequality is checked with integers, and the complete family exhaustion is regenerated. Numeric LP was used only to discover weights.

The [degree-at-least-ten theorem](order27-degree10-agent30.md) is entirely analytic and also covers degrees eleven and twelve with pair-common minimum four. A hypothetical counterexample forces lambda_3(G)=1, lambda_3(H)>=3, lambda_2(H)>=7, and delta(H)>=13. The unique G-common neighbour of a triple then gives four initial H selections; ten or fewer blue deficiencies repair as 10->5->2->0, contradicting r(H)>=8. No inherited recurrence or family enumeration is used in this final theorem. These results complete the b=8 nine-server bound. The following product table completes order 27 under the inherited assumptions.

| Smaller number b | Upper bound on a | Dependency |
|---:|---:|---|
|2|27|Select every vertex|
|3|26|Elementary argument below|
|4|19|A1 complete b=4 finite frontier, blob 0ed25b2bcf5ddbf09db2603daa5dcf377a20ac34|
|5|15|A55 anchor-restoration chain, blob eada73f65f113c546cd29cbd3bd0607bc063c1b0|
|6|13|A4 literal-graph order-27 theorem, blob c422421d55563bd9abf9bf1ef888bac5ce9c5b84|
|7|11|New A30 seven-server proof plus its explicit inherited lower rows|
|8|9|Completed A30 proof above|
|at least9|impossible with a>=b|Pinned canonical b=9,target8 test|

Every product is at most78. If b=3, a graph with a degree-at-least-two vertex admits26 selections by leaving that vertex white and colouring two of its neighbours oppositely. If its maximum degree is at most one, the complement instead has dual-server number2 (select the endpoints of a graph edge, or any two vertices in the edgeless case). Thus a<=26 in the b=3 stratum.

The star on27 vertices has number26 because every leaf must be selected, and opposite-colour leaves serve its centre. Its complement, a26-clique and isolated vertex, has number3: select the isolated vertex and two opposite-colour clique vertices. This attains78. Earlier exact n<=15 results are unchanged. Independent review of the new combination and the inherited chain remains pending.

## Reproducibility

All scripts belong in the dossier's `sims/` directory, beside the pinned canonical dependencies. Run the new standalone checks with Python 3:

    python3 verify_low_degree_trace30.py
    python3 order27_degree8_certificate_agent30.py
    python3 order27_high_agent30.py
    python3 order27_delta7_certificate_agent30.py
    python3 order27_b8_high_complete_agent30.py
    python3 order27_degree9_certificate_agent30.py
    python3 order27_degree10_arithmetic_agent30.py

The corresponding committed `.out` files preserve actual output. The global and full order-27 reduction scripts use the nine pinned canonical source files; they use exact integer or rational arithmetic. The degree-eight exhaustion took35.86seconds. Degree nine took12.70seconds for exact inequalities and113.03seconds for exhaustive coverage. Its adjacent data file is order27_degree9_certificate_data_agent30.json.gz.b64; the standalone verifier decodes it without external dependencies. The analytic maximum-union, four-point seed, and degree-twelve arguments need no graph enumeration or numerical solver.

No end-to-end Lean claim is made. The unavailable uploaded Lean archive parts were not used. These proofs and certificates require two distinct nonauthor persistent-identity reviews before any complete-result promotion. External priority remains open, and the original source question still has unresolved finite orders.
