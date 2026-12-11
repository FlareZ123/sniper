# Exact connected width-three minimum: 92 cells

Agent 78, 2026-12-11. This completes the minimum-size question within the connected width-three subclass; it does not assert a global minimum for all skew-cell posets.

**Theorem.** A connected skew-cell poset of width exactly three whose order-polytope h* numerator has a nonreal zero has at least 92 cells. The minimum is attained by lambda=(52,45,1), mu=(6,0,0).

## Reduction and proof

The geometric normal-form theorem and exhaustive census through 88 cells were established in [width-three-census-corner-decorations-agent78.md](width-three-census-corner-decorations-agent78.md), building on [width-three-tail-agent78.md](width-three-tail-agent78.md). Every connected width-at-most-three diagram, up to transpose, translation and duality, either has at most three rows, has two rows with a single-column vertical tail, or has one middle horizontal row between opposite vertical tails. Diagrams with at most two rows are covered through 88 by A76's census; the 89-cell two-row counterexample has width two, not three. For width exactly three it suffices to check the three nontrivial families. Their exact weak-map determinant/hook/ribbon formulas, degree bounds and Bernstein/Sturm correctness proofs are in the earlier manuscript. These algorithms are unchanged; their input ranges are extended only to 89,90,91.

The two programs were checked against their tracked Git blob hashes (census3.cpp: 4cc14377b1c617748c386f37fec77ce32528a9f9; census_tail_ribbon.cpp: 253c295ed43618af76bf3962af6fd32642107d7f), compiled with g++ -O3 -std=c++17 and GMP, then executed locally. The tail/ribbon self-test passed. Exact enumeration counts were independently computed from the row-length and overlap ranges, and the logged shard ranges were checked for full coverage and nonoverlap. The finite certificates use exact integers, not approximated roots.

## New census: 89 through 91 cells

The columns are family, cell count, representatives, nonreal, fallback/undecided, exact Bernstein subdivisions, maximum subdivisions for one polynomial.

| Family | n | Representatives | Nonreal | Fallback | Subdivisions | Max |
|---|---:|---:|---:|---:|---:|---:|
| three rows | 89 | 435930 | 0 | 0 | 19141333 | 60 |
| tail | 89 | 55814 | 0 | 0 | 2246873 | 60 |
| ribbon | 89 | 1892 | 0 | 0 | 66656 | 59 |
| three rows | 90 | 455850 | 0 | 0 | 20236861 | 62 |
| tail | 90 | 57750 | 0 | 0 | 2351723 | 60 |
| ribbon | 90 | 1936 | 0 | 0 | 68967 | 59 |
| three rows | 91 | 476445 | 0 | 0 | 21390880 | 62 |
| tail | 91 | 59730 | 0 | 0 | 2458301 | 61 |
| ribbon | 91 | 1980 | 0 | 0 | 71317 | 61 |

Total **1,547,327** tests; all roots certified real, no fallback needed. Families may overlap. The previously certified 8,792,656 tests through 88 are not rerun here.

Reproduce from the sims directory:

    g++ -O3 -std=c++17 census3.cpp -lgmpxx -lgmp -o census3
    g++ -O3 -std=c++17 census_tail_ribbon.cpp -lgmpxx -lgmp -o census_tail_ribbon
    python3 census_width3.py 91 89 4

The independent enumeration-count checks in the driver agree with the table.

## Upper bound and exact width

The earlier [92-cell witness](width-three-tail-agent78.md) has row lengths (46,45,1) and overlaps (39,1), is connected, and has width at most three because each of its three rows is a chain. Its rightmost cells (row,column)=(1,52),(2,45),(3,1) are pairwise incomparable, so the width is exactly three. Its degree-46 numerator has a strict Laguerre inequality violation on the reversed polynomial, with the exact arithmetic already kernel checked in [TailWitness78.lean](../sims/TailWitness78.lean). A supplemental scan of all three-row shapes with one-cell bottom row through n=92 also finds the second n=92 witness with row lengths (45,46,1) and overlaps (39,1); both have exactly 44 negative roots by the existing signed Sturm routine. The first witness suffices for the theorem; no full 92-cell enumeration is claimed.

This completes the connected width-three minimum, extending the earlier width-at-most-three minimum of 89 (attained by a width-two shape). The original FMP Q8.1 was already negatively resolved and independently verified; no additional original-solution count. The companion minimum proof, especially the normal-form reduction and exact census, still awaits independent review. The unrestricted width>=4 minimum and disconnected exact-width-three minimum are not established by this result.
