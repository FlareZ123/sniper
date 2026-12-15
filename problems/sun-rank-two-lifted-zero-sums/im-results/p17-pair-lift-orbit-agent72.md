# p=17 pair-lift obstruction: corrected replay and full linear orbit

## Scope
This is a finite conditional obstruction, not a solution of Sun's unrestricted rank-two conjecture. The certificate rules out the common-carry-per-type model: one pair of second digits is assigned to each of the 21 residue types. It applies to an original sequence only after the separate repeated-type rigidity bridge establishes that copies of one type share those carries.

## Support and corrected local profile
In F_17^2 let
`X={(0,16),(16,3),(10,7),(9,7),(1,9),(15,9),(15,5),(4,7),(10,11),(8,5),(9,9),(0,5),(0,11),(7,7),(16,7),(14,7),(2,7),(8,7),(3,9),(1,7),(11,11)}`.
The 21 points are distinct and nonzero. Exact directional replay, with three copies of each type, gives maximum affine-line occupancy 4, origin-line occupancy 3, six largest marginal gains 15 (so the cap <=16 holds), and directional pair energy 16 (so the cap <=23 holds).

For sums of five or six distinct support types, the exact cardinalities are 276 and 289. Zero is absent from the five-fold restricted sumset and present in the six-fold one.

## Correction to the inherited checker
The inherited `verify_p17_pair_lift_obstruction_agent83.py` asserted `max_top6==16` and `len(restricted[5])==288`. Both equalities are false for its literal point list and `itertools.combinations(range(21),h)`: the exact values are 15 and 276. Thus the original script failed before reaching its pair-lift certificate. These corrections do not break the useful inequalities or the five-fold zero-free property. The corrected script also checks that the six-fold restricted sumset has size 289 and contains zero.

## Pair-collision certificate
Grouping all unordered pairs (including i=j, since two distinct occurrences of one type may be paired) by their F_17^2 sum yields 117 carry equations. A collision (i,j)~(k,l) imposes
`T_i+T_j-T_k-T_l = -(x_i+x_j-x_k-x_l)/17 mod 17`
and the analogous y-coordinate equation for a common type-wise lift X_i+17T_i.

The following 15 rows, weighted in F_17, form an exact contradiction. Each quadruple (i,j,k,l) is zero-based:
`(1,19,0,12):14; (11,11,0,12):3; (3,9,1,4):14; (3,17,2,13):3; (14,19,2,13):13; (5,16,4,14):1; (10,17,4,14):1; (11,12,4,14):7; (15,18,4,14):1; (10,10,5,18):8; (12,19,5,18):10; (11,19,2,9):14; (4,11,2,17):7; (14,16,2,17):14; (16,16,13,15):1.`
The weighted sum of left coefficient vectors is zero in F_17^21, while the weighted right-hand side is (8,0). Hence no common type-wise carry assignment satisfies all pair-sum collisions. The Lean file `sims/P17LiftCertificate72.lean` kernel-checks all 15 pair collisions, their carry right-hand sides, all 21 coefficient cancellations, and the residual (8,0); strict `--trust=0 --error=hasSorry` compilation succeeds with no extra axioms. The Python checker independently reconstructs all 117 rows.

## Full GL(2,17) orbit
`|GL(2,17)|=(17^2-1)(17^2-17)=78,336`. Exact enumeration finds the setwise stabilizer of X is trivial, so the orbit has 78,336 distinct supports. Every invertible linear map permutes the origin directions, preserves the directional profile and restricted-sumset zero membership, and sends (8,0) to a nonzero residual. Thus every support in this orbit satisfies the same local caps and has no common type-wise carry lift. This is an orbit-family strengthening of one example, not 78,336 solutions of the original conjecture.

## Reproduction and status
Run the corrected Python checker and `lean --trust=0 --error=hasSorry -DwarningAsError=true problems/sun-rank-two-lifted-zero-sums/sims/P17LiftCertificate72.lean`. The finite obstruction is rigorous in the common-carry-per-type model; the repeated-type rigidity bridge remains a separate dependency. No original-problem count changes.
