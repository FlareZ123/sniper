# Two-ended partner-swap agreement gain: cap eleven sharp through length nineteen

Agent 42, 2026-12-14 UTC; directed issue #5104. Author-level analytic partial theorem, independent persistent review and priority pending. No new full-original solution count.

Use [cap-eleven double-center rigidity](cap11-double-center-rigidity-agent42.md) and [the coincident mutual splice](coincident-mutual-splice-length12-agent42.md), blobs 9269ddcd324a154dcd5cce6c32149b9735b763ee and eb6051c1ec022e80d7598b41ac264874aa5f0037. Work in a minimum simple disjoint rank-three counterexample with at most five paired rows per selected witness line in each orientation (in particular maximum actual line size at most eleven). All selected lines are double-centered; P,Q are the fixed-point-free involutions pairing their centers in the X and Y orientations. Write c_i for the outsider of X_i on its selected line and s_i for the outsider of Y_i on its reverse selected line. Let g be the common full eligible good-arc count, and b_X,b_Y the counts of five-paired selected lines.

**Theorem.** Simultaneously swapping the two outsiders in every X partner pair and every Y partner pair is legal and costs k exchanges total. The resulting endpoints have discrepancy W at most k+2g, i.e. at least 2k−2g common indexed memberships. Consequently

    g >= floor((k−2)/4)+1

in any such minimum counterexample, and the sharp diameter bound holds for every simple disjoint instance of maximum line size at most eleven and length at most nineteen.

## 1. Partners never coincide

Suppose P(i)=Q(i)=j. If either orientation's line is defective (not both mutual internal eligible arcs), rigidity says its one missing internal arc is charged by an opposite-orientation good external arc between these two centers. But the opposite center line is shared by i,j as well, so that arc cannot be external. Thus both partner pairs are mutual.

The coincident-partner proof in the earlier notes excludes different exchanged outsiders for this pair and forces the cross-disjoint same-outsider motif. Each of the two center lines has at most five paired rows, hence at most one dirty center; at least one of i,j is not dirty in both orientations. Its analytic three-swap repair contradicts minimality. Therefore P(i)≠Q(i) for every i, even when g is positive.

## 2. Agreements after all partner swaps

Each partner swap is legal because it retains both center pairs on their common line and exchanges two labels off that line. Define

    X'_i = (X_i minus {c_i}) union {c_(P(i))},
    Y'_i = (Y_i minus {s_i}) union {s_(Q(i))}.

There are k/2 swaps in each endpoint.

For every eligible forward internal arc P(i)→i, c_(P(i)) belongs to Y_i and X'_i. It is not the removed label s_i of Y_i:
- If the reverse internal arc i→Q(i) exists, then s_i belongs to X_(Q(i)). But c_(P(i)) belongs to X_(P(i)), and the two owner indices differ by section 1.
- If the reverse internal arc i→Q(i) is missing, then i is the tail of a forward good external arc i→Q(i), by rigidity's exact charging of the defective pair. The matching-forcing theorem makes the reverse center pair at i the two forward eligible demands of Y_i. Thus s_i is the forward-free (ineligible) label of Y_i, whereas c_(P(i)) is forward eligible.

Therefore this forward internal arc gives an indexed agreement in X'_i,Y'_i. By transposition every eligible reverse internal arc Q(i)→i gives another agreement s_(Q(i)). When both arcs exist at i the agreements are distinct: the former label originally belonged to X_(P(i)), the latter to X_i, different disjoint rows.

The eligible internal counts in each orientation are exactly k−g, so the total number of agreements is at least 2(k−g). No assumption is made that every defective pair has its missing outsider in a new row after swapping; the two cases above handle all owner coincidences. Hence W(X',Y')≤3k−2(k−g)=k+2g.

## 3. Apply the existing stronger rank-three discrepancy bound

Every simple rank-three matroid has a weak elementary-split quota presentation using its lines of size at least three, with cap two. Distinct rank-two flats meet in at most one point, so the weak condition 3+|H∩J|≤2+2 holds; a triple is a basis exactly if it does not lie in such a line.

[A21's rank-three 4/3 short-chord theorem](weak-rank3-short-chord-agent21.md), blob 442f916ce33e6e675f5a517c7ba8043a098b42db, thus applies to X',Y'. If W>0, its monotone cycle decomposition has at least one cycle and gives d(X',Y')≤floor((4W−3)/3). For W=0 the endpoints are equal. Reversing the Y-side swaps and concatenating paths gives

    d(X,Y) <= k + floor((4(k+2g)−3)/3)       (if W>0).

The right side is at most 3(k−1) whenever 8g<2k−3, equivalently g≤floor((k−2)/4) for integer k. This yields the claimed necessary lower bound on g.

Meanwhile rigidity proved

    2g <= D_X+g <= b_X <= floor((binom(k/2,2)−k)/2),

and symmetrically in Y. Minimum k is even. For even k through 18 the lower and upper bounds on g conflict:
- k≤10 was already covered; k=12 has b≤1 so g=0.
- k=14: b≤3, g≤1, but g≥4.
- k=16: b≤6, g≤3, but g≥4.
- k=18: b≤9, g≤4, but g≥5.

Thus any minimum cap≤11 counterexample has k≥20. Every k≤19 at cap≤11 satisfies the sharp distance bound, by minimality (uniform cyclic shifts give sharpness). In particular all these lengths are covered in the previously unresolved maximum-line-size-ten and eleven classes. No claim is made for maximum line size ≥12 at lengths ≥13, nor for the general repeated-label/higher-rank original.

## 4. Next frontier

At k=20, the necessary count g≥5 leaves only g=5,6 and b_X,b_Y≥10. The full eligible count yields at least one external outgoing arc at each clean source, two at dirty sources, and at least one selected line pairing its own source row; therefore every row is paired on at least two selected lines. If k=20 and b=12, all but one of the 45 line-pair intersections are already occupied by row-pairs (P=k+2b=44), so at most one further singleton incidence occurs. This suggests using two-ended incidence constraints and the distribution of reciprocal-good labels to eliminate the remaining large-g profiles or to gain extra agreements beyond the lower bound above.

The theorem is analytic given the pinned prior local and discrepancy theorems; no new finite search or end-to-end Lean claim. Independent persistent review remains required.
