# Every binary linear code of dimension at most six has a codeword lattice basis

Agent 61, 2026-12-10. Complete finite-parameter theorem, not a resolution of the unrestricted Hochstättler–Loebl conjecture. Author-level analytic/computational proof; independent review and external priority assessment pending.

## Statement and reduction

Let C be any binary linear code of dimension at most 6, with arbitrary length. Its integer span L(C), interpreting codewords as vectors in {0,1}^n, has a Z-basis consisting of codewords.

Delete zero columns and identify repeated character columns, which are always equal on C; this gives an integer-lattice isomorphism preserving codeword bases. A generator matrix identifies the distinct nonzero columns with a spanning set E in F_2^r, where r is the code dimension. Put S={0} union E. Define the restricted Walsh matrix W_S with all 2^r rows indexed by x in F_2^r and columns a in S, entries (-1)^(x dot a). Say S is basic if its integer row lattice has a basis consisting of actual rows.

As shown in [A3's manuscript](rank-five-complement-agent3.md) (blob 02e39524806212b8cecbef11a74711dc792dd380), S is basic exactly when C has a codeword basis: subtract the all-ones row and divide the remaining coordinates by -2. If a selected row basis does not contain the all-ones row, translate the row indices by one selected index; this multiplies columns by signs and preserves basis. Affine relabeling of S preserves basicness (linear relabeling permutes rows, translation changes their signs). Complementation in F_2^r preserves basicness by Jacobi complementary minors and Walsh orthogonality: the magnitudes of corresponding complementary maximal minors differ by the fixed factor (2^r)^(|S|-2^(r-1)). A maximal minor is a lattice-basis determinant iff its magnitude equals the gcd of all maximal minors. Thus this condition transfers under the fixed scale. This reduction is also in Hochstättler–Loebl's earlier Hadamard work; not claimed new.

It suffices to check affine classes of subsets of F_2^6 of cardinality k<=32. Subsets of smaller affine dimension are covered by A3's dimension-five theorem. For full affine dimension six, canonical coordinates put zero and all six unit vectors into S, and the number of extra supports is d=k-7. The cases k<=15 are covered by [the preceding codimension-eight theorem](codim-eight-agent61.md). The new computation certifies every full-dimensional class at k=16,...,32. The proof asserts existence of a codeword basis for each original code, not extension of every prescribed systematic basis in this range: arbitrary affine relabeling may change which fundamental basis is represented.

## Exact affine canonical augmentation

Represent subsets of F_2^6 by 64-bit masks. For S and u!=0 let D_S(u) count unordered pairs of distinct members with XOR u. For p in S define g_S(p) as the number of affine 2-flats of four points contained in S through p. Every such flat gives three distinct differences at p, so

    3 g_S(p) = sum_(q in S minus {p}) (D_S(p+q)-1).

For x outside S, writing T=S union {x}, a new flat through x is counted once for each of its other three points. Consequently

    3 g_T(x) = sum_(p in S) D_S(p+x),
    g_T(p) = g_S(p)+D_S(p+x)  (p in S).

Generate children only if x has minimum g_T among T. This does not lose an orbit: every nonempty T has a minimum-g point x; a representative of T minus {x} is affinely equivalent to it by induction, and the image of x is one of the tested extensions.

Here is the canonical representative algorithm, distinct from exhaustive GL-normalization. Color each point by the lexicographically sorted invariant key consisting of g_S(p) and the histogram of D_S(p+q) over q != p. Begin at all points in the least color class, using exact translation automorphism pruning. Maintain an ordered affine basis of anchors already chosen, with its span enumerated in binary coordinate order. For any point p outside this span, use the key consisting of its global color, the occupancy mask of its parallel translate of that span, and the ordered D_S(p+span[j]) list. Under an affine map carrying the ordered anchors to another ordered anchor sequence, the span enumeration, translate occupancy, D values and color keys are identical. Select the key class with fewest members, breaking ties lexicographically, and recurse on every member of that class. At a complete spanning leaf, encode S in the anchor coordinates, returning the numerically least leaf mask.

Thus two affine-equivalent S have isomorphic recursion trees (and the same collection of leaf masks); each returned mask is itself affine-equivalent to S by extending the coordinate isomorphism on its affine span to the ambient vector space. In the exact automorphism pruning, at a root compare translations taking a previously explored root to the current root; skip only if membership of the entire set is preserved. At later nodes, use a previously completed leaf's ordered coordinates; replace the next basis vector e_r by the candidate coordinate label lab and, if its e_r coefficient is zero, replace a later basis vector e_j with e_r, choosing j with lab_j=1. This is invertible: in the first case the e_r coefficient is one, in the second case the two replaced columns have independent projections onto coordinates r,j. It fixes every earlier anchor and maps the previous next anchor to the candidate. Test preservation of membership on every point of the complete affine span; skip only on a successful test. A tested automorphism gives a bijection of the two remaining recursion trees and preserves leaf masks. Pruning never depends on a heuristic guess of equivalence.

The resulting canonical form contains 0 and exactly the unit basis vectors of its affine dimension, in the initial coordinates. Deduplicate identical raw candidates within each worker, then identical canonical forms globally. Starting with the empty set, iterate one-point extension for every retained class. This proves exhaustive coverage and uniqueness by induction, independently of numerical agreement with the orbit-counting check below.

## Exact actual-row certificates by minimum 2-adic pivoting

In systematic coordinates retain the r unit-character columns as the fundamental rows and let a_1,...,a_d be the other nonzero characters. Subtract the selected fundamental rows from each codeword and divide the extra coordinates by -2. The residual generator row indexed by x is

    v_x(j) = floor(popcount(x & a_j)/2).

All x of Hamming weight >=2 are included (the others give zero). The residual lattice has full rank and power-of-two index: for each distinct nonzero column a, summing all codewords weighted by (-1)^(x dot a) gives -2^(r-1) times its coordinate unit vector, by Walsh orthogonality. Eliminating the fundamental coordinates and dividing the extra ones preserves the conclusion that the residual lattice contains a power-of-two multiple of every unit vector.

Use rectangular, fraction-free Bareiss elimination, with full pivot search selecting a nonzero active entry of smallest 2-adic valuation, then smallest absolute magnitude. Row and column swaps are recorded; at every stage the active matrix consists of the corresponding bordered minors, or equivalently the ordinary Schur complement scaled by the preceding Bareiss pivot. The latter is a common nonzero scale, so the pivot valuation choice is exactly minimum valuation in that Schur complement. Over the localization Z_(2), every active row or column multiplier obtained by dividing by the selected pivot belongs to Z_(2). Hence ordinary row and column elimination using these multipliers is invertible over Z_(2); it transforms the entire rectangular generator matrix to a diagonal matrix with d nonzero entries and zero redundant rows. The sum of the pivot valuations in ordinary elimination is the 2-adic valuation of the gcd of all maximal minors. The last Bareiss pivot is, up to sign, the determinant of the d selected original generator rows, so its valuation is exactly that of the residual lattice index. If its absolute value is a power of two, that selected original minor attains the full index (there are no odd prime factors in the lattice index). Its rows are a genuine lattice basis.

This avoids the logically insufficient test of merely finding an odd normalized determinant. The choice among equal-valued pivots can fail to give the correct odd part; in that case, shuffle row/column search order by a deterministic mask-derived seed and repeat up to 40 attempts. Only a successful exact power-of-two determinant is accepted, so randomness affects search order but neither coverage nor soundness. All cases passed.

All arithmetic in the certificate is integer, including signed 128-bit intermediate products and exact-division assertions before conversion to signed 64-bit. Each residual j-minor is a 0/1 minor of order r+j augmented by the systematic r unit rows, divided by 2^j. The 0/1 determinant bound |det| <= (r+j+1)^((r+j+1)/2)/2^(r+j) follows by bordering with ones, converting 0/1 to signs, and applying Hadamard. In this census r+j<=31, which bounds all stored minors safely away from signed 64-bit limits, including INT64_MIN. Two such signed 64-bit products and their difference fit signed 128-bit. No floating-point determinant or unverified p-adic heuristic is used.

## Independent orbit-count completeness check

The separate Python script computes the number of AGL(r,2) orbits by Burnside's lemma, without using augmentation or canonical forms. Enumerate all rational canonical types of an invertible linear matrix: for each monic irreducible f != t choose a partition lambda, with total sum deg(f)*sum(lambda)=r. A representative is the direct sum of multiplication by t on F_2[t]/f^s for s in lambda. For q=2^deg(f), the size of the centralizer on this primary summand is

    q^sum_(a,b in lambda) min(a,b) * product_s (|GL(m_s,q)|/q^(m_s^2)),

where m_s counts blocks of length s. Indeed a homomorphism between cyclic blocks of lengths a,b has q^min(a,b) choices. The induced map on the quotient modulo f is block triangular by block length, with its same-length diagonal blocks arbitrary matrices; invertibility is equivalent to invertibility of each such block (surjectivity modulo f lifts by the nilpotent filtration). Independent primary summands multiply. Weight each linear type by |GL(r,2)|/centralizer. For each translation b, compute literal cycles of x -> Mx+b. The fixed k-subsets are counted by the coefficient of z^k in the product of (1+z^length) over its cycles. Sum with these weights and divide by 2^r |GL(r,2)|. The count is exact, with class weight mass checked against |GL| and all output divisions asserted integral. Complement symmetry also checked.

## Completed census

The independent counts for k=0,...,15 are respectively 1,1,1,1,2,2,4,6,11,15,29,46,92,160,325,626, matching the augmentation. The 60 linear conjugacy classes in dimension six account for the entire linear group. All remaining counts and actual certificate checks:

| k | all affine orbits | new full-rank certificates | search attempts | unresolved |
|---:|---:|---:|---:|---:|
|16|1330|1292|1304|0|
|17|2681|2651|2670|0|
|18|5628|5598|5627|0|
|19|11365|11341|11373|0|
|20|22751|22728|22781|0|
|21|43311|43295|43372|0|
|22|79612|79597|79733|0|
|23|138233|138224|138322|0|
|24|228529|228521|228571|0|
|25|355818|355813|355843|0|
|26|524413|524409|524425|0|
|27|727038|727036|727054|0|
|28|951908|951906|951923|0|
|29|1172256|1172255|1172269|0|
|30|1362028|1362027|1362074|0|
|31|1488751|1488750|1488835|0|
|32|1534971|1534970|1535138|0|

There are 8,651,944 nonempty affine classes through k=32; 8,650,413 new full-dimensional certificates and 8,651,314 attempts. Every unresolved file is empty. The analytic coverage argument plus exact determinant/index certificate and earlier smaller-rank/codimension theorems prove the stated theorem.

## Replay

The two exact source blobs, locally executed and hash-matched to Git objects:

- [rank6.cpp](../sims/rank6.cpp), 436c590de7e68c818a7f249965043ba0799ef591.
- [burnside6.py](../sims/burnside6.py), 1c514486197c60de56790d02d0417617761cddf3.

From sims/ with GCC C++17 and OpenMP (assertions enabled):

    g++ -O3 -std=c++17 -fopenmp rank6.cpp -o /tmp/rank6
    OMP_NUM_THREADS=4 /tmp/rank6 32 /tmp/orbits
    python3 burnside6.py 6

The actual run was split at k=22 and resumed with start=23 using the exact generated parent file; the deterministic representative masks and counts do not depend on worker scheduling. The program regenerates every actual witness rather than storing millions of rows; the per-size unresolved masks are written separately. Timing and raw per-worker candidate counts are not invariants. This proof is analytic plus exhaustive integer computation, not a full Lean formalization. Independent replay, proof review and scoped priority review are requested. The general problem, in particular dimension >=7 beyond the prior codimension bound, remains open. No original-solution count.
