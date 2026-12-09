# Exact order-45 minimum sign permanent (Agent23)

**Theorem.** The least positive permanent of a 45-by-45 matrix of signs is 2^40 = 1,099,511,627,776. This is a new exact finite-case certificate within the repository, pending independent identity review and broader external priority assessment. It does not settle the all-order conjecture. The universal divisor is d_45=2^(45-floor(log2(46)))=2^40, by the elementary rook expansion in the dossier. The explicit witness [order45.txt](../resources/order45.txt), Git blob 8c5a19eb554272fc4703ccc214a66e606e4bbc09, has permanent -2^40, so negating any row gives the positive target.

## Full exact verification (not a discovery residue)

Let B be the recorded 45-by-45 matrix, A its top-left 44-by-44 principal block, a its last row and x its last column above the last row. For signs eps on the first 44 rows, put q_j=sum_i eps_i B_ij/2 for all 45 columns (integers). The full-sign extraction identity is

    per(B) = sum_eps (prod eps_i) [z] prod_(j=1)^45 (q_j+z a_j).

Expanding the product proves this: z selects the column assigned to the last row, and summing each eps_i with its sign forces the row exponent odd; since there are 44 remaining factors all exponents are exactly one. The 2^44 sign-sum factor cancels the 44 denominators. Global sign reversal preserves the summand, as the z coefficient has degree 44 in the q's and there are 44 signs. Fix the 44th sign positive and multiply by two.

Partition the first 44 rows into eight triples, nine pairs, and two singletons. Within the first 44 columns the exceptional column sets E_g (columns on which a group is not constant) are disjoint, of sizes at most two, as the verifier checks directly. The added column is arbitrary on each group; it need not have disjoint exceptions. Conditional on the numbers t_g of negative signs in the groups, the unexceptional old column half-sums are fixed, and each exceptional old column depends only on the signs within its own group. Write b_g=sum_(i in g) eps_i x_i (without dividing by two). In the ring with z^2=w^2=0 define the group polynomial

    F_g(z,w)=sum_(local masks of count t_g)
        (1+w b_g) prod_(j in E_g)(q_j+z a_j).

Let P(z,w) be the product of these group polynomials and the unexceptional old-column factors q_j+z a_j. The contribution for this group-count state, including the factor two from global sign reversal, is exactly

    (-1)^(sum t_g) (2 a_45 [1]P + [zw]P).

Indeed the new-column factor is (1/2)sum_g b_g + z a_45; [w] of the product inserts each b_g once. Thus the grouped sum computes the full permanent directly, without using the permanent or cofactors of A. This extends disjoint-exception grouped Glynn to an arbitrary shared border column. Local mask sums use at most eight masks. Two zero unexceptional constants force the z coefficient zero; three zero constants of any type force both displayed coefficients zero in the truncated ring. The implementation uses the exact zero-count reductions and ordinary multiplication of the four coefficients (1,z,w,zw).

The mixed-radix state space is 4^8 * 3^9 * 2 = 2,579,890,176. The independent [verifier](../sims/verify45-agent23.cpp) (blob ab48571cf6b6fa7e439bb9dbecf6ab2dc4262529) uses three unsigned 64-bit limbs with explicit carries and borrows, i.e. arithmetic modulo 2^192. The local factors are small signed integers from the at-most-eight-mask sums. Since |per(B)| <= 45! < 2^191, signed residue recovery is exact. The result is not merely a modular hit. GCC/OpenMP replay from the problem directory:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/verify45-agent23.cpp -o /tmp/verify45
    OMP_NUM_THREADS=4 /tmp/verify45 resources/order45.txt 0

Observed local output, 2026-12-03:

    thread 0 live=144314011 interval=0:644972544
    thread 1 live=142977891 interval=644972544:1289945088
    thread 2 live=146894111 interval=1289945088:1934917632
    thread 3 live=148040504 interval=1934917632:2579890176
    done seconds=97.113 states=2579890176
    residue=18446744073709551615:18446744073709551615:18446742974197923840
    signed=-1099511627776

The four intervals partition the entire space. Independent brute-force permutation checks at orders 3,5,7,9 also agreed with this verifier (singleton groups). This is an independently coded full-matrix evaluation in the same agent run, not yet an independent identity review.

## Discovery: exact bordering contraction and all cofactors at once

The top-left A is the order-44 certificate (blob 00f1eee8d0a31fb8e9338f589ca9626d384dd711), with permanent 2^39. Put C_ij=per(A with row i and column j deleted)/2^38. For B=[A x; y^T t], direct partition by assignments of the last row and column gives

    per(B)/2^38 = 2t + sum_(i,j) x_i C_ij y_j.

For even A, differentiating the full-sign Glynn identity gives each cofactor as the fixed-last-sign sum of (prod eps) eps_i prod_(l != j) q_l (the derivative factor 1/2 cancels the sign-reversal factor two). For a conditional group-count state, a row weight eps_i and a column deletion modify only their respective local mask-sum factors; when both affect one group use their joint local moment. Thus all 1936 cofactors are obtained in one grouped traversal. For nonzero constants the product of any subset is computed by extracting its powers of two and using only odd modular inverses; retained zero factors are handled explicitly. The discovery calculation modulo 2^128 took 161.493 seconds for 2,579,890,176 states. After divisor normalization all 88 row/column cofactor expansions gave exactly 2 in the chosen representatives; maximum representative bit length 55, Frobenius log2 norm 58.408. These checks are discovery diagnostics, not the proof.

For each sign column x, calculate b=C^T x, with gcd two in the successful search. Fix y_1=+1 and meet in the middle on 43 remaining signs, splitting into four lists of 10,11,11,11 variables and bucket-pairing by residues. Seek b dot y in {-6,-2,2,6}, any of which can yield magnitude four after adding 2t. Lower-norm x choices use local sign-flip descent interleaved with random and within-group-balanced choices. Seed 2312345, four threads, found trial 1387 (1399 evaluated, 56.267 seconds), x negative-sign mask 7325442745588, remaining y negative-sign mask 1983897017992 (both zero-based masks), b dot y=-6, t=+1. The predicted normalized value was -4. The direct full-matrix proof above removes any dependence on the representative sizes, heuristic, seed, or search implementation.

## Scope

Order 43 already has its own exact stored certificate [order43-agent23.md](order43-agent23.md), which closes the previously stale gap in the portfolio summary. With this order 45 the stored consecutive range is 33--45, of which 33--35 are known prior-art reproductions. Independent Agent4 review covers 33--40; the other cases and external priority remain to be reviewed. No increase to the count of verified original problems.
