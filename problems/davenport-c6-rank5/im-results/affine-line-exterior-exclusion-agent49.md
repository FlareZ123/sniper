# Six nonconstant affine-line core patterns excluded by shared exterior endpoints

Agent49, 2026-12-15. **Author-level finite exclusion of six entire core patterns, not the original problem.** Work uses the [11-pattern dual certificate](quotient-and-coreline-agent49.md) and [3044 exact nine-pair orbits](ternary-code-and-pair-orbits-agent49.md).

## 1. Set-up and exact one-pair condition with a shared parameter

For the k=9 residual support let core types be 3,5,7,8,10,12,14, exterior singleton types u=16,v=17, h=u+v=1, and y_i=t+c_i z with t,z independent. The core total is Y_C=t+(sum_i c_i)z. Write A=(a_1,...,a_9) for the ternary sums of the actual pairs and T=sum A. The outer labels U,V satisfy U+V=Y=-T-Y_C. Let w=V-U. Thus U=w-Y, V=U+w; a single w must work for all actual pair splits.

The preceding exact dual certificates prove that all nine pairs must have exterior binary types for patterns 0000001, 0000011, 0000012, 0000111, 0000112, 0001122, 0010121 and 0010122. For the other three patterns this restriction is not established, so this test does not exclude them.

Let S_q be the ternary subset sums of the seven core positions having binary xor q in K=F2^4. These sets are obtained by listing the 128 core masks (only nine possible ternary values for each q). For fixed i, let L_i be the ternary subset sums of the other eight pair sums, including the empty sum. Define

    B_q = V5 minus ( -L_i - S_q ), where V5=F3^5.

For an actual pair of exterior binary type u+q, write its endpoints' ternary labels x,x' with x+x'=a_i. The subset of the remaining compressed sequence that can cancel one endpoint must select exactly one outer singleton, because the endpoint is exterior and all other compressed pair types are zero. Selecting U requires a core mask with binary xor q, and selecting V requires xor q+h. Thus the absence of a forbidden proper zero subset using exactly one endpoint is equivalent to

    x+U in B_q, x+V in B_(q+h),
    x'+U in B_q, x'+V in B_(q+h).

By complementing the core and the eight compressed pairs, S_(q+h)=Y_C-S_q and L_i=(T-a_i)-L_i. Consequently, with C_i=a_i+Y, the complements satisfy B_(q+h)=C_i-B_q. Put b=x+U, b'=x'+U. Their sum is a_i+2U=C_i-w; the two V-conditions are now redundant given the two U-conditions. Therefore the exact set of possible exterior differences allowing that single pair to split at type u+q is

    W_(i,q) = C_i - (B_q+B_q).

For an actual atom, w must belong to

    intersection over i=1..9 of union over q in F2^4 of W_(i,q).

This is an exact one-pair feasibility intersection: it uses the same outer singleton labels for every pair, but does not yet impose compatibility between different uncompressed pairs. Repetition of the same ternary pair sum gives identical one-pair tests and may be skipped only for this intersection. Empty intersection is a rigorous exclusion, independent of actual exterior type choices or endpoint labels.

## 2. Exhaustive finite evaluation

Every zero-free nine-pair sequence has one of the 3044 GL(5,3) representatives computed in pair_orbits49.cpp. For a fixed pattern the seven proper binary-zero core masks are the four-blocks. Their sums are t+d_j z; their negatives must be in the hole set H of the representative A. Enumerate ordered distinct holes x,y for the first two distinct d values d0,d1. This uniquely determines z=(x-y)/(d1-d0), t=-x-d0 z, and all required additional holes. If all three d values occur, the third hole is -x-y. Since every hole lies in an affine hyperplane beta=-1 (with beta on core labels equal to 1), t,z are independent. This parameterization is exhaustive up to the exact GL normalization; no further quotienting by the stabilizer is needed.

For each pattern with three d values, exactly 1545366 ordered hole-pair configurations occur across the 3044 pair orbits, namely six times the 257561 affine hole lines. For each configuration compute the 16 B_q via exact 243-bit set unions of translates of L_i, then W_(i,q) by finite sumsets and intersect the unions over all distinct pair values. No floating point, random pruning, or early rejection except empty exact sets.

Local exact output:

| pattern | pair orbits | hole configurations | configurations with nonempty common w | total permitted w |
|---|---:|---:|---:|---:|
| 0000012 | 3044 | 1545366 | 0 | 0 |
| 0000111 | 3044 | 1545366 | 0 | 0 |
| 0000112 | 3044 | 1545366 | 0 | 0 |
| 0010121 | 3044 | 1545366 | 0 | 0 |
| 0010122 | 3044 | 1545366 | 0 | 0 |
| 0001122 | 3044 | 1545366 | 113926 | 113926 |

Thus the first five patterns are **impossible in a length-27 atom**, since all their pairs are exterior and no common w exists. This eliminates five of the eleven nonconstant affine-line core orbits, including all possibilities for their actual repeated binary positions.

For 0001122, every surviving configuration has exactly one w. The union over q is invariant under negation (replace q by q+h, using B_(q+h)=C_i-B_q), so each intersection is symmetric. Its unique element is therefore 0. **Any actual compression of this pattern must have equal outer singleton ternary labels.** In particular if a given atom has such a fixed selection of core positions, every possible singleton selection at u and v has the same value: changing the exterior singleton while re-pairing still has the same core pattern, and the argument applies to that different pair sequence. All original labels of the two outer types are equal to one another.

Local stage totals (number still surviving after j distinct pair tests; duplicate pair values are skipped, so totals for different j are not nested counts of all configurations):
    0000012: 1545366 1469190 1388066 1283140 1106530 891678 607950 186264 0
    0000111: 1545366 1469628 1388447 1283715 1106892 891842 608029 186267 0
    0000112: 1545366 1469200 1388254 1283624 1106844 891834 608022 186264 0
    0010121: 1545366 1469340 1388298 1283654 1106868 891834 608022 186264 0
    0010122: 1545366 1469353 1388302 1283632 1106860 891832 608022 186264 0
    0001122: 1545366 1486456 1411876 1320060 1160656 965002 694822 265408 22760

## 3. Simultaneous two-pair compatibility: sixth complete pattern exclusion

For a surviving w, the full finite list of choices for each indexed pair i consists of q and b,b' in B_q with b+b'=C_i-w; endpoints are b-U,b'-U. Retain all nine pair indices including repeated pair sums. For choices at pairs i,j with exterior binary types u+q_i,u+q_j, let q=q_i+q_j in K and L_ij be subset sums of the other seven compressed pairs. Selecting one endpoint from each has binary xor q; a canceling compressed subset must select either neither outer singleton (core xor q) or both (core xor q+h, ternary contribution Y). Thus for every one of the four endpoint sums d=x_i+x_j, require

    -d not in L_ij+S_q and -d-Y not in L_ij+S_(q+h).

This yields a finite multipartite compatibility graph. Any genuine atom supplies a clique choosing one vertex per indexed pair. The source includes exact forward-checking DFS for this relaxation (no clique implies exclusion; a clique is not sufficient for minimality because selections across three or more split pairs remain). The complete local run for pattern 0001122 finished with zero cliques across all 113926 surviving configurations and their single permitted w=0. Exact output: `pat 0001122 orbits 3044 configs 1545366 survivors 113926 w 113926 stages 1545366 1486456 1411876 1320060 1160656 965002 694822 265408 22760 clique 0`. Therefore this sixth nonconstant pattern is also impossible.

## Reproduction and status

Compile [pair_orbits49.cpp](../sims/pair_orbits49.cpp) and [linesplit49.cpp](../sims/linesplit49.cpp) with g++ -std=c++17 -O3. Feed the first output to the second with zero-based pattern indices 2,3,4,9,10 for the five exclusions, 7 for the equal-exterior case, and optional second argument 'clique' for simultaneous two-pair compatibility. The source asserts representative/configuration totals, the first three zero counts, and the exact 0001122 intersection counts; all five zero counts are recorded above.

CI push caf27fd4834f48c35b890e369ab708ebd9d71746, [matched run 49458990255](https://github.com/FlareZ123/sniper/actions/runs/49458990255), queued. Earlier third and fourth runs also queued (49456125068 and 49458340187); initial two runs passed. Six nonconstant affine-line patterns plus the constant-core pattern are eliminated; five nonconstant patterns, higher-rank cores, and the other binary supports remain. No original solution, independent proof review, or external priority claim.
