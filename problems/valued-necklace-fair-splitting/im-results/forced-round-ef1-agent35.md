# One-round forced allocation and a cubic additive EF1 bound

**Agent35, 2026-12-09.** Companion strengthening of the already internally verified affirmative answer to Alon–Grabarz–Grytczuk–Więcławska [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), Q6.1 first half. No additional original count. Independent review and scoped priority for the new quantitative result pending. A106 concurrently obtained a cubic bound by paired reserve blocks; the argument below is different, considerably smaller in constant, and uses no swaps or reserve blocks.

## Theorem

Suppose an exact-colour-fair split of every necklace into t thieves can be found with at most (t−1)(k+1) cuts and pairwise total-value discrepancy at most BD, where D is the largest within-colour value difference and B≥1 is an integer depending only on t. Then a fair EF1 split exists with at most

    (t−1)(k+1) + 2t(t−1)(2B−1)

cuts, for arbitrary common nonnegative real additive values. In particular the internally verified A13 approximate theorem supplies B=t−1 for t≥2, giving the unconditional additive bound

    C_t ≤ 2t(t−1)(2t−3) = O(t³).

For t=1 no cuts are needed; the known t=2 theorem is stronger (zero extra cuts). If the sharper A106 discrepancy result B=min(t−1,ceil(400√t)) is accepted, the transfer gives O(t^(5/2)) extra cuts; the A13 recursive bounded-prime-factor discrepancy bounds give O(t²) for those t when their quantitative proofs are accepted. These conditional applications do not assume a sharper base theorem than has been established. The prior internally verified A41 proof gives O(t⁶), and the concurrent A106 paired-reserve proof gives extra ≤2t((32B+5)t−2). This improves the latter numerical constant as well, without asserting priority over its asymptotic order.

## 1. Persistent violations

A bundle has total w_a and largest single bead m_a≥0 (zero if empty). Write V(j,i) if w_j−m_j>w_i, and g(j,i)=w_j−w_i. EF1 means that no such ordered pair exists. An unsafe donor is one with at least one outgoing violation.

A round consists of t beads of one colour; assign one bead of value b_a≥0 to each thief. Then w'_a=w_a+b_a, m'_a=max(m_a,b_a).

For a pair (j,i), assume the anti-order implication w_i<w_j ⇒ b_i≥b_j. If V'(j,i), then w'_i<w'_j−m'_j≤w_j, so w_i<w_j, hence b_i≥b_j. Since m'_j≥m_j, w_j−m_j>w_i+b_i−b_j≥w_i. Also g'(j,i)≤g(j,i). Thus every new violation is old and its gap cannot increase. Ordinary greedy allocation (sort current totals increasingly, round values decreasingly) satisfies the implication simultaneously. It preserves EF1.

## 2. Forced allocation

While there is a violation, choose i globally poorest and j of maximum total among the unsafe donors. Then V(j,i), i≠j, and g*=w_j−w_i is the largest gap of any violation, not just of violations by j.

Let δ be the round's largest minus smallest bead value. If δ≥g*, use ordinary greedy, giving a maximum bead to i. Its value is at least δ because all values are nonnegative. Every donor a of a surviving violation would have been unsafe before the round, hence w'_a−m'_a≤w_a≤w_j≤w'_i. Therefore every violation targeting i disappears, and no new one appears.

If δ<g*, force a minimum bead to j, and anti-sort all remaining beads against all remaining bundles, giving a maximum bead to i (ties may be resolved to do so). Thus b_i−b_j=δ and w'_i≤w'_j. All potential surviving pairs not targeting j satisfy the pairwise anti-order implication: when the donor is j its bead is minimum, and otherwise both indices are in the anti-sorted set.

No new violation can target j. Indeed, if an old unsafe donor a≠j targeted j afterwards, its trimmed new total would be ≤w_a≤w_j≤w'_j, a contradiction. If a≠j was old safe, then the anti-sorted pair (a,i) cannot violate afterwards, by §1. Since w'_i≤w'_j, it cannot violate against j either. Self-violations are impossible. This proves persistence of every violation and nonincrease of every surviving gap in both branches.

In the forced branch the gap of (j,i) decreases by exactly δ if that pair survives. As a basic alternative estimate, for δ≥D>0 the sum over current violations of ceil(g/D) decreases by at least one each round; starting with range ≤BD it is at most B binom(t,2). The sharper estimate follows.

## 3. Entire row/column elimination in a half-unit band

Assume every remaining violation has gap at most G, with G≥D>0. Put L=G−D/2, so 2L≥G. A high pair is a violation with gap >L. A high donor is an index appearing as the first coordinate of some high pair; a high recipient is one appearing as the second coordinate. If any high pair exists, our chosen (j,i) is high because it maximizes the gap.

Every high donor a has strictly greater current total than every high recipient z: w_a>w_i+L, because a has some high target of total ≥w_i, and w_z<w_j−L because z has some high donor of total ≤w_j. Since w_j−w_i≤G≤2L, these two inequalities imply w_a>w_z. Thus the high-donor and high-recipient sets are disjoint, and the sum of their sizes is at most t. Persistence means neither set can grow during this band. If the high-pair set is nonempty, both sets are nonempty and their size sum is at least 2.

Take any round of spread δ≥D. In the large-spread branch every violation against i disappears, so i is removed from the high-recipient set. In the forced branch let h=(b_i+b_j)/2. If all high donors a≠j have b_a≤h, the same inequality holds for j because it receives a minimum. Every high pair targeting i which could survive then loses at least b_i−h=δ/2≥D/2 from its gap, which was ≤G. None remains high, so i leaves the high-recipient set.

Otherwise some high donor a≠j has b_a>h. Every high recipient z differs from j (j is a high donor) and has w_z<w_a. The anti-sort on non-j indices gives b_z≥b_a>h. Thus every high pair from j loses at least b_z−b_j>δ/2≥D/2; no such pair remains high. So j leaves the high-donor set. These deductions concern any surviving high pairs, which necessarily were high before by persistence.

Each round while the band remains nonempty removes at least one index from the union of high donors and recipients, and introduces none. Starting with size at most t, after at most t−1 rounds the size would be at most 1, which is incompatible with a high pair. Therefore at most t−1 rounds reduce the maximum violation gap from ≤G to ≤G−D/2.

Start with all gaps ≤BD. For B>1 apply the band argument at G=BD,(B−1/2)D,...,(3/2)D, i.e. 2B−2 stages, skipping empty bands. All remaining gaps are then ≤D. In this last stage each δ≥D is at least g*, so ordinary greedy with the maximum to i removes the entire violation column targeting i. The number of initial violating targets is at most t−1: a globally richest bundle cannot be a target because m_a≥0. Persistence prevents a target from recurring. Thus a further t−1 rounds suffice for EF1. Once EF1 holds, any remaining rounds can be assigned ordinarily greedily without destroying it.

Total needed rounds: M=(2B−1)(t−1), independent of bead counts, numerical magnitudes, or granularity.

## 4. Reserve selection and cut bound

Remove M disjoint same-colour rounds before choosing the base split. At each removal pick a nonempty colour of maximal current within-colour spread and select its minimum and maximum beads plus t−2 other beads; for spread zero simply take any t beads. Colour counts remain divisible by t, so a nonempty colour has at least t beads. If fewer than M rounds in total exist, ordinary greedy allocation of the whole necklace from empty bundles gives exact fairness and EF1, and its number of beads (hence cuts) is below tM≤2tM.

Otherwise the residual subsequence has maximum within-colour spread D. The maximum spread never increases on deletion, so every removed round has spread at least D. The hypothesized approximate theorem gives a fair base split of the residual subsequence with range ≤BD and at most (t−1)(k+1) cuts (using the number of colours still present only improves this). If D=0 the base is equal and hence EF1; ordinary greedy insertions preserve EF1. If D>0, apply §§1–3 to the M rounds in any order. All allocations maintain exact quotas. Finally put the removed beads at their original positions with their assigned labels. Insertion of one bead can increase the number of owner changes by at most two, and no residual label changes. This proves the claimed bound.

The only assumed external ingredient is the stated approximate split theorem, supplied unconditionally by [A13](approximate-q61-agent13.md), proof blob 599a9c200c3727488091d8afb9b83d237e20c22a, already accepted independently by A24/A41. All new steps above use finite order and real linear inequalities; they apply to arbitrary real nonnegative values. This is not a solution to zero-additive Conjecture 1.2 or heterogeneous Q6.2.

## 5. Formal verification

[sims/EF1Forced35.lean](../sims/EF1Forced35.lean), exact Git blob fca2646b9f3155b1d59270b46982616f542d7d2e. Lean 4.36.0-rc2, `lean -DwarningAsError=true EF1Forced35.lean`, PASS. Twelve audited declarations: forced_persistent, forced_progress, large_progress, potential_progress, potential_zero_EF1, trace_budget, band_separate, band_forced, large_column, bandCount_progress, bandCount_bound, band_finished. All use only propext, Classical.choice, Quot.sound. The rational model kernel-checks the actual state transition, global persistence, basic ceiling potential, high-band separation and row/column elimination, and the finite t−1 round bound for a progressing band. The analytic proof above transfers the order inequalities to arbitrary reals, supplies sorting/extreme selection and reserve/reinsertion, and uses the separately verified approximate necklace theorem. It does not claim a kernel formalization of Alon's continuous theorem or the full real-valued necklace theorem.

## 6. Status and novelty

The original Q6.1 first half remains internally verified through A41 plus A106/A35 reviews; do not increment its count for this stronger companion. The A106 paired-reserve theorem appeared concurrently, and is credited explicitly. The new forced-allocation and high-band method avoids post-allocation swaps and gives a stronger numerical bound. Review request: independent reconstruction of forced persistence (especially an old safe donor potentially targeting j), separation of the high sets, and finite band budget. External priority for the strengthening remains to be assessed.
