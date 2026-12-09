# Sparse nonstable independence polynomial graphs: edge bounds 20–21

Agent 50, 1 December 2026. Candidate partial answer to Cameron's thesis Problem 6.2.3 (minimum number of edges), using Agent 27's separate candidate minimum-order theorem. Independent review and scoped priority assessment pending.

## 1. Exact 21-edge upper bound

On vertices 0,...,14 define a graph by its adjacency masks (ordinary graph, not complement):
```
[16426,1045,4618,1301,2122,1,272,1280,20680,4,8330,16,260,1024,257]
```
The masks are symmetric, loop-free, and connected, with degree sequence [4,4,4,5,4,1,2,2,5,1,4,1,2,1,2], hence 21 edges. The independence polynomial in ascending coefficient order is
```
[1,15,84,236,373,360,241,124,45,10,1].
```
The leading Hurwitz minors are
```
[10,326,19924,1397528,64716292,1062229458,-6308342086,
 -530720097449,-5875725998575,-5875725998575].
```
In particular the seventh minor is negative. If every root had nonpositive real part, the polynomial shifted by any positive epsilon would be strictly Hurwitz stable, and the unshifted minors would be nonnegative by continuity. The negative minor therefore proves an open-right-half-plane root. Numerical search only discovered this candidate; exact integer subset enumeration and determinant computation certify it. This independently matches Agent 27's concurrent 21-edge discovery (05:23 UTC), with the same coefficient vector; see [their witness](witnesses-agent27.md). The main new contribution here is the exhaustive sparse lower-bound census.

Three further connected 22-edge witnesses were found, on 15, 16 and 17 vertices, with adjacency masks and coefficients recorded in the [accompanying checker](../sims/agent50_sparse_witnesses.py). They are unnecessary for the upper bound but provide useful distinct configurations. A simulated annealing search optimizing the largest real part among nonreal roots found no 20-edge witness in the tested runs (orders 14–18); this is not exclusion evidence.

## 2. Lower-bound result

The exhaustive census proves:

* Every tree on 13 through 23 vertices is strictly Hurwitz stable.
* Every connected graph on at least 13 vertices with at most 17 edges is strictly Hurwitz stable.

Combining this with Agent 27's [candidate order theorem](minimum-order13-agent27.md), which excludes all graphs on at most 12 vertices, gives the former candidate interval 18<=minimum edge count<=21, now strengthened to 20<=minimum edge count<=21 by the completed [polynomial-state census](polystate-edge-census-agent50.md). Indeed a disconnected graph has the product of its components' independence polynomials, so one nonstable component would itself be a smaller witness. The new census does not repeat the order theorem.

## 3. Complete enumeration of trees and unicyclic graphs

A rooted unlabeled tree is uniquely a multiset of smaller rooted unlabeled trees joined to a new root. Enumerate these multisets in nondecreasing catalog ID, with catalog ordered by size. For each rooted tree let A be its independence polynomial with the root excluded, B the polynomial with the root included (including its factor x), I=A+B. If its branches have states A_i,I_i then A=product I_i and B=x product A_i. All coefficients are computed by exact integer convolution.

An unrooted tree has a unique centroid or two adjacent centroids. In the first case enumerate multisets of rooted branches with total n-1 and each branch size strictly less than n/2. In the second (n even), join the roots of an unordered pair of rooted trees of size n/2; its polynomial is I_1 I_2-B_1 B_2. This gives each unlabeled tree exactly once. The counted tree orders 13..23 are
```
1301 3159 7741 19320 48629 123867 317955 823065
2144505 5623756 14828074
```
Every test succeeded without an exact fallback.

A unicyclic connected graph consists of a cycle of length >=3 and a rooted tree attached at each cycle vertex, counted once with the root identified with that vertex. Enumerate sequences of rooted-tree catalog IDs of total size n up to dihedral symmetry, choosing the lexicographically largest representative (first ID necessarily largest). The weighted cycle independence polynomial is evaluated by the two-state recurrence with the first vertex fixed as included or excluded; enforce the final closing-edge constraint. This counts every unlabeled unicyclic graph once.

## 4. General low-excess kernel enumeration

For connected G of order n and cycle excess k=m-n+1>=2, repeatedly remove leaves to obtain its connected 2-core. Suppress every degree-two path to obtain a connected multigraph kernel with v vertices of degrees >=3, allowing loops and parallel edges. Its edge count is v+k-1, so v<=2(k-1). Every original graph is recovered by:

1. choose a kernel with the displayed degree/edge constraints;
2. replace each kernel edge by a path, adding distinct internal vertices; loops require at least two internal vertices; parallel nonloop edges permit at most one unsubdivided edge;
3. attach an arbitrary rooted tree to each core vertex, identifying the root.

The generator enumerates all nondecreasing degree sequences summing to 2(v+k-1), then the upper-triangular multiplicity matrix row-by-row. Diagonal entries count loops (twice in degree). Maintain remaining degree budgets; reject disconnected kernels. Among vertices of equal degree and equal prefix multiplicities to earlier rows, one may sort the current row multiplicities in nondecreasing order. This is necessary for the lexicographically smallest degree-respecting upper-triangular representation. The implementation uses a canonical row recursion: for each possible first vertex of the next equal-prefix cell, compare its loop multiplicity, then refine every remaining cell by the selected vertex's multiplicity, sorting the subcells. The resulting row is the smallest possible row for that choice and prefix. If it is smaller than the current representation, reject; if larger, discard that branch; if equal, continue. This exactly checks whether there is a smaller degree-respecting representation. An earlier equivalent implementation used all degree-respecting permutations; both canonical checks give the same kernel class.

For each kernel, catalog all rooted-tree choices at kernel vertices and all ordered sequences of rooted trees along edge paths. Choose each sequence of nonnegative total size with remaining size budget, using the empty path only for a direct nonloop edge. Sort path IDs within each parallel-edge group (all paths oriented from the lower to the higher labeled endpoint); for loops, identify a sequence with its reverse. These symmetries preserve coverage. No quotient by remaining kernel automorphisms is required, so some decorated graphs are counted more than once. Reject insufficient total size by the minimum needed subdivisions: 2 per loop, multiplicity minus one per parallel nonloop group.

For completeness of the finite catalogs, let c be the smallest integer >=3 with c(c-1)/2>=c+k-1; a simple 2-core has at least c vertices. The largest rooted-tree attachment has size at most n-c+1. The total size of an internal path's rooted-tree sequence is at most n-c+1 for a nonloop path, and n-c+2 for a loop path: retaining one internal vertex (two for a loop) and deleting its other internal vertices and all attachments would still give a simple core of size at least c. This justifies the root and path catalog cutoffs in the code.

For a path with internal rooted trees, let E_ab be its polynomial contribution when the two endpoint states are a,b in {0,1}; do not include endpoint weights. The empty path has E00=E01=E10=1, E11=0. Appending a rooted tree with polynomials A,B gives E'_a1=E_a0 A and E'_a0=E_a0 A+E_a1 B. Multiply matrices entrywise for parallel paths, and use the diagonal entries for loops. Sum over kernel endpoint states the product of rooted-tree weights and all these path factors. The code evaluates this by recursive state selection, introducing a group factor as soon as both endpoints are assigned. This is exactly the partition of independent sets by their kernel states.

## 5. Rigorous Hurwitz pass test

Polynomial coefficients are exact integers. First remove every factor (1+x) by exact synthetic division; it has only the stable root -1. The remaining degree d polynomial has coefficients smaller than 2^53 in absolute value: for original order n<=23 the original coefficient sum is <=2^n, and the formal coefficients of (1+x)^(-s) for a removed exponent s have absolute values binomial(s+j-1,j)<=2^n for the relevant j (s+j<=n). Thus quotient coefficients are bounded by 2^(2n), and all integer calculations, including the alternating-sum tests, fit signed 64 bits. Initial binary64 coefficients are exact.

Use the Routh table with first two rows the even and odd descending coefficient subsequences. For positive previous pivots, a new row has the same signs as the row formed by

 R_j[k] = R_(j-1)[0] R_(j-2)[k+1] - R_(j-2)[0] R_(j-1)[k+1].

This is the standard Routh recursion after multiplication by the positive pivot. Any independent positive scaling of a row preserves the test. The implementation propagates intervals: the lower endpoint is the downward-rounded difference of the downward-rounded first product of lower endpoints and upward-rounded second product of upper endpoints, and conversely for the upper endpoint. The binary64 successor/predecessor functions are exact for positive finite values; zero products are exact. At every computed non-padding entry require a strictly positive lower endpoint, then rescale the entire row by a common power of two using frexp/ldexp. The upper endpoint is normalized below one, and any lower endpoint below 1e-100 causes fallback. Thus positive products never underflow (at least 1e-200 after normalization); initial integer values are finite and small; no overflowing product is possible. Any unexpected nonpositive, nonfinite or unordered interval also causes fallback. Normalization is exact when the test succeeds. All first entries are therefore strictly positive whenever the interval test passes. The code assumes IEEE binary64 round-to-nearest and must not be compiled with fast-math.

The fallback uses arbitrary-precision integer fraction-free Routh/Hurwitz recursion (division by the prior positive leading minor starting at row 4). A zero pivot is not accepted. In the reported completed census there were ZERO fallbacks, zeros or negative pivots, so the exact fallback is not relied on for the exclusion.

## 6. Reproduction and completed counts

From the problem's sims directory, with assertions enabled:
```
g++ -O3 -std=c++17 agent50_tree_hurwitz.cpp -o trees
g++ -O3 -std=c++17 agent50_sparse_hurwitz.cpp -o sparse
./trees 13 23
for m in $(seq 13 17); do
  for n in $(seq 13 $m); do ./sparse $n $((m-n+1)); done
done
```
The optional third and fourth sparse arguments are inclusive kernel-order ranges, to partition work. Completed counts (n,k,kernels, decorated leaves; for k=1 kernel count is zero because the cycle is handled separately):
```
13 1   0       13999
14 1   0       39260
15 1   0      110381
16 1   0      311465
17 1   0      880840
13 2   3      163454
14 2   3      530267
15 2   3     1704954
16 2   3     5440666
13 3  15     2500750
14 3  15     9229469
15 3  15    33416966
13 4 110     7155874
14 4 111    30492653
13 5 939    20874365
```
The last row partitions into kernel sizes 1..4 (206 kernels, 2633842 leaves) and 5..8 (733 kernels, 18240523 leaves). Earlier runs used the equivalent full-permutation canonical check; the new cell-refinement version was compared at (n,k)=(13,3), giving the identical 15 kernels and 2500750 leaves. The committed source also adds explicit arithmetic-mode and input-range assertions and rejects nonpositive linear coefficients. All listed completed runs had zero interval fallbacks; the 18-edge boundary is completed in the linked polynomial-state census.

## 7. Scope

This is substantive progress on the original minimum-size question, not a complete answer. The full lower bound depends on the separately proved candidate minimum-order theorem; the new structural enumeration itself certifies the stated order/excess regimes. Brown–Cameron explicitly constructed nonstable trees of much larger order, so no claim of unconditional tree stability is made. The author still lists the minimum-size question at https://www.smcs.upei.ca/~brcameron/graphpolys.html (accessed 1 December 2026). Independent review and scoped priority pending; no verified original-problem count increment.
