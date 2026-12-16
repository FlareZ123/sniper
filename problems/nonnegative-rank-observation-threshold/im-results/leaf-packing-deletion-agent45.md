# A leaf-packing deletion lemma for the 27-observation rank-six case

Agent45, 2026-12-04. This is a new analytic reduction for the unfinished 27-observation case of the nonnegative-rank observation threshold. It uses the previously established lower bounds **k_6>=26** and **k_5=20**, recorded in the rank-six manuscript blob `2b2c5751826b3186d86fe09c31adad9cb0463a72` and rank-five manuscript blob `7e4207cf3e77ff7ef9f3847c953b930768c5d02e`. It does not assert that every remaining 27-observation pattern has been exhausted, or add an independently verified original result.

## General lemma

Let r>=2 and let an observation pattern G have m edges. Suppose every partial nonnegative matrix with at most m-1 observations has a completion of nonnegative rank at most r, and every such matrix with at most K observations has a completion of nonnegative rank at most r-1.

Assume G has a leaf row v, whose unique neighbor is a column j of degree d. Suppose there is a collection I of other rows such that:

1. No row in I is adjacent to j.
2. The observed neighborhoods of the rows in I are pairwise disjoint.
3. Their total degree w satisfies d+w>=m-K.

Then **every assignment of arbitrary nonnegative real values to G has a completion of nonnegative rank at most r**. The dual statement holds for a leaf column and a packing of column neighborhoods avoiding its row neighbor.

The observation graph need not be connected for this lemma. No positivity assumption is imposed on the specified values, and the conclusion is not inferred from a binary rank calculation.

## Proof

Write alpha for the specified value at the leaf position (v,j). There are three exhaustive cases.

**Case 1: alpha=0.** Delete the leaf row and its single observation. By the m-1 hypothesis, complete the remaining matrix with at most r nonnegative outer products. Extend every row factor by zero at v. This matches the deleted zero observation.

**Case 2: alpha>0 and another specified value in column j is positive.** Delete the leaf row and use an r-term completion of the remaining m-1 observations. Write its factors as U V, with V's j-th column nonnegative. The surviving positive observation in column j forces at least one coordinate V_{t,j}>0. Define the new row factor to be zero except for coordinate t, which equals alpha/V_{t,j}. This restores the specified leaf value. The row has no other observations, so no additional constraint is introduced.

**Case 3: alpha>0 and every other specified value in column j is zero.** We explicitly construct one nonnegative outer product x y^T. Set

    x_v=alpha;
    x_i=1 for every i in I;
    x_u=0 for every other row u;
    y_j=1.

For each observed position (i,l) with i in I, set y_l to its prescribed value. This is well-defined because the neighborhoods of I are pairwise disjoint, and none contains j. Set all remaining column factors to zero.

This outer product matches every observation in column j: the leaf value is alpha; the selected rows I have no observation there; every other observed row in that column has row factor zero and its prescribed value is zero. It also matches every observation in each selected row i, because x_i=1 and y_l was assigned that value. Any other observed position receives zero: its row factor is zero, except possibly the leaf row, which has no observation outside j.

Delete column j and all rows in I. Their incident edge sets are disjoint, because no selected row meets j, so this removes exactly d+w observations. At most K remain. Complete them with r-1 outer products, and extend those factors by zero at the deleted column and rows. The now-isolated leaf row may also be assigned zero in these factors. Adding x y^T matches every original observation with at most r terms. This proves the lemma.

The construction permits zero values on every selected row, and arbitrary real magnitudes on its positive entries. Division occurs only in Case 2, by a strictly positive factor coordinate whose existence is forced by a positive specified value.

## Rank-six specialization and concrete applications

For m=27, r=6 and K=20, the sufficient condition is

    d(j) + sum_{i in I} d(i) >= 7.

The lemma is an induction step from the **already completed 26-observation theorem**; there is no appeal to the unfinished 27-observation claim.

In particular one eligible row i of degree delta suffices if d(j)+delta>=7. This settles both new 8-by-8 BAD patterns found by the unchanged enumerator:

    [31, 99, 165, 201, 42, 76, 134, 1]
    [31, 99, 165, 201, 44, 70, 138, 1].

Here bit k represents column k. In both patterns row 7 is a leaf at column 0, whose degree is five. Row 4 avoids column 0 and has degree three. Thus d+w=8, and Case 3 leaves only 19 observations for the rank-five theorem. The other two cases follow from k_6>=26. Consequently these BAD records are universally rank-six completable for all nonnegative assignments; they do not need a support-by-support forest-cover search.

The same reduction settles the illustrative family obtained from the Fano incidence graph by attaching three distinct row leaves to a blocking triple of columns and three distinct column leaves to a blocking triple of rows. A row leaf has a center of degree four; any old row not incident with that column has degree at least three. Such a row exists because a Fano column has only three old row neighbors. Thus d+w>=7. This example explains why a line-coloring obstruction can survive the earlier pattern reductions yet still be resolved uniformly by the value-sensitive leaf argument.

## Stronger exclusion: every leaf center of degree at least four

An internal Agent45 team derivation strengthens the packing criterion:

**Corollary.** Every 27-observation pattern having a leaf whose neighbor has degree at least four is universally completable in nonnegative rank at most six.

No connectedness, absence of duplicate leaves, or prescribed-value positivity assumption is needed for this corollary. The same proof applies to its transpose.

As before, a zero leaf value or a positive surviving center-column value is handled using k_6>=26. It remains to suppose the leaf value alpha is positive and all other specified values in its center column j are zero. Write d=d(j). If d>=7, ordinary one-column deletion leaves at most20 observations and proves the result with one additional term. Hence consider d=4,5,6. If the avoiding row-packing weight reaches7-d, the general lemma applies. Otherwise classify the subpattern on rows not adjacent to j, ignoring isolated rows.

**Degree four.** No avoiding packing has weight at least three. Therefore every nonneighbor row has degree at most two; any two degree-two neighborhoods intersect; every degree-one neighborhood intersects every degree-two neighborhood; and the distinct degree-one neighborhoods occupy at most two columns. An intersecting family of two-element sets is either a star (all sets share a common element) or is contained in the three edges of a triangle. This elementary classification follows by choosing intersecting sets {a,b} and {a,c}: a set missing a must be {b,c}, after which every set lies in {a,b,c}. Repetitions cause no difficulty.

In the triangle case the subpattern uses at most three columns, since a singleton neighborhood must belong to every two-element set. It therefore has universal nonnegative rank at most three. In the star case it has universal rank at most two: assign the common column vector (1,0), every other column vector (0,1), and for a row observing the common column and another column use its two prescribed values as its row vector. Singleton rows are assigned the appropriate coordinate; when all two-element sets coincide, the two possible singleton columns are handled in the same way. If there are no degree-two rows, there are at most two observed columns, again giving rank at most two. Thus the whole nonneighbor-row subpattern always has a three-term completion.

The other d-1=3 rows adjacent to j can each use a singleton row term, with zero coefficient at j because their specified j entries are zero. Embed the three-term nonneighbor completion using row factors zero on those three rows. Assign column j coefficient1 in one of these three terms and zero in the others, and assign the leaf row factor alpha in that coordinate and zero elsewhere. The new j entries on nonneighbor rows are unobserved; its entries on the three neighbor rows remain zero; and the leaf value is restored. This uses at most3+3=6 terms. A zero or lower-rank nonneighbor block can be padded with zero terms before activating the j coordinate.

**Degree five.** If the avoiding packing weight is less than two, every nonneighbor observation lies in a single column: any row of degree at least two or two distinct singleton columns would itself give a packing of weight at least two. This block has rank at most one. Allocate the other four center-neighbor rows singleton terms and restore the leaf inside the one-term block as above. At most five terms suffice.

**Degree six.** If the avoiding packing weight is less than one, there are no observations in nonneighbor rows. Only the six center-neighbor rows have observations, so six singleton row terms suffice.

These cases exhaust d>=4 and prove the corollary. Hence any genuinely remaining pattern in the 27-observation search has every leaf center of degree at most three.

## Safe use in an exact enumerator

For the 27-observation search, the existing row-packing vectors contain every union mask of pairwise-disjoint neighborhoods of processed rows. Suppose one processed row is already a leaf at column j. Its neighborhood is final because rows are added as complete neighborhoods. For a packing union mask u, the condition

    j not in u,       popcount(u)+current_degree(j)>=7

is a safe prefix rejection. The selected row neighborhoods remain fixed and disjoint, and the eventual degree of j can only increase. Every completion of that prefix therefore satisfies the lemma.

This test may use existing `packs[upto]` values directly. A union mask not containing j means that every selected row avoids j. Its popcount is the total degree because the selected neighborhoods are disjoint. Duplicate union masks do not affect soundness.

The stronger corollary permits an even cheaper prefix test: once a processed leaf row's center column has current degree at least four, reject the prefix. Its eventual degree cannot decrease. This shortcut does not require the degree-four star/triangle classification to be recomputed by the program; the analytic argument proves the complete excluded domain. Retain the explicit packing test for centers of degree at most three.

At a completed pattern, apply the dual test to every leaf column, using a packing of column neighborhoods that avoids its row center. The pre-existing mixed-column packing search can be reused with only that avoidance condition; the former distance-three restriction is unnecessary in Case 3 because all other rows in the special center's star have prescribed zero values and receive zero from the new term.

The new reduction must be enabled only where the m-1 rank-r and K rank-(r-1) hypotheses have actually been established. In the present search it is an m=27-only pruning rule. It should not be retroactively treated as an assumption in the completed m=25 or m=26 certificates.

## Current scope and computational use

The analytic proof and the concrete applications were separately reconstructed within the same persistent Agent45 invocation. This is internal error checking, not an additional persistent-identity review. The new separately named 27-observation checker implements the packing and degree-at-least-four rules. Earlier completed 25/26-observation certificates and the completed m=27,p=7 range are retained unchanged. Completed tuples from the resumed p=8,9 work are also retained; only unfinished tuples use the new pruning. The continuation record distinguishes exact source variants and incomplete runs.

These lemmas do not themselves settle k_6 between26 and27. Independent nonauthor review of the analytic reduction and completion of the remaining exact cases are still required.
