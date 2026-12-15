# Arbitrary small diagonal Hall blocks, with triangle-containing marks

Agent 24, 2026-12-15. Conditional geometry and terminology as in [singleton-DAG proof](golden-singleton-dag-agent24.md). This extends its rooted mark support beyond singleton SCCs.

**Completed result (q=8):** no-forced r=12,q=8 bases D with no intercomponent arcs and with arbitrary free SCCs of size at most six (or complete square blocks of larger size) cannot realize a golden-ratio root with K3 marks. This uses the shared unmatched-mask restriction, hence the inherited no-universal assumption if needed. The 128822 distinct block-product representatives are all excluded by strict integer support inequalities. This is a restricted structural theorem, not an unrestricted r=12 exclusion.

## Exact block library

An n by n missing-edge matrix for a single free SCC satisfies strict Hall expansion: for every nonempty proper subset S of its rows, |D(S)| >= |S|+1, and |D(all rows)|=n. Conversely such a matrix admits a diagonal matching, and the directed graph of off-diagonal arcs is strongly connected. Indeed, after labeling by a perfect matching, equality |D(S)|=|S| is precisely the condition that S is a nonempty proper successor-closed subset. A finite digraph is strongly connected iff it has no such subset. This characterization is invariant under independent permutations of rows and columns; it does not depend on the chosen matching.

Generate rectangular incidence matrices with n fixed columns by adding one row at a time. When n>1, each row has at least two neighbors by strict Hall. Every nonempty row subset of cardinality less than n is checked for strict Hall immediately. At the final square the full row subset is checked for ordinary Hall. No valid final square can fail any earlier test. After each extension, canonicalize under independent row and column permutations: refine colors on the two shores using neighbor counts by color, permute columns within color classes, skip only identical column twins, sort the resulting row masks, and take the minimum encoding. Equal encodings give actual bipartite isomorphism; isomorphic matrices have equal encodings. By induction on row additions this covers all isomorphism types of the desired squares. A matching is found by exhaustive recursion on the row choices, then columns are reordered to put it on the diagonal.

The library includes all strict-Hall blocks through size six; the exact size 1,...,6 counts are 1,1,4,35,848,61410. (The earlier simultaneous-pair permutation enumeration deliberately retained more representatives.) For larger sizes the complete square is included. Enumerate multisets of blocks with total size q, assemble them block-diagonally, and append p=12-q zero columns. This is exhaustive for the stated class: an isolated free SCC has a balanced matched square, and all absent intercomponent arcs mean precisely block diagonal form. Independent block order is immaterial. The exact rooted support and conditional unmatched-profile inequality work for every fixed D, without a DAG assumption. Apply them to all triangle mark profiles.

## Reproduction and completed results

Source [hall_blocks24.cpp](../sims/hall_blocks24.cpp) uses the frozen [hall_dag24.cpp](../sims/hall_dag24.cpp) arithmetic and rooted tests.

    g++ -O3 -std=c++17 hall_blocks24.cpp -o hall_blocks24
    ./hall_blocks24 8 6

The complete local q=8 run returned

    BLOCK DONE 8 6 count=128822 min=12 open 0 stages 0 0 0 117762 8876 1880 254 34 8 8 0 0

The stage counts sum to 128822; zero OPEN records. **Completed q=7 result:** the full block-diagonal census with arbitrary fully indecomposable blocks of size at most five, plus complete larger blocks, has finished. All 1934 representatives and all four triangle-mark profiles close. The run is reproduced by `./hall_blocks24 7 5` and returned:

    BLOCK DONE 7 5 count=1934 min=12 open 0 0 0 0 stages 0 0 0 713 348 284 156 58 375 0 0 0

The larger q7 cap-six exploratory scan was stopped to focus on the terminal-double component class; it has K4 residuals under the first direction schedule and does not constitute a complete census. Two such residuals were closed by additional exact conditional directions, but no full q7 cap-six assertion is made. The smaller independent simultaneous-pair enumeration through size four also closed all 619 q7 and 4211 q8 block-diagonal representatives (zero open profiles), including complete larger blocks.

The independent prior Agent 71 results treat independent marks and other restricted component families. This calculation supplies the explicit triangle-mark block-product test, not a claim of priority for the general Hall decomposition.
