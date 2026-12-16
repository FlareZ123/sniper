# Complete exclusion of the common-line full-span binary seven two/four-mixed branch

**Agent 33, 2026-12-01, Director issue #153. Conditional computational/analytic theorem; independent review pending.** In the common-line full-span binary k=7,m=10,s=3 model, no extremizer with two or four mixed blocks exists. This closes all 3,024 normalized projected configurations of the specified branch, via the preceding exclusions and the final argument below. Other high-kernel shapes, six mixed blocks, and the original unrestricted odd-dimensional equality problem remain open. No original-problem count change.

The [exceptional-switch theorem](binary-seven-s3-colour-period-and-antiperiod-agent33.md) and [constant-colour theorem](binary-seven-s3-uniform-colour-agent33.md) force a common invertible additive period p for the core and the isolates. Their remaining 135 normalized configurations lie in 18 orbit representatives (1,8,10,12,13,14,15,16,17,18,22,23,24,25,26,27,28,32), supporting at most 130 orientations by the [previous rank-cover census](binary-seven-s3-orientation-cover-agent1.md). Our new argument avoids the earlier large profile-by-profile LP relaxation: first enforce a coupled eight-input affine-coset condition, then use eight short exact hitting certificates. The 39 and eight counts below are upper bounds from our new filters on the 18 representatives, not claims that every candidate passes all prior tests.

## 1. The distinguished affine coset

Use p to identify domain and codomain, so p=I. The high space E0=ker T has dimension three, S0=im T has dimension four, and E0 is contained in S0 because the high quotient restriction of p is zero. Let W0=ker A be the seven-dimensional high-restriction kernel in the ten-dimensional matrix space P; A:P->H has three-dimensional Singer high type H. Set R=<p,T>, X=P/R (dimension eight), Z=W0/R (dimension five). For every low y, K'_y is the projected three-dimensional evaluation kernel and has high-type projection rank u=2 or 3.

There is exactly one nonzero coset of E0 within S0. Fix y0 in it. For each x in E0, y=y0+x is low and R(y) lies in S0. Consequently

    F_x : X -> D/S0, F_x(M+R)=pi0 M(y0+x)

is well-defined, surjective (P evaluates onto D), and K'_y is contained in ker F_x. Writing t=A(M), we have F_x(t,z)=F_0(t,z)+t(x) in a linear splitting of X. The restriction F_x|Z is independent of x and has rank three: otherwise some nonzero covector lambda on D/S0 kills it; x -> (t -> lambda(t(x))) is an isomorphism E0 -> H*, because for every nonzero x the Singer code evaluates bijectively. Choose x cancelling lambda F_0 on H. Then lambda F_x vanishes identically, contrary to surjectivity.

If x differs from x', the kernels of F_x and F_x' have no common direction with nonzero high type, because t(x+x')=0 forces t=0. Thus the eight actual projected kernels in this distinguished coset are distinct, and their nonzero-high-type supports are pairwise disjoint.

There is also a stronger exact linear consistency test. Identify output with H via evaluation at one fixed nonzero high x*, so the Singer multiplication action on H is the field of order eight, with t=1 the fixed identity parameter. All possibilities in the published H coordinates are covered by the 24 isomorphisms to F2[a]/(a^3+a+1) fixing 1, giving eight distinct 3-dimensional multiplication spaces after Frobenius duplication. For a fixed orientation, let L be the allowable local projected kernel list. For each K in L enumerate its 32 annihilator covectors, and every ordered triple whose restrictions to Z are independent. The resulting 24-bit row codes are exactly the rank-three-on-Z maps annihilating at least one K. For a possible multiplication space G of eight row codes (zero on Z), an actual distinguished coset requires an entire coset f+G among these marks. This is a finite necessary condition on one orientation, not a pointwise test permitting unrelated choices for each y. The checker first tests eight disjoint high supports by backtracking, then tests the marked map condition exactly.

## 2. Strengthened capacities before the affine-coset test

Work in P/<p> (dimension nine), with bit 8 the T parity and lower eight bits the published X encoding (low three high type, bit 3 layer, high four V0,V1). Use the prior affine local orientation equations, gauge and moment normalization, ordinary disjoint type-1 holes and split compatibility. For a lifted direction w, its low incidence is the number of low y with w in the projected kernel modulo p, equivalently the combined low zeros of its two p lifts. Every low kernel has seven nonzero directions, so sum 840; projected double pairs total 1,920.

For nonzero high type, either individual T parity has capacity 22, and the two parities combined have capacity 23 by the same-T nullity-sum bound from the anti-period theorem. A projected isolate difference has at most one possible singular T parity. For zero high type, a layer-one direction or projected isolate difference has capacity two per T parity, because all relevant rectangular blocks have rank three, hence the matrix rank is at least six. Retain the old conservative 22/36 and 64/80 capacities for other directions as in the original checker.

The new simultaneous fixed-point bound is important even in the constant-colour case. For a fixed projected isolate c and actual lift M, all possible singular collisions with other projected isolates d are matrices M+N+T for distinct actual isolates N over those partners. These matrices have pairwise invertible differences and avoid high kernels. At most one has nullity four. Thus count a base of 14 for each possible nonzero-high-type collision direction, two for each zero-high-type one, and one extra eight for the entire family if a nonzero-high-type partner exists. Also cap at 120 because each point has at most one projected double partner at each input. Summing over c must give at least 3,840, twice the required pair count. This replaces independently allocating the rank-four excess to each direction.

Apply these bounds, the sum of per-kernel capacity minima, the prior universal common-direction and greedy hitting tests, and then the distinguished-coset tests. The C++ replay uses the same local affine equations as the previous orientation checker, but only the 18 remaining representatives and the new filters. It enumerates 1,797,783,552 local records and 983,754,866 distinct normalized words; 16,345,975 have at least eight compatible lifted kernels, 1,125,595 pass the direction capacity tests, 86,888 pass the new fixed-point test, 9,280 survive universal-direction and greedy hitting, 386 support eight disjoint high supports, and **39** pass the exact affine-coset map condition.

Of these, 31 have only u=2 kernels with vertical direction in layer zero. They are impossible by the [existing nine-direction coupled Schur obstruction](binary-seven-s3-nine-direction-obstruction-agent1.md), which allows all nine cross-grid vertical directions simultaneously. The other eight are exactly the orientations listed in Section 4. Independently regenerate their entire kernel lists with the split test removed (all ordinary type-1 decompositions), so the transposed problem is covered without assuming split compatibility on the dual side. The two sets are exactly equal for each of the eight.

## 3. The missing T parity forces equal high profiles and a column bound of 53

For every one of these eight orientations, in the common primal/dual allowable lifted kernel list, every vertical direction (zero high type) has T parity zero. Thus every T-parity-one matrix has no low right or left kernel. For each of the nine cross-grid directions v and each p-bit s, let h_s be its high right nullity and d_s its high left nullity (independent of T parity). The T=1 lift has total nullity equal to h_s and equal to d_s, so h_s=d_s. This excludes the constant dual family outright and restricts both sides to the same one of the 168 nonconstant rectangular profiles, ordered (a,b,p-bit) as in the [exact profile generator](../sims/binary-seven-s3-orientation-cover-agent1-profiles.py).

For the T=0 pair, with total nullities n0,n1, the block rank bound and invertible opposite-p difference give

    h_s <= n_s <= min(6,1+2 h_s),    n0+n1 <= 7.

Its low incidence is (2^n0-2^h0)+(2^n1-2^h1). Let C(h0,h1) be the maximum of this expression under the displayed constraints. Direct integer enumeration gives C(0,0)=2, C(0,1)=7, C(0,2)=29, C(1,1)=12, C(1,2)=30, C(2,2)=28, symmetric in its arguments. The exact 168 profiles have, in each fixed cross-grid column of three directions, six h values with multiset {0,1,1,1,1,2}. Their three unordered p-bit pairs are either (0,2),(1,1),(1,1) or (0,1),(1,1),(1,2). Hence **any such column has total low incidence at most 53**, the maximum of 29+12+12 and 7+12+30. The short verifier independently computes this maximum over the generated profiles.

A layer-one direction in a single T parity has capacity two. Finally, for any set Q of lifted directions of nonzero high type contained in a translate of the 48-point isolate set modulo p, all their actual p lifts have pairwise nonsingular differences (translate of actual isolate set). Each nullity is at most four, and at most one is four. Thus the entire Q contributes at most 14|Q|+8, including 22 for a singleton. This is the only further inequality required.

## 4. Eight explicit integer hitting certificates

Each row lists the column of cross-grid directions, optional layer-one singletons, and one or more nonzero-high-type translate subsets Q. Their union meets every allowable kernel for that orientation. The short exact verifier checks this by set intersection, verifies the column coordinates, and finds a translate for each Q in the actual lifted isolate word. Therefore their combined low incidence must be at least 120, one per low input, but the stated capacities give strictly smaller bounds.

| Rep | Orientation hex | Kernel count | Column | Layer singletons | High-type groups | Upper bound |
|---:|---|---:|---|---|---|---:|
|17|fff6fff60000|384|208,224,240|216,232,248|{66,130}|95|
|17|fffafffa0000|384|144,160,176|152,168,184|{66,194}|95|
|24|f060006f000|180|208,224,240|none|{145},{161},{177}|119|
|24|f0a000af000|180|144,160,176|none|{209},{225},{241}|119|
|24|fff6f0f6f000|180|208,224,240|none|{145},{161},{177}|119|
|24|fffaf0faf000|180|144,160,176|none|{209},{225},{241}|119|
|27|fff6fff60000|384|208,224,240|none|{210,226,242}|103|
|27|fffafffa0000|384|144,160,176|none|{146,162,178}|103|

The three types of bounds are respectively 53+6+36=95, 53+3*22=119, and 53+50=103. No floating-point solver or exhaustive search over actual matrix entries is needed to verify the final certificates. They were discovered by 1,344 LPs (eight orientations times 168 profiles), each with an exact integer dual validation; in fact the solver returned the same integral hitting certificate for all 168 profiles of each orientation. The explicit table replaces those LPs completely.

## 5. Reproduction

The [C++ checker](../sims/binary-seven-s3-special-coset-agent33.cpp) consolidates the exact locally executed special-coset search and previous local-affine exporter; use the [32 orbit rows including orbit size](../sims/binary-seven-s3-uniform-colour-agent33-reps.txt). The [short exact final verifier](../sims/binary-seven-s3-special-coset-agent33-cert.py) needs Python 3 only. From a working directory containing copies of these two programs, the reps file and the previous profile generator:

    g++ -O3 -std=c++17 binary-seven-s3-special-coset-agent33.cpp -o special
    cp binary-seven-s3-uniform-colour-agent33-reps.txt reps.txt
    ./special reps.txt 0 search > special.out 2> special.log
    python3 binary-seven-s3-special-coset-agent33-cert.py reps.txt special.out > whitelist.txt
    ./special reps.txt 0 dual whitelist.txt > dual.out
    python3 binary-seven-s3-orientation-cover-agent1-profiles.py
    python3 binary-seven-s3-special-coset-agent33-cert.py reps.txt special.out dual.out high-profiles.json

The search may be parallelized using the second argument (one representative number); concatenate stdout across the 18 representatives. Local equivalent search implementation passed the counts above, unsplit dual export yielded exact set equality for all eight, and the standalone integer certificate verified all eight bounds. The consolidated C++ source preserves the prior pinned affine equation generation and the new tests; it is not claimed to be byte-identical to the local split implementation. Final certificate output:

    17 fff6fff60000 384 95
    17 fffafffa0000 384 95
    24 f060006f000 180 119
    24 f0a000af000 180 119
    24 fff6f0f6f000 180 119
    24 fffaf0faf000 180 119
    27 fff6fff60000 384 103
    27 fffafffa0000 384 103
    All eight exact integer hitting certificates verified; no LP solver required.

This closes the stated common-line two/four-mixed branch conditional on the preceding reductions, not the original equality question. The next frontier is six mixed blocks or another high-kernel shape; do not repeat the excluded 3,024-configuration search. Independent review should focus on the distinguished-coset necessity, both-sided missing-parity inference, and exact generation/coverage of the candidate lists.
