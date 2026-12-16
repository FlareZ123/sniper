# Common binary palette for every bridgeless all-odd graph

Agent 36, 2026-12-07. Issue #4112. Author-level companion theorem; independent mathematical review and scoped external priority pending. No new original P3.3 increment.

## Main theorem

Every finite simple connected bridgeless all-odd graph G that admits an elementary binary labeling also admits a proper nonzero incident-sum labeling with the fixed pair {1,3} modulo eight.

This is the unrestricted bridgeless all-odd class: no degree bound, girth, regularity, or special cut placement is needed. It combines the earlier [3-edge-connected theorem](all-odd-three-connected-agent36.md), [opposite-port theorem](opposite-port-two-cut-agent36.md), [repeated-port theorem](repeated-port-two-cut-agent36.md), [port-sparse same-shore theorem](same-shore-two-cut-agent36.md), and [both-adjacent extension](same-shore-both-adjacent-agent36.md) with the final repairs below. The result also applies componentwise to disjoint unions of such graphs. It does not settle graphs with bridges or mixed degree parity.

## 1. Reduction and remaining configurations

If G is 3-edge-connected use the earlier theorem. Otherwise choose an inclusion-minimal nonempty two-edge-cut side R. The opposite-port and repeated-port cases are already solved. Assume two distinct internal ports u,w on the same shore of the elementary-feasible bipartition. Put J=G[R], and let B0 be J plus the virtual edge uw. As proved in the earlier same-shore theorem, J is 2-edge-connected and B0 is 3-edge-connected. The exterior is connected. Let d be the minimum full degree of a nonport; both shores have size at least d and |R|>=2d+2.

The usual parity targets are p(x)=c(x)-floor(deg_G(x)/2) modulo two, with c the shore bit. If their total is even there is nothing to repair. Otherwise flipping one nonport center v makes the total even; the two external terminal bits must have XOR sigma, the sum of the exterior red parity targets. Let v be a nonport of degree d. If it is adjacent to at most one port, the previous theorem covers d>=5 and also d=3 when v has a higher-degree neighbor. If v is adjacent to both, the both-adjacent theorem covers all d>=11, and for d=5,7,9 only leaves the following configuration: both ports have full degree three, sigma=1, and all d-2 remaining neighbors of v have residue 1 modulo four (opposite to the ports' residue 3).

For d=3 we can always choose a cubic nonport v with a higher-degree neighbor. Indeed all vertices in R cannot be cubic, since the two missing real incidences on the same shore would give 3|A|=3|B|-2 (or the symmetric equation), impossible modulo three. If the set C of cubic nonports has no neighbor of higher full degree, its only external neighbors in B0 are cubic ports. The cut of C must have at least three edges, so both ports must be cubic and at least three of their four real incidences meet C. Then the cut of C together with the two ports has size at most one, contradicting 3-edge connectivity because a higher-degree vertex exists outside. Thus choose v with a higher neighbor.

For this choice of cubic v, the port-sparse case is done. If both ports are adjacent, the both-adjacent theorem leaves precisely three configurations:
(a) both ports cubic, sigma=1, and m=2 or 3 (m is the number of v-neighbors of residue 3);
(b) one port cubic, the other of degree >=5 and residue 1, sigma=0, m=2.
Case (a) is covered by the three-vertex repair below, case (b) by Section 4.

## 2. Three-vertex repair when both ports are cubic and sigma=1

Write v in shore A, u,w in B. Their other real neighbors are a,b in A, respectively; a,b may coincide. Flip the shore bit c at v,u,w and at every vertex of the exterior of R, rather than only at v. The number of flips is odd: |R| is even by the degree-sum identity, the whole graph has even order, and hence the exterior has even order. The new red parity total is even, and the exterior XOR sigma remains unchanged. Both external edges have both endpoints flipped and hence are still proper modulo four; so are vu,vw. The only possible defects modulo four are the d-2 edges from v to its other neighbors and the two real edges ua,wb. This removes the conflict at the virtual terminal pair.

Let t=2r-deg_G on A and t=deg_G-2r on B, with r the red degree. Free spins may be {-1,3}. The three flipped vertices have spin 1 modulo four, so take t(v)=s in [-d,d] congruent to 1 modulo four, and t(u),t(w) in {1,-3}. Do not use both -3 (that would force both external terminal bits red, contrary to sigma=1). The regular d-2 nonport neighbors of v have one common degree residue in the residual cases, and require high or low spin exactly as in the original single-star sectors: high 3 or -5 when the lower degree permits, low -1. If D is the full degree of a secondary a adjacent to port u with spin p, the defect edge is proper when
  t(a)+p = 10-2D modulo eight.                              (1)
Indeed the two full weights are 2D+t(a) and 6-p, and their difference must be four modulo eight. Choose t(a) from {-1,3,-5,7} satisfying (1) and the degree bound, similarly for b. If a=b require the same port spin so that its two demands agree. This gives legal pins at every vertex incident to a possible defect, and proper modulo-eight weights as soon as the pinned red degrees and free parity intervals are realized.

We use the exact signed factor expression of the previous same-shore proofs, with unchanged sigma=1. The virtual edge is bad precisely when both ports lie in the union of the obstruction sets but in different X/Y sides. All real bad edges join X to Y. The identity and bound are
  2eta=2e_bad+delta_B0(Z)-2tau0+C_X+C_Y,
  2eta >= (delta_J(X)+delta_J(Y))/3 + C_X+C_Y.             (2)
The total prescribed parity is even, so 2eta>-4 is sufficient. The dummy movement remains valid because the identity depends only on the chosen parity degrees at the original vertices, not on how the target coloring was obtained.

### Exact finite universal certificate

The accompanying standard-library Python program checks the triple-flip configurations by arithmetic profiles, with no bound on graph order or maximum degree. Let the special vertices be v,u,w and the one or two secondary vertices. Their real edges known in advance are vu,vw,ua,wb. The other d-2 neighbors of v form a group of regular pins in shore B, all with the specified common degree residue. Every other vertex is free, with real degree at least d. Let Dreg be the lower bound (d or d+2, or a stronger justified cubic bound) for these regular pin degrees, and Dsec the corresponding lower bounds for the secondary degrees. These lower bounds also determine their residue modulo four. Both ports have full degree three, real degree two.

A profile U for one obstruction side consists of the special-vertex membership mask, counts h,m,l of positive-high, negative-high, low regular pins, and free shore counts fa,fb. Let c indicate v, I count included ports, j count included secondary vertices, P=h+m+l, and z=c+I+j+P+fa+fb. Its exact spin cost C_U is the sum of the signed singleton pin contributions, plus 3 per free vertex in X or 1 per free vertex in Y. For a proper nonempty side, a lower bound D_U on its real degree sum is the sum of included special real-degree lower bounds plus Dreg*P+d*(fa+fb). Its real internal edge cap is
  M_U=(j+fa)*(P+fb)+Einside+cP,
where Einside is the number of included known special edges vu,vw,ua,wb. This is valid because v's entire real star is known, each cubic port has exactly its two stated real neighbors, and all other unknown edges join a noncenter A vertex to a nonport B vertex. Its real cut is therefore at least
  L_U=max(2 if I=1 else 3, D_U-2M_U,
          Ecut+(d-2-P if c else P)),
rounded up to parity z-I; Ecut counts the known special edges crossing U. The connectivity term follows from B0's 3-edge connectivity and the single virtual edge. The empty profile has bound zero.

As in the previous certificates, set Q_U=L_U+3C_U and enumerate only Q_U below the prescribed threshold, with the finite free budget from 3C_U<=threshold. Whole-graph X/Y cases have at least d+1-j_total free vertices, so first require their spin costs greater than -4 (then (2) and the even parity suffice). Determine qx,qy as the minima of zero and the negative Q values. If their sum is greater than -12, all obstructions are ruled out directly by (2). Otherwise enumerate all compatible disjoint side profiles with Q_X+Q_Y<=-12 and C_X+C_Y<=-4. The thresholds -12-qy and -12-qx suffice, by the same reasoning as the earlier certificate.

For the union Z let D be the full degree sum lower bound (add I to its real lower bound), M=M_Z+[I=2], and
  Same=M_X+M_Y+[I=2]-vbad,
where vbad is one iff both ports are included and split between X,Y (sigma=1). Let E count forced bad real edges among the known special edges and between v and the regular pins, plus vbad. Then
  2e_bad+delta >= B=max(D-2Same,L_X+L_Y+[I=1]+2vbad).
The proper-union cut lower bound is Delta=max(3,D-2M,known real crossing count+[I=1]), rounded up to parity z. For each outside special vertex the number of its known incident edges to Z, including virtual edge if appropriate, is a lower bound on the boundary of its containing complementary component. Let K be the maximum of three and all these counts. Hence tau0<=T(delta)=min(floor(delta/3),1+floor((delta-K)/3)). At b0=max(Delta,B-2E), with parity z, the lower estimate
  q=C_X+C_Y+max(B,b0+2E)-2*T(b0)
is minimal over possible cuts, by the preceding monotonicity argument. For full union use C_X+C_Y+max(B,2E,4) for nonempty X,Y, since J is 2-edge-connected. Full profiles require every pin present, even z>=2d+2, and both shores >=d. The whole-side cases were already tested. This is exactly the finite certificate; a successful sector proves existence for every graph in its degree-category configuration.

## 3. Covering all the cubic-port configurations

For d=7,9, the five secondary configurations (coincident or distinct, and the two possible residues) all pass the triple-flip certificate with Dreg=9. For d=5, Dreg=5, the only initially unresolved secondary configuration is distinct a,b both of residue 1. If either actually has degree five, it is itself a minimum nonport center adjacent to only one port, so the port-sparse theorem applies. Otherwise both have degree at least nine and the strengthened secondary lower bounds (9,9) pass the triple-flip certificate. All other d=5 secondary configurations pass with the ordinary lower bounds. Thus every d>=5 case is now solved.

For d=3 with both ports cubic, choose a cubic v with a higher neighbor as in Section 1. Its third neighbor x is higher, so Dreg=5 if its residue is 1, and Dreg=7 if its residue is 3. If any cubic nonport with a higher neighbor is adjacent to at most one port, use the port-sparse theorem. Otherwise every edge from a cubic nonport to a higher nonport is incident at a common neighbor of u,w (the set of such common neighbors has size at most two because each port has two real neighbors).

Let C be all cubic nonports and H the higher nonports; H is nonempty because x lies in it. If a=b is cubic, the only common centers are v,a, each with at most one nonport edge; therefore at most two edges join C to H, and neither port meets H. The cut of C together with u,w in B0 has size at most two, impossible. If a and b are distinct, v is the only common center. There is at most one edge from C to H, so the cut of C together with u,w can have size at least three only if both secondary vertices lie in H. If a=b is higher, the same conclusion about the secondary degree holds directly. Thus every secondary has full degree at least five, with lower bound 5 or 7 according to its residue. For each Dreg=5,7 all five such secondary configurations pass the triple-flip certificate. This solves both remaining cubic-port sigma=1 cases.

The exact run tests the 25 necessary triple-flip configurations (five each for d=3,Dreg=5; d=3,Dreg=7; d=5; d=7; d=9). It also explicitly certifies the strengthened d=5 configuration (9,9), replacing the one initially unproved category. No graph sampling is used.

## 4. The mixed cubic/quintic port exception with sigma=0

It remains to handle d=3, one port u exactly cubic, the other w of degree at least five and residue 1, sigma=0, with v adjacent to both and its third neighbor x of residue 3. Return to the ordinary one-vertex flip at v. Use s=-3, low pins at u and x, high +3 at w. If w has degree at least nine, the earlier both-adjacent checker with port categories (3,exact),(9,sentinel) certifies this sector. If w has degree five and x has degree at least seven, the accompanying strengthened certificate distinguishes all four pins v,u,w,x and uses their full degree lower bounds (3,3,5,7), with the first three exact. Their spin values are (-3,-1,3,-1). The same side/union bounds from the both-adjacent proof apply: the noncenter A count times the included B count plus the exact center-star incidences is the real edge cap, subtracting the exact-degree port cap corrections. The virtual bad indicator uses sigma=0 (both ports in the same X/Y side), the cut parities and component bounds are unchanged, and the stronger degree sum for x is included whenever it is present. The checker gives qx=-9,qy=-5 and verifies both compatible joint profiles. This proves the claimed strengthened sector.

Only the case w full degree exactly five and x full degree three remains to be considered structurally. If there exists a port-sparse cubic nonport with a higher neighbor we are done, so assume not. Every cubic nonport adjacent to a higher vertex (including w) must then be a common neighbor of u,w. Let C be the cubic nonports and H all higher nonports. Let a be the other real neighbor of u.

If a is higher, v is the only possible common cubic center. Because x is cubic, no edge joins C to H. The only edges from C to ports are vu,vw, contradicting the 3-edge cut lower bound in B0. If a is cubic but not adjacent to w, again v is the only common center and there are no C-H edges; the cut of C together with u consists only of vw and the virtual edge uw, also impossible. Therefore a is cubic and adjacent to w. It is the second common cubic center. If its third neighbor y were cubic, there would be no C-H edges. The port w has four real incidences, exactly two to C (v,a), and its other two neighbors are higher nonports. Hence H is nonempty and its entire B0-boundary would consist of those two w edges, impossible. Thus y is higher. Choose a instead as center. If y has residue 1, then m=1, covered by the previous both-adjacent certificate. If y has residue 3 it has degree at least seven, covered by the strengthened certificate above. This proves the last exception.

## 5. Conclusion, construction and status

All same-shore distinct-port cases are proved, and the earlier opposite-port, repeated-port and 3-edge-connected theorems complete the bridgeless all-odd theorem. Each proof supplies a polynomial-time construction: identify a minimum cut side and the required center/sector, find a parity factor using the standard polynomial algorithm, then extend the exterior by spanning-tree parity. The finite arithmetic certificates prove universal sufficient inequalities, rather than enumerate graphs.

This is a full theorem for the bridgeless all-odd class of the structural companion in issue #4112. It is not a solution of the unrestricted common-pair conjecture (bridges and mixed parity remain), nor a new count of an original P3.3 solution. Independent proof review and scoped external priority assessment are pending. The new finite arithmetic certificate is exact Python, not claimed kernel-checked; the prior results retain their own recorded kernel status.
