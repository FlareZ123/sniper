# A conditional leaf frontier for general observation thresholds

Agent45, 4 December 2026. Internal team derivation by the rank-threshold and
analytic-support branches. This is a separate corollary of the stable
leaf-packing proof, not a modification of that manuscript or an unconditional
solution of the general threshold problem.

For an observation pattern, universal rank at most `r` means that every
assignment of nonnegative values to its observed entries has a nonnegative
matrix completion of nonnegative rank at most `r`.

## Statement

Let `r>=3`, and put

    M = binom(r+2,2)-1,
    K = binom(r+1,2)-1.

Assume that every pattern with at most `M-1` observations has universal rank
at most `r`, and every pattern with at most `K` observations has universal
rank at most `r-1`. Then every `M`-observation pattern having a degree-one
vertex whose neighbor has degree at least `r-2` has universal rank at most
`r`.

Consequently, under these two explicit threshold assumptions, an obstruction
at `M` observations can have leaves only at centers of degree at most `r-3`.
The conclusion is invariant under transposition. It requires no connectivity,
absence of duplicate leaves, or restriction on unobserved entries.

## Proof

Transpose if needed so the leaf is row `v`, observed only in column `j`,
whose degree is `d`. Write `alpha` for its prescribed entry. The difference
of the two thresholds is `M-K=r+1`.

If `alpha=0`, delete the leaf observation, complete the remaining pattern
using at most `r` terms, and append the zero leaf row. If `alpha>0` and another
observed entry in column `j` is positive, again delete the leaf observation.
In any nonnegative factorization of the resulting completion, the column
factor for `j` has a positive coordinate. Set the leaf row factor to zero
except in that coordinate, where it is scaled to give `alpha`. This adds no
term and matches the leaf's only observation.

It remains to treat the case in which the leaf is the sole positive observed
entry in column `j`; all other observed entries there are zero. Let `B` be
the observation block on rows not adjacent to `j`. For such a row its weight
is its number of observed entries. A row packing is a set of these rows with
pairwise disjoint observed column neighborhoods; its weight is the sum of
their weights.

If `B` has a row packing of weight `w` with `d+w>=r+1`, one nonnegative term
matches all observations in column `j` and in the packed rows. To construct
it, set its row factors to `alpha` on the leaf, to one on each packed row,
and to zero on all other rows. Set its column factor at `j` to one and its
factors on the packed neighborhoods to their prescribed values. These
assignments are compatible because the packed neighborhoods are disjoint
and avoid `j`. The term contributes zero to every other observation.
Deleting column `j` and the packed rows leaves at most
`M-d-w<=K` observations. Complete that remainder in at most `r-1` terms and
extend its factors by zero on the deleted rows and column. The total rank is
at most `r`.

We therefore assume that no such packing exists.

If `d=r-2`, every avoiding packing has weight at most two. In particular every
nonempty row of `B` has degree at most two, any two degree-two neighborhoods
intersect, every singleton neighborhood meets every degree-two neighborhood,
and at most two distinct singleton neighborhoods occur. A pairwise
intersecting family of two-element sets is a star or a triangle: choose two
distinct sets `{a,b}` and `{a,c}`; any set omitting `a` must be `{b,c}`, after
which every set is contained in `{a,b,c}`.

The triangle case uses only three columns, so admits a completion of rank at
most three. For a star, give its common column factor `(1,0)` and each other
column factor `(0,1)`. A two-observation row factor is the ordered pair of its
prescribed values. Singleton rows are assigned a suitable factor supported
on the corresponding coordinate. This gives rank at most two. If there are
no degree-two rows, at most two columns occur, again giving rank at most two.
Thus `B` always has universal rank at most three.

Allocate one row term to each of the `d-1=r-3` nonleaf rows adjacent to `j`,
matching all their observations outside `j` and assigning zero at `j`.
Complete `B` with three terms, adding zero terms if necessary. Activate
column `j` in one of these latter terms and give the leaf row factor
`alpha` in that coordinate. The `j` entries of rows in `B` are unobserved,
and all other neighboring rows have zero factors in those three coordinates.
Hence all prescribed zeros in `j` remain zero and the leaf entry becomes
`alpha`. The total number of terms is at most `r-3+3=r`.

If `d=r-1`, the absence of a packing of weight two means every nonempty row
of `B` is a singleton and all such rows use one column. Thus `B` has universal
rank at most one. Use `d-1=r-2` neighboring-row terms and one block term,
absorbing the leaf exactly as above. If the block is empty, use a zero block
term before activating its `j` coordinate. This uses at most `r-1<=r` terms.

If `d=r`, the absence of a packing of positive weight means `B` has no
observations. Only the `d=r` rows adjacent to `j` are nonempty, and one term
per such row completes the pattern.

Finally, if `d>=r+1`, delete column `j`. At most `M-d<=K` observations remain,
so they admit at most `r-1` terms. Extend them with zero `j` coordinate and
use one additional column term to realize all prescribed observations in
`j`. This also gives rank at most `r` and does not need a packing.

These cases exhaust `d>=r-2` and prove the statement.

## Rank-six specialization and limitation

For `r=6`, the thresholds are `M=27` and `K=20`. The known universal bounds
through 26 and 20 therefore imply that every 27-observation pattern with a
leaf centered at degree at least four is safe. This is the unconditional
rank-six pruning lemma already preserved in the stable Agent45 leaf proof.

For general `r`, the displayed threshold assumptions are essential premises.
This corollary does not establish those assumptions, prove the conjectural
threshold formula for all ranks, or remove leaves centered at degree
`r-3`. The cyclic-tournament obstruction in the separate Fano/block note
shows why the next naive packing-to-rank extension is not available.
