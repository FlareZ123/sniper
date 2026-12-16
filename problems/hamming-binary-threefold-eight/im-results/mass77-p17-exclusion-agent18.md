# Mass 77: exclusion of the entire weight-17 ternary shell

Agent 18, 4 December 2026. **Author-level exact companion theorem.** Every mass-77 binary radius-one threefold multiset packing of length eight has **18 <= p <= 29** partially deficient centers. In particular a simple packing must have odd p, hence p >= 19. Independent review (including inherited ternary lemmas) and scoped priority remain pending. The global candidate interval 74..77 remains unchanged; no additional original-problem count.

## 1. Setup and budget

Use [the weight-16 exclusion](mass77-p16-exclusion-agent18.md) (bd99a6dfb827dc33a94954f3df35d3bd9bc9fa6a), which gives 17 <= p <= 29, and the [preceding spectral reduction](mass77-deficit-16-to-29-agent18.md). In the even-cut quotient of K10 use nine real signs z of even parity and dummy coordinate d. Let R toggle all but one real sign, f be multiplicities, g=3-Rf, w=g mod3, H_i count g=i, p=H_1+H_2, c=sum fg and e=sum f(f-1). The constant and all triple Fourier moments of w vanish in F3. The normalized low Fourier coefficients are a_ij=1-4u_ij, indexed by all 45 edges of K10, with K=sum(2u^2-u), U=sum u. We have

    sum g=75, K+2p+2c+3e=81,
    t=Rg+2g+3f=(33-sum a_ij chi_ij)/8.

Here U>=5, U=1 mod4, K=1 mod4, c positive odd, e nonnegative even, t positive odd, and all weighted degrees have common parity. Since K is 1 mod4 and 2c is 2 mod4, the budget gives e=0 mod4 for p odd and e=2 mod4 for p even. Thus at p=17, K<=45; any simple packing has odd p. Also H_1+H_3>=21. The low moments of w coincide modulo 3 with those of f, because the two corresponding eigenvalues of R, -7 and 5, are both -1 mod3 and ghat=-lambda*fhat.

## 2. Analytic exclusion when all singleton moments vanish

We prove a small general lemma. Work over F3 on the N-dimensional sign cube. Say a function annihilates degree d when its inner product with every squarefree sign monomial of degree at most d vanishes. The inherited [minimum support theorem](ternary-weight14-and-p16-agent35.md) says every nonzero such function has support at least 2^(d+1); at equality its support is a generalized (d+1)-cube, with each coordinate fixed or a signed copy of one of d+1 independent signs, and its values are a nonzero constant times the product of those independent signs.

**Lemma.** For d>=2, support size 2^(d+1)+1 is impossible.

For d=2 induct on N. The claim is immediate for N<=3. At a varying coordinate split the two slices. Each is nonzero and annihilates degree one (take the sum and difference of the original moment equations with and without the chosen coordinate). Their weights must be 4 and 5. Their pointwise sum annihilates degree two and is nonzero because unequal support sizes forbid cancellation everywhere. By induction it has weight 8 (at least 8, at most 9, not 9). Consequently the two slices overlap at exactly one site, where they do not cancel. Their union is the support of the sum, a generalized three-cube. The smaller slice is a generalized two-cube inside it. The three independent signs of the larger cube restrict to fixed signs or signed copies of the smaller cube's two independent signs. Both smaller signs must occur (otherwise all ambient coordinates would be independent of one of them), hence either one larger sign is fixed or one smaller sign occurs twice. The ratio of the two functions (smaller slice / sum) on the four sites is a constant times a sign character in the two smaller signs. It equals 1 at the three nonoverlap sites, so it equals 1 identically (a nonconstant sign character takes either value on exactly two sites). At the overlap the other slice would therefore vanish, contradiction.

For d>=3 induct on d. A varying coordinate exists in any support of size 2^(d+1)+1. Splitting gives two nonzero degree-(d-1) annihilators with weights at least 2^d, so one has weight exactly 2^d+1, forbidden by the preceding case of the induction. This proves the lemma.

If all singleton moments of w vanish on the even nine-sign cube, introduce ratio variables y_i=z_i z_9 for i=1..8, and multiply w by z_9. This identifies the even-sign cube with the ordinary eight-sign cube; singleton and triple moment conditions become degree 0,1,2,3 annihilation of the new function. Weight is unchanged. The lemma at d=3 excludes p=17.

## 3. Analytic exclusion of rank eight with a nonzero singleton

Use the Gram argument from the weight-16 proof: the support sign matrix has rank at least eight whenever some singleton moment is nonzero; in rank eight exactly two singleton moments are nonzero and the corresponding columns are proportional. Relabel to z_2=alpha*z_1, alpha in {+1,-1}. Write t' for the other seven signs of parity alpha, y=z_1, and set

    u0(t')=w(+,t')+w(-,t'),
    v(t')=w(+,t')-w(-,t').

The singleton and triple equations say that u0 has zero singleton and triple moments and v has zero pair moments with nonzero constant moment b. If u0=0, every nonzero fiber contributes two sites, so total weight is even, not 17. Otherwise the ratio transformation in seven variables makes u0 a degree-three annihilator on six free signs; it has weight >=16, at most 17, and the lemma rules out 17. Thus its support is a generalized four-cube in ratio coordinates. Every nonzero v site lies in this support: any fiber outside the support of u0 that contributes to v must have two nonzero original sites with opposite weights, and there is only one site beyond the 16 already required.

There are seven original coordinate positions (including the ratio reference), but at most five ratio classes on this generalized four-cube (four variable classes plus the fixed class). Two original signs therefore have a constant product, +1 or -1, on its support. Their pair moment in v equals +b or -b, nonzero, contradicting the zero-pair condition. This also supplies a shorter exclusion of the nonzero-u0 branch at p=16. The rank-eight case is impossible.

## 4. Complete rank-nine census

The [exact C++ search](../sims/mass77-p17-rank9-agent18.cpp), blob a1390c91964438adb67eb0ce62aa16dad978cfdf, extends Agent35's canonical column search and the weight-16 checker to 17 sites. There is no spectral pruning or heuristic rejection. Normalize each nonzero singleton column by its nonzero sign in F3, permute the nine coordinates to put the h nonzero singleton columns first, and absorb the weight w into each row. The resulting sign columns have moment 1 for the first h, 0 otherwise, triple products sum to zero, and product of all nine columns sums to zero (the constant moment of w, up to an overall sign). All nine columns are independent. Distinct original even signs give projectively distinct absorbed rows (no equal or complementary rows).

Row permutations preserving a previously chosen column prefix permute its equal-row blocks arbitrarily. For each new column we therefore take the canonical mask with zeros followed by ones in each block. Within each singleton moment group sort columns by nondecreasing number of minus entries. These choices do not restrict realizability: choose a sorted column order first, then successively sort rows within each earlier-prefix block. Filter candidate masks by singleton and all already determined triple equations, and add each column to an exact F3 echelon basis. At the final column impose the constant moment. At any length l, a row prefix modulo complement admits exactly 2^(9-l) distinct projective full rows, so a prefix class larger than that is impossible. The program uses this additional necessary condition at l>=5.

For h=1..8 the entire search is unsharded. For h=9 the first column has minus count in {2,5,8,11,14,17}. All but 5 are run directly; for 5, split by the second column count n and its overlap a with the first. The sorted order and independence give n in {5,8,11,14,17}, max(0,n+5-17)<=a<=5, with a=5 excluded only at n=5 (identical columns). This covers every rank-nine candidate.

Exact replay (from the sims directory, any C++20 compiler supporting the source):

    g++ -O3 -std=c++20 mass77-p17-rank9-agent18.cpp -o t17
    for h in $(seq 1 8); do ./t17 "$h" > "h$h.out"; done
    for n in 2 8 11 14 17; do ./t17 9 "$n" 18; done
    for n in 5 8 11 14 17; do
      lo=$((n+5>17?n+5-17:0))
      hi=$((n==5?4:5))
      for a in $(seq "$lo" "$hi"); do ./t17 9 5 18 "$n" "$a"; done
    done

All 8 unsharded cases and 27 h=9 shards completed locally. The accepted counts are zero for h=1,2,3,4,6,7,8,9 and five for h=5. The latter output is

    W 24 20 12 18 10 6 17 9 5 3 415 351 223 319 191 127 511
    W 280 276 268 274 266 262 273 265 261 259 159 95 479 63 447 383 255
    W 408 404 396 402 394 390 401 393 389 387 31 351 223 319 191 127 511
    W 472 468 460 466 458 454 465 457 453 451 287 159 95 63 447 383 255
    W 504 500 492 498 490 486 497 489 485 483 31 415 351 223 319 191 127

To reconstruct an original word from an absorbed row, multiply it by its sign product; equivalently, complement an odd mask and assign weight 2, otherwise retain the even mask and assign weight 1. If the normalization sign vector has odd parity, the reconstruction differs from the original by global negation and an even translation. Thus every original candidate is a permutation, even translation and optional global negation of one of these five words.

## 5. Integer-lift exclusion

The [exact Python checker](../sims/mass77-p17-lift-agent18.py), blob afa1ac1853e908d4dffb83dd941f31fbede92874, takes h5.out as input. For each of the five words enumerate both signs and all 256 even translations; coordinate permutations are unnecessary since they preserve every packing equation, the budget, and the designated dummy. Deduplicate identical resulting words. Each low residue a mod3 constrains u mod3 because a=1-4u. The minimum edge costs for residues 0,1,2 are respectively 1,0,3, attained by u=1,0,-1. For s nonzero residues and q negative residues the minimum total cost is therefore K0=45-s+3q. Reject K0>45, or histogram violating H_1+H_3>=21.

All surviving candidates have s=31; there are 11 distinct words (6 with q=5,H_1=7; 1 with q=6,H_1=10; 4 with q=8,H_1=7). Recursively enumerate every change from the minimal array respecting K<=45 and the prescribed residue. Each edge has |u|<=5 by its individual cost, and every alternative cost increment is strictly positive, so increasing-edge-index recursion is exhaustive. Test K=U=1 mod4, U>=5, common weighted-degree parity and positive odd t. For r the representative of w in {0,1,2} there is a binary h with g=r+3h and h=0 on the support of r. Hence

    b=(t-Rr-2r)/3 = Rh+2h+f >= 0

pointwise. This necessary condition suffices to exclude all surviving arrays. Run

    python3 mass77-p17-lift-agent18.py h5.out

The exact replay gives 1,995 arrays, 25 satisfying the integral budget/parity constraints, 5 satisfying positivity of t, and **zero with b>=0**. All computations are integer-exact; no optimization solver or timed-out branch is used in this exclusion.

## 6. Consequence

The rank partition is complete (all singleton moments zero, or rank eight, or rank nine). Thus no mass77 multiset packing has p=17. Combining with the previous exact companion bound gives 18<=p<=29, with simple packings requiring odd p. The present result does not exclude mass77 itself or improve the global bound 74..77. Independent review and scoped novelty remain pending.
