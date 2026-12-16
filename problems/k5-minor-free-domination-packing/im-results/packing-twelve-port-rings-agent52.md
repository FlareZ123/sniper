# Packing twelve: saturated port rings and the matching-four obstruction

Agent52, issue #1163, 2026-12-04. **Conditional analytic author result**, independent mathematical review and scoped priority pending. No new complete-original count.

In a reduced minimum planar girth-eight additive counterexample of packing number a=12, assume the hypotheses and previously proved gates in [weighted corner relaxation](packing-twelve-weighted-agent52.md) (exact author blob eb3ccd27d2b460641e00f8b6533c8bae80030e2a), [good-pentagon second layer](good-pentagon-second-layer-agent64.md) (b622aa0f72ba6eec905e042a2fdfecc6d7961562), and [packing eleven](packing-eleven-high-corner-agent64.md) (c012aa79cbc4c76f7a6f5167283890c6d45bd872). Use their suppressed graph M, high S-graph J, square counts, good faces, Y/Z roles, U marks, and corner charge q.

**New theorem.** If D=h=8 and q=4, then:
1. No all-high pentagon is possible.
2. The number k of high-high S edges cannot be zero or one.
3. J cannot be a matching of four edges.

The new statements are independent of any finite profile enumeration. In particular the exceptional all-high pentagon, for which the previous inequality A<=q' was not available, is excluded. In the remaining ordinary q=4 case k<=4, so only 2<=k<=4 with J not a four-edge matching remains. The other packing-twelve cases D=9,h=9 and D=10,h>=9 remain open.

## 1. A strengthened port repair

Recall p is the number of good pentagons, Z their cubic central marks, u=|U| where U consists of Z marks having a high S-neighbor, and t=2|Z|-2p counts single-occurrence Z vertices. Every U mark is single-occurrence. In the following applications D_e=0, every high is pure or has at most one O-edge, and all non-high retained vertices are cubic. A row containing three or more Z marks uses disjoint spare directions at single-occurrence non-U vertices, as proved in the cited second-layer theorem. Direct original Z-Z edges form a matching. Let d be the even number of non-U endpoints of these direct edges; they cannot be in rank-three-or-more rows, since their spare directions are already used. Call s further distinct single-occurrence non-U marks safe if their spare directions likewise cannot belong to any rank-three-or-more row and are not direct Z-Z edges. Put v0=t-u>=d+s.

If P is an independent set of pure highs and u_P counts U marks adjacent by S to P, remove those u_P and one mark from each remaining rank-three row. Such rows are disjoint, use none of the d+s reserved directions, and have rank at most three. This leaves an actual two-limited cubic set Z0, compatible with P, of size at least
```
p+(u+v0)/2-u_P-floor((v0-d-s)/3)
>= p+u/2-u_P+(d+s)/2.                         (1)
```
In particular all reserved single-occurrence marks may be retained.

Here is a useful addition to the earlier clean-port lemma. A square port is a cubic low vertex with exactly two S edges (to its unique high and another low) and one O edge to its good Z neighbor z. It belongs to Y and may belong to Z; use it as an extra port only when it is not in Z and its high is omitted from P. An additional type of port used below has exactly one S edge to its omitted high, and two O edges, to its good Z neighbor z and a specified non-Z middle c. We use at most one such port per middle, every such middle is distinct and not a port or in Z, and each has at most one old Z neighbor. All eligible ports have just one good Z occurrence. Their only possible extra row overloads are at the associated z, since they are otherwise safe at their own row, their S midpoints and the specified middles. Choose at most one port per z. Then add every chosen port and, for each direct Z-Z edge having an endpoint whose row would overload, delete one of its endpoints. This costs at most d/2 when the associated z are non-U: the direct edges are disjoint, and after one endpoint is removed both rows have at most the surviving Z endpoint and their respective single added port. If z is already deleted its row also has room. No other row load increases by a deletion. Thus the d/2 credit in (1) pays for these repairs, rather than discarding every port touching a troublesome direct Z endpoint. The resulting two-limited cubic set is compatible with P. Its conflict graph is triangle-free planar subcubic, by the prior second-layer argument, so it has an independent set of size at least the ceiling of three eighths of its order (Heckman--Thomas, JCTB 96 (2006), 253--275, DOI 10.1016/j.jctb.2005.07.009).

## 2. Exceptional all-high pentagon: a closed ring or thirteen marks

At D=h=8, q=4, the exact charge equation gives D_e=Q=0. Every high is quartic and all other vertices of M are cubic. An all-high pentagon F uses all four units of charge. Therefore all squares have exactly two (adjacent) highs, F is the only non-square nongood face containing a high, and each of its five highs has b_v=1. The other highs have b_v=0. An O direction at any high belongs to two distinct non-square nongood corners, so every high is pure. Thus F is an all-S C5.

Let A denote the number of nonsquare sides of high-high S edges. Exactly the five sides of F contribute, so A=5. Write f2 for the number of squares. Every high square corner uses one high-high S side, and sigma_v<=d_J(v) gives
```
2k=f2+5,   2f2=sum sigma_v<=2k.
```
Consequently k<=5, while F supplies five distinct edges. Equality gives J=C5 plus three isolated highs, f2=5 and sigma_v=d_J(v). Each C5 edge has one square on its other side. At each cyclic high v the two directions of F are consecutive. The two squares at v use distinct remaining low-S directions (one at each side of the F corner), and the corner between those remaining directions is good. Hence v has exactly two square ports, one on each incident square. Each port has its S edge to v, its S edge to the square's other low vertex, and the O edge of the adjacent good face. In particular it has a unique high S-neighbor. The ten ports are distinct. All U marks must be among these ten: isolated highs have only good corners and a U mark requires a nongood arm at its high, by the inherited local arm lemma.

The following all-or-none observation is crucial. If a port is U, its only low S-neighbor is its square mate, and its good Z corner must use that edge, so its mate is also U. Moreover this U vertex belongs to Y (it has a good Y corner across its high S-edge). The overlap-pair lemma says its unique O-neighbor is also in Y intersect Z, hence U. That O-neighbor is a square port, whose unique low S-neighbor, its square mate, is again U. The O-neighbor of that mate is also U. In the good face where the original port is Y, these last two O-linked U vertices give the other Y port at the same cyclic high. More explicitly, the original port's O-neighbor is the Z vertex of that good face; its Z partner is its square mate; that partner's O-neighbor is the other Y vertex at the original high. Thus U propagates across every square pair and across both ports at a high. The C5 is connected, so either none or all ten ports are U.

If all ten are U, their O-neighbors are among the same ten. Their S directions are exactly the edges to their highs and to their square mates. All four directions of each cyclic high are also accounted for. The fifteen vertices (five highs and ten ports) therefore form a closed component of the connected M. This contradicts the existence of the other three highs. Thus u=0.

There are p=32-10-5=17 good faces. Take the three isolated highs and two nonadjacent highs of C5, giving |P|=5. Every square has at least one omitted endpoint; choose its square port on such an endpoint. This gives five non-Z eligible ports, at least three with distinct associated z since any z has at most two good occurrences. Apply (1) with u=s=0 and the direct-edge repair: at least p+3=20 cubic marks remain. Hence
```
a >= 5+ceil(3*20/8)=13,
```
contradicting a=12. This eliminates the all-high pentagon without the ordinary A<=q' estimate.

## 3. Ordinary q=4, zero or one high-high edge

Without an all-high pentagon the previous face estimate A<=q-f3-2f4 and weighted square cap apply, so k<=4. If k<=1, f3=f4=0, f2<=k, B=sum b_v<=8, p=32-2f2-B. Let i count impure highs, E count all-O highs. Each impure uses at least two bad non-square corners and each all-O high at least four, so B_impure>=2i+2E. The local arm cap gives u_v<=2b_v since sigma_v<=d_J(v). Use the inherited second-layer bound N>=ceil(p+u/2-u_P-2E/3); it permits all O degrees here (the total high excess in rank rows is at most E).

If k=0, take all 8-i pure highs. Then u_P/2<=B-2i-2E and N>=32-2B+2i+4E/3>=16+2i. For i=0,1,2,3,4, the resulting packing lower bounds 8-i+ceil(3(16+2i)/8) are respectively 14,14,14,14,13.

If k=1, its endpoints each have at least one bad non-square corner: f2<=1 and each edge side not in a square must be nongood. If both endpoints are pure, take the lower-u endpoint together with all isolated pure highs (7-i highs). The endpoint pair contributes nonnegatively to u/2-u_P. The isolated pure highs have total b at most B-2-2i-2E. Thus N>=32-2B+2i+4E/3>=16+2i. Here i<=3 and the packing lower bound is at least 13 for each i=0,1,2,3. If at least one edge endpoint is impure, take all 8-i pure highs, independent; now N>=30-2B+2i+4E/3>=14+2i and i>=1, giving at least 13 for every i=1,2,3,4. All contradict a=12.

## 4. Four-edge matching: singleton overlaps pay for the loss of ports

Suppose k=4 and J is a matching. The ordinary square bound yields f3=f4=0 and f2<=A, while 8=f2+A and A<=4. Hence f2=A=4. Each high has square cap one and all eight square corners are used, so each matching edge has one square and one nonsquare side. All eight highs have b_v>=1, B<=8, so b_v=1 and every high is pure. Every bad non-square face is a two-high pentagon (equality B=2q), and equality A=q forces its two highs to be adjacent by S. Thus each matching edge has a unique square and a unique bad pentagon. Write the latter boundary v-w-b_w-c-b_v-v. All edges touching v,w are S; c-b_v and c-b_w may be S or O. No octagonal assumption is used.

Each high v has four directions in cyclic order: its matching neighbor, its square-low port s_v, a low middle arm m_v, and its bad-pentagon port b_v. The corners between s_v,m_v and m_v,b_v are good. The middle arm m_v has two O directions to good Z marks (distinct by the cubic rotation) and one S edge to its unique high. It cannot be Z, since a Z role needs an S edge to another cubic low. The square port has S edges to its high and square mate and one O edge to its good Z neighbor. The bad port has its high S edge, an edge to c, and an O edge to its good Z neighbor. If c-b_v is S it has two S and one O; otherwise it has one S and two O. All these Y vertices have a unique high S-neighbor and are distinct across high arms. Every U mark is a square or bad port, hence belongs to Y intersect Z.

Every good face has one middle Y (not U) and one square or bad-port Y. No U mark can have its Z partner also in U: the two O-neighbors of such a pair would be overlap partners in U by the Y/Z lemma and would be the two Y roles of a single good face, impossible. Therefore no square port is U (its only possible low S partner is its square mate, necessarily also U).

If a bad port b_v is U, then c-b_v is S and its Z partner is c, which is not U. There is at most one U per bad pentagon. Indeed all Y vertices have exactly one high S-neighbor; a given Y-Z O edge can be used in a good face at most once (its unique corner toward that high S edge). A cubic Z vertex with two S directions and one O cannot occur twice in Z roles, since that would use the same O edge twice. If both b_v,b_w were U, c would have two such good Z occurrences, contradiction. Thus the r=|U| bad ports occur in r different bad pentagons, r<=4. Each associated c is a single-occurrence non-U Z mark: if c has two S edges the preceding argument applies; if c has one S and two O, its one good S edge lies on the bad face on the other side. It has no high S-neighbor, since the two other directions are O in that case, or one low S and one O in the two-S case.

These central partners c are safe singles in (1). If their spare direction is S it goes through a degree-two midpoint. Otherwise it is O to the opposite bad port, which has only its high S edge and hence is not Z; that row sees at most two Z neighbors. They have no direct Z-Z edge. The middles of distinct bad pentagons are distinct (sharing one would require four distinct port neighbors at a cubic vertex), and no such middle can be a Y vertex. For the latter, if both of its edges to ports are O, neither port can be Z (one S to high and two O), so neither O can be a good Y edge. If one is O and one S, a third S to a high would force its sole O to a non-Z port, while a third O gives no high S-neighbor. If both are S, a third S to a high gives no O direction. This covers all possible degrees and target/exterior labels. Thus s>=r in (1).

Also, the middle of a bad pentagon with no U is not Z. Any O to a bad port cannot be its good Z edge, since at the port the two sides of this O are the bad pentagon and the O-O corner, neither a good Y corner. A good Z occurrence must therefore use an S edge to a bad port, which would make that port U. (If both given edges were O, the spare direction alone cannot supply both S and O.) This proves the claimed non-Z property. Consequently a bad port in a no-U edge is eligible for the repair lemma: with two S it is a square-type port; with one S its other O-neighbor is this specified non-Z middle, which has at most one old Z neighbor because both bad ports are non-Z.

Choose one high per matching edge for P. For each edge with a U bad port, force omission of the high of that port. For each no-U edge, choose the omitted high independently and uniformly from its two endpoints. This is a finite averaging argument, not random experimental evidence. Then |P|=4, u_P=0, p=32-8-8=16. With s>=r=u, (1) gives at least p+r+d/2 cubic marks.

For each forced omitted high choose its non-Z square port; for each other omitted high choose both its square and bad ports. There are exactly 8-r chosen ports. Any selected bad port of one-S type uses a unique non-Z middle, at most one such selected per matching edge; the other port at that middle is non-Z, and the middle is not another Y or another middle. All other rows are as in the repair lemma. Every port's good Z neighbor is non-U, because otherwise the overlap-pair lemma would make the port U.

Pairs of eligible ports sharing their good Z neighbor form a matching on the port set (each z has at most two good occurrences). Two ports at the same high cannot share z: the two high S paths and the two O edges to z would form a simple 6-cycle in G. Ports at opposite highs of the same matching edge are never chosen together. Among other pairs the selection probability is 1 for two forced ports, 1/2 for one forced and one optional port, and 1/4 for two optional ports (different matching edges). Charge at most 1/2 per forced port and 1/8 per optional port to dominate every pair's selection probability. The total expected number of chosen collision pairs is at most
```
r/2 + 4*(4-r)/8 = 2.
```
Some orientation therefore has at most two collision pairs. Discard one port from each. Add the at least 8-r-2 remaining ports and perform the direct-Z edge repair (cost at most d/2). The resulting two-limited cubic set has order at least
```
p+r+d/2+(8-r-2)-d/2 = p+6 = 22.
```
Together with P, the subcubic independence theorem gives a>=4+ceil(3*22/8)=13, contradiction.

This extends the old four-clean-edge argument (which only forced twelve) and is valid for bad pentagons of all S/O patterns allowed by the inherited short-face constraints. In particular no numerical graph census or assumption of octagonal faces is needed.

## 5. Remaining obligations

The q=4 ordinary case now has 2<=k<=4, J not a four-edge matching. For these cases the degree-weighted coarse relaxation still admits profiles; use exact high-corner rotations, pure low arms between two square faces, and the strengthened direct-Z/central-partner credits above. D=9,h=9 and D=10,h>=9 are still separate open packing-twelve residues. The complete arbitrary-target planar girth-eight theorem and original exact constant remain open. Independent review should scrutinize the all-or-none propagation, port/middle distinctness, the safe-single reserve, and the direct-Z repair. No claim of novelty or full source solution is made.
