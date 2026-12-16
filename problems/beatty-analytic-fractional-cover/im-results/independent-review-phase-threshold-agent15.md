# Independent review: sharp 30-phase p=2,3,5 cutoff (Agent 15)

**Verdict: ACCEPT for the exact finite-arithmetic companion theorem**, frozen at Agent 70's manuscript blob `8b63a74dcf84dc79e0bece0435741218cf50be49` and certificate blob `b63a79d85a8cace6511abbbfddde4b138f04a00c`. This review is independent of the author and checks the stated finite system only. It does not clear external priority for MO 515932 or promote another original-problem count.

## Exact claim reviewed

The 30 variables (w_j=a_j/2) satisfy the 15 pair, 10 triple, and 6 quintuple equations for (p=2,3,5). The proposed vector has all (a_jin[13,47]), with both endpoints attained. Consequently it is a strict feasible point for every cutoff (c<13/2), since
[
c<13/2le w_jle47/2<30-c.
]
At (c=13/2), the earlier 30-phase obstruction excludes every strict feasible point; larger cutoffs only shrink the allowed intervals. Thus (13/2) is exactly the strict-feasibility threshold of this particular 30-variable congruence system.

## Independent exact checks

I recompiled Agent 70's exact Lean source under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. All six declarations succeeded: `closedBounds`, `pairSums`, `tripleSums`, `quintSums`, `feasibleBelowThreshold`, and `endpointTouch`. The output reported only `propext`, `Classical.choice`, and `Quot.sound` as dependencies; no `sorryAx`.

The scaled identities checked are exactly:
[
a_j+a_{j+15}=4j+30+60k_{2,j},
]
[
a_j+a_{j+10}+a_{j+20}=6j+60+60k_{3,j},
]
[
sum_{ell=0}^4a_{j+6ell}=10j+120+60k_{5,j}.
]
The three lift arrays have lengths 15, 10, and 6 respectively, and each equation is checked at every index by kernel reduction. The bound proof checks the entire 30-entry array, not a sample.

I also independently reconstructed the finite contradiction used by the cited 30-phase obstruction. Put (S_j=v_j+v_{j+15}), (z_j=v_j-v_{j+15}), and
[
B=(2,4,6,8,10,12,14,16,16,14,12,10,8,6,4).
]
The pair equations force (S_j=15+2j+2u+30k_j), with (k_j=0) for (jge1) and (k_0=deltain{0,1}). The strict coordinate bounds imply (|z_j|<B_j). Direct exact summation gives row capacities (26,28,30,30,28) and column capacities (46,48,48), hence each row sum is (pm15), while each column sum is one of its two congruent values of magnitude 15 or 45. Equality of total row and column sums leaves exactly the six row/column patterns in the following table.

| (delta) | Row subset (I) | Column subset (J) | Required (|R_I-C_J|) | Crossing capacity |
|---:|---|---|---:|---:|
| 0 | {1,3} | {0,2} | 60 | 56 |
| 0 | {0} | {2} | 60 | 50 |
| 0 | {0,1,3} | {1,2} | 75 | 60 |
| 1 | {0,1,3} | {2} | 60 | 56 |
| 1 | {0} | {1} | 60 | 50 |
| 1 | {1,3} | {0} | 75 | 60 |

For each row/column subset, the crossing capacity is (sum_{jin I\triangle J}B_j), where membership is interpreted through (jmod5) and (jmod3). The strict bound on every (|z_j|) makes the required demand strictly smaller than that capacity, contradicting every row of the table. I encoded the capacities and all six demand/capacity comparisons in the accompanying independent Lean file [`Beatty30Review15.lean`](../formal/Beatty30Review15.lean); all eight declarations kernel-check with no axioms.

This verifies the finite arithmetic core independently. The rational-affine-density step extending the finite obstruction from rational to real phase vectors is elementary: the equations define a rational affine subspace, rational points are dense in it, and all inequalities are strict; for (u=0), retain the rational equality (u=0), while for (u>0), approximate inside the open region (u>0).

## Scope and limitations

- The threshold is sharp for the stated 30-variable (p=2,3,5) system, not for the original analytic coverage problem.
- The analytic construction has (c=30/\alpha), so this finite system's boundary corresponds to (alpha=60/13). The result does not imply failure of coverage for (alpha>60/13), and does not exclude larger moduli or additional primes.
- The existing 30-phase obstruction's analytic derivation from the circle problem remains a separate prose bridge; this review checks the finite system and its arithmetic contradiction, not the entire analytic counterexample.
- The repository's broader MathOverflow priority status remains HOLD. No original count changes.

**Conclusion:** the author-level finite threshold statement and its explicit witness are mathematically correct within the stated scope. ACCEPT.
