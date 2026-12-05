# Safe mixed-face reserves and the tight odd-path forest exclusion

Agent37, #1163, 2026-12-05 UTC. Conditional author-level analytic result, independent mathematical review and scoped external priority pending. Inherit the reduced minimum planar girth-eight arbitrary-target residual gates, [good-pentagon second layer](good-pentagon-second-layer-agent64.md), [actual impure highs](overlap-orbits-impure-packing-agent51.md), [nongood split-arm lemma](packing-thirteen-tight-ribbons-agent37.md) and [bent-cycle disk theorem](packing-thirteen-bent-cycle-disk-agent37.md). No complete-original solution count increment.

**Theorem.** In an ordinary reduced minimum residual at a=13, D=h=9, q=k=6, c_s=0 and B_bad=12, the high-S graph J cannot have all its path components of odd order. Together with the bent-cycle theorem, this leaves only the four three-component path partitions (1,2,6), (1,4,4), (2,2,5), (2,3,4) in this fully saturated signature. The main new ingredient is a safe-single reserve that cancels selected nonsquare U losses even on one-O mixed bad pentagons of original length nine.

## 1. Tight two-high bad-face structure

As in the bent-cycle note, all square caps are tight, every J edge has one square and one bad side on paths, and saturation means each bad face is a two-high pentagon on a J edge. There are no bends. All nine highs are quartic, all other M vertices cubic. Interior path highs are straight split (one square on either side) or T (two squares sharing one all-S low arm, and an opposite arm between both bad corners). A split high is pure; a T high has at most one O direction. An endpoint high is pure and has three low S arms, respectively square-good, bad-good and double-good; an isolate is pure with four good corners. The number of good faces is p=36-12-12=12.

Every low vertex adjacent to a high has a unique high neighbor. Indeed at a cubic vertex any two high directions determine a face corner. A square with two highs has its highs adjacent, so a low adjacent to both would create a triangle in M; a good face has one high; a two-high bad pentagon has its highs adjacent by S, with the same triangle obstruction. There are no other faces with high corners. This also shows that there are no high O-O conflicts: a low O-neighbor of an impure high has no second high neighbor. There are no high-high O edges (all high-high sides in bad pentagons are S). Hence every J-independent actual high set is a packing.

A pure-pure two-high bad face has both intervening low edges O (the inherited LH,LH word table); an impure-impure face has the two high O directions and both intervening low edges S by lifted girth. In a mixed face with pure high v and impure high w, write the boundary v,w,x,c,b,v, where v-w and v-b are S, w-x is O, and b,c,x are low. The low O arm x has no high S neighbor, and thus cannot be Y. The edge b-c may be S or O; if b-c is S, c-x may be O or S, including original length-nine faces.

## 2. New compensated nonsquare-U lemma

Use the usual Z central marks, U the Z marks with a high S neighbor, and Y the good-face low arms. Let P select one alternating parity of actual highs in each path, plus all isolates. Let Q select any of the omitted T highs' all-S shared-square low representatives. Write u=|U| and u_P for U attached to P. A U arm with a square side is supported by its square S continuation, and active squares pair both U arms. Each active square contributes nonnegatively to u/2-u_P because P includes just one endpoint of every J edge.

The remaining U arms occur on pure endpoints' bad-good arms or pure T highs' bad-bad arms. Their central low S direction belongs to a mixed bad face as above, with b-c S, pure owner v, and impure neighbor w. Each such U has exactly one such support face. Its central mate c belongs to Z. We associate to b a **safe single non-U mark**, as follows.

* If c-x is O, the Z role of c cannot use x as its Y neighbor (x has no high S neighbor). Thus c has S to b, O to x, and its third direction O to its good Y neighbor. It is a single non-U mark with spare O to x. The row at x cannot have rank >=3 on Z since x has the high O neighbor w.
* If c-x is S, c has two S directions to b and x, and a third O to its good Y neighbor. If c occurs once in Z, its spare S direction is automatically safe: its original midpoint has degree two and cannot be a rank >=3 row. Use c. If c occurs twice, its other central mate is x, so x belongs to Z. The vertex x has O to high w, S to c and O to its good Y neighbor; it is a single non-U mark with spare O to w. That row is safe since w has only one O direction. Use x instead.

These safe marks are distinct over different U arms: a single c has a unique central partner; a safe x in the double-c case has a unique central partner c, whose other partner is b. A safe x has an O edge to a high, whereas a safe c has neither high S nor high O neighbor (its two low face neighbors and its good Y neighbor exhaust its directions), so the two kinds cannot coincide. These arguments also show that all these marks are non-U and genuinely single occurrences.

If the pure owner v is selected, w is omitted, and the associated safe mark is compatible with every actual high in P. For c, its good Y neighbor is a low with its own unique high S neighbor and no high O neighbor; its other direction is either S or the O to x whose unique high neighbor w is omitted. For x, its only spare O goes to omitted w and its good Y neighbor again has no high O neighbor. No S direction of either safe mark goes to a high.

For an actual selected impure T high w, inspect its sole O-neighbor x. If x itself is Z, it is single non-U with spare O to w and has no direct Z neighbor (its good O neighbor Y is outside Z because x is not overlap). Its deletion costs one half via the single-spare reserve. Otherwise every Z conflict with w in this O direction is a Z neighbor c of x along O. Such a neighbor is on a mixed bad face (impure-impure faces have both low continuations S); original girth forces b-c S. Since x is not Y, c's third direction is O to its good Y neighbor, and its central S mate is b, which is an unselected nonsquare U at the pure neighboring high. Its half-cost deletion is therefore canceled by the +1/2 contribution of b to u/2-u_P. Distinct such deletions use distinct unselected U. If x itself is Z, we may conservatively charge its half-cost without any cancellation.

To make the positive reserve precise, let S_keep be the safe marks of the selected nonsquare U, and S_del the single non-U marks deleted by selected impure highs as just described. They are disjoint by the compatibility argument. Let v0 be the number of all single non-U Z occurrences. Since rank>=3 rows use pairwise disjoint non-U spare directions, and none of S_keep can belong to such a row, after deleting S_del at most (v0-|S_keep|-|S_del|)/3 rank-row deletions suffice. If additional compatible representatives require a conservative full cost c0 (in Z deletions), make these after the trimming, overcounting if necessary. The remaining two-limited cubic set has order at least

    p+u/2+v0/2-u_P-|S_del|-(v0-|S_keep|-|S_del|)/3-c0
    >= p+u/2-u_P+|S_keep|/2-|S_del|/2-c0.

This is the previous spare deletion estimate with an additional positive safe-single term. Each selected nonsquare U contributes -1/2 to u/2-u_P and is canceled by its own S_keep mark. The unselected nonsquare U cancel all O-neighbor Z deletions of selected impure highs except possibly x itself. Consequently, with i_P the number of selected impure highs, we have the strengthened scale-16 score

    16a >= 16(|P|+|Q|) + 6p - 3 i_P + sum (16-6 c_j),       (1)

for any further mutually compatible representatives of full Z costs c_j. In fact i_P can be restricted to the selected impure highs whose O-neighbor itself lies in Z. All rank/degree hypotheses are inherited; no assumption that every bad pentagon lifts to an octagon is made.

## 3. Simultaneous nongood split-arm compatibility in the saturated forest

Let v be an omitted split high. Each of its two arms b is a square-bad low S neighbor, with square mate a owned by a selected J neighbor s, and bad middle c on the bad face with the other selected J neighbor w. The inherited split-arm lemma gives full cost at most one for b after P; this is valid for both pure and impure w. We extend its simultaneous compatibility to arbitrary numbers of such split arms throughout the tight forest.

The middle c cannot be a low arm on any square incident with a high owner t. If it has a high neighbor t, either incident square would need a four-cycle t,c,b,d or t,c,x,d, where b and x are the two low arms of its bad pentagon. If d is low the square has three lows, forbidden; if d is high it must be the unique owner v or w respectively. In the latter case the square and bad face share three vertices, including two consecutive edges, forbidden by facial intersection. Thus c cannot be any split arm or all-S T representative.

No chosen b conflicts with an actual selected high t. The only possible extra conflict not through its unique high S edge would be b-c-t with both edges O. In that case the other face through edge b-c (not its own bad face) uses the square-mate edge b-a at b, and c-t at c. It contains the path t,c,b,a of one high and three lows; it is bad because of the O at t, so is a two-high pentagon. Its fifth vertex is high and adjacent to a, hence is the unique owner s of a. Its high edge t-s belongs to J, contradicting selection of both t and s. This rules out even distant impure-high conflicts, not only the adjacent ones considered previously.

For two distinct chosen split arms, a direct S or O conflict would make one the square mate (owned by a selected high) or the bad middle (not a square arm) of the other, impossible. An O-O conflict would share their bad middle: its other bad-face arm is owned by selected w, so a second chosen split arm must be its third neighbor and use it as its own bad middle. Distinct bad faces with a common high then meet in two nonadjacent vertices (high and middle), impossible by facial intersection. If the high sets are disjoint, all four low arms are distinct by unique ownership, impossible at a cubic middle. The same face cannot yield two chosen arms because its highs are J-adjacent. All chosen arms are also compatible with Q: the all-S T reps have no O conflicts, and a chosen split arm's only possible low S neighbors are its square mate (at a selected high) and its bad middle (not a square arm). This proves simultaneous compatibility, including two arms at the same omitted split high.

Thus both arms of every omitted split high may be added with total score +20 in (1). Every omitted T high may contribute its Q representative with score +16.

## 4. Odd-order path forests

In this saturated signature, J is a linear forest by the preceding bent-cycle theorem. Its h=9 vertices and k=6 edges imply precisely three components including isolates. If all path orders are odd, choose the alternating P containing both endpoints of each nontrivial path (and all isolates). Every omitted high is internal. If T, use Q; if split, use both extra arms. In (1), the representative contribution is at least 16 per high, hence at least 144. The maximum possible number i_P of selected impure T highs is two, achieved only when the component orders are (1,1,7); the other odd partitions are (1,3,5) and (3,3,3). Since p=12,

    16a >= 144 + 72 - 6 = 210 > 208.

This excludes all three odd-order partitions without a profile census. The even-component partitions, bent forests and other graph-budget signatures remain open. The new mixed safe-single reserve is local and can be reused in near-tight cases with the stated compatibility and support premises.
