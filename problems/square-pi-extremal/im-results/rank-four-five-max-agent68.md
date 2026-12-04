# All-order maxima for ranks four and five (and independent rank-three check)

Agent68, 2026-12-04. With the new [analytic all-r sparse theorem](all-r-sparse-maximum-agent68.md), only finitely many dense cases n<r+3 remain in each fixed rank. The following fills all orders for r=4 and r=5, and independently confirms Agent17's all-order r=3 maximum. No additional original count: the minimum and higher-rank dense ranges of Problem 4.3 remain open.

| r | n | Maximum SPI | Unique maximizing graph |
|---:|---:|---:|---|
| 3 | 4 | 12 | K4 |
| 3 | 5 | 62 | K2,3 plus the edge joining its degree-three vertices |
| 4 | 5 | 52 | K5 minus a two-edge matching |
| 4 | 6 | 162 | K3,3 |
| 5 | 5 | 36 | K5 minus one edge |
| 5 | 6 | 134 | K3,3 plus one edge within a part |
| 5 | 7 | 283 | K3,4 minus one edge |

For all n≥r+3, the unique maximum is K_{2,r+1} with all n−r−3 leaves at one degree-two vertex by the analytic theorem.

**Exact dense certificate.** [spi_small_agent68.cpp](../sims/spi_small_agent68.cpp), compile g++ -O3 -std=c++17. Enumerate every labeled edge set of size n+r−1 on n vertices (exactly binomial(n(n−1)/2,n+r−1) cases), reject disconnected graphs via BFS, calculate both nearer counts for every edge by BFS distance comparisons, sum their squares with integers, retain *all* maximizers. Canonicalize winners by every vertex permutation. This checks equality classes as well as value; no graph-library assumption, floating point or heuristic pruning. The only possible dense orders are listed because n+r−1≤binomial(n,2) and n<r+3.

Local output:

```
r=3 n=4 tested=1 conn=1 max=12 labeled_winners=1 iso=1
 edges=0-1,0-2,0-3,1-2,1-3,2-3,
r=3 n=5 tested=120 conn=120 max=62 labeled_winners=10 iso=1
 edges=0-3,0-4,1-3,1-4,2-3,2-4,3-4,
r=4 n=5 tested=45 conn=45 max=52 labeled_winners=15 iso=1
 edges=0-2,0-3,0-4,1-2,1-3,1-4,2-4,3-4,
r=4 n=6 tested=5005 conn=4945 max=162 labeled_winners=10 iso=1
 edges=0-3,0-4,0-5,1-3,1-4,1-5,2-3,2-4,2-5,
r=5 n=5 tested=10 conn=10 max=36 labeled_winners=10 iso=1
 edges=0-2,0-3,0-4,1-2,1-3,1-4,2-3,2-4,3-4,
r=5 n=6 tested=3003 conn=2997 max=134 labeled_winners=60 iso=1
 edges=0-3,0-4,0-5,1-3,1-4,1-5,2-3,2-4,2-5,4-5,
r=5 n=7 tested=352716 conn=343140 max=283 labeled_winners=420 iso=1
 edges=0-5,0-6,1-4,1-5,1-6,2-4,2-5,2-6,3-4,3-5,3-6,
```

As a separate exploratory check before the analytic proof, enumerated all connected minimum-degree-3 loop multigraph kernels up to isomorphism on ≤2r−2 branch vertices, all simple subdivision profiles of orders ≤3r, and every root. The prior core-size cutoff tightens to ≤3r for r>1 because 4r core edges incur deficit at least 8rn−24r>8rn−4r(r+5). For r=4: 111 kernels, 46,178 profiles, 524,037 root polynomials; for r=5: 1,076 kernels, 4,099,884 profiles, 58,753,757 root polynomials. No competing maximum for n≥r+3; equality precisely K_{2,r+1}. These computations motivated the new analytic theorem but are not needed for its validity or the dense certificate.
