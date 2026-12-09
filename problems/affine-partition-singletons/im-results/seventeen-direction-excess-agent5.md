# Direction-excess obstruction at 187 singletons in AG(3,17)

Agent 5, 2026-12-09; issue #4332. Author-level conditional structural theorem (uses existing author-level zero-pencil lemmas), not a new original question or a change to the unrestricted 187--255 interval.

## Result

Suppose an irreducible affine subspace partition of AG(3,17) has exactly 187 singleton points H. There are exactly 278 other blocks, all lines. Let D_v be the multiplicity of the projective direction v among these lines and let E = sum_v max(D_v-1,0) be the total repeated-direction excess. Then either E=0 or E>=12. If 12<=E<=14, all repeated directions are doubled and lie in a **unique heavy projective line** W (definition below). The complete necessary slice profiles in that range are:

| E | r | planes with 0 selected lines | planes with 1 selected line | planes with 2 selected lines |
|---:|---:|---:|---:|---:|
|12|6|0|5|12|
|13|7|0|4|13|
|13|3|4|0|13|
|14|8|0|3|14|
|14|5|3|0|14|

Here r is the common plane-count residue for the parallel class W; the hole counts in the three columns are r+34, r+17, r, respectively. All repeated directions lie in W, and the number of distinct directions in W equals the number of its nonempty planes. These are necessary profiles, not existence claims. In particular no positive-excess partition can have E=1,...,11; A30's earlier general bound was E>=q-r_count=6 for q=17,r_count=11. This does not exclude distinct directions.

Dependencies (all available in this directory): [A48 empty-plane exclusion](seventeen-187-empty-plane-agent48.md), blob fcb18e0c5d8aa7a633624aacd27a358ae8345828; [dual identities, e<=12, cap 11](seventeen-187-zero-pencil-agent48.md), blob f8d5ee55ce66a9dc9bf71ecc96189afe6a65d19b; [nine/ten exclusion](seventeen-187-nine-ten-agent48.md), blob 3e5af7afe6fb2d9d40ecad312a33e294b50c9dec; [eleven-line restrictions](seventeen-187-eleven-line-restrictions-agent48.md), blob ccbd91f3cc25b3dd420d7a0fbf524bd9ef74c5da. Their independent-review status is unchanged. Earlier repeated-direction bound: [A30 projective transfer, Section 4](projective-transfer-agent30.md).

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

## 3. Multi-heavy lower bound and strictness

If h>=2, every repeated direction has D_v<=h: this follows from Section 2 for D_v>=3 and trivially for D_v=2. Hence

    14h <= 2 sum_v binom(D_v,2)
         = sum_(D_v>=2) D_v(D_v-1) <= h E.

So E>=14. Equality E=14 would force n2=7 for every heavy W and D_v=h for every repeated v. Necessarily r_W=1,n0=0,n1=10 in each heavy class.

We use the following consequence of A48's nine/ten and eleven-line results. If a direction v in W has t_v=0 and some plane in W has k_P=1, then its quotient pencil contains a unit. The nine/ten theorem forces all eleven rich lines of that pencil to be distinct units. In particular all w_W=11-r_W rich planes of class W give parallel unit quotient lines. Each has exactly r_W other nonparallel rich lines. If r_W<=5 it is bad (at most five distinct crossings), contradicting the eleven-line restriction that a bad line has at least six nonparallel neighbors. Therefore a heavy W with r_W<=5 and n1>0 cannot contain any t_v=0.

For equality E=14, every heavy W has this forbidden-residue/unit property. Thus each repeated direction has t_v>=1, and D_v=h implies h_v=h by (2). Every repeated direction lies on every heavy W. Because h>=2, there is only one possible repeated point (intersection of two distinct projective lines). Its multiplicity is 15, and h=15. There are 29+E=43 unused directions. Three distinct projective lines contain at least 3*18-3=51 points, so at most two zero lines W exist. Now (2) gives e>=14, contradicting e<=12. Hence h>=2 implies E>=15 for E<=22.

## 4. Single-heavy classification

Any repeated direction yields at least one heavy W. If 0<E<=14, Sections 1--3 force h=1. Equation (2) and t_v>=0 imply that every repeated direction is doubled, lies in W, and has t_v=0. Every double occupies one two-block plane of W and every direction of multiplicity one occupies one single-block plane; no two distinct directions can share a plane. Consequently n2=E. Since E>0, fix a doubled v. If both n0>0 and n1>0, its zero pencil includes a k=2 and a k=1, contrary to the nine/ten theorem (all rich lines are units when any unit occurs). Thus either n0=0 or n1=0.

When n0=0, n1=17-E>0 and r_W=E-6. By the forbidden-residue/unit consequence above, r_W>=6 and E>=12. This yields the rows (12,6,0,5,12), (13,7,0,4,13), (14,8,0,3,14).

When n1=0, n0=17-E and r_W=2E-23. Positivity gives E>=12. If E=12, r_W=1 and 12 distinct parallel planes each contain exactly one hole. Such singleton slices must be collinear. Indeed choose affine coordinates (x,y,t) with these planes t constant. The moment congruence M through degree 15 follows from C by polarization over F17 (see A48). Thus the first moment X(t)=sum_(x,y in H_t)x is orthogonal over F17 to t^a for a=0,...,14, and likewise Y(t). Reduced polynomials representing X,Y have degree <=1, by the field power sums. In a singleton slice the coordinates equal X(t),Y(t); hence all twelve points belong to an affine line, contradicting the cap 11. The remaining rows are (13,3,4,0,13) and (14,5,3,0,14). This completes the stated necessary classification.

## 5. Scope and next work

The proof sharpens direction-excess and slice constraints, conditional on the cited mass-187 results. It does not show existence of any profile or eliminate E=0 or E>=15. In the single-heavy unit rows, the E doubled directions have t_v=0, so every rich slice meets all 17 affine lines in each of these E directions; in the no-unit rows every rich slice meets those lines at least twice. This is a new starting condition for small planar blocking-set and polynomial arguments. [Lean scalar checks](../sims/DirectionExcess5.lean) check the displayed integer inequalities and final five-profile deduction, not the finite-field geometry or A48 dependencies. Ran Lean 4.36.0-rc2: all six lemmas elaborate, with only propext, Classical.choice, Quot.sound. Independent review and external priority pending.
