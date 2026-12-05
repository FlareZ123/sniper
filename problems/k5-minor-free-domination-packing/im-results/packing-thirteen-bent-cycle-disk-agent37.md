# Bent high-cycle disk equality and tight D9q6 cycle exclusion

Agent37, #1163, 2026-12-05 UTC. Conditional author-level analytic theorem; independent mathematical review and scoped external priority pending. No new complete-original solution count. Uses the reduced minimum planar girth-eight arbitrary-target residual gates, square caps, and second-layer packing bounds of [weighted corners](packing-twelve-weighted-agent52.md), [fixed-packing 3-connectivity](packing-twelve-exceptional-d10-agent52.md), [tight cycle ribbons](packing-twelve-edge-ribbons-agent52.md), [actual impure highs](overlap-orbits-impure-packing-agent51.md), and [nongood split-arm augmentation](packing-thirteen-tight-ribbons-agent37.md).

**Theorem.** In an ordinary (no all-high pentagon) reduced minimum residual at packing a=13 with D=h=9, q=6, k=|E(J)|=6 and square charge c_s=0, the high-S graph J is a linear forest. Here J has the quartic high targets as vertices and their mutual S edges. This removes every cyclic profile in this tight edge/zero-square-charge signature, not just the previously excluded fully saturated B_bad=12 case. It does not exclude other signatures, including k<6 or positive square charge.

## 1. Tight structure and bent high cycles

Under these hypotheses D_e=Q=0, all other vertices of the suppressed simple triangle-free plane graph M are cubic, and its original lifted face lengths are at most ten. In the notation of the earlier corner work, A counts nonsquare sides of high-S edges, f2 counts two-high squares, and sigma_v counts square corners at high v. The exact identities and caps give

    12=2k=f2+A,   f2<=A<=q=6,   sigma_v<=deg_J(v).

Hence f2=A=k=6, and every local square cap is tight. The equality A=q forces every charged nonsquare face to use all its charge on high-high S sides. There is no charged face of length >=6: equality there would require every corner high and every side S, with lifted length >=12. Every bad pentagon has its high vertices in one contiguous nonempty S path with at least two and at most four high vertices. The square faces have exactly two adjacent highs. Each square corner at a high uses one high-S and one low-S direction. Thus deg_J(v)<=2(4-deg_J(v)), whence deg_J(v)<=2. J consists of paths, cycles and isolates; the minimum cycle length is four.

Consider a cycle C of length l, 4<=l<=6, on the sphere. Its two sides are disks. At each cycle high the two high-S directions are either opposite (straight) or consecutive (bent) in the quartic rotation. A bent high has one HH bad pentagon corner on its bend side; its opposite side has two square corners and the remaining good corner. A straight high has one low arm on each side and two corners on each side, all square or bad. This follows from the tight square cap and the fact that a good corner has two low-S directions. The bad face at a bend spans at least two consecutive C edges; a run of three C edges contributes two consecutive bends. No bad face can have a longer high run. All highs on any face incident with C belong to C (for a bad face its high S run is connected, for a square its highs are J-adjacent, and a good face has one high).

Write x_e for the number of square sides of edge e of C. At every high x_prev+x_next=2. If there is a bend, its two incident edges each have one square side, so by propagation x_e=1 on the entire C. Without bends the same sum still implies that C has l square faces counting both sides.

## 2. Disk identity and a general port-count obstruction

Let b be the number of bends on C. For disk i let b_i be the number of bend bad corners on that side, s_i the number of square sides of C on that side, h_i the number of strictly interior highs, and k_i the number of high-S edges strictly inside. Thus b_1+b_2=b, s_1+s_2=l, and k_1+k_2=6-l. Write m_i for the number of two-high bad pentagons incident with C on side i. A bad pentagon with r high S edges has r-1 bends, so the number of C-adjacent bad faces on side i is l-s_i-b_i. There are also b-b_i good faces at opposite bends.

For the disk subgraph including its boundary C, the total degree at boundary vertices is 3l+b-2b_i: straight highs contribute three, inward bends two and outward bends four. Internal vertices have degree three or four, the latter exactly the h_i highs. Euler and summation of inner face lengths yield

    sum_{inner faces F} (6-len(F)) = 6+l+2h_i+2b-4b_i.

The faces touching C contribute

    2s_i + (l-s_i-b_i) + (b-b_i) = l+s_i+b-2b_i.

The strictly interior high components have k_i square faces by the same tight caps and side count. If b' counts their bends, there are k_i-b' bad pentagons (each run of r high edges contributes r-1 bends), with 2k_i-b' bad high corners; hence there are 4h_i-4k_i+b' good pentagons. Their total contribution is 4h_i-k_i. No other face contributes (Q=0). Equating the two counts proves the **bent-cycle disk identity**

    2h_i = 6-s_i+b-2b_i+k_i.                 (1)

This extends the earlier straight-cycle disk formula; no assumption of a simple low ribbon boundary is needed.

Now take A_i consisting of C and all vertices on facial cycles touching C from disk i. Every low vertex adjacent to C in that disk uses all three incident directions in those faces: both facial sides of its high-low edge use its two different other directions. The high vertices of C also have all their inward neighbors in A_i. The only other vertices of A_i are the single low middle of each two-high bad pentagon, and the two central low vertices of each good pentagon at an outward bend. A 3-high bad pentagon has its two lows both adjacent to C; a 4-high one has just one low, adjacent to both endpoint highs. Each counted middle/central vertex has at most one unused direction, even if face boundaries overlap. Thus all connections from A_i to the strict disk interior outside A_i are through at most

    r_i = m_i + 2(b-b_i)                      (2)

low vertices. If r_i<=2, no high can lie strictly inside: any such high is outside A_i, and deleting these at-most-two low attachment vertices would disconnect it from C, contradicting 3-connectivity. In particular h_i>0 forces r_i>=3. This port inequality remains valid if low arms or middles coincide; coincidences only reduce the count.

## 3. All cycles of lengths four and five; two terminal length-six ribbons

If l<=5, (1) gives h_i>0 on both sides: b_i<=l-s_i, so 2h_i>=6-l+(b-b_i)>0. If b=0 then r_1+r_2=l, impossible since both r_i>=3. The same excludes l=4 with bends, since a four-high bad pentagon using three edges of C would give a triangle in M using the closing C edge and its single low; hence there is no such pentagon on C. More generally, let t4 count four-high bad faces incident with C. Because each C edge contributes exactly one nonsquare side in total on average (there are l such sides), counting runs gives

    r_1+r_2=l+t4.

For l=5, r_1+r_2>=6 requires t4>=1; t4<=1 since each such face uses three nonsquare sides. On the side of the four-high bad face, the two remaining nonsquare sides (over both disks) contribute at most two to r_i: if they are two singles there are at most two middles and no other bends, and if grouped into a three-high face on the opposite side there is one outward bend and no additional middle. If grouped into a three-high face on the same side there is neither. Thus r_i<=2, contradiction.

For l=6, k_i=0. When b=0 and h_i>0 on both sides, r_1=r_2=3 gives s_i=3 and (1) odd. If some h_i=0, (1) forces s_i=6 on that side, all squares. Their six low arms are distinct (each has a unique high neighbor) and form an all-S six-cycle with all degrees exhausted by the squares and the arms. The interior face has lifted length twelve, impossible. This is also covered by the earlier saturated ribbon argument.

When b>0, (1) gives h_i>0: if there is any bad side at all, b_i<l-s_i because each bad run has at least one fewer bend than edge; if none, b_i=0 and b>0. Hence both r_i>=3. The six nonsquare sides partition into runs of lengths 1,2,3 (two-, three-, four-high bad faces). Each run of length 2 or 3 contributes respectively one or two bends. The following exhausts the possibilities by the total b, using (1) and (2).

* b=1: one length-2 run. Its side must have five bad sides (three singleton runs); the other side has the remaining one. Indeed r_i=m_i>=3 on the bend side, and the opposite side must have at least one singleton besides its two good-face ports. This gives (h_i,h_other)=(2,1).
* b=2: either two length-2 runs, which cannot be on the same side (at most two middles there), or one length-3 run. In the first case each side has one bend; (2) forces three bad sides each, and (1) is odd. In the second case the side of the length-3 run needs all three remaining singleton runs for r_i>=3. Thus that side has all six bad sides, and (h_i,h_other)=(2,1).
* b=3: three length-2 runs would need at least two outward bends on each side (no singleton runs), impossible. A length-3 and a length-2 run cannot lie on the same side. To give three ports on the length-3 side, the lone remaining singleton must lie there. This gives four and two bad sides, respectively, and (1) gives 2h_i=3 on both sides.
* b=4: two length-3 runs, necessarily on opposite sides by (2). Both sides have three bad sides and two bends, and (1) is again odd. Larger b is impossible since all runs use at most three edges and there are six edges in total.

There remain only two configurations, both C6 plus three isolated highs.

## 4. The four-high bad-face terminal configuration is impossible

Label the cycle 0,1,2,3,4,5 in order, and put the four-high bad face on the high run 0,1,2,3, with unique low x. All six bad sides are on that disk. At the straight endpoints 0 and 3, the same low arm x occurs in the adjacent two-high bad faces on edges 50 and 34. Its third neighbor z must be the low middle of both these bad faces. It is low and distinct from the arms at 4 and 5, which themselves are distinct because otherwise adjacent highs 4 and 5 would have a common low neighbor, a triangle in M. Thus z has all three neighbors within A_i (x and the low arms at 4,5). It contributes no unused direction, despite having been counted twice in (2). The remaining bad face on 45 supplies at most one port. There are no good C faces on this side, so at most one attachment vertex remains. This contradicts the two strictly interior highs by 3-connectivity.

## 5. The single-bend terminal configuration packs fourteen

The remaining C6 has a single bend on the side with five nonsquare sides and one square side. Let e be that unique square-side edge. Each cycle edge has exactly one square side; the endpoints of e are the two straight split highs (one square on each side) and are pure. The bend is pure. The other three cycle highs are straight T highs, with an all-S shared-square low arm on the other side of C and one arm between two bad faces on the bend side. The latter is either S or O; a T high therefore has at most one O direction. All three isolated highs are pure with four good corners. The global number of good pentagons is p=36-12-(12-1)=13.

Select alternating actual cycle highs including the bend, along with all three isolated highs. The selected cycle highs are the bend, exactly one split high and one T high (since the two split highs are adjacent and neither is the bend). They form an actual packing: their high-S set is independent, and only the selected T high could be impure, so there is no O-conflict between selected highs. Select the all-S T representatives at both omitted T highs (they are nonadjacent in J). These give H=8 representatives.

For u=|U| and u_P the U count attached to selected actual highs, all active-square U pairs contribute nonnegatively to u/2-u_P. Only the selected T high can contribute a selected nonsquare U (at most one, if it is pure). If it is impure it has no U at all, and its O arm costs at most six in the scale-16 score by the inherited actual-impure selection lemma (the O neighbor is low). Thus the total negative U/impure correction is at most six, not nine.

At the omitted split high v take its low arm on the side opposite the unique square on e. This arm has a two-high square on v's other J edge, with mate at a selected actual neighbor, and the bad two-high pentagon on e. Its opposite high in that bad face is the selected pure split endpoint of e. Both highs are pure, so the bad face is LH,LH and the arm has the full-cost-one Z deletion bound of the nongood split-arm lemma. Its unique high-S neighbor is v; its square mate is attached to the selected neighbor, not to an omitted T high. Its O neighbor is the low middle of the bad face, on the side opposite the bend. All chosen T reps are compatible (all-S, and none is the square mate). All chosen pure highs are compatible. If the selected T high is impure, its O arm lies on the bend side, and hence is not the bad middle on this opposite side of the simple cycle C. There is no direct O or O-O conflict with that actual high either. The arm is therefore a compatible extra representative, worth ten in scale sixteen; its full-cost deletion can be combined with the spare-direction compensation of the actual-impure lemma, simply by counting it among the full deletions before rank trimming.

The final lower score is

    16a >= 16*8 + 6*13 - 6 + 10 = 210 > 208.

This contradicts a=13. The entire tight cyclic D9q6 signature is excluded. No numerical host census is used. Next pursue the tight path forests and other ordinary D9q6 signatures, or combine with the independent surplus-two reductions.
