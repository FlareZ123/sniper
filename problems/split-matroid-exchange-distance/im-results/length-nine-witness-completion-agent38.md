# Sharp length nine by witness-line completion

**Agent 38, 2026-12-13 UTC.** Author-level theorem for simple disjoint rank-three basis partitions; independent review and external priority not established.

## Theorem

For any two ordered partitions of the same 27 distinct points into nine bases of a simple rank-three matroid, their symmetric-exchange distance is at most 24. This is sharp as a universal bound. Together with [the length-eight result](unrestricted-witness-packing-agent38.md), the sharp bound 3(k−1) holds for every simple disjoint instance with k≤9, without any line-size restriction.

### Inputs and scope

Use the unrestricted two-sided witness lemma and incidence packing in [unrestricted-witness-packing-agent38.md](unrestricted-witness-packing-agent38.md) (blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8), and the large-line theorem [deficit-two-diameter-agent38.md](deficit-two-diameter-agent38.md) (blob f82f79fd81246bd4012e08c7f74f9ec145a8ba21). If a line contains at least 2k−2 points, the latter already proves the desired diameter. Otherwise every noncheap row has a witness in each orientation; a cheap row is splicable with at most three exchanges split between the two endpoints. Splice, delete the common row, apply the length-eight theorem to the restriction, and lift. Thus only an all-hard instance with k=9 and maximum line size at most 15 needs exclusion.

For each endpoint X or Y choose one witness line for each of its k rows. A witness for row i contains a pair from row i and pairs from two other distinct rows, whose outsider labels are demanded in the opposite row i. A selected line L has q_L paired rows and is chosen by w_L centers, with q_L≥3 and 1≤w_L≤floor(q_L/2). The 2k demanded points at each endpoint are distinct, two in each opposite row. Call the remaining k points free. The same point may have a different demand status in the two orientations.

Throughout, *paired* on a family line means a point belonging to a row with exactly two points on that actual line. *Singleton* means its row has just one point on that line. A family consists of distinct actual lines, not merely forced collinear subsets.

## 1. Two strengthened incidence inequalities

At endpoint X let m be the number of selected lines, Q=∑q_L the number of paired row slots, δ=3k−Q, r_i the number of family lines pairing row i, and z the number of rows with r_i=1. Here 1≤r_i≤3. Write n_j for the number of rows with r_i=j, so z=n_1 and δ=2n_1+n_2. For each point p let d(p) be its number of paired incidences and s(p) its singleton incidences on these lines. Then d(p)∈{0,1,2}, ∑(2−d(p))=2δ, and the numbers of points with d=0 and d=1 are respectively n_1 and 2(n_1+n_2).

Each two distinct actual lines share at most one point. The pairs of selected lines already meeting at a paired point number P=∑_i binom(r_i,2)=3k−2δ+n_1. Indeed, the pairs of a three-point basis meet at its points, and no two different rows can supply the same line-pair intersection. Let S=∑s(p). The previously proved bound is S≤binom(m,2)−3k+2δ. Also, for each point,

    binom(d+s,2) − binom(d,2) ≥ 2s − 3     if d=0,
                                ≥ 2s − 1     if d=1,
                                ≥ 2s         if d=2.

These elementary inequalities hold for all nonnegative integer s. Sum over the points, using ∑binom(d+s,2)≤binom(m,2). This gives

    2S ≤ binom(m,2) − P + 3n_1 + 2(n_1+n_2)
       = binom(m,2) − 3k + 4δ.

Thus

    S ≤ min(binom(m,2)−3k+2δ, floor((binom(m,2)−3k+4δ)/2)).       (6)

Both bounds remain valid for any augmented family of actual pair-lines containing the selected ones, with r_i,Q,δ,m recalculated. Witness demands themselves need not change.

The two demanded points of any opposite row cannot both be paired points on the same actual source pair-line, whether or not selected. They come from different donor rows paired on the witness line, as outsiders of that line. Another line pairing both donors would intersect the witness line in two distinct points, impossible. Therefore every opposite paired row on a shared line uses either a free paired incidence or a singleton incidence in the source. If F is the total number of free paired incidences in the source family,

    ∑_{L shared} q_Y(L) ≤ F_shared + S_shared ≤ F + S.             (7)

Moreover, any source row with r_i=1 has its two points paired on that line free: neither is an outsider of any selected line pairing that row, so neither can be demanded. Both have d=1. Hence

    F ≤ 2k−2z.                                                    (8)

The free set is defined by the original witness demands. For an augmented family use (7) and the trivial F≤2k, regardless of whether (8) applies to that augmented family.

## 2. Exhaustive scalar reduction

As in the unrestricted packing proof,

    ∑w_L=k, Q≤3k, Q≥2k, ∑binom(q_L,2)≤binom(k,2).

The upper bound Q follows from three pair slots per row, the lower bound from 2k distinct demanded outsider incidences. As max line size≤15, q_L≤7. Denote the other endpoint's statistics by n,R,e,T. A source line L not selected in the opposite family must meet each opposite line at most once. Its ≥2q_L paired points therefore require ≥4q_L−n missing opposite paired incidences. There are 2e missing incidences total, each counted on at most two source paired lines, giving

    4q_L−2e≤n for each nonshared L,
    ∑_{L nonshared}(4q_L−n)≤4e.

For c shared lines pair their respective q values x_i,y_i. Equation (7) gives ∑x_i≤2k+T, ∑y_i≤2k+S. Each common actual line must have at least max(2x_i,2y_i) points, so ∑max(0,2(y_i−x_i))≤S and ∑max(0,2(x_i−y_i))≤T. Finally the paired cross-incidence bound of the previous proof gives

    12k−4(δ+e) ≤ mn−c + 2∑min(x_i,y_i).

For completeness, at each point d_X d_Y ≥ 4−2(2−d_X)−2(2−d_Y), while distinct pairs of source/target actual lines meet at most once and an identical shared line contributes at most 2min(x_i,y_i) paired points.

The tiny exact integer enumerator [k9_profiles.py](../sims/k9_profiles.py) (blob 3a4507a5df2d96633fba142ba569b86d058443db) enumerates all nondecreasing multisets of (q,w), with positive w and ∑w=9, checking the four initial constraints and (6). It obtains 13 profiles. For every ordered profile pair, it enumerates all shared subsets of each family and all bijections of their q values (not merely a preferred ordering). It rejects only on the necessary inequalities above. Output:

| Label | Multiset of (q,w) | m | Q | δ | S upper bound | Possible partner labels |
|---|---|---:|---:|---:|---:|---|
| A | 7×(3,1), (4,2) | 8 | 25 | 2 | 4 | A,B |
| B | 5×(3,1), 2×(4,2) | 7 | 23 | 4 | 2 | A,B,D |
| C | 4×(3,1), (4,1), 2×(4,2) | 7 | 24 | 3 | 0 | D |
| D | 3×(3,1), 3×(4,2) | 6 | 21 | 6 | 0 | B,C,D |

The remaining nine profiles have no partner. This is a necessary scalar screen only, not a realization search. Run python3 sims/k9_profiles.py from the problem directory; it checks the exact 13-profile count and nine ordered survivors AA, AB, BA, BB, BD, DB, CD, DC, DD.

## 3. Exclude every partner of A

Suppose X has A. By the screen Y has A or B, so Q_Y≥23. If all Y selected lines were shared, (7) would give Q_Y≤18+4=22. Choose a Y selected line L not selected in X.

For any actual line not in X's selected family, ∑_{p∈L} d_X(p)≤8. Since |L|≥6, it contains at least 12−8=4 missing X paired incidences. Exactly four exist overall. Thus all deficient points lie on L, and |L|=6. If X has a row of degree one, all its three points have deficient d_X, hence all would be on L, contradicting that it is a basis. Consequently X has two degree-two rows and no degree-one row. The two degree-one points of each of those rows lie on L; they are precisely its missing pair. Thus L supplies both missing pair slots. There can be no second nonshared Y line, because it too would contain all four distinct deficient points.

Add L to X's family, obtaining nine actual lines with all 27 pair slots covered (δ'=0). Every Y selected line is now shared. Formula (6) for the augmented X family gives S'≤floor((36−27)/2)=4. Formula (7) gives Q_Y≤18+4=22, contradiction. This excludes AA and AB in either orientation.

## 4. Exclude D and its partners

At endpoint X with D, P=27−12+z=15+z≤binom(6,2)=15, so z=0. Thus six rows have r=2, three r=3, and every point has d≥1. All 15 pairs of selected lines meet at paired points; S=0. On each selected line, exactly five paired points have d=2, one for each other selected line. The q=3 lines have exactly one d=1 point each, while q=4 lines have three.

Any actual nonshared line L of size≥6 has ∑_{p∈L}d_X(p)≤6. Hence it has exactly six points, all d=1, one from each selected line. In particular it contains the unique d=1 point of each of the three q=3 lines. At most one such actual line exists (two would share these three distinct points). Also no opposite nonshared selected line can have q≥4.

If Y has B or C, it has seven selected lines. At most one is not in X, so all six X selected lines are shared. Applied with Y as source, (7) gives Q_X=21≤18+S_Y≤20, contradiction.

If Y has D, all six cannot be shared (21>18+0). Precisely five are shared, and in both directions the nonshared line must have q=3. Shared q sum is 18. Equality in (7) with S=0 implies every free paired incidence in X is on a shared line, since F≤18. But each q=3 selected line pairs at least one r=2 row: if all three had r=3, the line would have six paired intersections with the other five actual lines, impossible. In that r=2 row, the point common to its two selected pair-lines is free because it cannot be demanded as outsider of either. This supplies a free paired incidence on the nonshared X line, contradiction.

No D survives, and hence C is also excluded.

## 5. Exclude BB

Both families have m=7,Q=23,δ=4,S≤2. Neither family can be wholly shared, by (7). No nonshared selected line has q≥4: such a line requires at least 16−7=9 missing incidences in the opposite endpoint, where only eight exist. Thus every nonshared selected line has q=3. Each carries at least five missing opposite paired incidences. Three such lines would require at least 15 incidences counted with repetition; but the total deficit is eight, and each of the three pairs of lines can overlap at only one point with deficit at most two. The count with repetition is at most 8+3·2=14. Therefore both families have the same number u of nonshared selected lines, either one or two.

### u=1

Shared q sum is 20. By (7)–(8),

    20 ≤ F_shared+S_shared ≤ F+S ≤ 18−2z+2 ≤20.

Thus z=0, F=18, and no free paired incidence lies on a nonshared line. Every r=2 row has a free common point of its two selected pair-lines, so the nonshared X triple line has three r=3 rows. Also every free point has d=2 since F=18.

On a (q,w)=(3,1) witness line the two noncenter outsiders are demanded, while its center's outsider is not demanded there. It cannot be demanded on another selected line pairing that same row because the three pairs of a basis have distinct outsiders. Thus the center of each triple line has a free outsider. Such a center must have r=3 (if r=2 its free outsider has d=1; if r=1 it has d=0). There are five triple lines with distinct centers, and exactly five r=3 rows (z=0,δ=4). Therefore every r=3 row centers its own triple line. On the nonshared triple line the two donor r=3 rows center other triple lines; their free outsiders relative to those other lines belong to the pair on this nonshared line. This supplies a free paired incidence there, contradiction.

### u=2

Shared q sum is 17. In X, the two nonshared Y lines each contain at least five missing X incidences. Their overlap can contribute at most two counted twice, and total deficit is eight. Equality follows: the two lines meet at one point of d_X=0, and all deficient points lie in their union. In particular z_X≥1. From (7)–(8), 17≤18−2z_X+2, forcing z_X=1 and S_X≥1. The same holds for Y.

The unique degree-one X row has two points of d_X=1 and its outsider of d_X=0. The latter is the intersection of the two nonshared Y lines. All three are in their union, but the two degree-one points cannot lie together on one of those lines with the outsider, since the row is a basis. Thus one is on each line. These lines are exactly the missing pair-lines of that X row. Symmetrically the nonshared X lines are missing pair-lines of the unique degree-one Y row.

Augment both families to their common union of nine actual lines. Both new lines at each endpoint are pair-lines, so each augmented deficit is at most two and Q'≥25. If either augmented endpoint has δ'≤1, its singleton bound (6) is ≤floor((36−27+4)/2)=6. Since all augmented lines are shared, (7) would give the other Q'≤18+6=24, contradiction. Therefore both augmented deficits equal two. Each added line supplies exactly one pair slot, since the total increases from 23 to 25 and each adds at least one. Each contains at least six points, only two of which are paired in this endpoint, giving at least four singleton incidences per added line. Including at least one singleton on the original selected family (S_X≥1), the augmented singleton count is at least nine. But (6) gives S'≤floor((36−27+8)/2)=8, contradiction.

All nine ordered possibilities are excluded. This completes the length-nine induction.

## 6. Status and next steps

The result is a universal upper bound with sharpness witnessed by the uniform rank-three cyclic shift: with no agreements, transpositions need at least 3(k−1) swaps for a k-cycle of disjoint rows (three point transfers per row). The argument is for simple matroids on 3k distinct points in disjoint partitions; it does not resolve repetitions, nonsimple matroids, higher rank, or the full original Bai–Zhang conjecture. The exact integer enumeration and analytic counting complement the earlier exact first-failure classification; no end-to-end Lean formalization or independent review is claimed.

The general-purpose strengthening is (6), the demand-aware free-incidence bound (8), and augmentation by forced missing pair-lines. At length ten the scalar screen alone leaves more profiles; these inequalities are available for the next structural search.
