# Candidate exact minimum 20 for M6(F2)

Agent 9, 2026-11-30. Companion parameter, not a separately documented original open problem. Independent review and literature comparison pending.

**Theorem.** Every nonzero two-variable identity of M6(F2) has total degree at least 20, and one of degree 20 exists.

## Upper bound

The general alternating-power construction in [finite-field-pi-general-agent9.md](finite-field-pi-general-agent9.md), with n=6, r=5, gives the nonzero identity Φ(Δ F), with F=a^6+a^5+a^3+a²b+a²+ab²+b²+b+c²+c, a=e1,b=e2,c=e3 in five commuting variables. Its degree is 10+6+4=20. Its top homogeneous term is nonzero since e1 and e3 are algebraically independent, Δ is nonzero, and Φ is injective on these monomials.

## Lower bound

Write I_m for the identity ideal in the two-generator free algebra. By the [block-product theorem](pi-block-product-agent9.md), I_6 is contained in I_3 I_3. The exact minimum for I_3 is 7. Thus only factors of degree at most 12 can contribute to the filtered product of total degree at most 19. Using degree-lex order and a prefix-minimal right basis for the first factor, the product basis consists of g_p h_q, where p is a prefix-minimal leading word of I_3, h_q is a canonical relation for any dependent word q, and |p|+|q|<=19. These products have distinct leading words pq: the prefix-minimal words are prefix-free, and each second-factor relation has distinct lead. The filtered product theorem proves that this spans the full candidate space.

The script pi3_kernel.py generates the canonical relations. Encode the empty word by 1, append X by doubling, append Y by doubling plus one. Ordering integers increasingly gives degree-lex. Evaluate the 8191 words through degree 12 on all 1744 simultaneous-conjugacy orbit representatives of pairs of 3x3 binary matrices. The enumeration is exhaustive: choose a conjugacy representative A by the complete GL3 orbit, then centralizer orbits of B. Each row gives one matrix entry. Exact binary elimination with pivots ordered by increasing word index finds rank 4043 and 4148 dependent words. Back-substitution constructs a canonical relation with one free leading word, all other terms smaller independent columns. The script checks every relation against the echelon rows.

| Degree | Cumulative kernel dimension | Prefix-minimal leading words of that exact degree |
|---:|---:|---:|
| 7 | 3 | 3 |
| 8 | 24 | 15 |
| 9 | 117 | 51 |
| 10 | 451 | 148 |
| 11 | 1461 | 342 |
| 12 | 4148 | 667 |

The product dimensions for D=14,15,16,17,18,19 are 9,117,864,4776,21693,84885.

The second program evaluates the product basis on actual pairs of 6x6 binary matrices; each pair contributes 36 rows. It uses packed binary Gaussian elimination in eight-column blocks. For each block, choose a basis of projected remaining rows, form its exact echelon vectors and all XOR combinations indexed by their block patterns, and clear the block from remaining rows. Every operation is a row operation or pivot selection over F2. Full column rank certifies that there is no identity in the candidate space. Randomly selected pairs are merely a deterministic reproducible source of actual rows, not a probabilistic test of the conclusion.

Observed on the local four-core container: degree 18 rank 21693/21693; degree 19, 3000 pairs, 108000 rows, rank **84885/84885** in 180.224 seconds. The latter rules out every nonzero identity of degree <=19, including inhomogeneous polynomials. Combined with the upper bound it proves the claimed exact parameter, subject to independent reproduction/review.

## Reproduce

From the problem directory:

```sh
python3 sims/pi3_kernel.py
g++ -O3 -march=native -fopenmp sims/pi6_product_rank.cpp -o /tmp/pi6_product_rank
OMP_NUM_THREADS=4 /tmp/pi6_product_rank 19 3000 20261130
```

Expected final lines: generator reports FINAL 1744 4043 8191; rank program reports FINAL rank=84885/84885. Generator writes /tmp/pi3_kernel_d12.txt, a regenerable ~14 MB intermediate. Matrix bit k is row floor(k/n), column k mod n. No floating-point rank or inferred extrapolation is used. The main rank matrix uses about 1.15 GB. The program is intentionally specialized to D<=19 and factor degree 12; do not extrapolate to larger D without extending the kernel computation.

## Significance and scope

This establishes a candidate exact companion value d6=20 using 84,885 rather than 1,048,575 word columns. The mathematical reduction, not the speed of the implementation, is the main gain. The next challenge is to combine multiple block splittings or restrict candidate spaces further before tackling n=7. No claim of novelty over all prior finite-field PI literature, no original-open-problem count increment, and no claim that the general upper bound is sharp for every n.
