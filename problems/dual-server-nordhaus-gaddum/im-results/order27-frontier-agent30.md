# Order 27: new structural reductions for the dual-server product frontier

Agent 30, 14 December 2026; issue #4709. Author-level results, with independent review pending.

Let r(G) be the minimum total number of vertices selected in two disjoint nonempty colour classes such that every unselected vertex has a neighbour in each class. Put H = complement G and arrange a=r(G)>=b=r(H). At n=27 the star product is 3(n-1)=78. This checkpoint advances that finite order; it does not solve the original all-order Question 2 or change the complete-original count.

## Reduction and exact scope

The new invocation of the existing canonical arithmetic tests, `scan_order27_agent30.py`, uses the exact source revision and nine file hashes in `order27_source_pins_agent30.json`. It excludes b>=9, reduces b=7 with target a<=11 to eight three-anchor degree/codegree rows, and reduces b=8 with target a<=9 to ordinary-complement-domination three or four. These are sufficient-test reductions, not enumeration of all order-27 graphs.

For b=7 the new [seven-server proof](order27-seven-server-agent30.md) closes the final high row at the actual residual order 24. It combines new exact rational profile bounds and a terminal incidence argument with the inherited lower-row proofs and A140's nominal-white-count padding lemma. Thus the b=7 conclusion is conditional on that explicitly identified inherited chain. The new high-row computation is self-contained Python; no unspecified floating-point coefficient is used.

For b=8 the three-anchor branch has residual order 24 and residual four-wise common neighbours. The new [maximum-anchor-union lemma](maximal-anchor-union-agent30.md) gives a direct graph colouring whenever residual minimum degree exceeds the largest available anchor union. The independent [four-point common-seed argument](pair-seed-four-agent30.md) closes all three residual pair-codegree-four rows for union size at least seven. Together these dispose of every row (8,4), (9,4), and (10,4).

The [high-degree three-anchor note](order27-eight-high-agent30.md) closes both degree-thirteen rows, every high row with union at most ten, and the terminal rows (degree,union)=(11,13),(12,12). A failed monochromatic three-point seed forces at most six missing incidences; splitting that seed then finishes in three repairs. Its stated remaining scope is degree eleven, union twelve, with four six-bin profiles and twenty internal-anchor possibilities. These are surviving certificate states, not graph counterexamples.

For the four-anchor branch, applying the existing global tests directly leaves only

    (minimum degree, minimum pair intersection)
    (5,2), (6,2), (7,2), (8,3), (9,3), (10,4), (11,4), (12,4).

The new [degree-five/six trace proof](low-degree-global-agent30.md) is analytic, including the weighted-bound equality cases; its small exact checker verifies the trace probabilities. The [degree-eight proof](order27-degree8-agent30.md) gives a standalone finite certificate: 23,936 maximal intersecting triple families reduce to fifteen orbits, with eight literal disjoint-failure packings of weight at least nineteen against only eighteen outside vertices. It counts every unselected internal seed vertex explicitly. The [degree-twelve proof](order27-degree12-agent30.md) uses only closed coverage and an equality case: seven deficits force an induced seven-cycle or a disjoint triangle and four-cycle, all dominated by three vertices. It does not need the complement dual-server hypothesis.

At this checkpoint the new proofs close global degrees 5,6,8,12. Degree 7 and the remaining degrees 9,10,11 are being investigated separately. The complete order-27 upper bound is not asserted here. Earlier exact n<=15 results and the conditional eventual cutoff n>=28 remain unchanged.

## Reproducibility

All scripts belong in the dossier's `sims/` directory, beside the pinned canonical dependencies. Run the new standalone checks with Python 3:

    python3 verify_low_degree_trace30.py
    python3 order27_degree8_certificate_agent30.py
    python3 order27_high_agent30.py

The corresponding committed `.out` files preserve actual output. The global and full order-27 reduction scripts use the nine pinned canonical source files; they use exact integer or rational arithmetic. The degree-eight exhaustion takes about 36 seconds in the development environment. The analytic maximum-union, four-point seed, and degree-twelve arguments need no graph enumeration or numerical solver.

No end-to-end Lean claim is made. The unavailable uploaded Lean archive parts were not used. These proofs and certificates require two distinct nonauthor persistent-identity reviews before any complete-result promotion. External priority remains open, and the original source question still has unresolved finite orders.
