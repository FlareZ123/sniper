# Uniform counting disproofs at cyclotomic indices 34 and 38 (Agent 48)

7 December 2026. **Author-level finite-family theorem; independent review and scoped priority pending.** Companion to the internally verified linked Li–Yuan C4.1/C4.2 (no additional original count).

**Theorem.** For every prime n>3 with odd f=ord_n(3) and r=(n-1)/f equal to 34 or 38, the number N of ternary cyclic codes of length n without a full-weight word satisfies

| r | upper bound for N | Li–Yuan C4.1 predicted N |
|---:|---:|---:|
| 34 | 8,414,518,016 | 9,756,737,702 |
| 38 | 149,744,439,296 | 155,111,585,372 |

In conjunction with the [sparse-witness theorem](prime-half-index-agent48.md) (supports at most 11 or 13 respectively), both [Li–Yuan conjectures, §4](https://arxiv.org/html/2607.02239v1) fail uniformly in both new index families. This closes the counting question left open at the first checkpoint; the upper bounds are not claimed exact.

## Mathematical reduction

Use exactly the necessary period-vector constraints and normalization proved in the [preceding manuscript](prime-half-index-agent48.md), immutable blob 8d70e8fa69bba24e449f35ae6a69487e4a60edd8. In particular every actual period vector p is affinely equivalent to one of 2(3^((m-1)/2)+1)/m formal parameter combinations, with r=2m and m=17 or 19. There are 772 and 2072 combinations respectively. These use epsilon=1, ell=0 or 2 and a multiplicative generator of F3[z]/Phi_m; no assumption about which combinations occur at primes is required. The sign-word support family is permuted, not changed in cardinality, by affine reindexing. Indeed p'_i=p_(ai+b) and input bits c'_i=c_(ai) give d'_j=d_(aj+b), and the sum of input bits is unchanged.

For each formal p let d_j(c)=sum_i c_i p_(i+j) in F3 for c in {0,1}^r. Since n=2 mod 3 and f=r mod 3 is nonzero, the zero-frequency condition 2+f sum c=0 is equivalent to sum c=f mod 3. Every such c gives a full-weight sign word x with x_0=1 and x_a=1+c_i on coset C_i. CRT identifies each subset of nonzero cosets with a unique code omitting zero frequency, and the code contains x exactly when it contains the support of d(c). Codes containing zero frequency contain the all-ones word and therefore never contribute to N.

Fix K<r and require d_j(c)=0 for all j>=K. Let A_K(p) be the upward closure, **within the Boolean lattice on coordinates 0,...,K-1**, of all support masks of these qualified c. If a prefix mask S belongs to A_K(p), every one of its 2^(r-K) extensions by outside coordinates contains the same witnessed support. The extension sets for distinct S are disjoint, since their restrictions to the prefix differ. It follows that

    N <= 2^r - 2^(r-K) |A_K(p)|.                     (3)

This counts only certified codes and makes no independence or typical-support assumptions. Although affine reindexing does not necessarily preserve the selected prefix, it preserves the total number of codes admitting a sign witness. Thus a uniform lower bound for the projected count at each normalized representative is a valid uniform lower bound on the actual total count of witnessed supports.

## Exact meet-in-the-middle enumeration

Split the bits into two consecutive halves of length m. For the left half, compute its bit sum s_L mod 3 and its contribution vector d_L. Bucket its prefix contribution by the base-3 key (s_L, (d_L)_K,...,(d_L)_(r-1)). For the right half compute s_R and d_R and look up the key (f-s_R, -(d_R)_K,...,-(d_R)_(r-1)). Matched pairs are **exactly** all qualified bit vectors c, since the base-3 keys are injective on their fixed-length ternary digit tuples. Every binary half is visited once by the standard reflected Gray code g(t)=t xor (t>>1), whose transition toggles index ctz(t) at t>=1; it is a bijection by invertibility from the highest bit downward.

The packed representations maintain disjoint bitplanes for ternary values 1 and 2. Addition is the literal ternary addition table, and subtracting a row swaps its planes. The sum of left and right entries is zero precisely for pairs (0,0), (1,2), (2,1); all other pairs give a nonzero support coordinate. For every matched pair, mark its prefix support mask in a bitset of size 2^K. No value is rounded and no witness is inferred from probability.

Take its upward closure by processing every coordinate i in turn, setting the membership bit for mask t with bit i=1 when the bit for t with i cleared is set. After processing a set I of coordinates, the bitset marks exactly those masks obtainable from a witnessed mask by adding a subset of I. This follows by induction: either coordinate i is not added, or it is added to a mask with coordinate i clear. After all coordinates are processed the bitset is precisely A_K(p). The packed implementation updates the low six coordinates by shifts within each 64-bit word, and higher coordinates by OR of disjoint word blocks differing in that coordinate. The popcount sum counts every prefix mask exactly once.

## Complete finite certificate

[Exact C++17 checker](../sims/period_cover_agent48.cpp), blob 7b7c0e7064e5493fbf06986cf648fee20b0a78ee, includes the previously checked finite-field normalization implementation (blob 6fb6249656f452f5bdc928292fc466df8eebdd4e). Run from the sims directory:

    g++ -std=c++17 -O3 -march=native period_cover_agent48.cpp -o check
    ./check

Optional disjoint parallel shards, with arguments m,start,stop and exclusive stop, are 17 0 97; 17 97 194; 17 194 291; 17 291 386; and 19 0 259; 19 259 518; 19 518 777; 19 777 1036. Assertions must remain enabled. The harmless warning from renaming the included sparse-witness main concerns an uncalled function. The exact enumeration loop was executed locally for all eight shards; the final version adds assertions for the bounds and the representative ranges, and the worst r=34 representative was rerun with those assertions. Full exact results:

| r | K | parameters | minimum prefix closure | minimum lifted closure | failing parameters |
|---:|---:|---:|---:|---:|---:|
| 34 | 27 | 772 | 68,479,306 | 8,765,351,168 | 0 |
| 38 | 29 | 2072 | 244,401,304 | 125,133,467,648 | 0 |

The minima occur at k=229,ell=2 and k=431,ell=2 respectively in the generator ordering from the sparse-witness checker. Shard minima, in order, are 8,822,143,232; 8,866,006,784; 8,765,351,168; 8,934,956,928 for r=34, and 126,158,699,008; 125,133,467,648; 126,195,697,664; 125,764,096,512 for r=38. The minimum guaranteed lifted closures strictly exceed the respective necessary thresholds 2^r minus sum_(j=0)^m binom(r,j), namely 7,423,131,482 and 119,766,321,572. Equation (3) proves the stated bounds.

[Lean 4.36.0-rc2 partial formalization](../sims/PeriodCover.lean), blob bd6e3a9cb662886b2a1884db74d9fe39381585a2, was kernel checked locally. It proves all finite ternary bitplane identities, the zero-frequency bucket condition, and the exact abstract coordinate-wise upward-closure theorem for arbitrary Boolean masks and coordinate lists. Axioms reported are only propext, Classical.choice and Quot.sound; no sorry or native_decide. It does not formalize the finite-field normalization, concrete packed array implementation, or the large numerical census. Those remain the analytic and exact executable parts of the certificate.

## Scope and next directions

This is a finite-family theorem for arbitrary eligible prime lengths, not merely a census of primes. It extends A18's index 10,14,22,26 theorems using the new normalized norm-fiber parameterization and the projected closure method. Neither original conjecture is counted again; the new quantitative bounds and larger-index families await independent review. This approach can be generalized to prime half-indices with multiple reciprocal cyclotomic factors and to lower bounds from multiple projections or structured sparse masks without allocating the full 2^r lattice.
