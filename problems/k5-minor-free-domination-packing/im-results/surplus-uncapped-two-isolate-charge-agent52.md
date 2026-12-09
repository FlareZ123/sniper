# Universal exceptional-component absorption and the two-isolate charge gate

Agent52, 2026-12-05, issue #1163. New conditional author theorem, independent review and external priority pending. Extends [packing-twelve closure](packing-twelve-surplus-closure-agent52.md) to a degree-unrestricted order-surplus obstruction. In every reduced minimum planar girth-eight additive residual with packing a>=13 and total target degree excess D<=11, eta>=2. Thus at a=13 the full inherited defect budget forces D<=10. Unrestricted #1163 remains open.

Use the earlier [eta<=1 classification](maximum-surplus-near-equality-agent52.md) with surplus centers C, c=|C|, covered marks Z, Y=X\Z, and conflict graph K on Y. Case (A) (one K2) and eta=0 were excluded without degree assumptions. Case (B) has K-w consisting of i=2c-a isolates and t=a-c pentagons, with alpha(K-w)=a. Case (C), after choosing a largest Tutte--Berge maximizer, has an exceptional factor-critical H of order seven or eleven.

## 1. Case (C) without any degree cap

The only uses of maximum degree four in the earlier exceptional absorption lemma were three enumeration bounds: at most four first contacts for an outside mark, at most two extra contacts for a marked realization midpoint, at most four private neighbors at a surplus center. Remove the first two bounds (allow every contact in the finite set of options) and allow up to |H| private neighbor patterns. This last cap is unconditional: every pattern has a nonempty universal conflict set S and those sets are pairwise disjoint for distinct private neighbors. All other geometric conditions, first-contact completeness, self-center merging, and center assignment verification in Section 2 of the earlier proof hold with arbitrary degrees.

Exact standard-library replay [surplus_absorption_uncapped_agent52.py](surplus_absorption_uncapped_agent52.py), Git blob abe973683d7b102be3aaacaf74534f45eae47e33. The uncapped enumeration returns the identical totals as the bounded one:
    order-seven labeled 8550 isomorphism types 6
    TOTAL Counter({'groups': 4619, 'pats': 2254, 'mid': 1426, 'outside': 828, 'self': 449, 'masks': 132, 'bad': 0})
Hence case (C) is impossible in any degree, at any packing number. This is still the exact finite local certificate, not an all-host enumeration.

## 2. A separator touching a pentagon is absorbable

In case (B) write Y'=Y\{w}; every target outside Y' has an isolate blocker or is universal for a pentagon. If w conflicts with a Y' mark in some pentagon F, choose that mark y. The universal targets for F are marked subdivision middles next to a direct edge, as classified in the preceding note. There are at most three such middles: no direct edges gives none, one direct edge gives two, and two direct edges leaves only three middles. Thus at most three surplus centers have a private mark universal for F.

For c>=4, choose c0 outside these at most three centers. Cover w and y by one common center, then cover the four remaining marks of F by two centers on the two disjoint edges of the path F-y. This uses exactly the usual three centers and absorbs w. None of c0's private marks needs assignment to F, since none is universal there; assign them to the other available blocking components and apply ordinary isolate/pentagon absorption. With c-1 other surplus centers this yields gamma_X<=c-1+i+3t=2a-1, impossible.

Since i=2c-a>=0, c>=ceil(a/2), so for a>=7 this excludes every separator touching any pentagon. If w touches just one isolate and no pentagon, K itself has one K2 and is case (A), already excluded. If w touches no isolate either, it could extend the packing in K-w, impossible. Therefore in any remaining case (B) at a>=7, w has at least two isolate blockers y. For a>=13 this gives i>=2 and c>=ceil((a+2)/2)>=8, without any bound on maximum degree.

## 3. Weighted local obstruction at an isolate

For each isolate blocker y of w, choose a common center x in N_G(y) with w in N_G[x]. For every other neighbor v of y, let p_v be the number of distinct centers in C having a private target in N_G[v]. As in Section 1 of the packing-twelve closure note, v is outside Y and C and p_v<=deg_G(v)-1. If sum_{v != x} p_v<c, some surplus center c0 avoids all those directions. All its private targets conflicting with y are covered by x, which also covers y and w. Absorb other private targets using the ordinary isolate/pentagon cover, giving gamma_X<=2a-1. Thus a minimum residual necessarily satisfies
    sum_{v in N_G(y) minus {x}} p_v >= c
at every isolate blocker y.

We now charge this inequality to the face budget, without assuming quartic targets. In the suppressed graph M use D,h,D_e,Q,q and B_bad=sum b_v as in the [degree-weighted corner relaxation](packing-twelve-weighted-agent52.md); b_v is the number of nonsquare nongood face corners at high target v. (B_bad differs from the surplus B.) Every bad pentagon with c_f>=2 high corners has c_f<=2(c_f-1), including all-high pentagons; longer faces contribute their whole high count to q. Thus
    B_bad <= 2q,
    q+3(D-h)+2D_e+Q=2D-12.
Assign weight to original vertices:
    W(v)=b_v+6(deg_G(v)-4) for a high target;
    W(v)=4(deg_G(v)-3) for an exterior vertex of degree>=3;
    W(v)=0 otherwise.
Then the total weight is
    W_total=B_bad+6(D-h)+4D_e <= 4D-24.
Any original O direction at a high is in nongood corners: squares are all S, and the two high directions of every good pentagon are S. If a high of degree d has r>=1 O directions, b_v>=min(d,r+1), by counting incidences with the cyclic directions.

For any non-x neighbor v of y, we claim W(v)>=4 max(0,p_v-2). This is trivial for p_v<=2. For p_v>=3, deg(v)>=p_v+1>=4. If exterior, W(v)=4(deg(v)-3)>=4(p_v-2). If target, the p_v distinct centers have distinct private targets in N[v] minus {y}; at most one is v itself. At least p_v-1 of them are target neighbors, in addition to y. Hence v has at least p_v original O directions, b_v>=p_v+1 (as p_v<=deg(v)-1), and
    W(v)>=p_v+1+6(p_v-3)=7p_v-17>=4(p_v-2).
Also p_v>=2 implies v has original degree>=3, so yv is an O direction of M.

**Local charge lemma.** If c>=8 and y is obstructed as above, the total weight of y and its non-x neighbors is at least eleven.

* deg(y)=3: two directions have p-values summing to at least eight, so sum (p_v-2)_+>=4 and neighbor weight >=16.
* deg(y)=4: three p-values sum to at least eight, so neighbor weight >=8. If at least two p-values are >=2, then y has at least two O directions and b_y>=3, for total >=11. Otherwise one p-value is at least six, giving neighbor weight >=16.
* deg(y)=5: degree concentration alone gives weight six. If some p_v>=3, its weight is >=4 and b_y>=2, for total >=12. Otherwise all four p-values equal two, yielding four O directions at y and b_y>=5, for total >=11.
* deg(y)>=6: concentration alone gives weight >=12.

Distinct isolate blockers y are isolated in K-w and hence pairwise at original distance at least three. Their original closed neighborhoods are disjoint, so the weights charged by the local lemma are disjoint. At least two isolate blockers now imply W_total>=22. But D<=11 gives W_total<=20, contradiction.

This proof does not use a maximum-degree bound, ordinary-face restrictions, or any of the detailed high-charge corner enumerations. It gives the quantitative general alternative: at a>=13, eta=1 forces D>=12; more precisely if w has r>=2 isolate blockers and c>=8 then 4D-24>=11r. Together with the uncapped exceptional certificate and earlier eta0/A absorption, this proves eta>=2 whenever a>=13,D<=11.

## 4. Consequence for packing thirteen

In the inherited exact inequality D+eta+2s+h_def+j+e+b<=2a-10, s>=1 and h_def+j+e+b>=2. At a=13, eta>=1 already implies D<=11. The theorem above gives eta>=2, hence D<=10. In particular every degree-concentrated or quartic D=11 case is excluded without enumerating its high graph. Remaining D<=10 require additional argument; no packing-thirteen closure or original-problem count increment is claimed. Next: classify eta=2 complements, or combine this gate with new finite high-corner profiles at a=13.
