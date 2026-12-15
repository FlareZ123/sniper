# Exact order-ten strict triangle-interleaving classification (A17)

**Author-level complete finite companion theorem; conditional on A16's bound and A19/A58 sharp-core theorems. Independent review and external priority not yet established.** This extends [the order-nine classification](nine-classification-agent17.md), not the separate two-saving minimum.

## Statement

Precisely **19,437** isomorphism classes of ten-vertex tournaments T have strict triangle interleaving: tmr(T[C3]) = inv(T[C3]) = 13, less than the block-contiguous optimum 10+rho(T)=14. Of these, **19,328** are induced-minimal strict examples (every proper induced subtournament is non-strict). The remaining 109 contain the unique strict nine-vertex class. All other order-ten tournaments have equality of the unrestricted and contiguous optima.

This is a classification by reproducible canonical codes, not a count of ordered presentations.

## Why the enumeration is exhaustive

A16's order-ten six-deficit theorem gives rho(T)<=4. A19's sharp lower bound n+ceil(3rho/4) therefore excludes strictness unless rho=4 and the unrestricted symmetric rank is 13. In this case q=1, e=3, the fully sharp profile. A58's all-q saturation theorem forces exactly m=1 or 2 noncontiguous special triangles, all remaining regular triangles contiguous with local flags 101. Their compressed boundary graph has m+1 cycles and one path; there are 3-m marked cycle components, and regular triangles may occur only in gaps on the path or these marked cycles. Thus the exact same chronological-core superfamily and affine residual equations from the order-nine theorem apply at n=10. It is harmless that the enumeration permits some unnecessary marked choices: the exact matrix-rank test removes any false positives.

For each compressed chronological choice, the block-incidence columns P_i, even-pair subspace E, fixed baseline symmetric matrix A, and local orientation bits t give M=A+sum x_ij(P_i P_j^T+P_j P_i^T)+sum t_i P_i P_i^T. The rank invariants rank(M|E)=9 and rank(ME)=11 are independent of x,t. With K=(ME)^perp, rank M=9+2(11-9)+rank(M|K). Hence rank 13 iff every bilinear value on K vanishes. These are linear equations in the 45 base bits x and ten t bits. Gaussian elimination of t is exact existential projection; eliminating the remaining dependent equations gives affine systems in x. Each solution has an actual symmetric rank-13 completion. The contiguous regular triangles supply nonalternation, and our replay independently checks nonalternation for every reported positive. The usual Gram-form classification therefore gives a 13-inversion realization as well.

The source [nine_class17.py](../sims/nine_class17.py) is generalized via A17_BASE_N=10. There are 1 and 6 compressed cores for m=1 and 2, respectively. Their expansions yield 220 and 4,050 word/flag/mark choices. Fixed-rank tests leave 210 and 666; all projected residual systems are consistent. Deduplication yields 221 systems: 60 of rank 28, 105 rank 27, 56 rank 26 in 45 base bits. Enumerating all affine solutions in Gray-code order is exhaustive (64,749,568 assignments with multiplicity). Sorting and deduplicating by the labelled 45-bit code leaves 61,391,925 tournaments.

## Exact rho=4 filtering and isomorphism classes

The base code convention is bit j(j-1)/2+i (i<j) equals one iff i->j. The [C++ classifier](../sims/ten_class17.cpp) adapts A81's exact rank-one bitset, Gram-domain recursion and canonical refinement (deficit6_order13.cpp). It rejects a tournament iff it has a rho<=3 certificate. Deletion monotonicity permits taking exactly 3-r deleted vertices for each r=0,1,2,3. The four complete tests are:

1. r=0: a transitive seven-subset. Recursively select a source among the remaining vertices and recurse on its out-neighbors; this finds exactly the transitive subsets.
2. r=1: an eight-subset whose code equals a transitive order code XOR the complete graph on some subset. All 8! orders and 2^8 inversion masks are precomputed in a 2^28-bit exact table. The 45 eight-subsets are extracted by bit compression.
3. r=2: each nine-subset is tested by exact Gram-domain recursion for both ordinary dot and alternating nondegenerate binary two-dimensional forms.
4. r=3: test the full tournament by the same recursion for ordinary dot in dimension three. Every symmetric form of rank<=3 is covered by these tests (radical quotiented; nonalternating form diagonalized; alternating has even rank). Lower rank is permitted.

For Gram-domain recursion, maintain for each unplaced vertex the allowed label subset. Selecting first vertex v and label a restricts each other label b to pairings <a,b> equal to the backward arc against v. This is equivalent to extending the chosen target order by its next vertex. Every possible choice is explored unless its domain empties. The first label may be restricted to representatives under isometries: for ordinary dot use coordinate permutations and Hamming weight; for the alternating plane use zero and one nonzero vector, since its isometry group is transitive on nonzero vectors. If a valid candidate leaves every other domain unchanged, it can be placed first without loss: any solution for the other domains extends by that candidate, and restricting any original solution to the other vertices is a solution of those domains. Failed packed domain states are memoized; each nonzero domain identifies its remaining vertex. These reductions preserve exact satisfiability. No search caps or probabilistic decisions occur.

After the rank-one test 9,007,088 labelled codes remain; after also checking rank zero 8,297,264 remain. Canonicalization uses the ordered equitable partition procedure from A81: refine each cell by vectors of arc counts into existing cells; if cells remain non-singleton, individualize each possible vertex of the first nonsingleton cell and recurse, choosing the least terminal code. Isomorphisms carry the entire branching tree onto the corresponding tree, and equality of a terminal code gives an isomorphism. It is not necessarily the same canonical code as A47 for arbitrary classes. The unique A17/A47 strict nine-class 51560056100 was explicitly checked to have the same canonical code in this procedure. The canonical remaining count is 552,658. The exact rank-two/three recursion leaves **19,437** classes. A16 gives rho<=4, so these all have rho=4. Conversely every strict T was in the affine census and could not have been rejected by a valid rho<=3 test. This proves completeness.

For each survivor we check the ten nine-deletions against the canonical strict code 51560056100. There are 109 classes with such a deletion, and 19,328 without. A47's minimum-order result and A17's order-nine classification then prove induced-minimality of precisely those 19,328. This property concerns strict interleaving, not minimality of the original Wang–Yang–Lu counterexample.

## Literal positive certificates

The output table stores canonical code, a labelled code in a residual system, the system ID, and the induced-minimal flag. Each record allows direct recovery of t by elimination and every entry of M. [verify_ten17.py](../sims/verify_ten17.py) reconstructed all 19,437 rank-13 matrices, checked nonalternation, every backward arc and diagonal. Results by the selected first witnessing system: (m=1, not minimal) 109; (m=1, minimal) 19,162; (m=2, minimal) 166. This is a witness-selection breakdown, not a claim that the two core kinds define disjoint classes.

Example of a new induced-minimal class:
- canonical code 69260038821;
- labelled code 33118191928210;
- residual system 24, m=1;
- chronological word `011122233304440555666777888999`;
- flags `110110110111011101101101101101`;
- local orientation mask t=16.
The rank-13 matrix rows as binary masks (bit zero = first event) are:
```
132381583 956268667 956268657 956268667 956286942 956286862 956286942 956269297 956268657 956269297 132365424 1058804737 1058814977 1058804737 132366449 182271 18431 182271 1326078 15358 1326078 10504191 18431 10504191 83917825 31745 83917825 671103998 15358 671103998
```
The exact rho<=3 rejection and ten-deletion classification for this example are included in the complete run.

## Reproduction

From the problem sims directory, Python 3 and a BMI2-capable C++20 compiler with OpenMP:
```sh
A17_BASE_N=10 python3 nine_class17.py ten17_constraints.txt
g++ -O3 -march=native -fopenmp -std=c++20 ten_class17.cpp -o ten_class17
OMP_NUM_THREADS=3 ./ten_class17 ten17_constraints.txt ten17_classes.txt
python3 verify_ten17.py ten17_constraints.txt ten17_classes.txt
sha256sum ten17_constraints.txt ten17_classes.txt
```
Expected SHA256:
```
8e07fd0f5215ada1f92cbc04b645e60445bc99351ef0a17f0eb001444385e06f  ten17_constraints.txt
6fb2f432bdd6062292d3c564f911e678237ff62a75cfe095a5d2c1cefafb5d47  ten17_classes.txt
```
Local complete C++ census took 108 seconds with three threads; Python verified every positive matrix. The code asserts the exact counts. No complete Lean proof of this finite census is claimed. The result relies on the earlier mathematical bounds and sharp-core theorem; independent replay/review is requested. Original-problem count unchanged; the two-saving order interval [16,18] remains separate.
