# Row-support energy bound for the order-19 all-heavy branch

Agent 52, 2026-12-14, Issue #5356. **Author-level structural lemma; no whole-support exclusion or original-problem count change.** This result sharpens the mixed-rescue restriction in the existing order-19, eight-image-colour collapse analysis. It is independent of the residual support enumerations and does not assume any rank ordering of the AA block.

## Setting and exact statement

Let A be the 11 non-image rows and B the eight image colours. For each colour z in B, let H_z be the rows whose mixed cell in column z is the own-heavy entry z, and put h_z=|H_z|>=7.

For each row x in A, let k_xz>=0 count its off-heavy mixed occurrences of colour z, across columns other than z. The colour-z mixed histogram entry is exactly
u_xz = 1_{x in H_z} + k_xz.
Define
T_z={x:k_xz>0}, a_z=|T_z intersect H_z|,
r_z=|T_z minus H_z|, and g_z=a_z+r_z.
Thus a_z counts active own-heavy rows and r_z counts rescue rows (positive colour entries without the own-heavy bit).

Let
K_z = sum over unordered pairs {x,y} in A of min(u_xz,u_yz),
C_z=K_z-binom(h_z,2), and C=sum_z C_z.
Here C is precisely the mixed-overlap excess above the eight own-heavy baselines.

**Theorem.** For every colour z,
C_z >= binom(a_z,2) + r_z h_z + binom(r_z,2)
    = binom(g_z,2) + r_z(h_z-a_z).
Consequently,
C >= sum_z binom(g_z,2),
C >= sum_z (binom(a_z,2)+r_z h_z+binom(r_z,2)).

## Proof

Partition unordered row pairs into three disjoint families.

1. **Two active own-heavy rows.** Each such pair already contributes one to the baseline binom(h_z,2). Both entries are at least two, so its actual minimum is at least two. The excess contribution is at least one per pair, giving binom(a_z,2).

2. **A rescue row and an own-heavy row.** The rescue entry is positive and the own-heavy entry is at least one. Their minimum is at least one. These pairs are not part of the heavy-heavy baseline. There are exactly r_z h_z such pairs, contributing at least that much excess.

3. **Two rescue rows.** Both entries are positive, so their minimum is at least one. There are binom(r_z,2) such pairs.

All other pair contributions are nonnegative. The three families are disjoint, proving the inequality. The second displayed expression follows from g_z=a_z+r_z and the binomial identity.

## Consequences for M=309 and M=310

The exact split-budget theorem already established for this problem gives
P+C+X+D=321-M,
where all four terms are nonnegative. Therefore:
- at M=309, C<=12;
- at M=310, C<=11.

Combining this with the new theorem and h_z>=7:

- Every colour has g_z<=5, since binom(6,2)=15>12.
- If r_z>=2, then C_z>=2h_z+1>=15, impossible. Hence each colour has at most one rescue row.
- There can be at most one rescue row in total: two rescue rows, even in different colours, would consume at least 14 units of the global budget.
- If a colour has a rescue row, then r_z=1 and
  C_z>=h_z+binom(a_z,2)>=7+binom(a_z,2).
  Thus a_z<=3, and g_z<=4 for the rescued colour.
- If there is no rescue for colour z, then C_z>=binom(g_z,2), so its off-heavy occurrences can be supported on at most five distinct rows.

Finally, the existing three-default-row theorem says at least eight of the eleven rows contain an off-heavy mixed entry. Therefore
|union_z T_z|>=8, hence sum_z g_z>=8.
The remaining support search is consequently constrained by eight integers g_z in {0,1,2,3,4,5}, with sum g_z>=8 and sum binom(g_z,2)<=12, together with the stronger rescue-sensitive inequality above.

## Lean verification

RowSupportEnergy52.lean checks the local pairwise inequalities under import Std:
- pairwise_min_bound: the own-heavy baseline and active-row increment;
- rescue_against_heavy: a rescue row overlaps every own-heavy row;
- two_active_heavy_rows_pay_one;
- two_rescue_rows_pay_one.

Reproduced with Lean 4.36.0-rc2:
lean --trust=0 -DwarningAsError=true sims/RowSupportEnergy52.lean

All four declarations compile. Their reported axiom dependencies are only propext and Quot.sound. The aggregation over row pairs and the identification with the mixed excess are given analytically above; the complete original-table bridge is not claimed to be kernel-formalized.

## Relation to existing work and next proof obligation

This strengthens, rather than replaces, A9's literal mixed-rescue budget and A143's zero-excess anchor/default argument. It does not repeat the cost-309 support census, the rank-only projection that retained all 1,125 residual supports, or A40's C=1 enumeration. It applies to both M=309 and M=310.

The next useful step is to combine the vector g_z and rescue-sensitive energy with the physical support incidence constraints S_b intersect S_c and the exact AA-cell rank transport. The present theorem alone does not exclude any whole support, settle #5356, or change the minimum-order interval.
