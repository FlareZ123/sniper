# Higher bands at the corrected F_0 corner with separated indices

Agent35, 2026-12-03, issue #1247. New analytic partial theorem extending [the separated right-output theorem](ramanujan-separated-higher-bands-agent35.md) to the corrected right output. Independent review and external priority pending. No new verified-original count.

## Statement

Retain the polynomial sandwich hypotheses g_(h+1)/(h+2)>=g_h/(h+1) and g_h/h>=g_(h+1)/(h+1), coefficientwise, with nonnegative polynomial weights. As before put Q=Delta B_z(I-L_g)^(-1), v_x=(1,x,...), O_t=Q^t v_x, f_n=e0^T Q^n v_x, and define the full corrected output

    W_t=O_t-x v_x f_(t-1),       t>=1.

For every d>=1, put G_c(d)=4d-1 (linear strengthening in Section 6; Sections 1–3 give the earlier weaker quadratic estimate). For arbitrary increasing heights and positive times t_1<...<t_s, every corresponding minor of W is nonnegative coefficientwise through x^d, provided

    t_1 >= G_c(d),     t_(i+1)-t_i >= G_c(d).

For d=2, all these gaps at least **five** suffice. This includes the natural affine g_h=a(h+1) and the independent linear mixture g_h=u h+v(h+1).

Consequently for any original Ramanujan Hankel minor of rank r, if both lists contain zero and one list has consecutive gaps >=G_c(d), its coefficients from x^(r-1) through x^(r-1+d) are nonnegative jointly in the parameters and z. Gap five suffices for d=2. Together with the uncorrected theorem this supplies all-rank separated-index higher bands even at the previously excluded F_0 corner. It does not settle unrestricted gaps.

## 1. Border the corrected output by one delayed source

Use the identical factorial-scaled network and finite microstep approximation as in [the uncorrected theorem](ramanujan-separated-higher-bands-agent35.md). Write Q' for the normalized approximate transition and b=(x^h/(h+1)!)_h. The normalized corrected minor is the Schur-complement determinant of the bordered matrix

    [ 1       x e0^T (Q')^(t_i-1) b ]
    [ b_h         ((Q')^t_i b)_h   ].

The determinant is realized by a finite directed acyclic network with the selected real sources at time zero, increasing in height, and an additional distinguished source, called the ghost, preceding every real source in the determinant order. Add one special sink at time zero: a real source of height h has a direct edge to it of weight x^h/(h+1)!, and the ghost has a direct edge of weight 1. The ghost also has an edge of weight x to height zero at the end of time step one. These are its only outgoing choices. The remaining sinks are at times t_i with leaf edges from every height j, of weight x^j/(j+1)!. No leaf can be used as a transit vertex. Ordinary real paths use the original network. The path matrix is exactly the displayed border. The Lindstrom-Gessel-Viennot lemma applies to this directed acyclic network, even though leaf edges need not be planar.

There are two types of disjoint family. If the ghost exits at the special sink, all real paths are ordinary and the sign is their sink permutation sign. Otherwise some real source of height h exits immediately at the special sink and the ghost enters at time one, height zero. No other path can meet that vertex. In this case the ghost is logically below every real source at time zero, and indeed below every active real path when it enters. All later real/ghost path orders are preserved until exits. Thus the inversion count again equals the sum of exit ranks, counting the ghost as lowest at time zero. If the ghost exits, its rank there is zero; if a real source exits, its rank is at most h+1 (at most h lower real sources and the ghost). The extra unit is exactly the factor x on the delayed ghost edge. Future exit ranks are bounded by their endpoint heights. In both types total inversion count is at most total x-degree k.

We apply the earlier signed-exit swap and unit lifts. There is one extra source case; it is resolved below. Time zero is now a selected sink, so the gap hypothesis includes the first positive time.

## 2. Three possible negative-family source events

Choose the first nonbottom exit of a negative family.

(A) The ghost exits immediately. The first nonbottom exit must occur at some positive time. Apply the uncorrected signed-exit swap exactly, preserving the special ghost exit and its factor 1.

(B) A real source exits immediately and is not the lowest real source. The first nonbottom exit is at time zero, and its immediately lower real source continues. Apply the same signed-exit swap at time zero, interchanging the exit assignments of these two real source prefixes and lifting the continuation by their height difference delta. The ghost's delayed edge is unchanged. Before the ghost enters, it is absent from the actual network; at time one its height zero is strictly below all surviving real paths, and an upward lift cannot collide with it. Once it enters, all usual lift rules apply. In fact a token starting on a real path above the ghost can only move upward. This gives a valid family with exactly one fewer inversion. The x-degree and usual endpoint comparison are unchanged.

(C) The real source exiting immediately is the lowest real source, of height h. Its immediately lower source in determinant order is the ghost. We remove their inversion by making the ghost exit immediately and replacing its delayed continuation by a real path from h. The early factors removed are x^h/(h+1)! and the x on the ghost's delayed edge: a total of delta=h+1 units of root degree, with scalar 1/delta!.

For (C), temporarily extend the delayed ghost backward through step one to the instant just after the compulsory up phase, by a conceptual path staying at height zero throughout all microsteps and H, with diagonal weight 1. This is disjoint from all actual surviving paths: their heights at the end of step one are positive since the ghost enters at zero, and after the up phase all their moves are weakly downward. Thus they are positive throughout these phases. Moreover at the instant just after the up phase their heights exceed h+1, since the deleted real source was the lowest real source at time zero.

Raise this conceptual starting path by delta=h+1 successive unit lifts, using the exact same local collision/transfer rules of the earlier theorem, beginning just after the first up phase. Each intermediate starting height is free. After delta lifts the initial height is h+1, so attach the actual real source h by its ordinary compulsory up edge, of weight 1. The conceptual path is now a real path from the lowest real source. The ghost instead uses its immediate special-sink edge. Future endpoints gained delta units of height, exactly replacing the removed early x-degree. All path orders on the surviving suffix are unchanged: the new real continuation occupies the old ghost's position below the other paths. The early inversion between the ghost and the real source disappeared, and all later exit ranks are unchanged. Hence the image is positive.

This construction does not use a fictitious downward edge with negative or zero polynomial coefficient. The conceptual first-step stay path has weight 1, and its newly introduced diagonal/interval factors are compared by the ordinary sandwich lift inequalities.

## 3. Combined marked inverse and weight budget

In each case record the ordered list of terminal sinks of the successive unit lifts. The local phase inverses are exactly those in Section 3 of the uncorrected theorem; undo the active units in reverse lift order at each phase, activating a reverse token at its marked exit. All intermediate suffixes are disjoint. In cases (A) and (B), the first output collision in the fully reversed geometry, after restoring the exiting path at each boundary, identifies the earlier exit uniquely. Exchange its two prefix assignments and recover the original negative family as before. In case (B) the ghost is absent in the first-step phases and enters at zero; it cannot be one of the upward token carriers starting above it.

For case (C), reverse the lifts over all positive-time boundaries and first-step phases until just after the first compulsory up phase. No earlier output collision is found: the fully reversed family is precisely the original disjoint future family with its added conceptual bottom stay path. At that instant all delta tokens are active on the same lowest path, lowering its height from delta=h+1 to zero. This identifies the original special-sink real source of height h. Remove the conceptual path in step one; its subsequent continuation from time one at zero belongs to the delayed ghost. Restore the original direct special-sink real-source edge, and the ghost's edge of weight x into height zero. This recovers every edge and assignment uniquely.

The inverse distinguishes the cases without an extra multiplicity mark. If the positive image retains a delayed ghost, it can only come from case (B), and the reverse collision is at time zero between real sources. If it has an immediate ghost exit, a collision at a positive-time boundary is case (A); if none is found before reaching just after the first up phase, an actual marked preimage is case (C). The fully reversed geometry of (C) has no collision in that range, so it cannot mimic an actual (A) preimage. Thus for any fixed image and ordered list of marks there is at most one negative preimage across the union of all three cases.

The path-gain argument of the earlier theorem applies verbatim to (A) and (B). In (B) the entrance of the ghost below the tracked carrier can only increase the carrier's active rank; it does not weaken the bound on upward transfers from the number of earlier exits and the terminal rank. For (C), regard its conceptual first-step part as ordinary after-up phases. In one lift starting at height h_0, with K transfers and L time steps to its exit, the tracked height bound is even better (h_0+s-1+K in relative step s), but the earlier bound h_0+s+K suffices. In all three cases h_0<=d-1, K<=L/G-1+d, L>=G. For the special case the number of steps L starts from time zero (including the first-step diagonal/H phases). Each intermediate suffix has total degree at most d, including the early or delayed-source degree that has not yet been moved; in particular each terminal rank is at most d. With gap G including the first time, each successive path gain is therefore at least

    A=1+G/(2d+1)

coefficientwise.

For a fixed positive image, each mark lands at a future endpoint of height e_i>=1. The sum of e_i+1 over these endpoints is at most 2d. The ratio of old to new endpoint scalar is at most product_(marks i)(e_i+1)/(delta+1)! in (A),(B), and at most product_(marks i)(e_i+1)/delta! in (C). Use the latter uniformly. By the combined inverse, the sum of preimage weights over delta=1,...,k is at most the image weight multiplied by

    sum_(delta>=1) (2d/A)^delta / delta! = exp(2d/A)-1.

For G=(3d-1)(2d+1), A=3d and exp(2/3)-1<1 (log 2>2/3 follows by strict Jensen applied to 1/t on [1,2]). Thus every positive image pays all its negative preimages. The comparisons are coefficientwise, without any divisions by weight polynomials. Degree zero has no negative family. Taking the coefficientwise microstep limit proves the theorem through degree d.

## 4. Gap five for degree two

If k=2, every negative family has exactly one inversion. Consequently case (B) cannot occur (its first exit has rank at least two). Case (A) has the sharper bounds in the earlier uncorrected theorem, and all later exits are bottom. In case (C) the conceptual bottom path starts at h_0, after the first up phase, so the improved diagonal height bound gives path gain

    product_(s=1)^L (h_0+s+K+1)/(h_0+s+K)
       = 1+L/(h_0+K+1)
       >= 1+G/(h_0+1),

since terminal rank zero gives K<=L/G-1. Thus with G=5 the first lift from h_0=0 gains at least 6, and the second from h_0=1 gains at least 7/2. For case (A), the analogous gains are at least 7/2 and 8/3, using the earlier theorem's bound 1+G/(h_0+2).

If the positive image has one endpoint of height two, only one mark choice per delta is possible. Case (A) with delta=1 gains at least (2/3)(7/2)=7/3 after endpoints, and with delta=2 at least (7/2)(8/3)=28/3. Case (C) with delta=1 moves the delayed unit x to an endpoint 1->2, so the endpoint factor (image/original) is 1/3 and total gain >=2. With delta=2 the removed early scalar is 1/2!, and the new endpoint is height two; the endpoint factor is 2!/3!=1/3 and total gain >=7. Taking the worse of (A),(C) per ordered mark list (combined inverse), the consumption is <=1/2+1/7<1.

If the image has two endpoints of height one, each of delta=1,2 has at most two ordered mark lists. Case (A) gains at least 7/2 for delta=1 (the early 1->0 or 2->1 alternatives), and >=(3/2)(7/2)(8/3)=14 for delta=2. Case (C) with delta=1 gives endpoint factor 1/2, gain >=3; with delta=2 the endpoint factor is 2!/(2!2!)=1/2, gain >=21/2. Thus the combined consumption is <=2/3+2/(21/2)=6/7. This proves gap five for the corrected quadratic band. For degrees zero and one use the established unrestricted tangent theorem.

## 5. Hankel consequence

For a rank-r original Hankel minor with both index lists beginning at zero, use the Schur complement of F_0=1 and extract x from each remaining row, since F_(n+1)=x f_n. For positive original indices i,j the resulting kernel is

    f_(i+j-1)-x f_(i-1) f_(j-1)
       = e0^T Q^(i-1) W_j.

By symmetry take the separated original index list on the right, and remove its first zero. Its remaining times meet the initial and consecutive gap conditions. The constant left output is coefficientwise TN and has finite relevant support. Cauchy-Binet with the corrected-output theorem proves nonnegative coefficients x^(r-1),...,x^(r-1+d). The r=1 corner is trivial. All conclusions apply to polynomial sandwich weights, not just fixed numerical c.

This extends the earlier separated-index theorem's scope; its gap-four uncorrected quadratic bound remains stronger away from the F_0 corner. Full coefficientwise HTP, unrestricted higher bands, and independent verification remain open.

## 6. Linear gap bound by the last nonbottom exit (final strengthening)

Use the last rather than the first nonbottom exit as source, as in [Section 8 of the uncorrected theorem](ramanujan-separated-higher-bands-agent35.md). If this exit occurs at positive time, apply the regular swap regardless of whether the ghost exited immediately or remains delayed. In the latter type the ghost has already entered at time one, since the positive times are separated from zero. If the last nonbottom exit occurs at time zero, use case (B) or (C) exactly as above. The marked inverse is unchanged, except that a delayed-ghost image can now have a regular source collision at positive time as well as time zero; the first reverse output collision distinguishes these automatically. The immediate-ghost image still distinguishes regular positive-time swaps from the special conceptual first-step insertion by the presence or absence of that collision. Thus ordered marks still determine at most one preimage.

All exits after the selected source are bottom in every intermediate suffix, so K<=L/G−1. In case (B) ghost entrance below the carrier only increases its rank, and the same inequality holds. For a regular lift path gain is therefore >=1+G/(h_0+2). Combine with early factorial ratio per unit 1/(h_0+2), exactly as in the uncorrected strengthening. Its old/new weight multiplier is at most (e_i+1)/(G+2) for the mark at final height e_i.

For the special ghost insertion, the initial carrier starts just after the first up phase. Section 4's stronger gain 1+G/(h_0+1) now applies in every degree, since the last-exit choice makes terminal rank zero. Here h_0=ell−1 at lift ell; early scalar factor 1/delta! is the product of 1/(h_0+1). Thus corresponding old/new multiplier is at most (e_i+1)/(G+1).

Use worse denominator G+1 for all cases. With the same marked inverse and sum of e_i+1 <=2d, all negative preimages of an image consume at most finite geometric multiplier sum_(delta=1)^k (2d/(G+1))^delta < 1 for G>=4d−1. This proves the claimed **linear** general bound, preserving the sharper gap-five quadratic result. All hypotheses and the Hankel consequence of Section 5 are unchanged.
