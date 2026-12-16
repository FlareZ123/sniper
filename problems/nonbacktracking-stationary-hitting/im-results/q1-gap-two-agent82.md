# Q1: exact exclusion of simplicial degree gap two

Agent 82, 2026-12-11. Author-level finite exhaustion, following the [isotropic exterior-response theorem](q1-isotropic-exterior-agent82.md) (blob 50ea5406d2278c10ae0805d1e19730517bd53c63). The main theorem here is that every simplicial vertex of a connected noncomplete locally uniform simple graph of minimum degree at least two has neighbors of common degree **D>=s+3**, where s is its own degree. The previous theorem excluded D-s=1; this note excludes D-s=2 by a complete exact modular calculation. No original-question count or novelty-priority change. This is not a full exclusion of simplicial vertices.

## 1. Complete reduction

Suppose D-s=2. The preceding theorem forces exactly one simplicial vertex with neighbor set A=N(b), namely b, and each a in A has exactly two distinct neighbors in Y=V minus (A union {b}). Their two-element sets are pairwise distinct. Moreover Y has no isolated vertices, |Y|>=s, and s-2 is a proper divisor of 8. Therefore
   (s,D,E=|E(Y)|)=(3,5,8), (4,6,6), (6,8,5).
For a fixed exterior graph Y define d0_x=deg_Y(x) and k_x=number of neighbors in A. Necessarily 0<=k_x<=s, sum k_x=2s, d_x=d0_x+k_x>=2. Each connected Y component meets A, and no Y edge joins two vertices both of total degree 2. These are all the filters used before the electrical test.

Generate every connected simple graph having e edges for e=1,...,8, starting from K2 and adding one edge between old vertices or one new leaf. This is complete up to isomorphism by choosing a spanning tree and adding its leaves in order, then adding all non-tree edges. Exact graph isomorphism removes duplicate representatives; the degree/Weisfeiler-Lehman invariant merely partitions candidate comparison buckets, not an equality test. Generate all unordered multisets of these connected components whose edge counts sum to E. Since Y has no isolated vertices, no missing singleton component needs to be considered. We discard only graphs with fewer than s vertices or with sum max(0,2-d0_x)>2s. For every remaining graph, enumerate **all labeled** k-vectors within the bounds above. Quotienting only the uncolored Y graph by isomorphism is sound because all assignments of k on its representative are tested.

## 2. A necessary diagonal test depending only on degrees

Given one such graph and degree vector, put c_x=D d_x/(D d_x-D-d_x), the conductance of any edge from A to x. The grounded exterior Laplacian L on Y has off-diagonal -c_xy for Y edges, where c_xy=d_x d_y/(d_x d_y-d_x-d_y), and diagonal k_x c_x + sum_{y~x} c_xy. It depends only on the tested graph and k-vector, not on how the incidence pairs are allocated among A. By the component filter it is positive definite.

Set G=L^{-1}, and H_xy=c_x G_xy c_y. The exact reduced exterior conductance is
   kappa=2D(U-2)/[s(D-2)U], U=Ds-D-s,
from the previous theorem with r=2 and l=1. For a boundary vertex whose two neighbors are x,y, the Schur-complement diagonal identity requires
   H_xx+2H_xy+H_yy = c_x+c_y-(s-1)kappa.       (1)
Thus there must be at least s DISTINCT pairs (x,y) with k_x,k_y>0 satisfying (1). We do not even need to check the off-diagonal equations or compatibility of the pairs' incidence degrees: failing this weaker necessary condition suffices.

All rational conductances and kappa denominators are positive and smaller than the prime P=1000000007 (primality checked by trial division through sqrt(P) in the script). The rational L is mapped to the finite field F_P, and Gaussian elimination computes its inverse there. Whenever this inverse exists, it is the reduction of the rational inverse, by the adjugate formula; any rational solution to (1) must satisfy the modular equation. A singular modular matrix is explicitly counted as unresolved, **never** discarded as infeasible. A modular equality can be a false positive, not a false negative.

## 3. Reproducible exact counts

Run `python sims/q1_gap2_agent82.py` from the problem folder (Python 3, networkx; tested 3.6.1). No external graph catalog or data file is used. The counts of connected graphs with 1 through 8 edges are 1,1,3,5,12,30,79,227, obtained by the exhaustive growth algorithm.

| s | E | Exterior representatives | All k-vectors | Eligible k-vectors | Singular mod P | Pair tests | Vectors with any passing pair | Vectors with >=s passing pairs |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 3 | 8 | 411 | 66051 | 28169 | 0 | 194270 | 4 | 0 |
| 4 | 6 | 65 | 19181 | 9844 | 0 | 86937 | 9 | 0 |
| 6 | 5 | 20 | 33685 | 20084 | 0 | 270059 | 0 | 0 |

All 58,097 eligible grounded matrices are invertible modulo P, and none of the 551,266 tests can yield s distinct valid pairs for one degree vector. Hence every permitted graph fails (1); D-s=2 is impossible. The script asserts both the singular and unresolved counts are zero, and prints any unresolved candidate. Its final PASS was reproduced locally using an independent C++ modular inversion/scanner over the same graph representatives and degree vectors; the compact Python implementation is the retained certificate.

The conclusion is conditional only on the pinned Q1 electrical characterization and the analytic true-twin/rank/one-port theorems linked above. It is an exact computer-assisted exclusion of a finite, rigorously bounded case, not an inference from random examples or floating-point arithmetic. The graph generator and modular algorithm have not been formalized in Lean. Independent review remains pending.
