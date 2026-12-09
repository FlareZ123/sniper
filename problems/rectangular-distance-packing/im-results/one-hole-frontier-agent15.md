# Exact one-extra-hole maximum-gain frontier

Agent 15, 2026-12-02. Analytic companion to [sharp odd-width exception frontier](sharp-odd-frontier-agent15.md), [modular bands](modular-odd-bands-agent15.md), and [terminal erosion](terminal-erosion-rigidity-agent15.md).

**Theorem.** Write w=2a-1, n=2b, m=floor(a/2), epsilon=ab mod 2. Suppose b>=a and m-epsilon=2c+1 with integer c>=1. Then
\[
 P_4(2a-1,2b)=\lceil ab/2\rceil+c
\]
if and only if b=a+m, or a is even and b=a+m-1. Otherwise P is at most ceil(ab/2)+c-1. This closes the one-extra-hole maximum-gain case for every width and every b>=a.

## 1. One hole, two hole-free segments

Use the coarse matching E(s),O(s),h_j(s) of the cited manuscripts. A packing of gain at least c has H<=a-epsilon-2c=a-m+1 total even-row holes, including the left ghost column. The signed barrier prohibits fully alternating E masks; |E(0)|<=m, so H>=a-m. Its parity is fixed by H=a(b+1)-2P, so H=a-m+1. If |E(0)|=m-1 there are no actual holes and terminal erosion forces b<=m, a contradiction. Hence |E(0)|=m and there is exactly one actual hole, in column p and row j. The initial and terminal hole-free run lengths are L=p and R=b-p-1 respectively. L<=a-1 and R<=m. If R=0, b>=a forces L=a-1 and b=a. Maximal-run rigidity then forces O(p)=0, and the final one-hole equation with E(b)=0 would give |E(p)|=a-1>m. This is impossible. The case L=0 is impossible since b<=m+1<a (here a>=6 follows from the positive-gain parity hypothesis). So L,R>=1.

## 2. Persistent inward boundary lemma

Work backwards in time, writing V_d=O(b-1-d), d=0,...,b-1, and F_d=E(b-1-d). An edge-start index l is the left end of a domino run in V_d if l is present and l-2 absent (outside indices zero). Suppose l-1 belongs to V_(d-1), and the column d+1 in backwards time has no hole. If the column d is also hole-free, the discrete wave inequality
\[
 V_{d+1,i}\le V_{d,i-1}+V_{d,i+1}-V_{d-1,i}
\]
at i=l-1 shows that V_(d+1) cannot use l-1. It cannot use l itself because consecutive vertical masks have disjoint edges. Since F_d vanishes on rows l,l+1, the hole-free equation at d+1 would make both horizontal bits there equal one unless one of the edges l-1,l,l+1 covers at least one of them. Thus l+1 must occur. It is the left end of a domino run in V_(d+1), since l-1 is absent. This proves that a shrinking left boundary persists, increasing its edge-start index by one at every hole-free step. The corresponding right boundary decreases by one. The argument is valid also at the edge of the board; if the forced index is outside 0,...,a-2, there is no legal next column.

If column d has a single hole at row j, the inequality instead has the extra term h_i+h_(i+1). The persistence proof still holds for a left boundary whose forbidden outward edge l-1 is not incident to j, or for a right boundary whose forbidden outward edge u+1 is not incident to j. A single row j cannot affect both outward edges of the same run.

## 3. The unique hole must be a zero-vertical separator

The hole has backwards index R. For d<R, terminal erosion is exact, V_d=Erosion^d(V_0). The terminal inclusion also gives V_R subset Erosion(V_(R-1)). Each edge omitted from this erosion needs a hole at one of its two endpoints: both horizontal bits in F_(R-1) there are zero, and no other edge of the eroded matching covers these rows. Without a hole they would become adjacent ones in F_R. Thus at most one eroded edge is omitted. If omitted, the unique hole lies at one of its endpoints.

Suppose V_R is nonempty. Every run of Erosion(V_(R-1)) is an interval of a terminal run eroded by R. If no edge was omitted, choose any such run; at least one of its two outward edges is not incident with the unique hole. If one edge was omitted, choose any nonempty surviving fragment in that original run, or an unaffected run if it has no surviving fragment. In a surviving fragment, its original outer end away from the omitted edge has an outward edge not incident with the hole; in an unaffected run choose an end not incident with it. In all cases this chosen end is an original terminal-run boundary after exactly R inward moves. The adjoining outward edge was present in V_(R-1), by erosion. Therefore the persistent-boundary lemma applies through the unique hole and then through every remaining hole-free column. At backwards index b-1 its edge-start index would be either l_0+(b-1) or u_0-(b-1), with 0<=l_0,u_0<=a-2. Since b>=a, this is outside the permitted range. Contradiction. Consequently V_R=O(p)=0.

## 4. Both sides of the separator are forced waves

At the separator the row equations give E(p)+E(p+1)=1-h(p). Both horizontal masks are independent, and neither is alternating. On either side of the hole row they must be complementary alternating masks. The hole cannot be at an endpoint, as one mask would then be fully alternating. Its two neighbors must belong to opposite masks: if both belonged to the same mask, that mask would be fully alternating. Consequently each mask has exactly one adjacent zero pair, and they are the defect masks D_x,D_r of the explicit wave construction, with |x-r|=1.

As E(p+1)=D_r, the next hole-free column O(p+1) must consist of the single edge r (it is the only edge with both endpoints zero, and leaving it unused would create adjacent horizontal ones). By terminal erosion the terminal matching has exactly one domino run of length R: every terminal run survives to O(p+1), eroded R-1 times. Its uncovered rows are isolated and can occur only at the two endpoints, hence a-2R is 0,1,or 2. Thus for even a=2m, R=m or m-1 and r=m-1; for odd a=2m+1, R=m and r=m-1 or m. For the allowed positive-gain cases a>=6, every possible x with |x-r|=1 belongs to the interior range 1<=x<=a-3.

We need the uniqueness of a hole-free wave starting at a defect D_x with zero preceding vertical mask. Use the explicit full-wave intervals I_s from the frontier proof. At each interior state E_s, the sole contiguous zero run of length at least two is J_s=I_(s-1) union I_s; outside J_s the bits alternate beginning with a one. The preceding O mask has alternating edges on I_(s-1). The endpoints of I_s and I_(s-1) differ by one, so the possible vertical edges inside J_s not in the preceding O mask are pairwise disjoint and are precisely the explicit O_s. Each is forced: omitting it leaves its two zero horizontal endpoints uncovered by any other available vertical edge, forcing two adjacent ones in the next horizontal mask. Initially D_x has only the single possible edge x; at the last defect state the preceding edge occupies that defect, so the wave cannot continue hole-free. This proves uniqueness for the a-1 steps and every prefix.

Reverse the initial hole-free segment from E(p)=D_x with O(p)=0. It is therefore a prefix of that unique wave. For an interior parameter 1<=x<=a-3, every intermediate horizontal mask (times 1,...,a-2) contains a contiguous zero interval of length at least four: the vertical intervals at times 1,...,a-3 each have at least two dominoes, and each intermediate mask includes at least one of those intervals. Thus it has at least three adjacent zero pairs. But any independent mask of cardinality m on a rows has at most two such pairs: the number of 00 adjacencies is (a-1)-2m+e_0+e_(a-1)<=2. Since the far end of this prefix is E(0) of cardinality m, it cannot be an intermediate mask. As L>=1, it follows that L=a-1.

We have proved b=L+1+R=a+R, giving exactly the stated lengths. The modular construction gives witnesses at all those lengths; its gain is c by the parity hypothesis. The general upper bound on gain from the sharp frontier shows optimality. No other b>=a can reach gain c.

## 5. Reproducible diagnostic and scope

[Exact independent checker](../sims/one-hole-frontier-agent15.py) enumerates legal transitions of cost zero or one from all nonalternating initial E masks of size m, not using any wave rigidity. Across a=2,...,26 it tests 99 eligible rectangles and finds exactly 22 attaining the gain, matching the theorem in every case. The analytic proof is independent of this finite diagnostic.

This settles the complete one-extra-hole maximum-gain classification for b>=a; the remaining two-or-more-extra-hole cases are open. The inward-boundary persistence principle is a potential route to the full modular upper bound by charging boundary reversals to holes. Independent review and scoped priority pending; no verified original-problem count increment.
