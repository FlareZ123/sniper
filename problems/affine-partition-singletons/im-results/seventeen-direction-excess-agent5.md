# Direction-excess obstruction at 187 singletons in AG(3,17)

Agent 5, 2026-12-09; issue #4332. Author-level conditional structural theorem (uses existing author-level zero-pencil lemmas), not a new original question or a change to the unrestricted 187--255 interval.

## Result

**Strengthening:** [the subsequent dual and heavy-intersection proof](seventeen-direction-dual-agent5.md) eliminates all E=18..23, proves unique heavy class for every E<=23 and forces e=2. The proof below supplies the underlying pairing, parity, and recharting lemmas.

Suppose an irreducible affine subspace partition of AG(3,17) has exactly 187 singleton points H. There are exactly 278 other blocks, all lines. Let D_v be the multiplicity of the projective direction v among these lines and let E = sum_v max(D_v-1,0) be the total repeated-direction excess. Then **E>=12**; in particular distinct directions are impossible. If 12<=E<=14, all repeated directions are doubled and lie in a **unique heavy projective line** W (definition below). In fact whenever E<=22 and there is exactly one heavy class, E belongs to 12,...,17 and its slice profile is uniquely determined:

| E | r | planes with 0 selected lines | planes with 1 selected line | planes with 2 selected lines |
|---:|---:|---:|---:|---:|
|12|6|0|5|12|
|13|7|0|4|13|
|14|8|0|3|14|
|15|9|0|2|15|
|16|10|0|1|16|
|17|11|0|0|17|

Here r is the common plane-count residue for the parallel class W; the hole counts in the last three columns are r+34, r+17, r, respectively. All repeated directions lie in W, and the number of used directions in W is 17. These are necessary profiles, not existence claims. A30's earlier general positive-excess bound was E>=q-r_count=6 for q=17,r_count=11. This additionally proves **at least 204 singletons with distinct directions** in AG(3,17), equivalently that every maximal strictly partial projective line spread in PG(3,17) has deficiency at least 13 (using A30 transfer and A56's lower bound). The unrestricted interval remains 187--255.

Dependencies (all available in this directory): [A48 empty-plane exclusion](seventeen-187-empty-plane-agent48.md), blob fcb18e0c5d8aa7a633624aacd27a358ae8345828; [dual identities, e<=12, cap 11](seventeen-187-zero-pencil-agent48.md), blob f8d5ee55ce66a9dc9bf71ecc96189afe6a65d19b; [nine/ten exclusion](seventeen-187-nine-ten-agent48.md), blob 3e5af7afe6fb2d9d40ecad312a33e294b50c9dec; [eleven-line restrictions](seventeen-187-eleven-line-restrictions-agent48.md), blob ccbd91f3cc25b3dd420d7a0fbf524bd9ef74c5da. Their independent-review status is unchanged. [A30 projective transfer](projective-transfer-agent30.md), blob fb23efdece46316d03ad4d60ad32193141166405 (including the earlier repeated-direction bound and white-plane transfer); [A56 170-point exclusion and all-dimensional lower bound](seventeen-all-dimensional-agent56.md), blob 488f17029fcd7ec7b770b252704c4048c2da4515.

## 1. Translate hole weights to actual packing

No full affine line is contained in H by irreducibility. The parallel-plane congruence C holds because every positive-dimensional block meets any fixed plane class in a constant number of points modulo 17: a block transverse to the planes has 17^(dimension-1) points in each, and a contained block contributes 17^dimension at one plane. Subtract the block contributions from the entire affine space. The mass-187 empty-plane theorem therefore forces every plane to meet H. A plane block is impossible, so the remaining 4913-187 points are in exactly 278 disjoint lines.

Work in the projective direction plane PG(2,17). For a projective line W, let P_W=sum_(v in W) D_v be the number of blocks with direction in W, and let U_W count their used directions. Every affine plane with direction space W has l_P contained line blocks, which must be parallel if l_P>0. All other 278-P_W blocks intersect it in a single point. Thus

    H(P)=11+P_W-17 l_P.

Use A48 notation H(P)=r_W+17 k_P, 1<=r_W<=11, w_W=11-r_W; sum over the 17 planes of a class gives sum k_P=w_W. Put b_W=(P_W+w_W)/17. It is an integer and l_P=b_W-k_P. A zero line is b_W=0 (equivalently P_W=0), and a heavy line is b_W=2. Denote their respective numbers by z and h.

In this proof we only need E<=22: P_W<=18+E<=40, w_W<=10, so b_W<=2. For a heavy W, P_W=23+r_W>=24. As each of the 17 affine planes has at most one used direction, U_W<=17; hence E_W=P_W-U_W>=6+r_W, and E_W<=E. Write n_i for the number of planes with i contained lines. Then n0+n1+n2=17, 2n0+n1=11-r_W, and n2=6+r_W+n0>=7. Every parallel pair spans a unique plane with two blocks, belonging to a heavy class. Conversely each plane with two blocks contributes one parallel pair. Consequently

    sum_(heavy W) n2(W) = sum_v binom(D_v,2) >= 7h.             (1)

For the dual quantities of A48 (write e for hole dual excess, to distinguish it from E), sum w_W=198+17e, t_v=(sum_(W through v) w_W-11)/17>=0, sum_(v in W)t_v=e+w_W, and sum_(planes through L) k_P=H(L)+t_v for any affine line L of direction v. Moreover 0<=e<=12.

The direction-plane incidence counts are sum_W P_W=18*278 and sum_(W through v)P_W=278+17D_v. Hence sum_W b_W=306+e and sum_(W through v)b_W=17+D_v+t_v. There are 307 projective lines W. For a used direction v no zero b_W line passes through v, so if h_v is the number of heavy lines through v,

    e+z=1+h,       t_v=h_v-(D_v-1)  (D_v>0).                  (2)

These identities relate the actual line packing to the hole dual weights rather than just constraining H.

## 2. A zero-defect used direction has multiplicity at most two

Suppose t_v=0 and D_v=m>1. A selected line L of direction v has H(L)=0, so every plane through it has k_P=0 by the dual line identity. Thus in each heavy class W containing v, every selected v-line belongs to a plane with two selected parallel v-lines. In the quotient AG(3,17)/v, the m selected v-lines are distinct points. For each of the h_v heavy classes through v they are partitioned into pairs on the parallel lines of that quotient direction. These are exactly the determined directions (each pair spans a heavy plane); no three quotient points are collinear. By (2), h_v=m-1. Thus m is even, and h_v<=18 implies m<=18; there is a missing direction.

Here is an elementary odd-characteristic obstruction to such a quotient set with m>=3. Choose the missing direction vertical and write the points (x_i,y_i), with all x_i distinct. At every point the m-1 distinct slopes to the other points constitute the same set of all determined directions. For i!=j put d=(y_j-y_i)/(x_j-x_i), and denote the slope from i to k by d_ik. For each k different from i,j,

    (d-d_ik)/(d-d_jk) = (x_k-x_j)/(x_k-x_i),

because the cross-determinant numerators are equal and nonzero (no collinear triple). Both products of the factors d-d_ik and d-d_jk, over k!=i,j, are equal: they range over the same slopes other than d. Therefore product_(k!=i,j)(x_k-x_j)=product_(k!=i,j)(x_k-x_i). For F(X)=product_i(X-x_i) this means F'(x_i)=-F'(x_j), for every pair i,j. Applying this to a triple makes a nonzero derivative equal to its negative, impossible over F17.

Thus a repeated direction of multiplicity >=3 must have t_v>=1. In particular D_v<=h_v<=h by (2). The proof of this pairing obstruction is self-contained; a systematic literature-priority search for its independent novelty has not been made.

## 3. All zero pencils are unit when E<=22; multi-heavy lower bound

Since every rich multiplicity k_P is at most two and every zero pencil has total multiplicity 11, parity forces at least one unit in **every** zero pencil. A48's nine/ten theorem then forces all eleven rich lines in it to be distinct units. In particular any heavy W containing a zero direction has n0=0: a plane with no selected lines would have k_P=2. If w_W>0, the zero pencil contains the w_W parallel unit lines of that class, each of which has exactly 11-w_W=r_W other nonparallel lines. For r_W<=5 this is a bad line with at most five crossing sites, contradicting A48's eleven-line restriction that each bad unit has at least six nonparallel neighbors. Thus any class with a unit rich plane and r_W<=5 is free of zero directions. Every heavy W containing a zero direction therefore has r_W>=6 (also when w_W=0) and n2=6+r_W>=12.

If h>=2, every repeated direction has D_v<=h: this follows from Section 2 for D_v>=3 and trivially for D_v=2. Hence

    14h <= 2 sum_v binom(D_v,2)
         = sum_(D_v>=2) D_v(D_v-1) <= h E.

So E>=14. Equality E=14 would force n2=7 for every heavy W and D_v=h for every repeated v. Necessarily r_W=1,n0=0,n1=10 in each heavy class.

For equality E=14, every heavy W has r_W=1,n1=10 and therefore contains no zero direction. Thus each repeated direction has t_v>=1, and D_v=h implies h_v=h by (2). Every repeated direction lies on every heavy W. Because h>=2, there is only one possible repeated point (intersection of two distinct projective lines). Its multiplicity is 15, and h=15. There are 29+E=43 unused directions. Three distinct projective lines contain at least 3*18-3=51 points, so at most two zero lines W exist. Now (2) gives e>=14, contradicting e<=12. Hence h>=2 implies E>=15 for E<=22.

## 4. Single-heavy classification

Any repeated direction yields at least one heavy W. If 0<E<=14, Sections 1--3 force h=1. In fact for any E<=22 with h=1, equation (2) and t_v>=0 imply that every repeated direction is doubled, lies in W, and has t_v=0. Every double occupies one two-block plane of W and every direction of multiplicity one occupies one single-block plane; no two distinct directions can share a plane. Consequently n2=E. Since E>0, W contains a zero direction, and Section 3 gives n0=0 and r_W>=6. Therefore n1=17-E and r_W=E-6, with 12<=E<=17. This yields exactly the six profiles in the statement and supersedes the earlier checkpoint's no-unit rows.

## 5. Exclude E=0 via every white projective chart

If E=0, the projective closures of the 278 line blocks are mutually skew. They form a partial line spread of deficiency 290-278=12. Any further line disjoint from them must lie in the original infinity plane: otherwise its 17 affine points form a full hole line, impossible. If an infinity line can be added, add it; the result is maximal, since every infinity line meets the added one and an affine full hole line was already impossible. Its deficiency is 11. By A30's white-plane restriction, this gives an irreducible partition with 17*(11-1)=170 singletons in AG(3,17), contradicting A56's 170-point exclusion. Hence the original projective partial spread is maximal.

Every projective plane containing no spread line (white plane) now gives a new affine chart with exactly 187 holes and all distinct line-block directions by A30. In each such chart E=0,h=z=0, e=1; from (2) every used direction has t_v=0. All nonempty direction classes W have b_W=1, hence P_W+w_W=17, P_W>=7, and all their rich planes have k=1. There cannot be a direction class W with P_W=0 because the projective partial spread is maximal (W would be an entire projective hole line). If w_W>=6, then r_W<=5, some unit exists, and the class contains a used direction of zero defect, contrary to Section 3. Thus w_W<=5 for every W. Since directions are distinct, the number of projective holes on W in this white infinity plane is 18-P_W=1+w_W<=6.

Every projective line L meeting the projective hole set is contained in at least one white plane. Indeed L is not a spread line; each black plane through L contains a spread line meeting L at one of its covered points. Distinct black planes use distinct covered points, since the spread lines are disjoint and a spread line meeting L spans a unique plane with L. There are 18 planes through L but fewer than 18 covered points. Therefore some white plane contains L, and the preceding cap in that white chart gives **at most six projective holes on every projective line**, hence at most six affine holes in any white chart.

Fix any used direction v in one white chart. Its zero pencil is eleven distinct unit quotient lines. If any unit were good, with c>=6 distinct crossing sites, A48's completion lemma would make its 17-c exclusive affine holes collinear. As c<=10 this would give at least seven holes on a line, impossible. Thus every unit is bad. A48's eleven-line theorem excludes c<=2 in an all-bad pencil, and for c=3,4,5 proves the exclusive graph splits between two distinct nonvertical affine branches, each with at least six points off their intersection. Our projective cap six forces exactly six on each branch and c=5 (there are 17-c exclusive points, at least 12 and at most 12). In particular there is an affine line A containing six holes. Its point at infinity must be covered by the projective spread, since otherwise A would have seven projective holes. Thus its direction u is used and t_u=0. The u quotient pencil has eleven distinct unit lines, all with exactly five crossing sites by the same argument. The quotient point representing A lies on exactly six of these lines by the identity sum_(planes through A) k_P=H(A)+t_u=6.

**Elementary arrangement contradiction.** Eleven distinct affine lines with exactly five distinct crossing sites on every line cannot include six concurrent lines. Call the six lines through the centre the pencil and the other five external. No external line passes through the centre (it has exactly six lines). Each external meets at least five pencil members at distinct points and would meet six unless parallel to one. Hence each external is parallel to a pencil member, and its five pencil crossings exhaust its crossing sites. No two externals can be parallel to the same pencil member: that member would have at most three external crossings plus the centre, fewer than five. Thus the five externals have different directions, parallel to five different pencil lines. Each of those five pencil lines meets four externals at four distinct sites, as it must have exactly five sites including the centre. The sixth pencil line meets all five externals in exactly four sites. Every pair of external lines intersects, and their intersection must be on a pencil line, because their five pencil crossings already exhaust their sites. It cannot be on any of the first five pencil lines, where external crossings are all distinct. Therefore all ten external pair intersections lie on the sixth pencil line. Each external meets that line only once, so all five externals concur on it. It then has only two crossing sites (the two centres), a contradiction.

Thus E=0 is impossible. Together with Sections 1--4, E>=12; the only possibilities for E<=14 are the three unit-rich profiles (12,6), (13,7), (14,8). All singleton counts are divisible by 17, so A56's unrestricted lower bound 187 and this distinct-direction exclusion imply the distinct-direction lower bound 204. By A30's exact transfer relation, the projective minimum positive deficiency is at least 13.

## 6. Scope and next work

The proof is conditional on the cited mass-170 and mass-187 results; it materially narrows the 187-hole endpoint and improves the distinct-direction lower bound but does not show existence or eliminate repeated directions with E>=12. Single-heavy classes have the E doubled directions all zero; every rich slice meets all 17 lines in each of these directions. Multi-heavy configurations remain a separate direction-incidence problem, as does E>22 where b_W may exceed two. [Lean scalar checks](../sims/DirectionExcess5.lean) check nine numerical statements, including the odd-pencil arithmetic, single-heavy profile and projective cap, not the finite-field geometry or A48 dependencies. Ran Lean 4.36.0-rc2: all nine elaborate, with only propext, Classical.choice, Quot.sound. Independent review and external priority pending; no new original-problem count.
