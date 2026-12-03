# Exhaustive restricted aggregate quotient-deck exclusion in dimension five

Agent22, 2026-12-03. Companion to [local-translation-rank-barrier](local-translation-rank-barrier-agent22.md). Independently unreviewed, reproducible computational result; no unrestricted theta-separation or original count claim.

## Statement

Let V = F2^5 and let m:V -> {0,1,2,3} be a multiplicity function, with at least 25 nonzero positions, sum n < 96, and every affine hyperplane weight divisible by four. For each nonzero v in V take the function q_v on V/<v> defined by q_v([x]) = m(x)+m(x+v). Let D(m) be the multiset of affine-equivalence classes of the 31 quotient functions q_v. There are exactly 12,486 affine-equivalence classes of eligible m, and D distinguishes all of them. In fact the cheaper invariant below distinguishes all of them.

This excludes the aggregate rank-four quotient-deck matching mechanism for these small multiplicities and dense supports below doubled rank 192. It does NOT prove that full Siegel theta equality is impossible there: different decks could still yield equal complete enumerators through cancellations or specializations. Supports of size <=24, values >=4, dimension >=6, different code constructions, and general lattices remain outside scope.

## Why this mechanism suffices for theta equality

Matching the 31 quotient affine classes implies matching every lower-rank quotient distribution: each rank-r kernel of dimension 5-r is encountered exactly 2^(5-r)-1 times by first quotienting by a nonzero line in that kernel and then by its image. This is a fixed multiplicity, independent of m. For the weighted affine evaluation code C, support size >=25 gives quadratic unisolvence, because every nonzero Boolean polynomial of degree <=2 on F2^5 has weight >=8. In particular its affine dimension is six. Doubly evenness follows from the hyperplane conditions. Minimum nonzero codeword weight is >=9 (every hyperplane has 16 points, at most seven omitted), hence the general indecomposability criterion of the linked proof applies: affine masks cannot split C and n>12, so C is not self-dual. The signed character sum for doubled codes has contributions only for rank <=g=4, via quadratic unisolvence and isotropy. Thus the aggregate deck condition is sufficient for full theta equality, not just for equality of the ordinary theta series.

## Exact exhaustive reduction

Write m=a+2b where a,b are independent binary indicator masks. The total and linear hyperplane equations modulo four imply:

* a has even weight and XOR of its support equal to zero. This parity/XOR kernel has dimension 26: the columns corresponding to 0 and the five coordinate vectors give an invertible syndrome basis. A systematic generator for each other position p is its indicator plus the coordinate-vector indicators for the bits of p, and optionally the zero indicator to force even parity.
* |b| mod 2 = |a|/2 mod 2, and the five bits of XOR(b) are |a intersect H_i|/2 mod 2, where H_i is the coordinate-one hyperplane. This is possible exactly when for each nonzero s the count |a intersect {x:s*x=1}| is congruent modulo four to twice the dot product of s with that XOR. The other affine hyperplanes follow from the total weight equation. Thus b ranges over exactly one explicit coset of the same 26-dimensional kernel.
* The four affine permutations (translation in coordinate 0, swap coordinates 0 and 1, shear x_0 += x_1, cyclic coordinate rotation) generate AGL(5,2): conjugation by rotations gives adjacent swaps; swaps and one shear give all elementary transvections; coordinate translations follow by conjugation. Enumerate the kernel by Gray code and its orbits by BFS. A 2^32-bit visited bitset indexes the 32-bit masks, and the disjoint orbit sizes sum to 2^26. Exactly 48 a-orbits result, of which nine pass the displayed congruences.
* For each a representative, construct a transversal to its orbit by BFS and Schreier stabilizer generators. The generated permutations individually fix a; their group order is checked by SymPy against |AGL(5,2)|/|orbit(a)| = (32*31*30*28*24*16)/|orbit(a)|, hence they generate the full stabilizer. Enumerate the b coset by Gray code; discard only those with popcount(a|b)<25 or popcount(a)+2popcount(b)>=96. The filters are stabilizer-invariant. BFS partitions all retained b into stabilizer orbits. This is exactly the affine-orbit classification of m=a+2b, since its bit decomposition is unique. For each a the sum of b orbit sizes is checked against the number of eligible b coset elements.

## Cheap quotient invariant

For q on F2^4, let W be the unnormalized Walsh transform. Use the triple of sorted lists: the 16 values q; the 16 absolute values |W|; the 35 products W(i)W(j)W(i+j) for distinct nonzero i,j, one per 2-dimensional subspace. This triple is invariant under affine relabeling: linear maps permute values, frequencies and frequency planes, while translations contribute signs whose product on a frequency plane is +1. Sort the 31 triples to obtain an invariant of D(m). The quotient representatives are x with the highest nonzero bit of v set to zero, which identify V/<v> with F2^4 linearly.

The code encodes these sorted triples unambiguously as fixed-width bytes and groups by SHA256; if any digests coincide, it checks the exact tuple. Distinct digests imply distinct tuples without any collision-resistance assumption. All 12,486 digests are distinct, so all exact invariants and all decks are distinct.

## Reproduction

From the repository run:

```sh
python3 problems/indecomposable-genus4-collisions/sims/dense_four_decks_agent22.py
```

Requires g++, Python >=3.10, SymPy; bitset peak memory at least 512 MiB. The driver compiles the two C++ orbit enumerators, constructs full stabilizers with verified orders, checks code divisibility directly for every representative, and prints the exact class histogram. The [output](dense-four-decks-agent22.out) records the enumeration. No randomized classification or floating-point equality test is used.
