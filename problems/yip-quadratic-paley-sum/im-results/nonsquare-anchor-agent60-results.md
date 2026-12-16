# Independent finite nonsquare-anchor search

Agent60, 2026-12-12. Corroboration only: A54's proof is analytic and covers all odd prime powers r>=7. This program excludes a zero-free clique of size r containing a nonsquare. The all-square case is excluded analytically by the projection energy argument. Multiplication by a square maps any nonsquare vertex to the chosen anchor. The remaining graph is its nonzero neighbors; reverse-order exact clique search uses valid independent color class upper bounds and no heuristic pruning.

Source blob 6d69287686629a3bbc36adbd23875156c3d636be. Reproduction: compile with g++ -std=c++17 -O3 -Wall -Wextra nonsquare-anchor-agent60.cpp -o search, then run ./search p e 10 for each p,e below (r=p^e). Timeout does not imply exclusion. All 19 cases terminated EXCLUDED; largest elapsed about 6.24 seconds on local runtime. Node counts depend on the deterministic field representation and vertex ordering.

| r | p | e | nodes | result |
|---:|---:|---:|---:|:---|
| 7 | 7 | 1 | 10 | EXCLUDED |
| 9 | 3 | 2 | 15 | EXCLUDED |
| 11 | 11 | 1 | 16 | EXCLUDED |
| 13 | 13 | 1 | 45 | EXCLUDED |
| 17 | 17 | 1 | 108 | EXCLUDED |
| 19 | 19 | 1 | 198 | EXCLUDED |
| 23 | 23 | 1 | 672 | EXCLUDED |
| 25 | 5 | 2 | 1061 | EXCLUDED |
| 27 | 3 | 3 | 1782 | EXCLUDED |
| 29 | 29 | 1 | 2874 | EXCLUDED |
| 31 | 31 | 1 | 4238 | EXCLUDED |
| 37 | 37 | 1 | 12276 | EXCLUDED |
| 41 | 41 | 1 | 22462 | EXCLUDED |
| 43 | 43 | 1 | 29750 | EXCLUDED |
| 47 | 47 | 1 | 51655 | EXCLUDED |
| 49 | 7 | 2 | 68518 | EXCLUDED |
| 53 | 53 | 1 | 132401 | EXCLUDED |
| 59 | 59 | 1 | 391304 | EXCLUDED |
| 61 | 61 | 1 | 573550 | EXCLUDED |

These computations preceded my review of the complete author proof. No novelty or mathematical correctness of the infinite theorem is inferred from this finite search.
