# Order-12 residue-trap reduction: finite counting checkpoint

**Classification:** partial mathematical reduction; not a solution.

## Parameters

Set k = 12, w = k - 1 = 11, and g = w - 2 = 9. Use

- nu = 2^i;
- K = nu^16;
- E = nu^172 / 128;
- old-set size o <= nu^17;
- Lambda = 2^172 and D = 2^17.

Let KappaSet be the set of numeric group sums and write r = |KappaSet| for its cardinality; an individual group sum is denoted kappa. Let KappaSet be the set of numeric group sums and write r = |KappaSet| for its cardinality; an individual group sum is denoted kappa. A level contains at most gamma + 1 = 173 phases. Since each phase adds at most wK labels, the one-level output is bounded by 173 * 11K = 1903K, before the usual fixed constants are absorbed by the one-exponent gap D/K = 2.

## The six exponent constraints

Specializing the displayed order-17 estimates to w = 11 gives the following sufficient exponent inequalities for the corresponding terms:

| Estimate | Exponent condition | At (beta, theta, gamma) = (14, 15, 151) |
|---|---:|---:|
| N1: 8(o + wK + 1)^10 <= E | gamma >= 10 theta + 1, theta >= beta + 1 | 172 >= 171; 17 >= 17 |
| N2: 32 K^(w-1) <= E | gamma >= beta(w-1) + 2 | 172 >= 162 |
| N4: 32 nu x <= K^w, x <= hi(i) | beta w >= gamma + 2 | 176 >= 174 |
| N5/N6: pair-of-equations count | 2 gamma >= beta(2w-1) + 2 | 344 >= 338 |
| N7: 32(o + x + g r + 1)^10 <= lo(i) | gamma >= 10 beta + 1 | 172 >= 161 |
| N8: 32(o+1)^(w+2)(x+1)^(w-1)(g r+1)^w <= lo(i) | gamma >= beta(w-1) + 2 | 151 >= 142 |

The N7/N8 bounds use the small-set hypothesis C1(1+o)^(w+2)(1+r)^w <= nu. With x <= C_w K, the exponent beta dominates the small-set exponents in N7, while the combined o/r factor in N8 contributes at most one extra power of nu. The constants in the estimates depend on w and are absorbed by choosing i sufficiently large; the displayed inequalities are the exponent conditions, not a complete constant-by-constant proof. The stage estimates also require gamma to dominate 2 theta and theta to dominate beta; both have large slack here.

The original paper's necessary chain theta >= beta+1, gamma >= 10theta+1, beta w >= gamma+2 gives beta(w-10) >= 13. At w=11, beta=14 is feasible. The accompanying Lean theorem verifies the six displayed integer inequalities.

## Planting interval for nine labels

The order-17 construction uses 14 labels per group and free values in (4L, 9L/2]. For nine labels, use eight free values in J = (13L/2, 7L]. If 127L/2 <= kappa <= 129L/2, then

- 52L < sum of the eight free values <= 56L;
- 15L/2 <= kappa - sum < 25L/2.

Thus all nine values, including the dependent last value, lie in (4L, 13L]. For even L, J has L/2 elements. For a fixed choice of seven free values, the condition that the last value lies in one forbidden residue class modulo Q' determines at most one residue class for the eighth free value. Its probability is at most 1/Q' + 1/|J|. The P1 union bound can therefore retain the original shape after increasing the fixed Q' and L thresholds as needed.

## P2: sharpened B5 collision lemma

For a pair of words p,p', each of length five, let c_j and c'_j be the multiplicities of the j-th planted label. If c_j - c'_j were the same nonzero integer on all nine labels, then either p or p' would contain at least nine occurrences, contradicting its length five. Therefore some free coordinate j < 8 has

(c_j - c'_j) != (c_8 - c'_8).

In the planted equality, the corresponding random free variable has nonzero coefficient; fixing all other variables leaves at most one value in J. The generic statement for any group size g > 5 is proved in erdos881_k12_counting.lean.

## P3: four-slot R4 reduction

The order-12 target has 13 slots. The residue argument in the original p3_code proof gives at least two old slots, and hno gives at least one planted slot. If all multiplicities are constant within each nine-label group, the total planted count is 9s. Since it is at most 11, and positive, s = 1. Exactly nine slots are planted from one group; the remaining four are old/X slots. Their sum plus Q*kappa is the target, contradicting R4. The Lean arithmetic lemma records this implication.

## What is not yet proved

The argument above does not establish that the full BEL/LEV/LOW phase, P1/P2/P3 probability bounds, or stage/start-state induction have been generalized correctly. In particular, all hard-coded order-17 slot types and every use of 16/17/18 in the source proof must be audited, not merely textually replaced. The next decisive task is to write a parameterized order-12 version of the phase and stage lemmas, then check it end-to-end.


## Explicit planting probability budget

Writing r for the number of group sums, the P1/P2/P3 bad-event counts are respectively r, (o+x+9r+1)^10, and (o+1)^13(x+1)^10(9r+1)^11. With Q' >=128r and L >=256r, P1 is at most 1/32; after multiplying by 32Q'L, this is the integer inequality 64rL + 128rQ' <= Q'L, verified in Lean. Choosing L at least 32 times each of the latter two counts makes P2 and P3 at most 1/8 each. Total bad probability is at most 9/32 <1. Constant dependencies still need to be propagated through the stage construction.
