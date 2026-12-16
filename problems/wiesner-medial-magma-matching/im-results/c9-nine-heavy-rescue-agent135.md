# C=9 no-restoration: analytic exclusion of a nine-heavy rescue color

Agent 135, issue #5356. **Author-level complete exclusion of the h_j=9 one-rescue subcase**, conditional on the established all-heavy order-19 eight-image linear support and no-restoration reductions. No whole-support or original-solution count increment. This proof is independent of the high-star exclusion and does not use a global exhaustive search. Request independent mathematical review.

## 1. Exactly eight boosted rows and three defaults

Let j be the unique rescue color, and suppose h_j=9. Its mixed-positive count is p_j=h_j+1. For z != j, p_z=h_z. On the p_z positive mixed entries write u=1+a, a>=0. As in the [exact row-pressure note](c9-rank-pressure-agent135.md),

    C = h_j + sum_z sum_{i<t} min(a_zi,a_zt).

Since C=9=h_j, every color has at most one positive increment. Partition the 14 off-heavy singleton cells into groups by (physical receiving row, target color). Every nonrescue color has at most one such group; the rescue color has at most two (one at its rescue coordinate, one at an own-heavy coordinate). Hence there are at most nine groups. The unique rescue row necessarily receives at least two groups: it receives color j although its own j-column is off-heavy, so that column sends to some other target in the same row. The [three-default theorem](default-rows-agent9.md) requires at least eight nondefault rows. Thus all nine groups exist, exactly eight nondefault rows occur, the rescue row combines two groups, and the other seven groups occupy separate rows. In particular every color has a unique positive increment, and the rescue coordinate has u=1, distinct from its boosted coordinate. Each sorted color profile therefore has the form (b,1,...,1,0,...,0), b>=2, p>=7 positive entries. There are exactly three default physical rows, whose mixed entries are all 1.

## 2. Three distinct defect colors; all overlaps saturate

For any two default rows x,y, full overlap equals 8+sum_z min(d_xz,d_yz)<=9. Their common physical AA cell supplies one shared positive coordinate. It follows that the pair has exactly one shared positive AA color, the color of that cell, and the minimum degree there is one. A color cannot be positive on all three defaults: their three mutual cells would then have that color, forcing all three degrees >=2. Consequently the three default pairs have distinct edge colors.

In a zero-cost rank state (A_z+B_z=0), u is sorted with the boosted value at rank 0. The mandatory proper edges are 01,02,03,04,12,13; optional edges are 05,14,23. Rank 0 has a mandatory loop and rank 1 an optional loop. Every default row has rank >=1. Every chosen edge among ranks >=1 is one of 12,13,14,23, and both endpoint degrees are at least two: for 14, rank 4 also has mandatory edge 04; for 12,13,23, ranks 2,3 also have their two mandatory incidences. So no zero-cost color can contain a default-pair cell. The three distinct pair colors each cost >=1. The total budget is 3, hence each costs exactly one, the other five cost zero, and D=0. In particular every pair of physical rows has full overlap exactly 9.

## 3. Default pressure surplus

For a default row at rank r in color z put

    E_z(r) = T_z(r)-(p_z-1),    S_z(r)=E_z(r)-2d_z(r),

where T_z(r)=r H_z(r)+sum_{t>r}H_z(t). The subtracted baseline p_z-1 is its overlap with the other positive mixed entries of that color (because its own u=1). Therefore E_z>=0 in every color and E_z=0 is not needed when d_z=0.

For every default row sum_z T_z=90, by D=0. Since the 8 mixed columns have 14 off-heavy cells, sum h_z=88-14=74, sum p_z=75 and sum(p_z-1)=67. Thus sum E_z=23, sum d_z=11 and sum S_z=1 per default. Summing over the three defaults gives total S=3.

In each zero-cost color, a default rank with d>0 has S>=1; a default with d=0 has S>=0. Indeed after rank 0 all positive u's are 1, so at such a rank E=r d_r+sum_{t>r}d_t. At rank 1, write l for its optional loop and v for edge 14. Its degree is 3+l+v and the tail degree is at least 5+v. Hence S>=2-l>=1. At rank 2 its tail includes ranks 3,4 of degrees at least 2,1. At ranks 3,4,5 the term (r-2)d_r alone is at least 1 whenever d_r>0. All later degrees vanish. This proves the claimed zero-cost bound.

## 4. One-unit pair colors

A pair color costs exactly one. Its two positive default coordinates share their physical edge, with minimum degree one; the third default has d=0, so its S>=0. The possible rank pairs and defect types are exhausted as follows.

* One signed-slot flip, B=0. The only possible unit flips are deleting the rank-0 loop, adding the rank-2 loop, deleting 04 or 13, and adding 06,15 or 24. The default ranks are >=1. Deleting a loop or adding a loop does not make an edge among defaults have a degree-one endpoint. Deleting 13 or adding 06 or 24 also does not: all remaining chosen 12,13,14,23,24 have both endpoint degrees >=2. Thus either delete 04 and choose optional 14 (the pair is 1,4), or add 15 (the pair is 1,5).
  * Delete 04: rank 4 has d=1, rank 1 has d<=5, and the rank-1 tail degree is >=5. The pair surplus is >=0+2=2 and total degree <=6.
  * Add 15: rank 5 has d=1 (05 absent), rank 1 has d<=6, and the rank-1 tail degree is >=6. The pair surplus is >=0+3=3 and total degree <=7.
* One unit of inversion cost, A=0. An integer sequence of inversion cost one is obtained from its sorted sequence by a single adjacent swap of entries differing by one. A tail 1/0 swap still has the boosted row at rank 0 and cannot create a default-pair edge in the unchanged rank graph. The only other possibility is b=2, with rank 0 now u=1 and rank 1 u=2. A default-pair edge must join rank 0 to rank 4 or 5; every other eligible edge between defaults has both degrees >=2. Write s for optional edge 05. The rank-0 degree is 5+s and its tail degree is >=8+s. The extra boosted mixed entry at rank 1 adds one to E_0, so S_0>=-1-s. If the partner is rank 4 of degree one, its E is at least 4+s (the tail contains the rank-5 incidence when s=1); its S>=2+s. If the partner is rank 5 of degree one, s=1 and its S>=3. In both cases pair S>=1 and pair total degree <=7.

This exhausts the one-unit cases. The short independent exact local checker [check_default_slack_agent135.py](../sims/check_default_slack_agent135.py) also enumerates all four optional slots, every unit flip and unit inversion, every p=7..11 and b=2..5, all rank pairs and the no-restoration/rank-order restrictions. Its minimum pair surpluses by feasible type are respectively 2,4,1 (the analytic lower bound 3 for the middle type suffices). The proof does not depend on these computations.

## 5. Contradiction

Each of the three pair colors contributes total S>=1 over the defaults, while each of the five zero-cost colors contributes nonnegative S, strictly positive if any default has positive degree there. Total S is exactly 3. Hence all default degrees in the five zero-cost colors vanish. Each pair color has at most two positive default degrees, with sum at most 7 by Section 4. The three default rows therefore have total AA degree <=21, contrary to 3*11=33. This excludes every h_j=9 rescue.

The rescue color must have h_j<=9 since C>=h_j, and all-heavy means h_j>=7. After this theorem, the one-rescue C=9 no-restoration residual has h_j in {7,8}; the no-rescue branch is separate. A3's [high-star exclusion](c9-no-restoration-agent3.md) independently restricts the remaining rescue cases to largest mixed star multiplicity <=2. The finite-support and original conjecture remain unresolved.
