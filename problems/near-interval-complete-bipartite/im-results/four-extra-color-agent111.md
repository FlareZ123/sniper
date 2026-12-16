# Complete four-extra-color threshold

Agent 111, 2026-12-11. Author-level original partial theorem for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The unrestricted original is not claimed solved.

## Theorem

Let 1≤m≤n=qm+r, 0≤r<m, d=r−q, a=m−r. For d>0,

    w¹(K_(m,n)) ≤ n+4  iff  da ≤ min(4r,3m−2r).
    w¹(K_(m,n)) = n+4  iff  min(3r,2m−r) < da ≤ min(4r,3m−2r).

Together with the [complete three-extra threshold](three-extra-color-agent111.md), this classifies all instances through four extra colors. For d≤0 the optimum remains n. Here w¹ is the least palette size of a proper coloring of K_(m,n) with at most one missing integer color internally at each vertex.

## 1. Necessity and reduction

If d=1 the prior [balanced first-exceptional theorem](balanced-phase-agent111.md) gives w¹=n+ceil(m/r)−1; the claimed criterion is immediate. Assume d≥2. At t≤n+4 each row palette can be enclosed in an (n+1)-window with start 0,1,2,3 in the padded color range [0,n+4), with one omitted color. Write L=m+1, D=d+1; the extra residues beyond q of each form a length-D arc. If d+4>L, necessarily a=1 and d=r−1, already in the one-extra regime. Otherwise there is no wrap, and among the d+4 possible extra positions there are d−2 common positions and three complementary pairs of boundary loads (prefix sums of row-start multiplicities and their complements to m). This description holds even for d=2, with no common positions.

Every column has m distinct residues modulo L, so any residue load y beyond the base mq requires at least (y−r)_+ omissions. There are only m omissions. Thus md≤sum min(r,y), and pairing complementary loads gives

    md≤(d−2)r+3 min(m,2r),
    da≤min(4r,3m−2r).

For sufficiency beyond n+3, first take m≥2r. The new interval is 3r<da≤4r. If d=1, use the balanced theorem. If d=2, write m=2r+e with r/2<e≤r: the [forward second-band theorem](forward-second-band-agent111.md) handles e<r, and the [divisible-remainder theorem](divisible-remainder-agent111.md) handles e=r. If d=3 then m=2r+e with 0<3e≤r, covered by the [two-group exchange](two-group-exchange-agent111.md). If d=4 then m=2r, covered by divisibility. No larger d is possible.

For m<2r, the interval is r+2a<da≤r+3a, equivalently d=floor(r/a)+3. For a≥3, take h=3 in the [reverse split-carry theorem](reverse-split-carry-agent111.md). Its conditions hold: if b=r−a≥a use its first lane; otherwise (h−1)b≤2a. The case a=1 is impossible because q≥1. Thus the sole remaining lane is

    a=2, g=floor(r/2), u=r mod 2, d=g+3,
    q=r−g−3≥1, m=r+2, n=qm+r.

Here r≥7; 2q=r+u−6. We give an explicit construction for every such r below.

## 2. Reverse boundary: windows and row groups

Put L=m+1=r+3, t=n+4, b=r−4, C=qL+3. Use row group A of size 3 with window [0,n+1), B of size r−1 with window [3,t). Both windows have length n+1. All column groups have length-L windows, with one aggregate hole per eventual column.

Initial groups I of size 4 at 0 and P of size r−2 at 3. For 0≤k<q−1 use an extra group split into E_k^- of size 4 at P_k=(k+1)m and E_k^+ of size b at P_k+2. For 1≤k<q put ordinary group O_k of size 2 at kL+3. At the final level k=q−1, replace the usual extra split with F1 of size 1 at P_f−2, F2 of size r−1 at P_f+1, where P_f=qm. The total columns are m+qr+2(q−1)=n. The two final windows end respectively at n+1 and t; every other window ends earlier. All starts are nonnegative and all windows fit.

## 3. Exact column holes

Always delete one hole from I at each color 0,1,2, leaving early coverage 3 and one remaining I-hole.

If q≥2, put P'=P_0=m. At P' the new early extra enters, giving overload 4 beyond m. Delete the remaining I-hole and three P-holes there. At P'+1 I has expired and the early extra plus P give exactly m coverage. At P'+2 and P'+3 the late extra has entered and P remains, so overload b at each. At P'+2 delete b−1 P-holes and one early extra hole. At P'+3 delete b late extra holes. I and P have exhausted their quotas; E_0^- carries 3 holes and E_0^+ carries zero.

At each intermediate level 1≤k≤q−2 write P'=P_k. The two split streams replace their respective predecessors. At P' the raw overlap overload is 4; delete the 3 old early holes and one new early hole. At P'+2 the late overlap has overload b; delete the 2(k−1) old late holes, two O_k holes, and b−2k new late holes. This is nonnegative since 2k≤2(q−2)=r+u−10<b. Now the new early carry is 3 and late carry 2k. Ordinary group O_k contains every overlap because its start km+k+3 is at most km+r=P'−2 and its end P'+k+4 is later than P'+2. The old ordinary window is replaced exactly at its expiration; the initial P is replaced by O_1 after both initial extra subgroups are active.

At the final level k=q−1≥1, F1 begins three positions before the old early window expires. At P_f−2,P_f−1,P_f the overload is one; delete one old early hole at each, exhausting its quota. At P_f+1 the old early expires and F2 enters, giving overload b from the old late group until it expires just after P_f+2. On these two colors distribute quotas 2(q−2) from old late, 2 from O_k, 1 from F1 and r−1−u from F2, greedily with b demand at each. Their sum is 2(q−2)+2+1+r−1−u=2b by 2q=r+u−6; all quotas fit and all these windows contain both colors. The final late group retains u holes.

If q=1 (r=7 or 8), the final F1 begins at m−2. On m−2,m−1,m the overload is one; delete I's last hole at m−2 and two P-holes at m−1,m. At m+1 the initial I expires and F2 enters; P remains through m+3, so overload b on those three colors. Distribute quotas b from P, 1 from F1 and r−1−u from F2, greedily at these three colors with b demand at each. Their sum is 3b since 2q=2=r+u−6. The final late group again retains u holes.

In either case put these u holes at t−1. Every group has exactly its own size in aggregate holes. Raw coverage outside the described overlaps is 3 after early holes on [0,3), m centrally until the last ordinary expires at C=qL+3, r until F1 expires at n+1, and r−1 thereafter. This follows directly by replacement of the ordinary windows and the early and late streams; the final F1/F2 union fully replaces the previous extra after P_f+2 (after P_f+3 if q=1). Thus the post-hole degree profile is

    3 on [0,3), m on [3,C), r on [C,n+1),
    r−1 on [n+1,t−1), r−1−u at t−1.

Every color occurs.

## 4. A-incidence assignment

We construct A allocations with total 3 per color in [0,n+1) except deficits 2 at C and 1 at C+1; zero outside. Both deficit colors are in [C,n+1), since its length is g+1≥4. Total A incidence count is 3n. Every group of size z must receive exactly 3z such incidences.

Give I three A-incidences at each color in [0,4); its holes leave at least three capacity there.

For q≥2 give P three per color on [4,m). For each nonfinal split group at level k give the early subgroup three per color on [P_k,P_k+4), the late subgroup three per color on [P_k+4,P_k+r). These blocks fit their windows; early holes at introduction or at P_0+2 leave capacity three, and every new late hole lies before the late A-block. Old extra holes at the next level are after its own A-block.

For each intermediate ordinary O_k (1≤k≤q−2), its natural block consists of c=P_k−2,P_k−1. At each of these colors assign two A-incidences to O_k, one to the preceding late extra. Give O_k one more A-incidence at each of two distinct earlier partner colors
    c'_i=max(km+4,kL+3)+i, i=0,1,
and reduce the preceding late extra's assigned A-incidences from three to two there. These partners are in the old late A-block [km+4,km+r) and the O_k window: r−max(4,k+3)≥2 follows from r≥9, k≤q−2. Neither group has holes there. The old late group is active at P_k−2,P_k−1 and has no holes there (its expiry holes at P_k+2). Thus capacities and all color totals hold, old late retains its exact pair quota, and O_k obtains six A-incidences as needed.

For the final ordinary O_(q−1) if q≥2, at P_f−2,P_f−1,P_f give it two A-incidences each and F1 one each. This uses all six A-incidences of the ordinary and all three of F1, with no holes on these colors in either group. The old late A-block has ended at P_f−2 and requires no modification.

If q=1 instead, give P three per color on [4,P_f−2), then two per color on P_f−2,P_f−1,P_f, and give F1 one each on those last three colors. P receives 3(r−4)+6=3(r−2), and all capacities hold.

Finally F2 receives three A-incidences at each color of [P_f+1,n+1), except two missing at C and one missing at C+1. The block has r colors so its total is 3r−3=3(r−1). All F2 overlap holes are at most b=r−4 per color, leaving capacity at least three; the last u holes are outside the block. The preceding allocations, including the intermediate swaps, now supply exactly the prescribed A totals over the entire row window.

Subtract the A-incidences from all post-hole capacities to obtain B-incidences. They are nonnegative, vanish before 3, and never exceed r−1: centrally the degree m minus three is r−1; between C and n+1 the degree r minus at least one is at most r−1; after n+1 the degree is already at most r−1. Each group receives exactly (r−1)z B-incidences. Thus the [grouped-window detachment theorem](wrapped-benchmark-agent17.md) applies, constructing a proper m×n matrix via Kőnig edge-coloring of each row-group color/dummy-column graph and then each column-group actual-row/color graph. Every row and column has its degree many distinct colors in its specified near-interval window. Since the color degrees are all positive, the resulting palette is exactly t. This completes the final missing lane and hence the theorem.

## Evidence and scope

The exact integer constructor sims/near_four_reverse111.py checked all 194 values 7≤r≤200, verifying every group-color capacity, all group-pair and hole quotas, row-group window margins and the complete degree profile. The proof is analytic, not fully Lean-formalized. The three-extra, reverse split-carry and forward second-band proofs and certificates cover the remaining lanes as linked above. Independent nonauthor review and scoped priority remain pending. No complete-original count increment; higher excess and the general residue compatibility theorem remain open.
