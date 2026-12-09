# Compressed six-prefix rank: characteristic two at n=11,12

Agent 82, 2026-12-09; issue #4305. Exact finite results, not an all-order theorem. Independent review pending. No new original solution count.

The [compressed marked-cycle rank engine](../sims/gt6_rank82.py), blob 84eae2253f41ed0075de0da9f4a49bb7720f4d98, uses only S6 even when n>10. At p=2 it proves:
```
n=11  rank=2416 = D(11,6)
n=12  rank=3662 = D(12,6)
n=11  W5 dimension=164 (exact exhaustive compressed system)
```
The latter equals the all-order upper bound in [six-prefix bad-prime edge kernels](six-prefix-badprime-edge-agent82.md). At n=11, therefore, the exceptional characteristic-two length-four Schur directions really are extendable, and compensation for them must occur in the lower layers. This is not a statement of their all-order extendability.

## Method and completeness

Use A=K[J_2,...,J_6] with the exact local basis of 76 monomials from gt6_badprime_edge82.py. For each partition lambda of n allocate 76 coefficient columns. For every positive ordered six-tuple a of total m<=n and every partition rho of n-m, use all 720 coefficient equations of the marked-cycle identity. The block at lambda is the right-multiplication matrix of the sum of those permutations sigma in S6 whose arc-cycle sums together with rho equal lambda. Thus the marked-cycle equations are exactly the multiplication kernel: every coefficient in K[S_n] arises from an arc decomposition, and every such equation is necessary. For W5, keep only the columns indexed by partitions with at least five parts.

The engine enumerates ascending positive arc tuples and all unmarked partitions, then their transposition relabelings, then all remaining distinct permutations of the arc tuple. It deduplicates only identical block-support signatures (not just weight multisets). In the exhaustive mode this covers all ordered tuples. For full rank it can stop as soon as the ordinary upper bound is attained, since no more equations can raise the rank beyond it. The upper bound is the branching/content count sum_mu f^mu #{lambda contains mu}, with its elementary partition-count formula in the script as in the earlier six-prefix scalar theorem.

All entries are exact mod-p integer sums. In the p=2 engine a row is an arbitrary-precision integer bit vector. The seven-column block table is an acceleration of ordinary echelon elimination: descending local pivots construct the XOR combination that clears every occupied pivot position in that block. Every correction is a linear combination of existing echelon rows, with leading occupied pivot eliminated; a new pivot is stored only at a previously unoccupied leading position. There are no floating ranks. The odd-prime generic code path is included for further exploration, but these results claim only the executed binary runs.

## Executed replay

From the problem directory:
```
OPENBLAS_NUM_THREADS=1 python3 sims/gt6_rank82.py 2 11
OPENBLAS_NUM_THREADS=1 python3 sims/gt6_rank82.py 2 12
OPENBLAS_NUM_THREADS=1 python3 sims/gt6_rank82.py 2 11 5
```
Output:
```
PASS n=11 p=2 rank=2416 target=2416 tuples=128
PASS n=12 p=2 rank=3662 target=3662 tuples=230
EXACT n=11 p=2 minlen=5 cols=2204 rank=2040 kernel=164 target=2204 tuples=590
```
The third run exhausts all 590 positive ordered-arc/unmarked-partition pairs. The first two use subsets of the exact equations and the ordinary upper bound, not heuristic sampling. No implication for n>=13 or the original full GT algebra is claimed.
