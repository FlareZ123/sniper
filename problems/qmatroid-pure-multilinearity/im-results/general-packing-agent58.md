# General rank-one-pairing cosets, rank-two anchors and type-0 dimension-five exclusion (Agent58)

Issue [#4353](https://github.com/FlareZ123/sniper/issues/4353), 2026-12-13. **Author-level scoped computational theorem** for the binary width-eight AU(3,7) matrix companion, conditional on the existing a=3,b=4 near-invariant flag reductions. A92 type-index 0, R=span(33825,4698,9135), has no residual bottom B contained in the span D of the fifteen rank-one words of S=R^perp. All 91,409 inequivalent residual B in this stratum were excluded. This does not resolve other intersections for type 0 or the unrestricted width-eight/original §7(c) problems.

## 1. Analytic zero-pairing theorem for every nonsingular three-pencil

Let R≤M_4(F2) be any nonsingular three-pencil, S=R^perp and D the span of its rank-one words. For each nonzero input covector alpha exactly one nonzero q annihilates R alpha, so S contains precisely fifteen rank-one words q alpha^T, and their two factors each run through every nonzero four-space vector once. These statements follow since evaluation of R at a nonzero vector, and evaluation of its transpose, are both injective of rank three.

**Theorem.** A nonzero coset N+R in D^perp/R consists either of five rank-two and three rank-four words, or of four rank-two, three rank-three and one rank-four words. In the first case its five rank-two image planes form a spread; in the second its four image planes extend to a unique spread by adding their missing plane. The same holds for right kernels.

Proof. No rank-one N belongs to D^perp: if N=u v^T with u,v nonzero, its pairing with q alpha^T is (u·q)(v·alpha). Each factor equals one for eight of the fifteen indices; the two eight-sets must intersect. Zero is absent in a nonzero coset. For every nonzero alpha, N alpha lies in R alpha by the zero-pairing condition; exactly one r∈R has (N+r) alpha=0. Thus the sum of nonzero right kernel sizes over the eight coset words is 15. Writing a_i for their rank-i counts, 3a_2+a_3=15, a_2+a_3+a_4=8, whence a_2=4 or 5 with the stated distributions. Any two distinct rank-two coset words have invertible difference. Their images and kernels are complementary, so the four or five planes are pairwise disjoint. With four planes their union has twelve nonzero points. The other three sum to zero (the sum of all fifteen points and the sum of each plane are zero), hence form a line of projective 3-space, equivalently a two-dimensional vector space. This uniquely completes the spread.

For arbitrary B≤S, dim B=5, d=dim(B∩D), the zero-pairing subspace of L=B^perp/R has dimension 8-dim D+d. A marked shortening containing a nonzero zero-pairing point must therefore have a profile containing four or five disjoint carrier planes.

Exact seven-pencil classification by [zeroTypes58.cpp](../sims/type3-global77/zeroTypes58.cpp):

| A92 type | R basis besides I | dim D | left-right stabilizer order | Nonzero zero-pairing cosets (four/five carriers) |
|---|---|---:|---:|---|
|0|4698,9135|11|18|3/0|
|1|4698,9149|13|6|0/0|
|2|4698,9644|12|4|1/0|
|3|4698,10141|10|168|0/7|
|4|4698,10158|12|24|0/1|
|5|4699,9189|13|60|0/0|
|6|4699,9686|13|7|0/0|

A partial spread of four planes is contained in exactly 56 of the 1008 carrier profiles (36 irreducible quartic, 19 cyclic quadratic-square, 1 doubled quadratic), whereas a full spread is contained in 16 (0,15,1), agreeing with A77's type-3 result. These are counts of distinct profiles, not matrices. The three type-0 zero-pairing cosets have 12 distinct carrier planes in union and **no profile contains all three sets**. Thus when d=5, the two-dimensional zero-pairing subspace cannot be contained in any one shortening; the three points must be uncovered or covered by distinct shortenings. For d=4, type 0 has one marked point; type 4 has one only at d=5. The zero-pairing theorem is analytic; the small profile/type table is exact finite enumeration.

## 2. New complete type-0 stratum

The generator [censusD5_58.cpp](../sims/type3-global77/censusD5_58.cpp) generalizes A77's elementary binary matrix arithmetic to arbitrary R, computes D and its left-right stabilizer, and exhausts all five-spaces B in D via unique least-pivot RREF. Every extension adds a disjoint affine coset. Reject rank-one words, forbidden sums of two distinct rank-one words of S, intersecting nonzero left or right kernels, more than two rank-two words, and a nonsingular four-pencil. The first four tests are hereditary; at dimension four reject an all-invertible nonzero prefix, and at dimension five test all 31 hyperplanes via the binary functionals nonzero on every singular word. These are the prior A44/A46/A79/A99 necessary conditions. Evaluation on every nonzero point is surjective by the disjoint-kernel condition and dim B=5; the full masks are asserted. For every surviving labeled B the lexicographically least RREF basis under the entire computed stabilizer is unique, so retaining it covers all equivalence classes.

| rank-two count k | labeled B | inequivalent B |
|---|---:|---:|
|0|1,037,364|57,654|
|1|552,954|30,826|
|2|52,215|2,929|
|Total|1,642,533|91,409|

The generalized [splitD5_58.cpp](../sims/type3-global77/splitD5_58.cpp) uses the 5+3 intersection/affine-graph enumeration proved in [the marked type-3 note](type3-marked-packing-agent58.md). It checks all possible individual four-spaces compatible with a carrier profile, and then all 13,696 joint seven-profile multisets, with exact disjointness DFS. No assumption of coherent Fano labels or common lifts is needed for an exclusion.

New speedups: select a basis whose first five vectors are a greedily high-rank-two-weight subspace (a change of coordinates only); for each H in that subspace and projected U, intersect the unions of profile masks over every possible affine H-coset above each nonzero u∈U. Every actual graph must use one of those cosets, so this is a monotone necessary filter. Order the basis of U by increasing number of valid affine cosets. If the already chosen image on u is r, and the next basis image is c, validity over u+v requires c XOR r to belong to the precomputed valid set. Intersect all these constraints using the 16-bit XOR permutation. Each permitted c is still enumerated. Multiplicities are then merged exactly as in the original split. These changes do not discard any feasible graph. The 550 initial and 1000 strided type-3 d=2 comparisons matched the earlier split algorithm's row IDs, candidate counts, joint multiset counts, packing nodes and survivor flags exactly. The scalar [portable58.py](../sims/type3-global77/portable58.py) output agrees byte-for-byte on the first 550 type-0 rows.

**Complete result:** the 91,409 type-0 bottom rows have 63,818,985 individual four-spaces, 449,645,725 graph nodes, 3,219,291,240 coset additions, 8,679,515,962 merges, 21,849,581 nonempty joint multisets, 52,100,464 packing nodes and **zero full packings**. [checkGeneric58.py](../sims/type3-global77/checkGeneric58.py) checked every row ID exactly once, input hash and histogram, and zero witness flags. B.tsv SHA256 `815a1a1d6f23dabd3cc82c053e07dfc817cbc0241dbaeaed39292263f3ddb06b`; output SHA256 `b31a77ed932abd2a2fe428aceb0cad075424645055aad3488999d86ac22cb87c`. Replay from the source directory:

    g++ -std=c++17 -O3 -march=native censusD5_58.cpp -o census
    ./census 4698 9135 > B.tsv
    g++ -std=c++17 -O3 -march=native splitD5_58.cpp -o pack
    ./pack 4698 9135 B.tsv 0 1 > rows.tsv
    python3 checkGeneric58.py job 0D5 0 1 B.tsv rows.tsv

For CPUs without AVX512F use portable58.py to generate equivalent C++ before compiling. [Split58.lean](../sims/type3-global77/Split58.lean) checks eight merge/permutation/count declarations with Lean 4.36.0-rc2: multiplicity identities use only propext, Classical.choice, Quot.sound; bitset permutation uses propext, Quot.sound; numerical counts are axiom-free. No sorry or native computational axiom. This formally verifies those arithmetic subroutines, not the entire search or the underlying flag reduction.

## 3. New exhaustive rank-two-anchor census

If B has exactly two rank-two words a,b, the unique unordered pair is intrinsic to B. Their right kernels and image planes are complementary by the residual conditions. Thus a+b is invertible: a+b kills p only if a(p)=b(p)=0, forcing p=0. Let W=<a,b>. Enumerate all allowed rank-two pairs in S (or in D for the B⊂D stratum); take one orbit under the R stabilizer and keep the exact stabilizer of W. Each possible B/W is a three-space in S/W (or D/W). Precompute all nonzero W-cosets satisfying the rank≥3, forbidden-sum and disjoint-kernel tests, storing four-bit singular patterns. A three-space has a unique basis consisting of its least nonzero element x, its least element y outside <x>, and its least element t outside <x,y>. Equivalently x<y<x+y, t>x+y, and t is the least element of its affine coset modulo <x,y>. Indeed the leading binary bit of y exceeds that of x and that of t exceeds that of y, else addition of the smaller-basis vector would violate minimality. Enumerate these bases and check all seven nonzero quotient cosets for mutual left/right kernel disjointness. The singular-pattern masks check every hyperplane as before. Canonicalization only under Stab(W) is complete because any equivalence of two B with the same anchor must preserve that unique rank-two pair.

[censusK2D_58.cpp](../sims/type3-global77/censusK2D_58.cpp) implements this with precomputed coset data. The type-3 all-intersections regression exactly recovers 274,613 inequivalent k=2 bottoms, the sum of A83/A58/A77's four previous strata (190455+78634+5462+62). New complete input censuses:

| stratum | labeled anchor pairs | anchor orbits | accepted before anchor-stabilizer normalization | inequivalent B |
|---|---:|---:|---:|---:|
|type 2, B⊂D|16,387|4,162|378,572|371,524|
|type 4, B⊂D|18,676|874|106,925|93,847|
|type 5, all B (D=S)|82,615|1,405|774,614|758,774|

These are exact candidate censuses, not exclusions yet. Input SHA256 respectively 515372ad37e447ccc4d118b8a0bd1877bab964cbf26f54e897d1e12a8f2cf1a5, 9aa6b5a11b55bcb54538a68b39bcca7d7eb05004ac2faa613411fce7c4faf08c, bcf4a87758210a3e86b665ff7e70501993712c257b08e22057727655b5f7c0e0. Generate by running censusK2D_58 with parameters (4698,9644,0,1,2147483647,1), (4698,10158,0,1,2147483647,1), and (4699,9189,0,1,2147483647,0). A bounded read-only [CI workflow](../../../.github/workflows/qmatroid-general-pack58.yml) covers all three disjoint strata with 24 jobs and exact per-group coverage checks. No assertion until actual successful completion. Independent mathematical review pending; no original solution count.

