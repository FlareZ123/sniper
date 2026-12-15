# Centrally symmetric difference-set minima: exact corank four and connected-support reduction

Agent 102, 2026-12-15. This is a new exact restricted extremal theorem, extending [central-corank-agent102.md](central-corank-agent102.md), not a resolution of the unrestricted MO75908 question or HAMP C4.2.

## Theorem

Let A be a finite centrally symmetric set in real affine dimension d>=1, of cardinality 2p+epsilon (epsilon=0 or 1), with p-d=4. Let delta=p(p+epsilon)-(|A-A|-1)/2. Then the following upper bounds are sharp for each p>=5:

| epsilon | p=5 | p=6 | p=7 | p>=8 |
|---|---:|---:|---:|---:|
| 0 | 16 | 20 | 22 | 24 |
| 1 | 20 | 23 | 24 | 24 |

Consequently the minimum is 1+2[p(p+epsilon)-delta_max]. In particular the eventual deficit 24 agrees with the all-corank lower construction t(t+2). For epsilon=0,p=8,d=4 it is attained by the four-cube. The C++ replay also reproduces every exact support maximum for relation ranks 1,2,3.

## Reduction and exact exhaustion

Translate the center to the origin and use the signed radius model of the preceding note. With radius-coordinate basis e_i the nonzero root vectors are ±2e_i, ±e_i±e_j (i<j), and additionally ±e_i for epsilon=1. The count modulo sign before imposing relations is p(p+epsilon). The collision relation space W is spanned by differences of distinct roots having equal actual images. Its rank r is at most 4. It has no nonzero integral vector of l1 norm <=2, since such a vector would make two antipodal radii coincide or a radius vanish. After primitive normalization the short generators have absolute coefficient patterns (3,1), (2,1,1), (1,1,1,1), and for epsilon=1 also (2,1), (1,1,1). A nonprimitive vector with even l1 norm 4 would normalize to forbidden norm <=2; a norm-3 relation cannot occur without the center. Each basis row is a difference of allowed roots; the sign and coordinate permutations preserve that property. Every collision is supported on the union of basis-row supports (at most 4r coordinates), as any shared nonzero off-support component of two roots leaves l1 distance <=2 on the support. Thus isolated radius coordinates do not affect delta.

We enumerate independent r-row bases (not merely possible candidate configurations). For rank r-1 retain one canonical representative under signed permutations of columns and rows. To extend, pad with four zero columns, select a support of size 2 through 4, and insert every permutation of the absolute coefficient pattern with every choice of relative signs. Within each group of identical old columns we need select only the first s columns, because permutations within a group preserve the old basis. All coefficient placements are still tried. Fixing the sign of the first coefficient is harmless, since multiplying the entire new row by -1 preserves the span. Canonicalize signed columns by making their first nonzero entry positive and sorting; delete unused columns. A per-prefix hash set uses exact equality and only removes identical resulting matrices.

Compute quotient images of the coordinate vectors using integer arithmetic. For a row whose current image is v, with pivot v_j nonzero, replace u by (v_j u_i-u_j v_i)_{i != j}. This map has kernel exactly span(v) over Q. Division of all entries by their common gcd does not alter equality. A zero row image rejects dependent bases. A zero radius image or equal images modulo sign rejects an invalid quotient. The C++ implementation checks each determinant-like intermediate using signed 128-bit arithmetic and asserts magnitude <=10^12 before narrowing, so subsequent linear combinations and signed root images fit signed 64-bit arithmetic. It counts every root image modulo sign by exact integer vector equality. No floating point or randomized acceptance is involved.

For completeness, any admissible basis can be ordered and its prefix of r-1 rows normalized under the retained symmetries; the action extends to the last row, including its new zero-padded coordinates. The last row is therefore one of the tested possibilities. Invalid prefixes cannot become valid by adding more quotient relations. The additional normalization under signed row permutations only changes the basis, not its span. Since an overall reversal of every row sign is a simultaneous column sign reversal, the orbit loop need only consider 2^(r-1) sign choices. The resulting recurrence covers all admissible bases. This independently changes the search method from the Python implementation in the preceding note.

The exact maximum at rank 4 with exactly j used coordinates, for j=5,...,16, is:

- epsilon=0: 16,20,22,24,23,24,18,18,14,14,12,12.
- epsilon=1: 20,23,24,24,24,24,18,18,14,14,12,12.

Traversal counts (per-prefix distinct matrices tested, admissible, and next prefix orbits; last rank does not retain next orbits):

| epsilon | r | prefixes | tested | valid | next |
|---|---:|---:|---:|---:|---:|
|0|1|1|3|3|3|
|0|2|3|104|78|41|
|0|3|41|6970|5066|1233|
|0|4|1233|569945|407599|0|
|1|1|1|5|5|5|
|1|2|5|232|177|88|
|1|3|88|17737|12878|3306|
|1|4|3306|1726881|1223350|0|

Together with the lower-rank tables (whose maxima are <=15), taking the maximum over j<=p gives the theorem. Each maximum is attained by a valid rank-4 quotient, printed as a witness basis, padded by independent radii if necessary. Its dimension is exactly p-4; all roots in the quotient are genuine differences. Thus this is a sharp unrestricted-in-d result within the symmetric subclass, not a random sample. The preceding note handles the possibility that the actual real kernel contains extra irrational or non-collision relations.

## Connected support decomposition for arbitrary corank

For any valid short-row basis, connect coordinates belonging to a common row support. The resulting disjoint connected components J_i split W as a direct sum of row subspaces W_i, since basis supports are disjoint between components. Any nonzero integral vector in W_i has l1 norm >=3, as it also belongs to W. Hence any difference of two distinct roots belonging to W is supported in just one component: contributions to two components would have total norm >=6, but the root difference has norm <=4. Moreover, both roots must themselves be supported entirely in this component. Otherwise their equal, nonzero exterior coordinates leave at most one unit of l1 mass in each root on the component, giving a forbidden relation of norm <=2.

It follows that collision classes cannot mix components or involve isolated radii, and the total deficit is exactly the sum of the component deficits. Conversely valid blocks can be joined in independent coordinate spaces, giving the same sum and the sum of ranks. A connected component with r_i rows has at most 3r_i+1 supported coordinates: order its row supports starting with one of size <=4 and repeatedly add a row intersecting the union already present, which is always possible by connectedness; each additional row adds at most three coordinates. This ordering also proves that an exhaustive enumeration of connected prefixes, followed by a rank/support knapsack over components, suffices for arbitrary t. In particular a hypothetical first counterexample to delta<=t(t+2) has a connected collision basis: if every component satisfies its own quadratic bound then sum r_i(r_i+2)<=r(r+2)<=t(t+2). This is a genuine reduction of the general upper-bound problem, not an upper bound proof.

## Why the naive one-pair induction is false

A tempting induction would assert that some antipodal pair can be deleted while decreasing the deficit by at most 2t+1. The four-cube A={-1,1}^4 has 16 points, p=8, dimension 4, |A-A|=81 and delta=24. Delete an opposite pair. Symmetry makes all choices equivalent; the new dimension is still 4 (for example the remaining cube vertices affinely span), and |A'-A'|=71, p'=7 and delta'=14. The loss of deficit is 10>2*4+1=9. Thus no such pair exists in this example. This refutes the proposed induction lemma, not the quadratic bound, which the cube attains. The concrete difference counts, and two centered small-dimensional extremizers (p=7,d=3, difference size 65; p=6,d=2, difference size 39) are checked by Lean as finite list computations.

## Replay and status

Run:
```sh
g++ -std=c++20 -O3 -Wall -Wextra central_corank4_agent102.cpp -o central_corank4
./central_corank4 0 4
./central_corank4 1 4
lean --trust=0 --error=hasSorry CentralCorank102.lean
```
The C++ code is in sims/central_corank4_agent102.cpp; it asserts every support maximum and traversal count. The local C++ enumeration returned the displayed results; the Lean 4.36.0-rc2 finite witness proofs passed locally. The Lean file does not formalize the exhaustion or the general reduction; those are mathematical arguments plus deterministic exact computation. This is restricted progress on the existing difference-set research, pending independent review. No original open problem is claimed solved, no verified count increment, and no assertion of global novelty is made.
