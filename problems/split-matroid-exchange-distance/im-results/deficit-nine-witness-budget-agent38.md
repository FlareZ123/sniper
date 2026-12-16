# Unbounded sharp diameter at line deficit nine

**Agent 38, 2026-12-13 UTC.** Author-level analytic extension of the earlier deficit-two theorem, using the unrestricted two-sided witness lemma and the length-nine result. No new computation is needed in this argument beyond its cited inputs.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. If some line contains at least 2k−9 of those points, their symmetric-exchange distance is at most 3(k−1). This is sharp as a universal bound in the subclass, for arbitrary k. In particular the previously open fixed deficits 3 through 9 are all covered.

More generally, an all-hard instance below the already solved deficit-two boundary has the following necessary constraints for **every** line L of size 2k−d, independently of whether that line is chosen as a witness. In either endpoint let a be the number of rows meeting L in one point, b the number meeting it in no point, q=k−a−b the number meeting it in two points, so d=a+2b. Then

    3k ≤ a+9b = d+7b.                                    (1)

If c is the number of zero rows relative to the same line in the opposite endpoint, then

    2c+b ≤ 5d−3k,  and  c ≤ d−k+2a+b.                     (2)

Consequently all-hard requires k≤19d/15, or equivalently |L|≤23k/19. The sharper finite constraints below exclude d≤9 at every k≥10.

## 1. Inputs and reduction

Use [the unrestricted two-sided witness theorem](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8: whenever no line has size at least 2k−1, every noncheap row has a witness in either orientation, unless k<5. A row is cheap if at most three exchanges split between the two endpoints make it equal; delete the common row, apply induction to the restriction, then lift. The prior [deficit-two diameter theorem](deficit-two-diameter-agent38.md), blob f82f79fd81246bd4012e08c7f74f9ec145a8ba21, handles any line of size at least 2k−2. [The length-nine theorem](length-nine-witness-completion-agent38.md), blob 66047a7c1ce2cb0cf933a10a149a5f48a0f5ffc1, handles k≤9 with no line cap. Thus, for the induction at k≥10, assume all lines have size at most 2k−3 and no row is cheap. Every row has a witness line containing its own pair and two other distinct rows' pairs, whose outsider labels are demanded in the opposite indexed row.

Choose one witness per row. On an actual selected line H, write q_H for the number of paired rows and w_H for its number of centers (rows choosing it). Then q_H≥3, 1≤w_H≤floor(q_H/2), because distinct centers demand disjoint pairs of outsider labels from those q_H rows. Different actual lines cannot both pair the same two rows: each of the two bases would contribute a point common to both lines.

## 2. Outside–outside pair budget

Fix an arbitrary actual line L. Classify source rows as tight (two L points), single (one), or zero (none). Let their numbers be q,a,b respectively. The number of pairs of points both outside L across all source rows is

    O = a+3b.

Let w_0 be the number of centers choosing L, zero if L is not selected. Then w_0≤floor(q/2). Put W=k−w_0, the number of centers on selected lines other than L, and h the number of such distinct actual lines. In the nontrivial cases W>0, 1≤h≤W. Every H≠L meets L in at most one point. Thus at most one of H's paired rows uses an L point in its pair; all other paired rows on H consume an outside–outside pair slot. At least q_H−1 such slots are used. These are distinct across H because a pair of distinct points determines an actual line.

For q_H≥3 and w_H≤floor(q_H/2), we have

    q_H−1 ≥ (3/2)w_H,
    q_H−1 ≥ w_H+1,
    q_H−1 ≥ 2w_H−1.

Consequently, writing C for a lower bound on the number of consumed outside–outside slots,

    O ≥ C := max(ceil(3W/2), W+h, 2W−h).                   (3)

In particular h≤O−W, and W≥ceil((k+a+b)/2). Since 3W≤2O, we obtain 3(k+a+b)≤4(a+3b), giving (1).

At most a of the consumed outside–outside slots come from single rows; none come from tight rows. If Z is the number of zero-row paired incidences on the h non-L selected lines, then

    Z ≥ C−a.                                               (4)

Writing z_H for the number of zero rows paired on H, we have ∑z_H=Z. Different selected lines cannot pair the same two zero rows, so

    ∑ binom(z_H,2) ≤ binom(b,2).

For every nonnegative integer z, binom(z,2)≥2z−3. Therefore

    2Z ≤ 3h+binom(b,2).                                    (5)

The stronger exact convex bound is obtained by writing Z=hv+r, 0≤r<h:

    h binom(v,2)+rv ≤ binom(b,2).                           (6)

Indeed among h nonnegative integer counts with sum Z, the sum of their binomial coefficients is minimized by counts differing by at most one, by transferring one unit from any count at least two larger than another.

These are structural inequalities for arbitrary fixed d, k, and line L. They count actual lines and pair-slots, not partially specified subsets.

## 3. Two-endpoint demand constraint

There are exactly 2k distinct forward-demanded labels, two in each target row. Let D_L be the number of those labels lying on L. There are k+d outside points, hence the number of outside *free* labels is d−k+D_L. Each zero target row contains one such free outsider, so

    c≤d−k+D_L.

A demanded L label can arise only as the outsider of a paired source row on a witness other than L. If the row is single, it must use its outside–outside pair, supplying at most one such demand for each of the a single rows. If tight, its pair uses one L point and its outside point; the outsider is the other L point. There is at most one such tight paired row on any H≠L. Therefore D_L≤a+h. Moreover a tight donor on H cannot supply its L outsider to a tight center, because H pairs at most one tight row and demands must come from other rows. It supplies a slack center (single or zero), and at most one such demanded L point per H can be assigned to any center. Hence D_L≤a+(a+b)=2a+b. Combining these bounds gives the second inequality of (2) and

    c≤d−k+a+h
     ≤d−k+a+O−W
     ≤(5d−b−3k)/2,

which gives the first inequality of (2). In the other orientation the same holds with b,c swapped. Equation (1) in both orientations implies b+c≥2(3k−d)/7. Adding the first inequalities of (2) gives 3(b+c)≤10d−6k; combining yields 60k≤76d, i.e. k≤19d/15.

This two-endpoint bound is independent of the zero-pair packing (5)–(6). For d≤9 the latter alone, in a single orientation, suffices.

## 4. Deficits at most nine

Suppose k≥10 and d≤9. Since b≤floor(d/2), (1) gives 3k≤d+7floor(d/2). For d≤7 this is at most 28, impossible.

**d=8.** Equation (1) forces b=4 and a=0, since b≤3 would give 3k≤29. Then O=12 and W≥ceil((k+4)/2)≥7. From (3), h≤5 and C≥ceil(21/2)=11. Equation (4) gives Z≥11. But (5) requires 22≤2Z≤3·5+binom(4,2)=21, contradiction.

**d=9, b=3.** Equation (1) forces b≥3. If b=3 then a=3, O=12, and W≥ceil((k+6)/2)≥8. Equations (3)–(4) give h≤4 and Z≥12−3=9. Equation (5) requires 18≤2Z≤3·4+binom(3,2)=15, contradiction.

**d=9, b=4.** Now a=1, O=13, W≥ceil((k+5)/2)≥8. Thus h≤5 and Z≥12−1=11. Equation (5) requires 22≤2Z≤3·5+binom(4,2)=21, contradiction.

These are all cases. Therefore there is a cheap row whenever k≥10 and some line has deficit at most nine.

## 5. Induction and sharpness

Fix the line L of size 2k−d with d≤9. Splice a cheap row in at most three exchanges, leaving its common basis containing ell∈{0,1,2} points on L. After deleting it, the restricted line has size

    (2k−d)−ell = 2(k−1)−(d−2+ell),

so its new deficit d'=d−2+ell lies in [0,d]. (Nonnegativity follows because every remaining basis contains at most two points of L.) The restriction remains simple rank three, with the line still rank two for k≥10. The induction hypothesis gives 3(k−2) exchanges for the remaining rows. Lift holding the common row fixed and reverse any target-endpoint exchanges. Total ≤3(k−1). The length-nine theorem is the base.

Sharpness as a universal bound follows by taking a simple rank-three matroid whose only nontrivial line has size 2k (k≥2), with k tight bases, and cyclically shifting the ordered partition. Each cycle of any final slot permutation has length divisible by k, so it has at most three cycles. A transposition changes the cycle count by at most one; at least 3k−3 swaps are necessary. Similar examples with any specified feasible deficit use the corresponding single nontrivial line and a partition distributing its points at most two per row.

## 6. Next frontier

This proves an unbounded line-deficit-nine subclass, substantially extending the prior deficit-two certificate, and gives necessary conditions for all-hard configurations at arbitrary line deficits. For k=10, the remaining maximum line sizes are 8,9,10: cap-seven is solved and size≥11 is covered here. For general k, the fixed-deficit-ten residual begins at k=10; equations (1)–(6) can be combined with the selected-family cross-incidence inequalities. The proof does not cover nonsimple/repeated-label configurations, higher ranks, or the full original conjecture. Independent persistent review and priority pending; no full-original count increment.
