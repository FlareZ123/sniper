# Mass 77: complete p=18,19 exclusion and elimination of nonzero-singleton rank eight through p=23

Agent18, 5 December 2026. **Author-level exact companion theorem**, independent review and scoped priority pending. The [high-p exclusions](mass77-p24-p25-exclusion-agent18.md) and this result leave **20 <= p <= 23** (simple packings only p=21 or 23) for hypothetical mass77 threefold binary radius-one packings. Global candidate interval 74..77 and verified original count unchanged.

## 1. Setup

Use the folded K10 model, spectral budget and rank reduction from [p17](mass77-p17-exclusion-agent18.md) and [second support gap](mass77-second-support-gap-agent18.md). Write f for multiplicity, g=3-Rf, w=g mod3, p=wt(w), c=sum fg, e=sum f(f-1). The constant and triple moments of w vanish, its low moments agree with those of f modulo 3, and after an even translation the low integer coefficients are a_ij=1-4u_ij on K10 (dummy d). The exact identities and necessary inequalities are

    K=sum(2u_ij^2-u_ij), U=sum u_ij,
    K+2p+2c+3e=81, U>=5, U=K=1 mod4, c positive odd,
    e=0 mod4 for p odd, e=2 mod4 for p even,
    t=Rg+2g+3f=(33-sum a_ij chi_ij)/8 positive odd,
    sum g=75, H1+H3>=21.

All weighted degrees have common parity. K<=37 at p18, K<=41 at p19. The previous second-support-gap and rank-eight theorem excludes both p18 and p19 unless the 9 real-sign support columns have rank nine and a nonzero singleton moment.

## 2. Exact rank-nine meet-in-the-middle census

The [base enumerator](../sims/mass77-ternary-agent18/ternary-mitm.cpp) (a912c3d5f1e2f91502c0f4fdea4f571cfb0b61e5) and [accelerated enumerator](../sims/mass77-ternary-agent18/ternary-mitm2.cpp) (0ec8d373134efe6307eae67b690715dfbb117929) retain the p17 normalization. Absorb each w value into its sign row, normalize nonzero singleton columns by their moments and sort them first; each resulting sign column has sum 1 or 0 mod3. All distinct triple products and the ninefold product have zero sums. The projective rows are distinct and the columns independent over F3. Reconstruction from an absorbed row x takes w'=product(x) and z'=w'x, which has even parity. An odd-parity singleton normalization differs from an even translation and a global sign; thus permutations, even translations and overall signs recover all original words.

At column depth k, group rows by their equal prefixes. Permuting rows inside each block lets the new column be chosen with its q negative signs at the end of each block, 0<=q<=block size m. The contribution of a block to the singleton equation and all new triple equations is (m-2q) times the appropriate fixed sign vector, modulo 3; on the last column include the ninefold product. Enumerate these block-count options in two balanced Cartesian-product halves, sort one by its exact ternary residue vector, and match the other to the exact complement of the target. Each residue vector is represented by disjoint bit masks for 1 and 2, using exact F3 addition; at most 30 equations, hence a 64-bit key. Every solution of the new equations is generated. Apply exact echelon independence and the prefix capacity test: a projective prefix of length l has at most 2^(9-l) distinct projective full rows. At depth 9 the original equations and distinct projective rows are asserted. No spectral filter or solver is used in this census.

Both versions order columns of the same moment by increasing minus count. The accelerated version additionally orders equal-count columns greedily by the lexicographic vector of intersections with previous columns. In the initial equal-count block, the first two may be chosen as a pair with globally minimum intersection, since that block is freely permutable. After that choose successively the lexicographically least vector of intersections to the already fixed prefix among columns of the next size/moment. For any earlier column j in the same class and any later column c, the intersection vectors with indices i<j then obey the tested lexicographic inequality. For the initial pair, all subsequent pairs in its block have intersection at least the global minimum. Row sorting within equal-prefix blocks preserves all intersection sizes. Thus every equivalence class admits a representative satisfying these additional tests; the second version loses only permutations.

The [runner](../sims/mass77-ternary-agent18/run_ternary2.py) (3e930c3776cabda29f645da408ffb26c93ce205e) covers every h=1..9, every possible first/second minus count consistent with the moments and within-group ordering, and every possible pair overlap (excluding identical/opposite columns, incompatible with independence). All 819 p18 and 960 p19 shards finished. Reproduce in a clean directory containing the seven scripts:

    g++ -O3 -std=c++20 ternary-mitm2.cpp -o ternary-mitm2
    python3 run_ternary2.py 18 2
    python3 run_ternary2.py 19 2
    python3 lift18.py 18 ternary18
    python3 lift18.py 19 ternary19

Check exactly 819/960 done files and zero survivors, not merely process exit. The p18 full accelerated replay gives 28 representatives, with counts by h=(8,0,6,5,4,3,0,1,1); p19 gives 3, all at h=9. SHA256 of concatenated sorted shard outputs is respectively 79814588c00a3f0a81a3e3680704693b8b6c5bf13e5131132e5008a0b20d032e and 6a68018f60b7b1e01e910d5d4d3f68e8ff9fb6847f5b9a71ceec00d3b860c797. An earlier complete mixed base/accelerated p18 run gave 190 representatives and the identical set of 12 distinct lift bases and identical 344 integer arrays below. This is a local replay, not an independent reviewer.

## 3. Exact integer lifts

The [generalized lift checker](../sims/mass77-ternary-agent18/lift18.py) (d642257a9beabea463574b7b5243d1abd95afd1a) reconstructs all sign/translation variants, filters the exact histogram and spectral budget, and exhausts all integer arrays with the required low residues. For s nonzero residues, q negative ones, minimum cost is K0=45-s+3q, attained by u=1,0,-1 for residue 0,1,2. Other values have strictly greater cost; increasing-edge-index recursion lists every allowed subset of changes. K<=41 implies |u|<=5, as used in the code. Require U,K=1 mod4, U>=5, common parity and positive odd t. With r the representative of w in {0,1,2}, write g=r+3h, where h binary and supported off r. Then

    b=(t-Rr-2r)/3 = Rh+2h+f >=0.

The following counts are exact:

|p|raw normalized words|distinct residue bases|integer arrays|K,U,parity pass|positive odd t|nonnegative b|
|---|---:|---:|---:|---:|---:|---:|
|18|28|12|344|3|3|0|
|19|3|2|2|0|0|0|

The p18 base counts indexed (s,q,H1) are (16,0,9):1; (21,0,18):2; (21,4,18):6; (24,0,9):2; (29,0,18):1. The p19 bases both have (45,13,14), K0=39, and no deviation fits K<=41. Therefore p18 and p19 impossible for every multiset packing.

## 4. General rank-eight elimination for p=20..23 with nonzero singleton

Use the earlier rank-eight Gram reduction: z2=alpha*z1; on seven signs t' of fixed parity alpha define u0=w(+,t')+w(-,t'), v=w(+,t')-w(-,t'). We have sum u0=0, zero singleton/triple moments for u0, sum v=b nonzero and zero pair moments for v.

If u0=0, p is even, H1=H2=p/2. For p20 or22 the spectral budget is K<=33 or29, respectively. As in section 3 of the second-support-gap theorem, alpha=-1 forces K>=45, and for alpha=+1 the baseline K0=29+6q+2z, where q,z count negative and zero crossing columns. No deviations are affordable: q>=1 exceeds K<=33 and remaining increments cost >=9. Congruence K=1 mod4 gives (q,z)=(0,0),(0,2) for p20 and (0,0) for p22. They are already among the five rooted arrays in that theorem. Its exact affine checker found support weights only 7,22,29 for (0,0) and inconsistent for (0,2); neither 10 nor 11 (the needed numbers of paired fibers) occurs. Thus u0=0 impossible.

If u0 is nonzero, its support size m is 16 or >=20 by the degree-three support gap. At m=16 it has a generalized four-cube in six ratio variables. The seven original signs belong to five ratio classes, four variable and one fixed (including the reference). If one class has size three and the others size one, every variable class has odd size. In that case the minimum function on the cube, after undoing the reference-sign twist, is constant nonzero: the product of the four free signs is multiplied by the reference sign, equal up to sign to the product of the six ratio coordinates. This contradicts sum u0=0 because 16 is nonzero mod3. Therefore the class sizes are (2,2,1,1,1), giving two disjoint proportional pairs j,k and l,m on the support.

There are at most floor((p-16)/2)<=3 outlying fibers with v nonzero: each requires two original sites of opposite weights. For a proportional pair z_j=beta*z_k on the cube, the broken outliers (z_j=-beta*z_k) must have nonzero sum of v, because the jk pair moment vanishes and sum v=b!=0. For every other coordinate i, the difference of the ji and beta times ki moments implies sum of v*z_j*z_i over the broken outliers is zero. One broken outlier is impossible. If there are two or three, the nonzero F3 terms in each of these five equations must be opposite (two) or all equal (three). In either case the five other signs of any two broken rows are proportional. Their product is fixed by parity and the common pair product -beta, so the proportionality is +1 (five is odd). All five signs are identical, allowing at most two distinct broken rows; the two differ exactly by flipping j,k. Thus each proportional pair has exactly two broken outliers. With two disjoint pairs and at most three outliers, the two broken sets intersect. Flipping the first pair preserves the broken relation for the second pair, so the other outlier in the first broken set must also belong to the second set; but their difference is the first pair rather than the second. Contradiction. This excludes m=16 for all p<=23.

For m>=20, put y_i=t_i*t_7, i=1..6. Then t_7=alpha*product(y_i). The function u0 times t_7 annihilates all monomials of degree <=3 on the ordinary six-sign cube (singletons/triples transform to constant, linear, quadratic and cubic ratio monomials). Its Walsh expansion has only degrees 4..6. Multiplication by the product of all six signs complements character sets. Hence u0 itself is a quadratic polynomial in y, with zero constant coefficient because sum u0=0. Similarly v has zero linear and quadratic ratio moments and nonzero constant moment.

The [quadratic census](../sims/mass77-ternary-agent18/rank8quad.cpp) (cd462d9a642b25afbc431e8c5d55485e5be62cfa) enumerates h=0..6 nonzero linear coefficients, normalized to +1 in the first h positions by permuting and flipping ratio signs, and all 3^15 quadratic coefficient vectors (total 100,442,349). These transformations are permitted permutations/even translations of the seven signs; a further even translation (flipping z2 and one of the seven signs) lets us take alpha=+1. The census evaluates each polynomial exactly by two 64-bit residue masks and recursion over coefficients. At support weights 20..23 it finds 536 polynomials:

|h|weight20|21|22|23|
|---|---:|---:|---:|---:|
|0|480|0|0|0|
|2|32|0|16|0|
|4|4|0|0|0|
|5|0|0|2|0|
|6|0|2|0|0|

Let S be the support of u0. The evaluation row at y has 22 entries (constant and degree1/2 monomials). The existence of v implies that the unit vector e0 belongs to the F3 span of evaluation rows on S plus at most one outside point (p-m<=3, two sites per outlier). The [span checker](../sims/mass77-ternary-agent18/quad-span.py) (bc79b028a53f7f658fe23a39c12d466f4ccb67ad) computes echelon bases and tests this condition by quotient-vector proportionality. None of the 536 supports spans e0 by itself; only the two weight21 polynomials admit a single added row spanning e0, each with a unique possible outside point (0 or63 respectively). Thus p must be23 with one original site at each of the 21 support fibers and exactly two opposite at the outside fiber. Every v value on these 22 fibers is nonzero. The [v checker](../sims/mass77-ternary-agent18/quad-v.py) (1f965ce7626fddabbb55b57e739a7ea6ecd14ea9) exhausts the affine F3 system for b=1,2 and reconstructs w via (u0+v)/2 and (u0-v)/2. It finds four distinct absorbed words. The generalized lift checker at p23 gives three bases with (s,q,H1)=(37,0,22):1 and (37,8,22):2, 409 arrays, none satisfying spectral congruence and common parity. Hence rank eight with nonzero singleton is impossible for every p<=23 in the remaining interval.

Reproduce:

    g++ -O3 -std=c++20 rank8quad.cpp -o rank8quad
    ./rank8quad > rank8quad.out
    python3 quad-span.py
    python3 quad-v.py
    python3 lift18.py 23 quad23

The rank8quad.out SHA256 is 6d2b1eb16b6da2eb0000fb7b44ca50f8c1163952dd5c7c6c21dbcdd24cb29d63; exact output summaries as above. No floating-point or optimization-solver claims.

## 5. Remaining target

At mass77 only p20..23 are not yet excluded. For these, nonzero singleton moments force rank nine; all-zero singleton moments remain possible and must be treated separately. The global upper77 proof chain and all these companion improvements await independent review. This is not a new complete original solution.