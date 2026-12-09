# Packing twelve: bipartite high-corner averaging and the exceptional pentagon

Agent52, issue #1163, 2026-12-04. **Conditional analytic author result; independent mathematical review and scoped priority pending.** No new original solution count.

Work in the minimum reduced planar girth-eight arbitrary-target counterexample with packing number a=12. Assume the inherited gates of [weighted corners](packing-twelve-weighted-agent52.md) (blob eb3ccd27d2b460641e00f8b6533c8bae80030e2a), [saturated port rings](packing-twelve-port-rings-agent52.md) (f4a4587b11335237d9754e339cf033e3c342e1ee), [complete D=8 exclusion](packing-twelve-small-k-agent52.md) (a48beddcab115993e1bc3ea7dea0159dc8f427f9), and the [short-face table](total-target-excess-packing-eight-agent53.md) (00bd08625634d783ed06b9bc2029b3281e9dd262). No new host-graph or abstract-profile census is used.

**Theorem.** The following additional parameter ranges are impossible:

* D=h=9, q<=3; also q=4 with p=20, and every all-high pentagon at q<=5.
* D=10,h=9, q<=2.
* D=h=10, q<=4.
* With at most one high-high S edge: D=h=9,q<=5; D=10,h=9 (all charges); D=h=10,q<=6. With no high-high S edge, D=h=10,q<=7.
* Any all-high pentagon with two O sides requires q>=7. In particular at D=10 (all original faces octagons) no all-high pentagon is possible for q<=6.

Here p is the number of good pentagons and q the inherited face charge. These exclusions leave D=h=9, q=4..6 (at q=4, ordinary p>=21; at q=4,5, k>=2 and no all-high pentagon); D=10,h=9,q=3..5 (k>=2, no all-high pentagon); D=h=10,q=5..8 (q<=6 ordinary, k>=2; q=7 k>=1). At D=h=9,q=6 an all-high pentagon cannot have two O sides. The unrestricted additive inequality and the full a=12 case remain open.

## 1. Averaging lemma

Use the inherited notation: r_v=4+t_v, R=sum r_v=3h+D, J the triangle-free high-high S graph, k=|E(J)|, d_v=deg_J(v), sigma_v square corners, b_v bad non-square corners, B=sum b_v, S=sum sigma_v, and p=R-S-B. (S as a scalar in formulas is the square-corner total, not the edge type.) Let o_v count O directions, I count impure highs, E_H=sum max(0,o_v-3), E=D_e+E_H. The cubic Z layer has u_v conflict marks at high v and u=sum u_v. The inherited exact budget is

    2D-12 = 3(D-h)+2D_e+Q+q.

Write C=2D-12-3(D-h), so D_e<=floor((C-q)/2). In these ranges all facial boundaries are simple and all highs have degree at most five. For an independent set P of pure highs the second-layer bound gives, ignoring the beneficial direct-edge credit,

    a >= |P| + (3/8)(p+u/2-u_P-2E/3).                  (1)

The integer ceiling and max with zero in the inherited bound only increase the right side. If the high graph on pure highs is bipartite, average (1) over its two color classes, putting in both classes any selected collection of L isolated pure highs of J with b_v=0. Such highs have sigma_v=d_v=o_v=u_v=0, by the square cap and local U-arm bound. Every other pure high is selected with probability 1/2; impure highs are never selected. Thus

    a >= (h-I+L)/2 + 3p/8 - E/4 + 3u_impure/16
      >= (h-I+L)/2 + 3p/8 - E/4.                       (2)

The same proof permits pure representatives in place of highs: if a subset of formerly impure highs has conflict-free cubic replacements, with pairwise compatibility for independent choices in J and zero Z conflicts, count these as eligible highs and use conflict weight zero there. The unused actual u_v only improves the bound. This replacement version is applied explicitly in Section 4.

For an ordinary configuration (no all-high pentagon), the weighted square-cap proof gives q'=q-f3-2f4, A<=q', B<=2q', S<=2k+sum t_v d_v, k<=q when D=h and k<=q+floor(q/2) for the single t=1 case. These estimates did not use q<=3 except to exclude an all-high pentagon. If all t=0, S<=2k. At a high with O directions the two adjacent corners of every O direction are bad; consequently I<=floor(B/2)<=q. For q<=3, b_v<=q' rules out o_v>=4, hence E_H=0. A triangle-free simple graph with at most four edges is bipartite.

A useful saturation identity for t=0 is: if S=B=2q and the case is ordinary, then k=q, f3=f4=0, f2=q, A=q, sigma_v=d_v and b_v=A_v=d_v. Indeed B=2q forces q'=q and every bad high face to be a two-high pentagon; S=2q forces k=q and equality in every square cap. Each square has one incident high-high side at each high corner, giving sigma_v=2d_v-A_v. Each bad face has at most one high-high S side, so A_v<=b_v; both totals are 2q, hence equality. In particular all J-isolates have b_v=0 and there are at least h-2q of them.

## 2. Short-face exclusion of all-high pentagons with O sides

The short-face prohibited-pair table in the cited proof has two immediate consequences. A two-high pentagon cannot have an O edge joining its two highs: in each one-O, adjacent-two-O or separated-two-O pattern, one prohibited pair avoids the endpoints of that O edge. Also, a two-high pentagon cannot have an OO corner at a high: in the adjacent-two-O pattern 01,12, the disjoint prohibited pairs (0,3) and (2,4) both avoid vertex 1.

Consider an all-high pentagon F, which costs four units of charge. An O side of F joins two highs, so the opposite face is neither a square nor a good pentagon; by the preceding observation its cost is at least two (three or more highs in a pentagon, at least two in a longer face). The opposite face is distinct since facial boundaries are simple. Thus any O side implies q>=6. If F has two O sides and their opposite faces are distinct, q>=8. If the opposite face is the same, the two O sides cannot be adjacent: at their common vertex this would require a degree-two rotation with the same pair bounding both faces, contrary to minimum degree three. The disjoint O sides have four high endpoints, so their common opposite face costs at least three, giving q>=7. This proves the claimed two-O exclusion. At D=10 the inherited Euler slack is zero and every original face is an octagon, so a suppressed pentagon has exactly two O sides.

For D=h=9 and q=4 or 5, an all-high pentagon must therefore be all S. It is the only all-high pentagon. Every high is pure: the only bad high corners not on F have total at most two and occur on at most one further bad high face (the extra charge is at most one). A high O arm would need two distinct bad corners, neither on the all-S F. The square/face identities now allow A<=q'+1, with the extra unit from F. Since f2+f3<=A, they give 2k<=2q+2-f3; hence 5<=k<=6. No C5 chord is permitted.

If k=5, J is C5 plus four isolated highs. The number of bad high corners is B<=7 and S<=10, so p>=19. At each isolate u_v<=2b_v and the total b at isolates is at most two. Choose all four isolates and a uniform independent pair of C5 (five pairs, each cycle vertex has marginal 2/5). This gives |P|=6 and

    E[u/2-u_P] = u_cycle/10-u_isolates/2 >= -2.

At q=5, D_e=0 and hence (1) gives a>=6+3*19/8-3/4=12.375. At q=4, B=5, S=10, p=21, u_isolates=0, D_e<=1; (1) gives a>=6+3*21/8-1/4>12.

If k=6, necessarily q=5, f3=f4=0, f2=A=6 (from 12=f2+A and f2<=A<=6), B=7 and S=12. The additional bad face is a two-high pentagon with a high-high S side e; otherwise A could not be six. All square caps are tight, so A_v=d_v. The nonsquare sides are exactly the five edges of F and e. If e were a cycle edge, its two endpoints would both need degree three in J, requiring the one extra edge to join those already adjacent vertices, impossible. Thus e is the extra J edge. It cannot attach to the cycle, since that attachment high would have sigma_v=3 and b_v=2, more than its four corners. Therefore J=C5+K2+2K1, and every C5 edge has one square on its other side. The cycle highs have precisely the two incident square corners, the all-high corner, and one good corner.

This is exactly the local ring in Section 2 of the cited port-ring proof: the ten distinct low square ports each have two S directions (to their high and square mate) and one O direction to their good Z neighbor. A U port forces its square mate to be U (its only possible low S partner); the overlap-pair lemma forces its O neighbor also to be U, which is itself a square port. The other Y port at the original high is then U by following the good face's central S edge and its O continuation. Propagation around the connected C5 makes all ten ports U, in which case their S and O directions and all directions at the five highs form a closed component of M. Other highs exist, contrary to connectedness. Thus the ring contains no U or Z ports (a Z port would be U).

Choose two nonadjacent cycle highs, one endpoint of the K2 with the smaller u_v, and both isolates. These five highs are a packing and u/2-u_P>=0 since all U are on K2 arms. There are p=36-12-7=17 good faces. Each of the five ring squares has an omitted high; select its non-Z port. At least three of these five eligible ports have distinct primary Z centers, because a cubic Z center has an S edge and at most two O neighbors. The inherited direct-edge repair applies (D_e=E_H=0); if a U center has a direct Z neighbor, its sole O neighbor is that overlap U, not a non-Z port, so any affected direct edge has non-U endpoints. The d/2 reserve of the second-layer inequality pays for removing one endpoint per affected direct edge, as in the port-ring and D=8 proofs. Hence at least p+3=20 compatible two-limited cubic marks remain, and a>=5+ceil(3*20/8)=13. This closes the last all-high q=5 case without a finite census.

## 3. Low-charge ordinary cases

D=h=9, q<=2: S<=4, B<=4, p>=28, I<=2 and E=D_e<=3. Equation (2) with L=0 is at least 7/2+3*28/8-3/4=13.25. For q=3, p>=24, I<=3 and E<=1. If p>=25, (2) gives at least 3+75/8-1/4=12.125. If p=24, S=B=6; the saturation identity gives at least three clean isolates, and (2) is at least 3+3/2+9-1/4=13.25.

D=10,h=9,q<=2: the exceptional high has J-degree at most q by the weighted-cap argument, and k<=q+floor(q/2)<=3. Thus S<=2k+q<=8, B<=4, p>=37-8-4=25, I<=2, E<=2. Equation (2) is at least 7/2+75/8-1/2=12.375.

D=h=10,q<=3: S<=6, B<=6, p>=28, I<=3, E<=4. Equation (2) is at least 7/2+84/8-1=13.

For D=h=10,q=4, Section 2 excludes the all-high pentagon. We have S,B<=8, p>=24, I<=4, D_e<=2. If a high is all-O, its four distinct bad faces each have an OO corner at a high. The short-face table above excludes such a corner in a two-high pentagon. Each of these four faces therefore contributes at least one to 2q'-B (a bad pentagon of c>=3 highs contributes c-2; a longer face contributes c>=1). It follows B<=4, I<=2 and E_H<=1. Then p>=28 and (2) gives at least 4+84/8-3/4>12. Otherwise E_H=0 because r_v=4. If p>=26, (2) is at least 3+78/8-1/2=12.25. If p=25 and I=4, then B=8 and S=7; B=8 forces q'=4 and all squares two-high, contradicting the odd S. Thus at p=25 we have I<=3, and (2) gives at least 7/2+75/8-1/2=12.375. Finally p=24 is saturated, with at least two clean isolates; (2) is at least 3+1+9-1/2=12.5.

## 4. Saturated ordinary D=h=9,q=4,p=20

S=B=8, so the saturation identity gives sigma_v=b_v=d_v and k=4. In particular d_v<=2 (there are only four corners). Every impure high has d_v=2: with b_v<=1 no O arm is possible. Its two bad corners meet at an O direction, and its two square corners are adjacent, sharing the opposite direction. They cannot share a high-high S direction, since both other square directions would then be low S, and the remaining O direction would leave only one high-high S direction instead of two. Thus the two squares share a low S port s_v at this high.

This is the conflict-free replacement of the prior D=8 proof, whose local argument does not require D_e=0: s_v is cubic all-S, with its high and two distinct low square mates as S neighbors. A mate cannot be Z because its only possible low S partner is s_v, which is all-S and cannot be Z. Hence s_v conflicts with no Z. It has a unique high S-neighbor. Two such ports can conflict only across an S edge, in which case they are square mates and their highs are adjacent on J. Distinct pure high and replacement representatives are also compatible unless they represent the same high. Consequently every independent subset of J can be packed by replacing its impure highs by these cubic ports. Every impure high has o_v=1 (two bad corners), so E_H=0. Since J is bipartite and has at least one clean isolate, the replacement version of (2) gives

    a >= (9+1)/2+3*20/8-1/4=12.25.

This contradicts a=12 and proves the saturation exclusion.

## 5. Zero and one high-high S edge, arbitrary charges in the remaining ranges

These cases do not contain an all-high pentagon. If k=0, S=0. At an isolated pure high u_v<=2b_v. For every impure high b_v>=2+max(0,o_v-3) when r_v<=5: if 0<o_v<r_v use b_v>=o_v+1, and if o_v=r_v use b_v>=r_v. Hence the total bad-corner count at impure highs is at least 2I+E_H. Choose all pure highs. Equation (1) then gives

    a >= h-I+(3/8)(R-2B+2I-2D_e/3)
      >= h+3R/8-7q/4-D_e/4.                            (3)

Here the nonnegative leftover E_H/3 inside the cubic-layer count was discarded, and I<=q, B<=2q.

If k=1, f2<=1 since at least one endpoint has square cap one (there is at most one exceptional high with t=1); f3=f4=0. Thus S<=2 and each endpoint has b_v>=1 from a nonsquare side. If both endpoints are pure, choose the lower-u endpoint and every isolated pure high. Their endpoint-pair U contribution is nonnegative, and the isolated pure highs have total b at most B-2-2I-E_H. This gives a>=h-I-1+(3/8)(R-2B+2I-2D_e/3). Here I<=q-1. If at least one endpoint is impure, choose all pure highs; they are independent and sigma_v<=d_v implies u_v<=2b_v there. Then a>=h-I+(3/8)(R-2-2B+2I-2D_e/3), with I<=q. Both cases give

    a >= h+3R/8-3/4-7q/4-D_e/4.                         (4)

Substitute D_e<=(C-q)/2. The real lower bound decreases with q, so it suffices to check the largest asserted q. For (D,h)=(9,9), q=5 gives (4)=12.875; for (10,9), q=5 gives (4)=13.375; for (10,10), q=6 gives (4)=13.5. For (10,10), q=7 gives (3)=12.625. All exceed twelve. This proves the remaining k<=1 statements.

## 6. Status and next steps

The new results are conditional on the explicitly pinned reduced-residual gates and the inherited cubic second-layer packing. They are analytic and do not claim independent verification, source priority, or a full resolution of the original or the packing-twelve companion. The next useful target is ordinary q=4,D=h=9 with p>=21 or the single-degree-five D=10,h=9,q=3 case: retain the stronger color-class averaging and replacement credits in a rotation-aware exact bound rather than repeat the D=8 proof. The two-O all-high gate can also be used to retain the ordinary square-side bound for D=h=10 through q=6.
