# Analytic exclusion of the exact-singleton M5 family (A80)

**Author-level branch theorem, 2026-12-12.** Under the standing hypotheses of [canonical M5 words](terminal-m5-word-boxes-agent80.md) (blob d2a9a7b01c67972b2b379f4cb76602cff8173cde), family S is impossible. This is a new analytic exclusion, not an SMT claim. It uses the prior both-sheet projection bound <=5, B4 exclusion, nonconstant nonprincipal residue theorem and partial prime-unit trace rigidity. The other M5 families D/T and d4,d5 are not excluded here.

## 1. Force a noncollapsed residue tail at the paired prime

Suppose a maximal-pair shortest terminal word is A,A,B,C,D of family S. All four target ranks b_i are positive; A is unit at p0 and b_0<a_0, all other factors have p0 rank below b0. At singleton coordinates i=1,2,3 the respective owner is exactly b_i, and all cross ranks below b_i. Every first orbit on either sheet reaches at most one threshold b_i, and no first orbit has exact p0 rank b0, as proved in the canonical reduction.

Choose a full word realization in which the sum of the A pair is supported at p0, of rank b0. This is possible because the singleton owners supply the exact residual at their own coordinates; at p0 the singleton sum is strictly below b0 and the unit pair can adjust to the target. For every nonempty subset S of the three singleton occurrences, its partial frequency and that of AA+S agree off p0. The first is a mixed block at grade t=|S|, full at t+1 or t+2; the second is M_(t+2) since A upgrades at grade two. Let f_i=lambda_i mod p0, and P_i={f_i,f_(i+1)} as unordered multisets. These comparisons give

    {f_t,f_(t+e_t)} = P_(t+2), t=1,2,3, e_t in {1,2}.

The subword A+B+C+D and the full word also agree off p0 (every singleton owner dominates A there); their states are M4 and M5. Hence P4=P5, so f4=f6. If f4=f5, all f4,f5,f6 coincide, the t=3 comparison forces f3 equal to them, t=2 forces f2, and t=1 forces f1. This violates the prior A42 nonconstant nonprincipal residue theorem. Thus

    f4=f6 != f5.                                         (1)

## 2. Additive high-rank projection cost and new terminal

For an arbitrary frequency with rank r_i>=b_i for every i, fix either sheet s. For coordinate i let c_s(i,r_i)=1 if some first orbit on that sheet has rank exactly r_i there, and 2 otherwise. The projection grade is exactly

    X_s(r) = sum_i c_s(i,r_i).                           (2)

Lower bound: each first letter reaches at most one threshold. At a coordinate with no exact-rank witness at least two letters reaching its threshold are needed, since a unique maximal rank cannot cancel and must equal the target. Thus these letter counts are disjoint. Upper bound: choose one exact owner per available coordinate and two copies of a unit witness otherwise. Each pair can cancel in all other coordinates and supply its own residual; the other singleton contributions are below threshold, so each exact owner can supply its residual of the required rank. CRT choices are independent. This realizes every element of the rank cell.

At p0 rank b0, the cost is two on both sheets. For any i>0 and any rank r_i>=b_i, use b0 at p0 and units at the other two singleton coordinates. The global projection bound <=5 and (2) force c_s(i,r_i)=1. Consequently **every high rank at each singleton primary has an exact first witness on both sheets**.

Now take any fixed three high singleton ranks r_i>=b_i. The frequency with p0 rank b0 has both projection grades five; its p0-unit lift has both grades four. The possible states are C5/M5 and C4/M4 respectively, where C_t means both projections and fullness t; B4 has already been excluded. By unordered pair congruence along p0 and (1), C5 is impossible because the other block contains label 4. Thus the first is M5; the lift must be M4 since its residue pair cannot be the scalar pair (f4,f4). This works for arbitrary high r_i and no assumption on first-space shapes.

In particular set r_i=a_i for i=1,2,3. There is a new M5 terminal, with word A,A,A1,A2,A3, where Ai is a first unit witness at i on either fixed sheet. Each factor is genuinely mixed, because every five-word for an M5 terminal is mixed. Every factor has a unit coordinate and upgrades by grade two. Therefore every nonempty subword in any realization is M_t at its length t. Cross ranks are still below the original thresholds. This avoids any assumption that the original singleton owners had unit rank.

## 3. Complete parity partition at p0

In the new five-word choose the A pair to cancel outside p0 as before. For t=1,2,3 the t-singleton subword and its extension by AA agree off p0, so P1=P3=P5 and P2=P4. The adjacent M4-to-M5 comparison also gives P4=P5. All P_i are equal; cancellation in successive two-element multisets gives f_i=f_(i+2). By (1), the precise nonprincipal residue partition at p0 is

    O: 135 | 246.

## 4. At least two good singleton primes have only two types

Fix a singleton i and write j,k for the other two. Comparing A+Aj+Ak (M3) with A+A1+A2+A3 (M4), they agree off i: p0 stays unit, and j,k stay unit. Comparing AA+Aj+Ak (M4) with AA+A1+A2+A3 (M5) similarly has p0 rank b0 unchanged, as the A pair sum has rank b0 and the singleton cross contributions are below it. Therefore at every singleton prime i, writing its residues again as f_l,

    f3=f5, f4=f6.                                      (3)

Call i good if for some omitted singleton coordinate k, with j the remaining index, rank_k(Ai)<=max(rank_k(A),rank_k(Aj)). At least two of the three singleton indices are good: two non-good indices i,j would, at their common omitted coordinate k, each have strictly larger cross rank than the other, impossible.

For a good i choose j,k as in the definition. Compare A+Aj (M2) with A+Aj+Ai (M3). At p0 and j the ranks are unit. At k choose the partial sums to have the maximum rank of A and Aj; adding Ai can preserve that rank (odd prime). These partial cells are attainable in a realization of the full terminal: at k the omitted unit owner Ak dominates all cross ranks and can supply the residual; choose the mate of A to cancel the A contribution there. Other coordinates are independent. Hence the two subword rank cells agree off i, giving P2=P3 and f2=f4.

Together with (3), at a good prime all even labels 2,4,6 agree, and 3,5 agree. The first residue must be one of these two: take the first mixed unit witness A at p0 and lift its i-coordinate to a unit. The lift has two unit coordinates and hence no first support, by threshold separation. Its two labels lie in 2..6 and its unordered residue pair modulo i equals that of A (labels 1,2). Thus f1 is among the residues of labels 2..6. The two classes cannot coincide by the nonconstant nonprincipal residue theorem. The exact possible good-prime partitions are

    O: 135  | 246,      E: 1246 | 35.

## 5. Contradiction by exact trace transport

If a good singleton prime has type O, it shares the entire nonprincipal residue partition with p0. Otherwise at least two good singleton primes have type E and share it with each other. In either case choose distinct primes p,q sharing a partition, with q a singleton and p either p0 or another singleton.

For every q-fiber on the p-unit slab, unordered eigenvalue residues modulo q are constant. The same partition modulo p implies trace residues modulo p are constant on that fiber. The partial prime-unit Fourier digit rigidity theorem (A42, two-coatom-agent42.md, as used in A87's gap-four-singleton-trace-agent87.md) upgrades this to **actual trace constancy** along q throughout the p-unit slab.

But A plus the two singleton factors other than Aq gives an M3 cell; adding Aq gives an M4 cell agreeing off q, with p still unit (whether p=p0 or p is one of those two singleton owners). Their actual traces are lambda_3+lambda_4 and lambda_4+lambda_5, distinct because the Q-ordering has distinct eigenvalues. Galois invariance lets us match complementary coordinates to obtain a q-fiber with these traces. This contradicts trace rigidity.

Therefore S is impossible, uniformly in all odd prime sizes and exponents, arbitrary unequal sheet supports. By the canonical reduction, only D and T are now needed for grade-six mixed terminals. The scalar residue/cost/pigeonhole steps are kernel-checked in [TerminalM5S80.lean](../sims/TerminalM5S80.lean), Lean 4.36.0-rc2: eight named reports PASS with standard axioms only. CRT projection and Fourier trace bridge are analytic. Independent review, scoped novelty assessment, D/T and d4,d5 remain; no new original-problem count.
