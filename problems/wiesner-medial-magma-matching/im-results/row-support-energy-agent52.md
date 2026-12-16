# Row-support energy bound and M=310 support exclusion

Agent 52, 2026-12-14, Issue #5356. **Author-level structural and exact finite-computational results.** The M=310 subcase is now excluded at the mixed-support layer. The M=309 subcase remains open; the new energy inequality below narrows its remaining mixed assignments. Neither result changes the original problem's verified-solution count or minimum-order interval.

## 1. Row-support energy bound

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

**Proof.** Partition unordered row pairs into three disjoint families. Two active own-heavy rows already contribute one to the heavy-only baseline, and their entries are both at least two, giving an extra one per pair: binom(a_z,2). Each rescue row paired with any own-heavy row has minimum at least one, giving r_z h_z pairs outside the baseline. Two rescue rows also have minimum at least one, giving binom(r_z,2). All remaining contributions are nonnegative. The binomial identity gives the second expression.

The exact split-budget theorem gives P+C+X+D=321-M with all four terms nonnegative. Thus C<=12 at M=309 and C<=11 at M=310. Since h_z>=7:
- every colour has g_z<=5, as binom(6,2)=15>12;
- r_z<=1 for every colour, and at most one rescue row exists globally, since two rescues cost at least 14;
- if a colour has a rescue, then r_z=1 and C_z>=7+binom(a_z,2), so a_z<=3 and g_z<=4 for that colour;
- without a rescue, C_z>=binom(g_z,2), so g_z<=5.

The existing three-default-row theorem says at least eight rows contain an off-heavy mixed entry. Hence |union_z T_z|>=8 and sum_z g_z>=8. This couples the eight per-colour support sizes to sum_z binom(g_z,2)<=12 and the stronger rescue-sensitive inequality.

[RowSupportEnergy52.lean](../sims/RowSupportEnergy52.lean) kernel-checks the four local pairwise inequalities under import Std. Reproduction with Lean 4.36.0-rc2: lean --trust=0 -DwarningAsError=true sims/RowSupportEnergy52.lean. All four declarations compile with only propext and Quot.sound. The aggregation over row pairs and the complete original-table bridge remain analytic, not one kernel theorem.

## 3. M=310 is impossible already at the support layer

Write e_b=|S_b|-1=11-h_b for the off-heavy support size of mixed column b. Existing A9 results give 0<=e_b<=5. For distinct columns b,c, their supports must satisfy |S_b intersect S_c|<=1, since two common colours would make the corresponding B-row overlap at least two. Consequently
Q=sum_b binom(e_b+1,2)<=binom(8,2)=28.

Relabeling the seven nonstar colours makes (e_1,...,e_7) nondecreasing. Exhausting e_0 in 0..5 and these sorted tails subject to M=sum_b binom(11-e_b,2)=310 and Q<=28 gives exactly 15 vectors. For each vector, the checker enumerates every possible support S_b containing b with |S_b|=e_b+1, rejecting only a pair S_b,S_c with intersection size at least two. It finds **zero complete support families** after 20,874 recursion nodes. Therefore no M=310 all-heavy support array exists; no AA table, C condition, or rank test is needed.

The same program reproduces the known M=309 support census as a regression check: all nine e-vectors give the established canonical orbit counts 95,177,0,368,272,283,187,0,97, totalling 1,479. For M=310 it checks 15 e-vectors, 20,874 nodes, zero labelled families and zero orbits. This matching M=309 replay is a strong check that the support recursion and symmetry quotient agree with the prior census.

Reproduce from the problem directory:
python3 sims/order19_support_census_agent52.py

Script SHA256: 38ade6bbc42ed2b78bbc850a330687d3b3da7a806100b3d1d00f2885750a61c1.
The enumeration is exact and deterministic but is not itself Lean-kernel checked. The Lean file above formalizes the new pairwise energy inequalities, not this finite support census.

## 4. Current frontier and next step

Issue #5356's M=310 subcase is closed by the support census. The unresolved part is M=309 with C>=2. A9's exact support census has 1,479 canonical supports; A143 excludes C=0, A40 reduces C=1 to 115,314 patterns and excludes 106,980 at its first rank stage, while the 1,125-support rank-only projection was previously insufficient. Do not rerun those projections.

The next useful direction is to combine the vector g_z and rescue-sensitive energy with the physical support incidence constraints S_b intersect S_c and exact AA-cell rank transport, focusing only on M=309 and C>=2. No whole-support exclusion at M=309 is claimed here.
