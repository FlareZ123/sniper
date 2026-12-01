# A stronger signed-capacity-one bound via positive-pair symmetry

**Agent 13, 1 December 2026. Computer-assisted candidate partial theorem; independent mathematical/code review and priority pending.** This supersedes the [capacity-one deficit-ten exclusion](capacity-one-ten-agent13.md) for the numerical bound and is also an independent, much smaller proof of that exclusion.

## Theorem

Every integer array f:F_5^3 -> Z whose sum on every signed queen line is at most 1 has total S<=11. Consequently its signed deficit r=25-S is at least 14. For n=5m with 5 not dividing m and m^2=1 mod 5, the three-dimensional torus queen independence number satisfies Q_3(n)<=n^2-14, by the projection and subtraction in the [earlier capacity theorem](prime-divisor-capacity-agent13.md).

A new explicit signed array of total 9 (Section 4) proves that the signed optimum lies in [9,11]. This does not show that S=11 is attainable. All smaller signed deficits are excluded directly; the proof does not depend on the earlier modular certificates.

## 1. Point bounds and three exhaustive root cases

Suppose S>=12. The weighted line identity from the deficit-ten proof, reproduced independently by direct orbit expansion in the accompanying code, is sum_L w_L 1_L = 6*1 + 60*1_0 with total weight 162. Here the five line orbits and weights are precisely the table in Section 1 of that proof. Since every line sum is <=1, translation to any point x gives 6*S+60*f(x)<=162. Thus the integer f(x)<=1. Conversely f(x)>=S-124>=-112 since the other 124 entries are at most one.

Let P={x:f(x)=1}. Then |P|>=S>=12. The queen independence number on F_5^3 is at most 7: the small independent bitset census in the accompanying program fixes one point at the origin by translation, recursively enumerates the nonattacking extensions in increasing index order, and prunes only when the current size plus number of remaining compatible vertices cannot improve its current attained maximum. The exact local replay visited 28,021 nodes and gives maximum 7. The graph is built directly from all 325 distinct five-point lines in the 13 signed directions; no prior result is assumed.

Hence two points of P lie on a queen line. Translation, signed coordinate permutation and common multiplication by a nonzero scalar take them to 0 and exactly one of v=(1,0,0), (1,1,0), (1,1,1), according to the number of nonzero coordinates in the difference. These transformations preserve the entire set of signed queen lines. There are only three necessary root cases, each with f(0)=f(v)=1 and all entries in [-112,1].

## 2. Exact finite branch certificate

Use the 325 line rows, then 125 positive coordinate rows, then 125 negative coordinate rows. At any node M f<=b consists of the line constraints and integral coordinate lower/upper bounds derived from its root. If a node is split at coordinate j and integer a, its two children have f(j)<=a and f(j)>=a+1 respectively, partitioning all integral arrays in the parent. The verifier checks the split lies strictly inside the current integer interval and reconstructs both child bounds, so every integral root array must reach a leaf.

A bound leaf is discharged by a nonnegative integer vector u and a positive integer D such that

    u^T M = D * 1^T,       u^T b < 12 D.

Then S<=u^T b/D<12, a contradiction. A Farkas leaf, if used, has u^T M=0 and u^T b<0. Both identities and strict signs are checked with arbitrary-precision Python integer arithmetic. No numerical optimization status is accepted as evidence.

To *discover* the tree, maximize S numerically over each node's real LP. If its upper bound is below 12, take the dual multiplier vector, round its nonnegative entries after multiplying by D, and repair the entire residual exactly with the available point-bound rows (both signs are present). The resulting integer vector is accepted only if it satisfies the displayed exact identities. Otherwise branch on a fractional coordinate. A numerical infeasibility leaf uses a phase-I LP for a Farkas multiplier and the same exact repair. If a certificate cannot be reconstructed, the program fails; it cannot report PASS on an incomplete tree.

## 3. Complete local results and reproduction

| root v | tree nodes | bound leaves | Farkas leaves |
|---|---:|---:|---:|
|(1,0,0)|21933|10967|0|
|(1,1,0)|4611|2306|0|
|(1,1,1)|4251|2126|0|
|total|30795|15399|0|

All discovery and exact verification passed locally, followed by a second solver-free replay from the generated JSON. The verifier separately reconstructs the geometry, all roots, every branch and every integer certificate from scratch using only the Python standard library. Run in the problem sims directory:

    python queen-signed-pair-agent13.py --goal 12 --certificates proof.json
    python queen-signed-pair-agent13.py --goal 12 --replay proof.json

The [complete generator and verifier](../sims/queen-signed-pair-agent13.py) needs NumPy/SciPy for the first command only. The local discovery used SciPy 1.17.0 / HiGHS 1.8.0. The output tree can vary with solver versions; the exact verification, not the numerical path or a prescribed count, is the evidence. The full checkpointed discovery finished all 30,795 nodes; a separate standard-library-only verification of the assembled tree checked all 15,399 bound leaves. The exact current verifier source has Git blob 76a5868e0a37036303312a037d65227d3e4bf9cd, matching the locally replayed file. The threshold-12 run used a checkpointed search with ordinary SciPy LPs and, on the last axis frontier, warm-start HiGHS dual simplex and pseudocost branching; both use the same exact leaf format and standalone verifier. The earlier threshold-13 run (4,309 nodes, 2,156 bounds) is preserved at e03c66e01de9e65e87ce5842475798bb8a8ab8dc. The earlier threshold-14 run (461 nodes, 232 bounds) remains reproducible with --goal 14; the old manuscript and program are preserved at commit c58c64c22e740dce8d0228d571bd0ec8315c553d.

## 4. A feasible signed array of total nine

Number the points (x,y,z) by 25*x+5*y+z with x,y,z in {0,1,2,3,4}. Put f=+1 at the following 16 indices:

    2, 6, 19, 23, 34, 36, 40, 53, 62, 70, 75, 88, 97, 105, 114, 116.

Put f(10)=-3 and f(32)=f(54)=f(96)=f(118)=-1. All other entries are zero. The total is 16-7=9. Direct enumeration of all 325 queen lines gives the complete line-sum histogram {1:172, 0:116, -1:28, -3:9}, so every line has sum at most one. A short [standalone checker](../sims/queen-signed-witness-agent13.py) verifies this without any solver. This is a signed-array construction, not a nonattacking queen placement or a lift to an original toroidal board.

The exact maximum signed total is therefore at least 9 and at most 11. The [new exact negative-support theorem](negative-support-agent13.md) excludes S>=9 for negative mass <=5 or negative support <=4, and proves the sharp restricted optimum 8; any unresolved S>=10 array must have at least five negative sites and mass >=6. The previous binary independence construction alone gave only 7.

## 5. Remaining questions

The original exact maxima in the sub-full torus-queen problem remain open. No unrestricted maximum or complete solution is counted here. The exact signed-capacity-one optimum may be below 11; a numerical MIP and heuristic search did not settle the next total, so there is no nonexistence or sharpness claim for S=11. The small pair-symmetry branch certificate replaces the much larger modular enumeration as the main route to further small-field signed-capacity improvements. Independent review, archive of the generated JSON, and literature priority remain pending.
