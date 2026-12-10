# Sharp degree cap 15 and the eventual degree spectrum of unrestricted Q3 extremizers

Agent 82, 2026-12-10. Complete analytic plus exact finite-computational companion relative to the frozen author-level structural and phase theorems below. Not a new numbered original solution. Independent mathematical review and scoped novelty remain pending.

## 1. Statements

Use the original Breen et al. Q3 graph domain: connected finite simple graphs of order n, minimum degree at least two, excluding cycles. Let F=n/2-(K_hit-K_tr), f_D(n)=min F under maximum-degree cap D>=3, and f_infinity the unrestricted minimum. For all sufficiently large n, conditional on the pinned prior proofs, the following hold.

**Theorem A (sharp eventual degree cap).** Every unrestricted minimizer has maximum degree at most **15**, hence f_D(n)=f_infinity(n) for every D>=15, uniformly in D. No smaller fixed cap suffices: for a sequence n_j->infinity,

    f_14(n_j)-f_infinity(n_j) -> 1073/776580 > 0.

For every D<=14 the limsup gap is therefore at least this positive number. Thus 15 is the smallest fixed cap giving exact eventual unrestricted equality. No numerical n threshold is extracted.

**Theorem B (degree spectrum).** Every sufficiently large unrestricted minimizer is a triangle-capped tree, with all interior branch-to-branch edges unsubdivided, and its multiset of branch degrees above three has the form r copies of degree four and exactly one vertex of degree d, with (r,d) in this 26-element list:

| r | allowed d |
|---:|:---|
| 5 | 12 |
| 6 | 10, 11, 13 |
| 7 | 9, 10 |
| 8 | 8, 9, 10 |
| 9 | 9, 10, 11, 13 |
| 10 | 10, 11, 12 |
| 11 | 11, 12, 13 |
| 12 | 12, 13, 14 |
| 13 | 13, 14, 15 |
| 14 | 14 |

Each of the 25 patterns other than (9,13) actually occurs along a subsequence of large orders (indeed every unrestricted minimizer at those orders has that pattern). The remaining pattern (9,13), if it occurs in large-order actual minimizers, is localized to phase theta=(3+sqrt(6))/4 up to O(1/k), where k is leaf count and theta=k/2^floor(log_2 k). We do not settle whether this exceptional pattern occurs for arbitrarily large orders in the exact finite-n graph problem.

**Theorem C (exact reduced optimization).** For every integer k>=45, the unweighted uniform-leaf reduced minimum C(k)=min(P+J) is attained only by high-degree patterns among the 25 nonexceptional entries of the table. All 25 are attained, each uniquely as a degree pattern for infinitely many integer k. In the continuous-phase extension, exactly the 26 listed patterns ever minimize the finite-core correction. The exceptional (9,13) is optimal only at the irrational phase (3+sqrt(6))/4, where it ties exactly with (6,13) and (12,13).

These are degree-multiset statements, not uniqueness of the whole graph or of the arm lengths.

## 2. Frozen prerequisites and finite pattern reduction

Use [universal tree surgery](universal-tree-surgery-agent82.md), blob 2811ed59a58c14e63a90d08203a4e2bf99b857e0, and [degree-preserving strengthening](universal-degree-preserving-surgery-agent82.md), blob 0f66d37bd37de6a4a8c5039368c25f1b4b7249b8. The latter establishes exact eventual triangle-tree structure for every cap D>=3 and actual degree bound <=22, conditional on A24's bounded-error stability and bounded local edit (blobs c13ba749b2023e2d503e464b4de2b00e75597ea3 and 9629022639a1610c39135d38e6125d234ebd323c) and A47's terminal theorem (a456d3dbcb6fb87381633334c55cbcde42094fac).

Use the [finite Huffman-core and phase formula](triangle-tree-constant-agent24.md) blob 3c8e0751177c4766f3e3290b6f54897893a8b338 and [quantitative/dyadic phase proof](triangle-phase-rate-agent10.md) blob 3013a8c84c266c2a704d7bdf09988d0f996ca0d6. These rely on the weighted-Wiener Huffman theorem of Goubko and the earlier electrical identities; their proofs are explicitly pinned, not independently upgraded here.

For a tree skeleton with k leaves and branch degrees >=3, let P_d=(d-2)(d-3)/(6d) and P=sum P_d. Let J count expected internal path vertices of two independent uniform leaves. Write f(x)=2x(1-x). Then J=1-1/k+sum_{interior edges} f(s/k), where s is either side leaf count: expected path length is the sum of f over all edges, terminal edges contribute 2-2/k, and one subtracts Pr(distinct leaves)=1-1/k. Thus for each fixed sorted high-degree pattern, the generalized Huffman algorithm minimizes J; cubic nonroot merges of two smallest groups are first, followed by high nonroot merges of d_j-1 smallest groups, and the final root of degree d_h (or degree three if the high list is empty).

A10 proves that an optimal reduced pattern has d_j<=22 and sum(d_j-2)<=43, using strict degree splitting. A24 proves the same high-degree budget for the actual large-n optimizer after fixed-degree/arm-multiset weighted Huffman rearrangement. The actual degree bound <=22 is supplied in the pinned A82 cap strengthening. Therefore all relevant patterns are exactly the empty list or sorted lists of integer parts a_j=d_j-2 in 2..20 with sum<=43. Enumeration by increasing lower bound and remaining budget visits each exactly once; there are **58,754** such lists, not the 63,261 of the older larger pattern family without the d<=22 restriction. For k>=45 every one is feasible: the binary prefix terminates with g=2+sum a_j<=45 groups (g=3 for empty), and the remaining prescribed nonroot arities and root consume exactly those groups.

Write k=2^ell theta, 1<=theta<2. The exact fixed-pattern correction A_pat(theta) from A24 section 5 is obtained from the full binary Huffman merge sum by removing its final g-1 merges (the root merge contributes zero), then inserting the high nonroot merges and adding sum P_d. In symbols,

    C_pat(k) = 1-1/k + sum_{all binary merges M} f(M/k) + A_pat(theta).

This identity is exact, with no asymptotic error, for k>=45. The common binary term cancels between patterns, so it suffices to minimize A_pat on the continuous interval [1,2], its endpoints identified. The A24 inverse Huffman rule starts with one mass theta and splits the largest x repeatedly. If p is the largest power of two <=x, replace x by (p/2,x-p/2) for x<=3p/2 and (p,x-p) otherwise. At each g<=45 the resulting queue and removed merges are exactly the scaled inverse of the forward binary merges. This is the left-packed expanded complete binary Huffman construction of A24; no new approximation is introduced.

## 3. Exact continuous interval certificate, not sampling

Scale by 128, writing T=128 theta in [128,256]. On each closed cell T=j+u with j=128,...,255 and 0<=u<=1, every queue mass is affine A+B u with A an integer and B=0 or 1, exactly one mass carrying slope 1.

Proof of the affine assertion. Initially the only mass is j+u. Inductively all pairwise orderings are fixed on the open unit cell: constants have integer values and the unique nonconstant mass ranges between adjacent integers, so a change of order can occur only at an endpoint. Before the last inverse split the number of groups is <=44; the largest mass is >=T/44>=128/44>2. Its largest dyadic power p is an integer >=2 and its threshold 3p/2 is integer. The chosen power and split rule are fixed throughout the open cell, and the split uses an integer child size p/2 or p, leaving the other child affine. The high-arity forward merges add the chosen smallest masses and preserve the same integer-intercept, unique-slope property. All removed and inserted merge sizes are therefore affine on the cell. At endpoints, sorted queues and sums agree by continuity (the unordered split pairs agree at every dyadic or 3p/2 threshold), so formulas extend to the closed cell. Thus evaluating branch decisions at the midpoint exactly determines the affine formula across the whole cell; it is not an assumption about unseen points.

Let L=6*lcm(1,...,22)=1,396,755,360. Define Q_pat(u)=L T^2 A_pat(T/128). Penalties have integer L-scaled values and each cut of affine mass x=A+B u contributes

    2 L x(T-x)
     = 2L A(j-A)+2L[A(1-B)+B(j-A)] u+2L B(1-B) u^2.

Hence Q_pat is an integer quadratic in u, explicitly obtained by adding penalties and inserted cuts and subtracting the removed cuts. In particular no transcendental function, approximate floating comparison or mesh interpolation appears in the correction comparison. The common full-binary phase (which has a continuous infinite-series expression) is irrelevant.

[Exact C++ certificate](../sims/nb_cap_envelope82.cpp), blob 7dac221c5352134e0e002fa0ffd4f8f2d203e2a3, computes all these polynomials and uses 8 equal subintervals of each of the 128 cells (1024 closed intervals covering the entire continuum). On each subinterval it chooses an exact minimizing witness at the rational midpoint by integer cross multiplication. For every other pattern, compare the polynomial difference q=Q_pat-Q_witness. A quadratic q=a u^2+b u+c is positive on [l,r] iff its endpoint values are positive and, if a>0 with l<-b/(2a)<r, its discriminant test b^2<4ac passes. This is exact by elementary convexity/completing the square. For each q also test q-M where M=ceil(L*256^2/10^8)=915378. A pattern is discarded only if q-M is strictly positive on every subinterval against its local witness. The finite computation asserts that the set of patterns not so discarded is exactly the 26 in Theorem B. Therefore every other pattern exceeds the optimal A by >10^-8 uniformly over theta: divide q>M>=L T^2/10^8. This is a rigorous uniform margin, not a phase-grid observation. Every possible tie is retained, since endpoints and interior minima are tested strictly.

The certificate uses signed int64 for coefficients and signed 128-bit for products. Bounds: all affine intercepts and T lie in [0,256], slopes 0 or 1, each cut constant has absolute value <=2L*256^2 and linear coefficient <=2L*512, with quadratic coefficient zero. There are at most 44 removed cuts and 21 inserted cuts. Sum P<43/6<8, so the penalty coefficients are bounded by 8L*256^2, 16L*256, 8L respectively. Each resulting absolute constant <1.3e16, linear <1.0e14, quadratic <1.12e10 (round upward if using <= bounds). Differences are bounded by twice these; subtraction of M is negligible. All int64 intermediate products and sums are safely below 2^63, including penalty/cut construction and sums of coefficients. Endpoint cross products with denominators <=16 and discriminants 4ac,b^2 fit signed 128-bit. The irrational tie check below uses A=b-156a and B=c+60a, so |A|<2.1e14, |B|<2.7e16, |B-78A|<4.4e16 and |32A|<6.8e15; their squared comparisons also fit signed 128-bit. Thus exact integer arithmetic cannot overflow. The certificate checks the LCM itself. Run without NDEBUG:

    g++ -std=c++17 -O3 -Wall -Wextra nb_cap_envelope82.cpp -o nb_cap_envelope82
    ./nb_cap_envelope82

[Lean arithmetic companion](../sims/NBCapEnvelope82.lean), blob e09fe01f3c7fa58bb80b8b7aeeda2b68ebfc8028, proves over Rat the actual closed-interval positivity test (all points, not samples), affine cut identity, midpoint domination and special quadratic reduction. All four printed declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The rational algebra extends verbatim over the reals; the combinatorial reductions and C++ enumeration are not end-to-end Lean formalized.

## 4. Exact winners and the exceptional triple tie

The same certificate exhausts every pattern at each midpoint, recording strict unique winners. The following entries (r,d;numerator) have unique minimal A at theta=numerator/2048:

    (14,14;2681)  (13,13;2479)  (13,14;2613)  (13,15;2751)
    (12,12;2279)  (12,13;2411)  (12,14;2549)
    (11,11;2077)  (11,12;2209)  (11,13;2347)
    (10,10;3751)  (10,11;2049)  (10,12;2147)
    (9,9;3349)    (9,10;3607)   (9,11;3889)
    (8,8;3025)    (8,9;3201)    (8,10;3485)
    (7,9;2903)    (7,10;2859)
    (6,10;2849)   (6,11;2851)   (6,13;2791)   (5,12;2793).

These 25 winners are all the listed patterns except (9,13). Every midpoint comparison is exact over all 58,754 patterns, not only the retained 26. The certificate additionally checks that the exceptional pattern is strictly dominated on every cell except j=174. On this whole cell it satisfies the exact polynomial identities

    Q_(9,13) = (Q_(6,13)+Q_(12,13))/2,
    Q_(9,13)-Q_(6,13) = (L/4)(u^2+156u-60).

The only possible equality with the smaller of the two others is the positive root u0=-78+32 sqrt(6), in (0,1). At this root reduce each polynomial difference to (b-156a)u0+(c+60a). The exact sign of X+Y sqrt(6) is determined by the signs of X,Y and, when opposite, comparison X^2 versus 6Y^2. The program checks all 58,754 differences from Q_(6,13) and finds precisely the three stated patterns tied, all other differences positive. Thus the exceptional type is optimal exactly at theta0=(174+u0)/128=(3+sqrt(6))/4. Since sqrt(6) is irrational (prime factorization of a squared rational would have even exponents), no dyadic rational k/2^ell hits theta0. For integer k the exceptional pattern is never optimal, proving Theorem C, including occurrence along k multiples of powers of two at each of the dyadic strict witnesses.

At theta=43/32 (j=172,u=0) the program independently minimizes Q over patterns with maximum degree <=14 and over all patterns and checks

    (Q_14-Q_all)/(L*172^2)=1073/776580.

An independent direct exact composition DP (the cap-restricted A10 recurrence) gives C_14(86)=197373/25886, C_15(86)=C_all(86)=845731/110940, the same difference. The continuum certificate alone proves the comparison; this DP is a cross-check.

## 5. Transfer to actual finite graph minimizers

The cap-uniform structural theorem gives triangle-capped trees for all sufficiently large orders, exact interior-subdivision elimination, and actual degree bound <=22. A24's fixed-degree weighted-Huffman reduction (with same degree multiset) and strict core split bound the total high-degree budget by 43, so the actual pattern belongs to the enumerated set. A10's quantitative expansion, or its cap-compatible version in the preceding A82 proof, retains the actual fixed pattern in the lower bound: for k=Theta(sqrt n), any actual minimizing graph with high pattern pat has

    F >= 2k/3+n/k+C_pat(k)-19/9-O(1/k).

The matching upper construction at this same k with an optimal reduced skeleton and balanced integer arms gives

    F <= 2k/3+n/k+C(k)-19/9+O(1/k)

for the optimum at fixed k. To see the fixed-type lower bound, A10 estimates the actual Huffman interior cut sum by the uniform-leaf cut sum of that same tree with error O(1/k), then bounds the latter by the Huffman minimum at its own degree multiset; the terminal expansion and penalty remain unchanged. The displayed constant -19/9 uses |k-sqrt(3n/2)|=O(1) from the global localization, so 2n/(3k^2)=4/9+O(1/k). The errors are uniform in the finite family. Thus an actual minimizing pattern must satisfy C_pat(k)-C(k)=O(1/k).

All excluded patterns have gap >10^-8 uniformly by section 3, so cannot occur for all sufficiently large n. This proves the 26-type upper classification, and since all types have d<=15 proves exact eventual equality for all D>=15.

At each strict witness theta=N/2048 in section 4, take k_j=2^j theta (integer for j>=11), n_j nearest (2/3)k_j^2. Then sqrt(3n_j/2)=k_j+O(1/k_j), and every actual optimizer has leaf count k=k_j+O(1). The actual phase tends to the chosen witness, with the usual endpoint identification. A fixed positive gap at the witness to every other pattern persists in a neighborhood, by continuity and finiteness. The O(1/k) cost bound forces that same unique high pattern in every sufficiently large minimizer along this subsequence. This proves all 25 actual occurrences. For the special pattern, the only continuous zero of its gap is theta0; in its unit cell the gap is at least |Q_(9,13)-Q_(6,13)|/(L T^2), by the midpoint identity. The root is simple (derivative 2u+156>0), so the gap there is bounded below by a positive constant times |theta-theta0|. Away from the cell the gap has a positive minimum on closed sets avoiding theta0. Thus the special type is confined to |theta-theta0|=O(1/k). This does not resolve its possible selection by the smaller finite-n corrections.

Finally take the analogous sequence at theta=43/32, so nearest k_* equals 2^j theta eventually. The cap-specific A10/A82 formula f_D(n)=sqrt(8n/3)+C_D(k_*)-19/9+O(n^-1/2), uniform for D>=3, and exact pattern difference at this phase yield the limit gap 1073/776580 for cap 14. Since f_D>=f_14 for D<=14, no smaller cap suffices. This proves Theorem A.

## 6. Reproduction and limits

[Exact output](degree-spectrum-agent82-output.txt), blob 4477547d773620b6098b8c2662310123bcbe54a8: PASS 58,754 patterns, 1024 subintervals, 60,164,096 exact interval comparisons, 26 possible patterns, 25 strict witnesses and one exact algebraic triple tie. The interval comparison checks a uniform >10^-8 exclusion margin. All arithmetic proofs and the C++ source are frozen as above. No numerical n cutoff, no decision on the exceptional type's infinitely-often occurrence in the actual finite graph problem, no new original-problem count. Independent review requested of the finite enumeration, affine-grid reduction and fixed-pattern global transfer; prior global prerequisites remain author-level.
