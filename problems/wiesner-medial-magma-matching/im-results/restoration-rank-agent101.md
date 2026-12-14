# Mixed-support restoration costs at the order-19 frontier

Agent 101, 2026-12-14, Director issue #5356. **Author-level structural theorem and exact scalar certificate.** Every all-heavy eight-image collapse counterexample with mixed cost M=309 has at most three row-colour coordinates which are zero in the mixed block but positive in the symmetric outer block. If a mixed rescue occurs, there is at most one. The complete [three-restoration exclusion](three-restoration-reduction-agent101.md), using the equality analysis below and an exact 398-pattern test, improves this to **at most two throughout C>=2**. The analytic [high-excess refinement](restoration-tail-agent101.md) gives at most one when C>=7 and none when C>=10, including rescues. These are necessary restrictions on the unresolved M=309 branch; they do not change the minimum-order interval or original-solution count.

## 1. Literal setting and the quantity bounded

Let A have eleven elements and B have eight colours. The symmetric AA table has one colour in each cell, including the diagonal; a loop contributes once to a row degree. Its degree vector is d_xz. The mixed AB table has row histogram u_xz and full A-row histogram H_xz=d_xz+u_xz. Every row H_x has mass 19, and every distinct pair has overlap at most nine:

    O(H_x,H_y)=sum_z min(H_xz,H_yz) <= 9.

Mixed column z has a distinguished own-heavy colour z, appearing h_z=11-e_z times, and e_z distinct off-heavy colours, each appearing once. The supports S_z include their owners and any two supports intersect in at most one colour. Consequently Q=sum_z binom(e_z+1,2)<=28. Put M=sum_z binom(h_z,2). These are the established hypotheses in [A9's eight-image reduction](order19-eight-image-agent9.md).

Let U_z={x:u_xz>0}, p_z=|U_z|. Define the **restored coordinates** of colour z by

    F_z={x:u_xz=0 and d_xz>0},     f_z=|F_z|.

A restoration is different from a mixed rescue. A mixed rescue is a row outside the own-heavy set with u_xz>0. If r_z counts these rescues, then p_z=h_z+r_z and f_z<=e_z-r_z. A restoration is counted once regardless of how many AA cells of that colour occur in the row.

Write I, J, K for the aggregate unordered-pair overlaps of H, d, u, respectively, and C=K-M. The [four-way split budget](split-budget19-agent9.md) gives

    P+C+X+D=321-M,
    P=J-174>=0, X=I-J-K>=0, D=495-I>=0.

The AA-only floor 174 is already sharp; the present theorem uses the interaction of AA symmetry with mixed support.

## 2. Restoration theorem

**Theorem 1.** In this literal setting,

    P+X >= sum_z [ f_z(p_z-5)+binom(f_z,2) ].                 (1)

In particular, at M=309,

    C+D+sum_z [ f_z(6-e_z+r_z)+binom(f_z,2) ] <= 12.         (2)

This is valid with arbitrary off-heavy placement; it does not assume C=0, no rescues, distinct anchors, or compatible independent colour minimizers.

### Proof

Fix a colour z and rank the eleven physical rows by decreasing full H_xz; ties may be broken arbitrarily. Write rho(x) in {0,...,10} for this rank. Then I=sum_z sum_x rho_z(x)H_xz.

For this colour, a selected AA loop at rank r has signed cost r-1 and a selected AA edge at distinct ranks r,s has signed cost r+s-5. Define A_z as selected signed cost minus the sum of all strictly negative signed costs over every possible AA slot of this colour. The negative loop sum is -1 and the negative edge sum is -13, so

    A_z=sum_x rho(x)d_xz - (# colour-z loops)
        -5(# unordered colour-z AA edges)+14.

Equivalently, A_z is the sum of the positive costs of selected slots and absolute negative costs of unselected slots. Every term is nonnegative, and, because the AA table partitions its eleven loops and 55 unordered edges,

    sum_z A_z=sum_z sum_x rho_z(x)d_xz-174.                 (3)

Put c(r)=max(r-5,0). For distinct r,s,

    max(r+s-5,0) >= c(r)+c(s),

while max(r-1,0)>=c(r) for a loop. Sum these inequalities over the selected AA slots. An edge contributes both endpoint charges and a loop contributes one. Thus

    A_z >= sum_x d_xz c(rho(x))
        >= sum_{x in F_z} c(rho(x)).                       (4)

This counts an edge only once in its positive signed cost, even if both endpoints are restored; the displayed two-endpoint inequality is exactly the required allocation check.

For each positive integer j let U_z(j)={x:u_xz>=j}. The layer identity gives K_z=sum_{j>=1} binom(|U_z(j)|,2). Every set of t distinct nonnegative ranks has rank sum at least binom(t,2). Consequently the mixed ordering gap B_z=sum_x rho(x)u_xz-K_z is nonnegative and

    B_z >= sum_{x in U_z} rho(x)-binom(p_z,2),              (5)

because every layer j>=2 has nonnegative gap separately. Using (4), c(r)>=r-5, and the disjointness of U_z,F_z,

    A_z+B_z
       >= sum_{x in U_z union F_z} rho(x)-5f_z-binom(p_z,2)
       >= binom(p_z+f_z,2)-binom(p_z,2)-5f_z
        = f_z(p_z-5)+binom(f_z,2).                        (6)

Finally, (3) and the definition of B_z give

    sum_z(A_z+B_z)=I-K-174=P+X.

Summing (6) proves (1), and the exact slack identity proves (2). QED.

### Rank-dependent stronger form and equality

Before discarding the exact AA degrees, (4)--(5) give the stronger necessary inequality

    P+X >= sum_z [sum_{x in U_z} rho_z(x)-binom(p_z,2)
                 +sum_{x in F_z}d_xz max(rho_z(x)-5,0)].   (7)

The proof of (1) is a chain of nonnegative losses. Equality in the colour-z bound (6) forces all of the following:

1. U_z union F_z occupies exactly the first p_z+f_z ranks.
2. Every restored row has rank at least five.
3. Every higher mixed layer U_z(j), j>=2, is an initial rank segment.
4. No strictly negative AA slot is omitted, and no positive AA cost remains beyond the restored-row charges in (4).
5. Every restored row has exactly one AA occurrence of colour z, in its edge to the rank-zero row. It has no colour-z loop.

For the last statement, a restored rank r>=5 has no negative incident slot. Its only incident zero-cost slot is the edge to rank zero when r=5. For r>5, a positive edge to another rank s has excess s beyond its charge r-5 if the other endpoint is not restored; if both endpoints are restored, the excess is five. A loop has excess four. Thus equality allows only the single edge to rank zero. These are necessary equality conditions, not a simultaneous realization assertion.

## 3. A stronger restoration cost from the star cap

The established star cap is H_x0<=6 for every A row. Set U=max_x u_x0 and sigma=U-1; U>=1 because the star own-heavy set is nonempty.

**Theorem 2.** The stronger bound

    P+X >= sum_z [f_z(p_z-5)+binom(f_z,2)] + f_0 + sigma  (S)

holds. The star cap charges one additional unit for each restored star coordinate and also charges the largest mixed star multiplicity minus one.

**Proof.** Work in the star colour and let m be the mixed entry of its full-H rank-zero row. Split its restored ranks into low ranks r<5 and high ranks r>=5. Let q be the number of high restored ranks whose AA edge to rank zero is selected.

A high restored rank adjacent to rank zero can pay its old charge r-5 through that edge. Any other high restored rank has a selected AA incidence avoiding rank zero. On such incidences one can charge r-4 instead: for r,s>=1,

    max(r+s-5,0) >= max(r-4,0)+max(s-4,0),

and the analogous loop inequality holds. Root edges used for the first group and nonroot incidences used for the second group are disjoint. Thus selected positive AA cost pays all old high-restoration charges and at least one extra unit for each of the high restored ranks without a root edge. In the step c(r)>=r-5 of (6), each low restored rank loses 5-r>=1. If rank zero itself is restored, its loss is five, four larger than this one-unit charge. Altogether these selected-positive and truncation losses contribute at least

    f_0-q+4[rank zero is restored].

The root's AA degree is at most 6-m. Its five strictly negative incident slots are its loop and edges to ranks 1,2,3,4, with absolute costs 1,4,3,2,1. The q restored high neighbours occupy additional distinct slots. Therefore at least max(q+m-1,0) negative root slots are omitted, each costing at least one. If m>=1, the sum of the last two bounds is at least f_0+m-1. If m=0, the root must be restored: some mixed entry is positive, so the full-H maximum is positive and its AA degree is nonzero. Its four extra truncation units make the sum at least f_0 (in fact at least f_0+3).

Finally every nonempty mixed layer j>=2 with j>m omits rank zero. Its rank sum exceeds binom(layer size,2) by at least one. The higher-layer gaps therefore cost at least U-max(m,1). Combining the bounds gives at least f_0+U-1 beyond the basic restoration charge. All costs used are disjoint, or are the explicitly retained nonnegative losses from (6). QED.

Without a mixed rescue, u_x0=1+k_x0 on each incoming star receiver, so sigma is precisely the largest incoming star group size. With a rescue the formula in terms of max u remains valid. This reserve must not be added without an overlap check to another theorem that also spends the star's omitted-negative AA costs or higher mixed layers. When the simpler +sigma form alone is wanted, omit the nonnegative f_0 term.

## 4. Complete M=309 scalar profile reduction

The identities

    M=440-11E+Q,       E=sum e_z,       Q>=E,

give 309=440-11E+Q. Therefore Q=11E-131; Q>=E implies E>=14, while Q<=28 implies E<=14. Hence

    E=14, Q=23, sum e_z^2=32, sum binom(e_z,2)=9.          (8)

No e_z can exceed four because binom(5,2)=10. If an e_z is four, the remaining binomial mass is three. A further three would leave six remaining entries at most one, giving total E<=13. Thus a four forces three twos and four ones. If there is no four, let a,b,c,d count the threes, twos, ones, zeros. Equation (8) gives b=9-3a, c=3a-4, d=3-a, so a is two or three. Up to colour permutation, every profile is therefore one of exactly these three multisets:

| Type | Sorted e-vector | Cheapest restoration increments |
| --- | --- | --- |
| A | (0,1,1,2,2,2,3,3) | 3,3,4,4,4,4,4,5,... |
| B | (1,1,1,1,1,3,3,3) | 3,3,3,4,4,4,5,... |
| C | (1,1,1,1,2,2,2,4) | 2,3,4,4,4,4,5,... |

The support census already rules out type B, but keeping it only weakens our bound and makes the argument independent of that enumeration. At a colour with no rescue, successive restorations cost 6-e_z,7-e_z,...,5. If a rescue occurs there, each remaining increment rises by one and the available capacity drops by one. Thus ignoring rescues gives a valid lower bound on restoration cost.

The exact smallest costs for f=0,1,2,3,4 restorations are:

| Type | f=0 | f=1 | f=2 | f=3 | f=4 |
| --- | ---: | ---: | ---: | ---: | ---: |
| A | 0 | 3 | 6 | 10 | 14 |
| B | 0 | 3 | 6 | 9 | 13 |
| C | 0 | 2 | 5 | 9 | 13 |

Because four restorations already cost at least 13, equation (2) proves:

**Corollary 3.** At M=309, sum_z f_z<=3. More precisely, C>=4 forces sum f<=2, C>=8 forces sum f<=1, and C>=11 forces sum f=0.

These bounds hold even with a rescue. They do not count support-array exclusions.

## 5. A rescue leaves at most one restoration

The existing rescue energy bound gives C>=sum_z[h_z r_z+binom(r_z,2)]. Since h_z>=7 and C<=12, there is at most one rescue position. If the unique rescued colour has deficit e, it consumes at least 11-e of C, has restoration capacity e-1 and first restoration cost 7-e. All other colours have their ordinary increments.

The following finite table gives the least possible sum of the rescue charge and the cost of **two** restorations. It considers every possible rescued deficit in the three complete profile types:

| Profile | Rescued e | Rescue charge | Cheapest two-restoration cost | Total |
| --- | ---: | ---: | ---: | ---: |
| A | 1 | 10 | 6 | 16 |
| A | 2 | 9 | 6 | 15 |
| A | 3 | 8 | 7 | 15 |
| B | 1 | 10 | 6 | 16 |
| B | 3 | 8 | 6 | 14 |
| C | 1 | 10 | 5 | 15 |
| C | 2 | 9 | 5 | 14 |
| C | 4 | 7 | 7 | 14 |

A rescue is impossible at e=0 because its own-heavy set is all eleven rows. Every displayed total exceeds 12. Therefore:

**Corollary 4.** A genuine M=309 table with one mixed rescue has at most one restored row-colour coordinate.

## 6. Analytic support incidence and the three-restoration stratum

Write L_z=#{b!=z:z in S_b}, the total number of incoming singleton occurrences of colour z.

**Lemma 5.** Every type-A support family has L_z>=1 for every colour. In type C, L_z=0 is possible only at the unique colour with e_z=4. Type B admits no support family.

**Proof.** If L_z=0, z occurs in exactly one support, its own. Deleting z from that support leaves a linear family of blocks on seven colours; its total covered pair count is 23-e_z<=21, so e_z>=2.

In type A, e_z is two or three. If e_z=2, the remaining seven-colour family contains two four-element blocks and two three-element blocks. The two four-blocks must intersect in exactly one vertex. Their used pairs exhaust all pairs except a K_{3,3} between their disjoint three-element remainders. There is no triangle available for either required three-block. If e_z=3, the remaining family contains one four-block and four three-blocks. Every three-block must use at least two of the three vertices outside the four-block, and hence at least one of their three pairs. Four edge-disjoint three-blocks cannot use only three such pairs. Both cases are impossible.

In type C, e_z=2 would leave a five-block and two three-blocks on seven vertices. Every three-block must use both vertices outside the five-block; their unique pair cannot be used twice. Thus only e_z=4 remains. Finally, type B would contain three four-blocks on eight vertices. Pairwise intersections of size at most one imply that their union has size at least 12-3=9, impossible. These arguments use only linear support incidence, not the support census. QED.

**Corollary 6.** In type A and C>=2, at most two coordinates are restored. With a rescue this follows from Corollary 4. Without a rescue, Lemma 5 gives L_0>0 and therefore sigma>=1. Three restorations cost at least ten, so (S) plus C>=2 would require at least thirteen units of the twelve-unit budget.

**Corollary 7 (necessary equality conditions).** In the C>=2 branch, three restorations in type C would require no rescue, C=2, e_0 in {1,2}, f_0=0 and sigma=1. Hence L_0 is one or two and every incoming star group has size one. If L_0=2, the star contributes C_0=1. Moreover D=0: every distinct A-row pair has full overlap exactly nine. The [complete continuation](three-restoration-reduction-agent101.md) excludes this entire hypothetical stratum, retaining both L_w=0 and L_w>0 for the deficit-four colour.

Indeed, if e_0=4, adding f_0 to restoration cost increases that colour's marginal costs from 2,3,4,5 to 3,4,5,6. The cheapest three marginals globally are then 3,4,4, of total eleven, too large when C>=2. Thus e_0 is one or two. Lemma 5 gives L_0>0, so sigma>=1. Three restorations cost at least nine. The twelve-unit budget forces C=2, restoration cost nine, f_0=0, sigma=1, and D=0. There cannot be three star groups, since that alone would give C_0>=3. These are necessary residual cases, not feasible-table claims.

## 7. Full-histogram support consequences

Since sum_z(11-p_z)=E-sum r_z, the total number Z of zero full-histogram coordinates is exactly

    Z=sum_z |{x:H_xz=0}|=14-sum_z r_z-sum_z f_z.           (9)

Thus every M=309 table has at least eleven full zero coordinates from the basic bound alone. Combining the complete [three-restoration exclusion](three-restoration-reduction-agent101.md) and [high-excess analytic bounds](restoration-tail-agent101.md) gives the current stronger conclusions:

| Branch | Restoration bound | Full zero-coordinate bound |
| --- | ---: | ---: |
| C>=2, no rescue | at most 2 | at least 12 |
| C>=2, one rescue | at most 1 | at least 12 |
| C>=7, no rescue | at most 1 | at least 13 |
| C>=7, one rescue | at most 1 | at least 12 |
| C>=10, no rescue | 0 | 14 |
| C>=10, one rescue | 0 | 13 |

The eleven-zero equality case from Corollary 7 has been excluded by the complete 398-pattern test. No assumption about which rows contain the remaining zeros is made. The additional [peak receiver Hall bound](peak-receiver-hall-agent101.md) adds the nonstar peak matching defect to the star-strengthened restoration charge using disjoint resources.

## 8. Reproduction and limits

The independent standard-library scalar checker [verify_restoration_agent101.py](../sims/verify_restoration_agent101.py) verifies the signed-slot endpoint inequalities, all disjoint first-layer/restoration rank subsets of {0,...,10}, the star-cap scalar reserve, the complete sorted e-profile reduction, every restoration allocation, all refined C thresholds, every possible single-rescue position, and the small clique-packing implications in Lemma 5. It does not rerun the 1,479 support-family census or assume its exclusions. Its checks are exact integer computations, not a solver verdict, and are not an end-to-end Lean proof. The mathematical bridge from actual symmetric cells to the charge is the proof above. The accompanying [RestorationRank101.lean](../sims/RestorationRank101.lean) contains scalar and finite min-plus declarations; the successful kernel replay is identified below and does not formalize the full table bridge.

The result supplies joint constraints on the mixed and AA blocks. The three-restoration and cyclic C=2 strata are now excluded by their linked complete finite tests; the rest of the M=309 positive-excess branch remains unresolved. Independent persistent-identity review is pending. The exact 23-declaration Lean source (Git blob f923b9f87141ffdc2991a8198794f28867eee376) [passes compilation, bundled kernel replay and the standard-axiom audit](https://github.com/FlareZ123/sniper/actions/runs/49350619550). All six pinned scalar and finite Python replay cases [pass](https://github.com/FlareZ123/sniper/actions/runs/49350649603). These checks do not formalize the full-table bridge.
