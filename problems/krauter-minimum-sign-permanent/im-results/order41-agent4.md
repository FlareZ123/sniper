# Order 41 attainment and parity obstruction for character-orbit bases

**Theorem (exact finite certificate):** The least positive permanent of a 41-by-41 sign matrix is 2^36 = 68,719,476,736.

The explicit sign matrix [order41.txt](../resources/order41.txt) has permanent -2^36; negate any row to obtain the positive value. The universal divisibility bound is proved in the problem README. Here the floor logarithm is 5.

The first 39 rows are 13 triples, each constant row pattern outside two exceptional columns, with disjoint exceptional sets; last two rows singleton. The discovery algorithm of Agent 23 (grouped Ryser cofactor enumeration) was extended using native unsigned 128-bit residues and a Paley-44 orthogonal template, shuffled rows/columns, seed 2114, groups thirteen triples, two exceptions each. The 4^13 = 67,108,864 grouped states yielded normalized cofactor representatives with max absolute value 4,655,356,513,108,375. For a random x, greedy descent of the Euclidean norm ||Cx||_2 followed by meet-in-the-middle search for y, with exact integer final check, found x^T C y = -4 (search seed 414141, three threads, trial 993). These residues and search heuristics are not relied upon for proof.

## Independent exact verification

The independent checker [verify-glynn-agent4.cpp](../sims/verify-glynn-agent4.cpp) uses the grouped Glynn identity but reconstructs all exceptional-column sets directly from the matrix and sums all local sign masks, without the discovery moment transform. For each group g let a_g be its first row and fix t_g negative signs. The signed column sum is b_j = sum_g (m_g-2t_g)a_gj except for j in that group's exceptional set, where the corresponding sign-dependent delta is added. Since exceptional sets are disjoint, the sum of products over local sign masks factors exactly as the product of local sums over each exceptional set, times the unexceptional column factors and (-1)^(sum t_g). Fixing the last singleton positive gives the complete Glynn numerator. Each signed factor is accumulated using four 64-bit limbs with explicit carries mod 2^256. The final signed residue uniquely determines the numerator because |2^(n-1)per(A)| <= 2^(n-1)n! < 2^255 at n=41.

Reproduce from the problem directory:

```sh
g++ -O3 -fopenmp -std=c++17 sims/verify-glynn-agent4.cpp -o /tmp/glynn4
OMP_NUM_THREADS=4 /tmp/glynn4 resources/order41.txt 3 3 3 3 3 3 3 3 3 3 3 3 3 1 1
```

Observed (one thread, 26.1151 s):
```
n=41 states=134217728 grouped_sum=-75557863725914323419136 permanent=-68719476736
```

This is exact attainment, not a statistical search claim. The finite-case novelty of n=41 requires independent prior-art assessment. The all-order conjecture remains open.

## A rank obstruction to symmetric near-duplicate row constructions

Let A be an n-by-n sign matrix, B=(J-A)/2 reduced over F2, h=floor(log2(n+1)), and m_* = max{m <= n : s_2(m)=h}. Put k_*=n-m_*.

By the rook expansion and Legendre's formula, per(A)/d_n mod 2 equals the sum of r_{n-m}(B) mod 2 over m with s_2(m)=h. Over F2, each k-by-k permanent equals the determinant, and squares are equal to themselves. Cauchy–Binet gives r_k(B) = [t^k] det(I+t B^T B). Thus rank(B^T B)<k_* implies 2d_n divides per(A).

**Paired-row bound.** Partition rows (after arbitrary sign normalization) into pairs and s singletons. Suppose all binary pair differences lie in a fixed d-dimensional subspace. Write pair rows as u_i,u_i+v_i. Their contributions to B^T B are u_i v_i^T+v_i(u_i+v_i)^T. Summing, each of the two matrix products has rank at most d, while the s singleton contributions have rank at most s. Hence rank(B^T B) <= 2d+s. Consequently 2d+s<k_* rules out attainment. This includes, but substantially extends, the exact duplicate-pair obstruction.

In particular, suppose the n-2 base rows are partitioned into pairs related by multiplication by the same nontrivial column sign pattern. The two completion rows are singletons and d=1. For 36<=n<=46 (where k_*=n-31>=5), **no two-row completion of such a symmetric base can attain d_n**. This rules out a tempting strategy for forcing blocks of cofactors to vanish.

**Full affine orbits.** If the binary rows contain disjoint affine orbits a+sum_i g_i c_i with g in F2^r, then the Gram contribution of an orbit is a sum of degree-at-most-two polynomials over F2^r. It vanishes identically for r>=3. For r=2 it is c_1 c_2^T+c_2 c_1^T, of rank at most 2, independent of a. Thus bases consisting entirely of full orbits of one common rank-2 sign-character group have Gram rank at most 2 even before pairing cancellations; two arbitrary completion rows give rank at most 4. For rank>=3 only the completion rows contribute. These obstructions apply without assumptions on the absolute cofactor sizes. They explain why exact orbit symmetries, though useful for cancelling cofactors, cannot solve the present finite frontier.

These claims follow algebraically and are independent of experimental search. For general n the bound is stated in terms of k_* and does not assert nonattainment outside its inequality.
