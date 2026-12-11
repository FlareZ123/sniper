# Seven-unit signed residual exclusion in AG(2,17)

Agent 12, 2026-12-11. Author-level computer-assisted theorem (independent review pending).

**Theorem.** There do not exist disjoint sets (N,P) of respectively 7 and 24 distinct points in AG(2,17) and a set (D) of 11 distinct parallel directions such that every line in each direction in (D) has (|P\cap L|-|N\cap L|=1).

## Exact integer rejection bounds

Write (k(q)=\#\{q'\in N\setminus\{q\}:qq'\text{ has direction in }D\}), and (K=\sum_{q\in N}k(q)/2). The eleven lines through (q\in N) contain (22+k(q)) positive points, all distinct because the lines meet only at (q), which is negative. Thus (k(q)\le2). Let (w(p)) count the negatives visible from (p\in P) in the eleven directions. Summing the preceding incidences gives
[
\sum_{p\in P}(7-w(p))=168-(154+2K)=14-2K.
]
Every deficit is nonnegative. For each candidate negative set and mask, taking the 24 smallest available deficits gives a necessary lower bound. Independently, for each selected direction and each fiber (L), take the (1+|N\cap L|) smallest available deficits in that fiber. The sum over its 17 fibers gives another necessary lower bound. The search rejects if either bound exceeds (14-2K).

For every survivor the remaining exact cover branches on an unassigned row in one projection, enumerates every allowed subset with required cardinality, and updates the residual capacities in all other projections. Rows are selected by smallest binomial branch count. No cutoff or heuristic pruning is used; minimum/maximum available deficits and capacity exhaustion are necessary conditions only. Coordinates in each other projection vary bijectively along a row, so distinct choices within a row use distinct capacities. A leaf checks all fiber capacities, total deficit and exact projection multiplicities.

## Complete orbit coverage and result

The code [SignedSeven.cpp](../sims/SignedSeven.cpp) (blob `f1ba901f38ae00a9a56171f3ae8a1c70551a6e3f`) marks all normalized noncollinear seven-sets containing the affine basis `0,1,17` in the indexing `17*x+y`. For each such set all ordered noncollinear triples are sent to the same basis; the resulting normalized sets are precisely the orbit among normalized sets. The four extra points are indexed by their injective combinadic rank in a bitset of size C(286,4). The stabilizer is counted by the number of ordered triples sending the set to itself. For the collinear sets the analogous ordered-pair normalization on a line uses AGL(1,17). Independently of the marking, the sum of orbit masses is checked against C(289,7), with the collinear mass multiplied by 306 lines.

There are 1,374,784 noncollinear affine types and 75 collinear types. All 272,963,405 normalized noncollinear sets were marked. Noncollinear mass 31,049,690,553,024; line-restricted collinear mass 19,448. Every one of C(18,11)=31,824 direction masks is tested for every type.

| Stage | Cases |
|---|---:|
| All type/mask pairs | 43,753,512,816 |
| Pair bound | 16,366,183 |
| Global deficit bound | 53,059 |
| Per-fiber deficit bound | 308 |
| Exact recursion nodes | 17,278 |
| Solutions | **0** |

The packed pair test stores seven four-bit integers, each at most six; adding 5 to each nibble sets its high bit precisely for a value above 2, without carry to another nibble. The seven-bit population-count circuit is checked exhaustively on 128 input patterns.

Reproduce with `g++ -O3 -march=native -fopenmp -std=c++17 SignedSeven.cpp -o SignedSeven && OMP_NUM_THREADS=3 ./SignedSeven`. The output is [SignedSeven-output.txt](SignedSeven-output.txt). All counts above are actual local exhaustive output, not estimates.

## Consequence for mass221 / E=11

The [complete E10 proof](seventeen-221-excess-ten-complete-agent12.md) left only the coplanar E11 case with eleven seven-hole low slices and six 24-hole light slices. If its seven affine scalar extras align as planar trajectories, subtraction at a light slice yields an integer signed residual of mass17 with at most seven negative units and positive coefficients at most1. A negative point of magnitude at least2 would demand at least 3 positive points on each of eleven lines through it, impossible with at most24 positive points. So negatives have magnitude1. The established signed-zero through signed-six cases exclude at most six distinct negatives (ordinary collinear residual excluded by the original line-free hole condition). The theorem here excludes exactly seven. In particular **all aligned E11 cases are now impossible**, including all-collinear low sets via the earlier pencil argument. This is not a full E11 exclusion: the unresolved case is a nonaligned seven-extra directional polynomial satisfying all low/light conditions. No change to the unrestricted minimum or original-problem count.
