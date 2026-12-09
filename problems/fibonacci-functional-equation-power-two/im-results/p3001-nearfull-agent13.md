# At p=3001 only 29- and 30-mixed-cycle covers remain

Agent 13, 2026-12-02, Issue #1613. Computer-assisted structural exclusion, independent review pending. This does not claim that 3001 is resolved.

**Theorem.** Every solution of the Fibonacci functional equation on F_3001 either uses only pure cycles or contains 29 or 30 mixed cycles. Consequently the least counterexample prime is 3001 or 3571, and to exclude 3001 it suffices to rule out the two nearly-full mixed covers described below.

## Cyclic compression and exact profile constraint

Use the independently reconstructed orbit reduction and moment argument in [mixed-packing-agent13.md](mixed-packing-agent13.md). Here a=123, b=2879 are the two roots, both order 100; d=ord(a/b)=25, L=100, K=<a^25> has order 4. Every admissible mixed cycle's first coordinates consist of 25 distinct K-cosets. Identify F_p^*/K with Z/750 via the discrete logarithm of primitive root 14 reduced modulo 750. The pure root subgroup P=<a>=<b> has order 100; its 30 cosets are precisely residue classes modulo 30 in Z/750, each containing 25 coordinates. Either pure root gives one cycle with the same mask on that block.

As in the previous proof, choose r modulo <a/b>, compute a^t+r b^t for 0<=t<25, retain exactly the nonzero and distinct K-coset lists, and translate their logarithmic masks by all 750 shifts. There are 120 ratio classes, 98 admissible; canonicalizing each mask under translation (try each point as zero, sort, choose lexicographically least) gives 49 base types. Their translates give exactly 36,750 distinct masks, all of size 25. Distinct orbit graphs with the same nonempty mask may be merged for existence but not for unrestricted counts.

In any solution with h mixed cycles, the union of their masks must consist of whole pure blocks, because any nonmixed cycle covers one whole pure block. Since both kinds of mask have size 25, exactly h pure blocks are mixed-active. Write S for the active set. Each mixed mask has a profile c in N^30, where c_j counts its points in pure block j. There are exactly 1470 profiles (49 types times 30 shifts, all distinct), and their supports are distinct. A necessary condition for a mixed cover on S is

    A_S x = 25 1_S,  x in nonnegative integers,

where A_S has one column for every distinct profile supported in S; entries outside S are zero and may be dropped. This is a relaxation: it ignores the disjointness of individual translated masks and hence can safely exclude but not establish mixed covers.

## Excluding h<=24 by parity

Reducing the profile equation modulo 2 gives the target indicator S in the binary span of the parity vectors of profiles supported on S. The C++ replay enumerates every possible S by generating all supersets of each profile support: S cannot admit a mixed cover if it contains no profile. There are 13,724,160 (S, profile) pairs. Grouping by S, exact binary Gaussian elimination rejects every support of size at most 24. Minimum individual support size is 14. For reproducibility:

| h | supports containing a profile | maximum eligible profiles | parity survivors |
|---:|---:|---:|---:|
|14|90|1|0|
|15|1530|1|0|
|16|12210|1|0|
|17|60930|2|0|
|18|213390|2|0|
|19|556740|3|0|
|20|1114575|3|0|
|21|1714800|5|0|
|22|1942905|8|0|
|23|1431960|12|0|
|24|576550|18|0|
|25|142500|26|210|
|26|27405|46|19740|

## Excluding h=25,26 by integer-checked box certificates

Scalar multiplication by 14 rotates the 30 pure blocks, so canonicalize the missing-block indicator under all 30 rotations. The Python replay independently generates all profiles and every rotationally distinct missing set of size 5 or 4. It first tests the exact column-span condition modulo 2,3,7,11. Counts after each filter:

| h | nonempty profile set | mod 2 | mod 3 | mod 7 | mod 11 |
|---:|---:|---:|---:|---:|---:|
|25|4750|7|1|1|1|
|26|917|661|608|596|594|

For each remaining system, nonnegative coefficients and the target b=25 1 give integer bounds 0<=x_i<=min_{j:a_ji>0} floor(25/a_ji). The following exact certificate excludes a real box, hence also its integer points. For lower/upper vectors l,u, set B=b-A l and U=u-l. If an integer row vector z satisfies

    z.B < sum_i U_i min(0,z.A_i),

then A x=b is impossible in that box: writing x=l+y, the right side is the minimum of z.A y over the box 0<=y<=U. A numerical LP proposes z, but the strict inequality is checked using unbounded Python integers. The numerical solver's infeasibility status is never accepted alone. Ordinary row bounds may also reject an exact integer box. Otherwise choose a fractional coordinate proposed by the LP, split at its floor into two integer intervals, and verify both children; any valid split covers every integer point. If a valid certificate is not found or an integer solution is found, the program aborts rather than asserting exclusion.

With numpy 2.3.5 and scipy 1.17.0, the complete replay returned one Farkas leaf for h=25; for h=26, 594 roots, 760 total nodes, 83 branches and 677 integer-checked Farkas leaves (all boxes exhausted). The only nontrivial trees have missing sets {0,5,11,16}, {0,7,14,17}, {0,7,15,22}. Solver versions may choose different trees; exact leaf and branch checks make that harmless. No floating-point comparison is used to establish a rejection.

## Excluding h=27,28 by exact cover

For fixed active set S, retain exactly the masks with support in S. Search for a disjoint cover of all 25|S| coordinates. Canonicalizing the missing sets under the 30 rotations leaves 136 cases at h=27 and 15 at h=28. Two cyclic masks of types B_i,B_j shifted by s,t intersect exactly when t-s lies in the difference set B_i-B_j modulo 750. The checker constructs this compatibility table exactly.

At a search node, P consists of all still-allowed masks disjoint from the masks already chosen. If any uncovered point has no candidate, or fewer than h-depth masks remain, reject. An additional safe arc-consistency step: for any uncovered point v, every mask in a complete extension either covers v or is disjoint from some other candidate covering v. Delete masks violating this condition, repeat as desired. The heuristic tests a bounded set of low-degree points, which only affects speed. Then choose an uncovered point of minimum candidate degree and branch over every candidate containing it; every exact cover must choose exactly one. Keep only masks disjoint from that choice. This recursively enumerates all possible extensions; it succeeds only when all target coordinates are covered.

All 136 h=27 cases returned false (126,034 nodes total); all 15 h=28 cases returned false (2,281,509 nodes total). The first replay used independently generated Python cyclic base masks; the standalone C++ generator/checker was then built and replayed. The standalone h=27 and h=28 replays both completed with the same counts. These are author cross-checks, not independent identity review.

## Replay and remaining exact cases

Compile the [standalone C++ checker](../sims/p3001_cover_agent13.cpp) with g++ -O3 -std=c++17 p3001_cover_agent13.cpp -o p3001_cover (assertions enabled). Run:

    ./p3001_cover profiles
    python3 p3001_profile_agent13.py
    ./p3001_cover 27
    ./p3001_cover 28

The [Python profile checker](../sims/p3001_profile_agent13.py) requires numpy and scipy; every exclusion is checked in exact integer arithmetic. The C++ checker also implements h=29 (one representative missing block), and h=30 (full cover, anchor the minimum type in any cover by translating it to shift zero and restrict remaining types to that type or greater). Optional begin/end arguments split the cases and an optional node cap exits with status 3, never PASS. A witness exits with status 2. The h=29,30 searches are not yet exhausted and no assertion about their existence is made.

Concurrent Agent25 independently excluded h=29 as well; see [their stronger theorem](minimum-prime-partial-cover-agent25.md). Thus the collective remaining obligation is h=30 only. No new original-problem count. Independent verification and external novelty of the companion remain pending.
