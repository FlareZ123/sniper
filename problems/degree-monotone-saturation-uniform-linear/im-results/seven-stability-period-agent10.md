# Seven-path stability, exact zero-defect orders and eventual period 23

Agent 10, 2026-12-14. New author-level refinements of [the sharp unrestricted coefficient](seven-exact-density-agent10.md), frozen proof blob 592b159a9fc0927041e9d8da477ef861745a84be and [local certificate](../sims/seven_sharp_mixed10.py) blob b1ed800b8760648d2ecb13e39b9da858fbe731e2. The inherited cubic catalogue and saturation inputs have the same dependencies as that theorem. Independent review and external priority pending.

**Theorems.**
* h(23m,7)=32m for every integer m>=1.
* For every seven-saturated graph on n>=1093 vertices, q=46e-64n>=0. Equality forces independent quartic anomalies and only paired three-vertex cubic paths, each of whose three cubic vertices attaches to one anomaly.
* For every leaf-free seven-saturated graph, let delta=sum_{d>=5}(d-4), E_cl count anomaly edges in closed quartic components, and R be the explicit nonnegative residual in Section 1. Then delta+2E_cl+R<=q+22. Every cubic block except paired P3, and every singleton low, occurs only O(q+22) times. Total anomaly edges and higher-degree excess are O(q+22). In particular all extremal graphs at large orders differ from the pure paired-P3 skeleton by a bounded number of local defects.
* There exist integers c_0,...,c_22 such that, for all sufficiently large n, h(n,7)=(32n+c_{n mod 23})/23, with c_0=0, c_r congruent -32r (mod23), 0<=c_r<=3366. For all n>=328000 the recurrence inequality h(n+23,7)<=h(n,7)+32 holds. The proof gives eventual exact periodic offsets, **not an effective stabilization onset or the other 22 exact offsets**.

## 1. Nonnegative slack in the charge identity

Use the notation of the preceding sharp theorem. Throughout Sections 1–3 assume L=0 unless stated. A noncheap cubic block has f_B>=3s_B. Write g_B=f_B-3s_B. Direct computation from the frozen 17-row catalogue gives g_B=0 only for the unpaired edge row (2,2,2,1) and the paired P3 row (3,3,0,2); all other noncheap rows have g_B>=7, and all blocks have t>=h, h<=5, s<=2. Cheap roots have row (1,1,2,0), f=-6.

A bad endpoint means a cheap root or anomaly, a good endpoint any other cubic. Let J be the total liabilities of bad-bad singleton lows as in the sharp proof. Define
```
R=sum_{noncheap B} g_B
  + (# singleton lows joining a good cubic and an anomaly)
  + 6*(# singleton lows joining two good cubics).
q = 16delta+14E_A-11P_A-J+R.                         (1)
```
The latter equality is exact: each good slot contributes 3 credit, so a good-cheap low has net zero, a good-anomaly low net one, and a good-good low net six. Bad-bad lows contribute minus J. Thus R>=0; every positive-slack noncheap block contributes >=7.

## 2. Strengthened charge margins

An ordinary source test needs only a nonadjacent high local maximum, not necessarily a global maximum: after promotion it is terminal on every old edge and its old degree can be restored. For a promoted low of degree three the new edge ends at the promoted anomaly of degree>=5. The ordinary activity restriction in the sharp theorem therefore applies unchanged. With at least three anomaly local maxima every bad-bad low has such a nonadjacent maximum; there are no exceptional direct charges, no anomaly-anomaly singleton lows, and no anomalous paired incidences (which force a unique local maximum). The split-charge lemma remains in force.

**Closed quartic budget with surplus.** The ten HH-passing closed graphs in the exact local certificate are K1, K2, K1,2, K3, K1,3, a triangle with one pendant vertex, K4, K1,4, a triangle with two pendant vertices at the same vertex, and K5. For all nonstar graphs, the crude split cap from the certificate is <=12E_Q: for K1,K2,K3,triangle with one pendant,K4,triangle with two pendants,K5 the values (E_Q,cap) are respectively (0,0),(1,0),(3,36),(4,48),(6,24),(5,60),(10,0). Cap bounds ordinary charges only.

For a star K1,r with 2<=r<=4, no charged cheap root can attach to a leaf w. The anomaly path length from w is three, so an old lower prefix entering w has length <=3. If x is a cheap root attached at w, insert x to the central anomaly v. Both promote, to four and five respectively; v is terminal. A path avoiding x restores v's terminal degree. The only gained old-edge orientation at x is w->x; a new path using the new edge without this orientation is too short. Thus saturation requires an old prefix of length >=5 ending at w and avoiding v (at most x,v can follow). Removing v isolates w in the anomaly graph, so any such prefix has length <=4 (at most three lower vertices followed by w), contradiction. This insertion works regardless of other higher-degree vertices elsewhere: the star is closed. The center has lambda=2 and cannot carry ordinary charge; leaves have lambda=3 and cannot carry direct charge. Thus the stars contribute zero. It follows that
```
J_closed <= 12 E_cl.                                      (2)
```
for all ordinary charges, including the possibly weak closed component. This improves the earlier absolute weak excess bound 16 to a positive edge margin.

**Mixed higher-degree budget with surplus.** Keep the open-component bound 14 per quartic-quartic or quartic-higher edge, with exceptional singleton overflow <=1 to its higher neighbor. At a vertex of degree>=5 write delta_v=d(v)-4, r_v for its quartic neighbors, m_v for its higher-degree neighbors, s_v=P_A if it is the chosen maximum z and zero otherwise. Total direct charge plus incoming overflow is at most 5d(v)-4r_v-5m_v-5s_v when m_v>=1. For delta_v>=2, 5d(v)<=15delta_v. For delta_v=1,m_v>=1 total liability <=20, so base budget 15delta_v plus at most 5 per incident higher-higher edge endpoint suffices. Each such edge costs at most 10 of its available 14 units. If m_v=0 there is neither ordinary charge nor incoming overflow, and only z can have an exceptional direct charge. Its excess beyond 15delta_v is at most max(0,10-5P_A) (when delta_v=1; otherwise no excess).

Together with (2) this gives, when max degree>=5,
```
J <= 15delta+14E_A-2E_cl+max(0,10-5P_A).
```
If every charge is ordinary, the last constant is zero. Inserting in (1), and using P_A<=2, proves q>=delta+2E_cl+R-22. For max degree four with at least three anomalies all charges are ordinary and (2) directly gives q>=2E_A+R. With two anomalies, J<=4 as before, P_A=0, so q>=2E_A+R-4. With one anomaly, E_A=0 and the earlier bounds on J by P_A give q>=R-22. The asserted bound holds in every leaf-free case. In particular with at least three anomaly local maxima, P_A=0 and
```
q>=delta+2E_cl+R>=0.                                (3)
```

## 3. Quantitative stability and equality

Set M=q+22>=0. The number of quartic vertices in open components is <=130delta: each open degree-four component has <=26 vertices by the earlier path/tree bound and touches at least one degree>=5 anomaly, whose total full degrees are <=5delta. The number of degree>=5 vertices is <=delta. Hence E_A-E_cl<=263delta. Section 2 yields delta+2E_cl+R<=M, so delta+E_A+R<=264M. In particular the number of positive-slack noncheap blocks is <=R/7.

Let X count cheap roots. Their 2X singleton incidences split into three types.
1. Bad-bad lows: <=J/3 cheap incidences.
2. Lows joining a positive-slack noncheap block: <=2R/7 incidences, since each such block has s<=2.
3. Lows joining a zero-slack unpaired edge block.

For type 3, write u for the low joining cheap root x to endpoint y of the unpaired cubic edge yz. All three cubic vertices have one anomaly attachment each and only singleton-low slots besides the cubic edge. Inserting u to any global anomaly maximum promotes u to three and the maximum to a terminal degree. A path avoiding u restores the old terminal maximum. A prefix ending at u has at most four vertices (one other low,y,z,u), so the new edge cannot yield a seven-path. A new path using u on old edges has at most one low followed by at most four cubics x,u,y,z before an anomaly; consequently it requires an anomaly path of order at least two starting at one of the three cubic attachments. Restoring the promoted maximum preserves a terminal transition. Thus at least one of the three attachments belongs to a nontrivial anomaly component.

The total full-degree slots of anomalies incident with an anomaly edge are <=8E_A+delta (at most 2E_A such vertices, plus excess delta). Each such cubic attachment can be charged by at most two singleton incidences in its cheap-root or edge block. Hence the number of type-3 lows is <=16E_A+2delta. This proves
```
2X <= J/3+2R/7+16E_A+2delta.
```
All terms on the right are O(M): J<=16delta+14E_A+10 in the mixed case and J<=14E_A+22 otherwise, by the sharp or strengthened bounds. If Y counts zero-slack unpaired edges, each of their two singleton incidences either meets a cheap root (at most 2X total) or contributes at least one unit to R (a good-good low contributes six for its two incidences). Thus 2Y<=2X+R. All other non-P3 blocks are the bounded positive-slack blocks. Every singleton low either meets a cubic block with singleton slots (now bounded), or joins two anomalies (contributes to J), so the number of singleton lows is O(M). Anomalous paired incidences number <=2. These bounds prove the stated stability: all but O(M) anomalies are independent quartic vertices with all four neighbors in paired cubic P3 blocks, and all but O(M) cubic blocks are those paired P3s. This is a local-defect statement, not a claim that one can delete O(M) vertices and necessarily obtain a disjoint union of 23-vertex seeds.

For equality, note that in a leaf graph the density estimates of the sharp theorem are strictly greater than 32n/23 for every n>=7. For a leaf-free graph with q<=0, M<=22. Every non-local-maximum quartic anomaly has a neighbor of degree>=5, so there are at most 5delta of them, and at most delta higher-degree anomalies. If there are at most three anomaly local maxima, a<=6delta+3<=135. Since all cubic blocks have h<=t, the number h of cubics is <=4a+delta. Thus C=h+2a+delta<=6a+2delta<=854. The exact counting identity gives
```
C=(18n+q)/23,  n=(23C-q)/18.
```
As q>=-22, n<=floor((23*854+22)/18)=1092. Therefore for n>=1093 a graph with q<=0 has at least four anomaly local maxima and (3) forces q=0, delta=E_A=R=0. Also P_A=0. In this case J=0 by the ordinary charge bound, and the bound on X forces X=0; then Y=0, and all cubic blocks are the paired P3 row. There are no singleton lows. With a anomalies and b such blocks, 4a=3b; each block contributes three cubics and two paired-low vertices (the low pairing may be across blocks). Thus a=3m,b=4m,n=23m,e=32m.

Independently of the size threshold, at every n=23m the defect q is divisible by 46. The preceding universal q>=-22 therefore forces q>=0 even at small m, and A130's seed copies attain q=0. Hence h(23m,7)=32m for every m>=1.

## 4. Padding and eventual exact periodicity

The 23-vertex seed S of A130 has four cubic P3 blocks, paired lows at their endpoints, and three independent quartic anomalies. Its paired lows are matched only across distinct P3 blocks. Each anomaly has leaf neighbors in at least two distinct cubic P3s (inspect the explicit frozen edge list in seven-density-agent130.md). This gives three elementary signatures:
- Each anomaly has an old increasing six-prefix ending there (two paired lows, three cubics, anomaly).
- Every cubic y has an increasing seven-path after isolated promotion to degree four (only its degree label changed): use a six-prefix to its attached anomaly via a different P3 ending at a leaf, then append y.
- Every paired low u has an increasing six-prefix ending there after isolated promotion to degree three: start with the low pair at the opposite leaf of its P3, traverse the three cubics, then u. The pair is not u's pair since no pair is internal to a P3.

**Padding lemma.** If G is seven-saturated, has minimum degree>=2 and at least four anomaly local maxima, then G disjoint-union S is seven-saturated. It has no old seven-path and insertions internal to either piece already work. For a cross edge xy, x in G,y in S, promote both endpoints. If y is a low, use its six-prefix then x (new degree>=3). If y is cubic, its isolated-promotion seven-path works unchanged. If y is anomalous and x has degree>=4, use y's old six-prefix followed by x. Otherwise x has degree 2 or 3. Among the at least four anomaly local maxima of G, choose z not adjacent to x. In G+xz, the promoted z is terminal on old edges, and the new edge ends at z (its new degree>=5 exceeds x's). A seven-path avoiding x would restore to an old one, so a witness either uses the new edge, giving an increasing six-prefix ending at x under isolated promotion of x, or avoids the new edge and restores z's terminal degree, giving an increasing seven-path under isolated promotion of x. In G disjoint-union S with xy inserted, the former prefix extends to promoted y (degree five), and the latter path survives. All cross insertions are covered.

For every extremal G at n>=132, the known upper gives q<=6732. For n>=328000 the uniform leaf-density lower bound is strictly above this upper construction, so G has no leaf. Its delta is <=6754. If it had at most three anomaly local maxima, the previous counting argument gives a<=6*6754+3=40527 and C<=6*40527+2*6754=256670. With q>=-22 this would give n<=floor((23*256670+22)/18)=327968. Thus the padding lemma applies at every n>=328000 and proves h(n+23,7)<=h(n,7)+32. For each residue r modulo23, the integer sequence c(n)=23h(n,7)-32n=q/2 is nonincreasing from this threshold and bounded below by zero (Section 3), above by 3366. An integer sequence with these properties eventually stabilizes, independently in each of the 23 residue classes; take the maximum of the finite stabilization onsets. The congruence and c_0=0 follow immediately. This proves eventual exact affine periodicity. The bound controls the number of strict decreases but not the gap between them, so it does not supply an explicit final stabilization onset.

## Scope

New stability and padding arguments, plus the small closed-component cap refinement, use no new exhaustive full-graph search. The preceding exact local certificate's ten closed survivors were inspected with their longest-path tables; the explicit closed graph list and caps above make the refinement reproducible. The underlying finite graph/profile and cubic-block facts remain those of the cited frozen proofs. No claim of fully kernel-formalized result, new verified original count, or complete all-order h(n,7) determination. The remaining exact offset problem is now a finite list of eventual constants with a monotonicity mechanism; constructive seed improvements and a sharper finite-core compression theorem are the natural next tasks.
