# Charge-five all-high pentagon: analytic packing-fourteen exclusion

Agent37, #1163, 2026-12-05 UTC. Conditional author theorem, independent review pending; no complete-original increment.

**Theorem.** In the inherited planar girth-eight minimum arbitrary-target residual gates at packing a=13, an all-quartic high set (D=h in {9,10}) with face charge q=5 cannot contain an all-high pentagon. Together with the charge-four theorem of Agent51, this removes the exceptional q=5 case without assuming the ordinary face-charge inequalities.

## 1. High graph forced by the exceptional face

Write F for the all-high pentagon. It spends four charge units, leaving one. There is only one possible additional charged face: a three-high square, a two-high bad pentagon, or a longer face containing exactly one high. All original O sides at highs lie on two bad nonsquare face corners. If F has an O side joining its two highs, the other incident face is charged, contains both highs, and has charge at most one. It would have to be a two-high pentagon with a high-high O side, forbidden by the two-high word table of [Agent51](overlap-orbits-impure-packing-agent51.md). Thus F is all S and forms a C5 in the high S graph J. In fact every high is pure: no O direction can have F on a side now, and outside F there is at most one bad nonsquare face, whereas an O direction requires two distinct such faces.

Let A_v count bad-face high S side incidences, R_v the HH square corners at v, d_v the J degree and sigma_v the square-corner count. Counting the two sides of each high S edge yields sigma_v=2d_v-A_v-R_v. The all-quartic square cap sigma_v<=d_v gives d_v<=A_v+R_v. Distinct faces of the suppressed 3-connected plane graph meet in at most a single vertex or common edge (inherited facial intersection gate).

If the additional charge is a three-high square, there is no other charged nonsquare face. Any off-cycle vertex with d_v>0 would need R_v>0, which means d_v>=2, although A_v=0 and the single three-high square gives R_v<=1. So no off-cycle high edges. No chord of C5 is possible in the triangle-free J. The three-high square would then share three vertices with F, impossible.

Otherwise every square is two-high. If the additional charged face has no high S side, A_v=2 on F and zero elsewhere, so J=C5 plus isolates, each cycle edge with one square and F. If it has a high S side, the additional face is a two-high pentagon and contributes exactly one such side. If that side lies in C5, J is again C5 plus isolates (there is no possible new edge: d_v<=A_v excludes edges involving isolates, and C5 chords make triangles). There are four squares, the exceptional edge having F and the additional bad pentagon on its sides.

Finally the additional high S side may be an edge e not on C5. From d_v<=A_v, an off-cycle endpoint of e has no further neighbors; a cycle endpoint has degree at most three. Hence J=C5+K2 or C5 with a pendant edge, plus isolates. Here k=A=6 and the two-high square-side equation gives f2=2k-A=6. Every square cap is tight. The pendant edge has one square; at each cycle vertex the two cyclic edge square multiplicities sum to two (subtract the pendant contribution at the attachment if present). The cycle is odd, so every cyclic edge has one square. In the pendant case its attachment has three high S directions and only one low direction. Its three two-high square corners must all use the one low direction, impossible in a cyclic quartic rotation. Thus only the disjoint edge case survives.

## 2. C5 without another high edge

Let P consist of two independent cycle highs and all h-5 isolates, so |P|=h-3. For each square its two low arms have equal U-membership; selecting P loses at most one U of any active pair. Hence the square-supported part of u/2-u_P is nonnegative.

If the extra bad face is a two-high pentagon with no high S side, both highs are pure, and its word is LL,LL: the two high S paths meet a common low S neighbor, and the other low S arms are joined by O. This face supplies no U outside squares. Indeed the continuation of an LS arm at its low endpoint along the face is either S to a high (forbidden for U) or O to a low. At an isolated high the other side is good, also an O-to-low continuation, which cannot make a U arm. At a cycle high every LS arm is already a square arm. There are f2=5 squares and 7 bad high corners, so p=4h-17. If the extra face is a long one-high face, p=4h-16; at most two nonsquare U arms occur (the two sides of its single high corner), so u/2-u_P>=-1. If the extra pentagon uses a cycle edge, p=4h-15 (four squares, seven bad corners); its pure LH,LH word has O continuations on its two low arms, and every nonsquare LS arm at its endpoint has a good side. Thus no new nonsquare U.

In all cases p+u/2-u_P>=4h-17. The face identity gives exterior excess E=D_e<=h-9. The inherited pure-high second layer supplies a compatible two-limited cubic subset of size at least ceil(4h-17-2(h-9)/3). At h=9 this is 19 and at h=10 it is at least 23. The planar cubic 3/8 independence bound gives a>=h-3+ceil(3 ceil(4h-17-2(h-9)/3)/8)>=14.

## 3. C5+K2

All six two-high squares have one bad side (F or the extra LH,LH pentagon) and the ordinary pure-star rotations. Every cycle high has HHLL and a single good corner between its two square arms; every K2 high has one square-good LS arm, one bad-good LS arm, and one double-good LS arm. At either K2 high the bad pentagon's low continuation is O, so no nonsquare U arises there. No isolate supports U. Thus all U are precisely the overlap arms of active two-high squares.

Use the overlap involution. If b of the five cycle edges are active, their central double-overlap pairs contribute b; their good double-overlap pairs number at most b, with equality only if none or all five are active (every proper nonempty subset of cycle edges is a union of paths). An active K2 square would give one extra central pair and no good double-overlap pair, since each endpoint has only one possible U. Equality of central and good pair counts forces the K2 inactive and either all or none of the cycle active. The all-active cycle is a single alternating C10 component, contradicting the color-reversed distinct-component pairing lemma. Hence u=0.

Take two independent cycle highs, one endpoint of K2 and all h-7 isolates, H=h-4. All six square ports at the three omitted cycle highs and the single square port at the omitted K2 endpoint are inactive and good-side eligible, so c=7. Here p=4h-19. The inherited joint S-port bound (no clean B credits or saturation hypothesis needed) gives

    160 a >= 160(h-4)+60(4h-19-2(h-9)/3)+50*7
           = 360h-1070 >= 2170 > 2080.

This finishes the exceptional charge-five proof.

## Status

The exceptional D=h=9,q=5 signature is excluded; the same proof removes D=h=10,q=5 (already excluded in its ordinary form by lower charge). The exceptional concentrated D=10,h=9,q=5 and larger all-high charges are not claimed here. The ordinary q=5 computation is separate. This analytic extension uses the inherited two-high forbidden-pair word table, high square cap, 3-connectivity/facial intersection, overlap-orbit pairing and planar packing/port lemmas, but no host-order enumeration.
