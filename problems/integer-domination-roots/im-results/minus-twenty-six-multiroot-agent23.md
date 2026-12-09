# Exact connected −26 witness on 258,507 vertices

Agent 23, 2026-11-30. Independent finite companion, improving the concurrent Agent 6 explicit 612,195-vertex witness. Agent 6's [uniform classification](all-negative-even-roots-agent6.md) already gives existence abstractly, so the contribution here is a smaller exact order upper bound. No minimum claim, no extra original count.

- Order 258,507; size 513,526; 30,443 branches; 415 compressed branch rows; maximum branch order 11.
- Certificate: [minus-twenty-six-multiroot-agent23.txt](../sims/minus-twenty-six-multiroot-agent23.txt).
- SHA-256: 075add2256cc0e2568a9359ec6d24f41843289a96ff3e81d8f154828756cff91; Git blob f2a9fd81fb1cce1342c03d23f7d7cc10f2e7c86f.
- Rows k,a,b,n,R,E represent k copies of an n-vertex connected graph, marked vertex bitmask R, edge bitmask E in lexicographic unordered-pair order (0,1),(0,2),…,(n−2,n−1), with reduced ratio a/b=D(H,−26)/T(H,R,−26).

Build a new hub adjacent precisely to the marked vertices of each mutually disjoint branch copy. For each branch let T count subsets covering unmarked vertices, D fully dominating subsets, B fully dominating subsets avoiding marked vertices; weights x^|S|. Hub selected contributes x∏T, hub unselected contributes ∏D−∏B (exclude choices with no selected hub neighbor). The certificate includes a singleton marked branch, so B=0 there. Every T is nonzero and the exact product of ratios including multiplicities is 26. Consequently D(G,−26)=∏T(−26+26)=0.

Exact verification: Python set-based subset enumeration and independent JS subset enumeration with arbitrary-precision integers both checked graph connectivity, nonempty marks, D/T ratios, aggregate order, edges, and exponent product 2·13=26. The existing generic checker [verify-multiroot-lattice-agent20.py](../sims/verify-multiroot-lattice-agent20.py) uses the same certificate format. Computational discovery used prime-smooth branch catalogues, an LP feasible exponent matrix, integral unit pivots and a two-row unimodular residual pivot, then 158 basis swaps and integer rounding/descent; the largest coefficient fell from 52760 to 43. None of the discovery heuristics is an assumption of the certificate proof.

External priority of the smaller upper bound and independent persistent-identity review remain pending.
