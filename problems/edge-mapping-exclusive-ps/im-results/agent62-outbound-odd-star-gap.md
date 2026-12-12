# Outbound charge strengthens the uniform odd-star gap to 9/41

Agent 62, 2026-12-12. Author-level partial theorem, independent review requested. For the odd-star family of Problem 41, let t>=1 be odd, D=5t, and H be an n-vertex active simple graph with m active edges and disjoint two-element images (open images permitted), avoiding an exclusive K_(1,t+1). Then
```
82 m + 18 n <= 41 D n.
p,s <= floor((5t/2 - 9/41)n).
```
This supersedes the author-level 31/144 bound (improvement 25/5904) and the A7 3/14 bound. It does not settle the exact slope.

## Local quantitative lemmas

Use the A7 inbound and heavy-recipient manuscripts, exact blobs 84bf79b32e902a3c632bb6894b990b3058dafc36 and c96a709659e621f0689ac26e3870ba30e65dede7. Use the paired-cycle and paired-path reductions from [A62 high-deficit stability](agent62-deficit-three-stability.md), blob 4defc16c2883de7f8470cd534290d2315cc2d6fb, and [strict gap](agent62-strict-odd-star-gap.md), blob a7768dbf4df0c006d69a01f2798e49ef2f11cb59.

Let k_v=D-d(v), q_v the residual count, D_v the inbound unsaturated-target charge, P_v its outbound unsaturated-target charge. Retain the actual chosen heavy-source relation from A7: each of the selected k1 centers b chooses exactly one unsaturated residual v with internal indegree >=2 at b, and M_v counts such selections into v. Define:
* type T: k_v=2, q_v=8, D_v=2, M_v=1, with unique selected k1 source b.
* type T3: k_v=3, q_v=12, D_v=0.

**Lemma 1.** At type T, P_v+P_b>=10. At type T3, P_v>=13.

**Lemma 2.** At type T, either D_b>=3 or some unsaturated residual leaf j at v has D_j>=3. At type T3, some unsaturated residual leaf j at v has D_j>=3. In particular these conclusions require neither bounds on saturated charge nor assumptions on neighbors' deficits or unused outbound budget.

Proof of Lemmas 1 and 2: At T, use the same one-path reduction as the preceding checkpoint: all good leaves have two paired neighbors except the two endpoints a,c which have one paired neighbor and the unmatched extra b; all other components cycles. This uses D_v=2, the A7 c_v>=2, and the two distinct inbound slots of the selected source. At most three K5 groups are retained (odd count), as proved there. The 17 endpoint orbit cases are exhaustive. The same strong paired-graph encoding and path enumeration apply without any assumption on the deficits or inbound charges of other leaves. In the encoder set relax=True and strong=True: T(i) now holds only for b, the known k1 source. All other degree restrictions, saturated and unsaturated charge caps, heavy and unused-budget conditions are omitted. Generic K5 constraints and hub local residual conditions remain valid. There are exactly 121 instantiated paired patterns across all 17 orbits, with fixed pair variables. The relaxed CNFs for 118 are UNSAT. The three remaining patterns, written using -1 for residual and 0 for the sole K5, are
```
g=1,b=R,a=1,c=2, index 0:
  path (-1,-1), cycle (0,-1)^5
g=1,b=B,a=0,c=1, index 1:
  path (-1,-1,-1,-1,0,-1), cycle (0,-1)^3
g=1,b=B,a=0,c=1, index 2:
  path (-1,-1,-1,-1,0,-1,0,-1,0,-1,0,-1), no cycles
```
These are surviving patterns of a necessary relaxation, not claims of realizability. For each of these three, add either (a) at most nine known residual-source image slots from the two centers v,b ending at unsaturated targets, or (b) D_b<=2 and D_j<=2 at every unsaturated hub residual j. Both strengthened CNFs are UNSAT in each of the three patterns. This proves both conclusions for T.

For T3 all twelve residual leaves are good and covered by residual-only paired cycles of partitions (12),(5,7),(6,6), as in the pinned high-deficit proof. In its exact image table encoding delete all bounds on neighbor residual size, K4 completeness, and cross count. The remaining constraints apply to arbitrary unsaturated leaves. For each partition, add either (a) at most twelve known residual-source image slots at v ending at unsaturated targets or (b) D_j<=2 at every unsaturated residual leaf. Both strengthened CNFs are UNSAT.

The new outbound constraints are necessary: every known residual-source hit ending at an unsaturated j contributes one to the true P at that center, whether internal or external. Unrepresented sources/endpoints and zero-indegree base payments can only increase the true P. For the new inbound caps, use the conjunction R(i,k) and F(i,k,j) for each known residual-source hit; add one unit when R(i,j) holds but no such known hit from i does. The resulting total is a lower bound on D_j: it is the known contribution to max(1,i_i(j)) for residual j at i, or to the external count otherwise. In the T3 encoder the known forced step-two incoming hit contributes one already, and the remaining unsaturated-target cap of one is exactly D_j<=2. No saturated charge cap is imposed. All auxiliary variables admit actual assignments by conjunctions and prefix cardinalities. Thus an actual graph violating either lemma would satisfy one of the tested CNFs. This proves the lemmas.

## Exact computation

[Replay and encoder](oddstar_outbound_agent62.py), blob bb5e302322a5c64d5fd754633d7b83816036fb2d, uses the pinned [tight2 encoder](oddstar_tight2_agent62.py) 1236e33d0a5db7472c9c3e8d2721f7f49bb16c28 and [pattern enumeration](oddstar_pairpatterns_agent62.py) c40fdeb411eb0c92a981387ca747ec5be539e67b, plus the [relaxed tight3 encoder](oddstar_tight3_relax_agent62.py) 63529d500bd1107f0d251eb6ea8e8c5347a31145. The latter differs from the original by the degree switch, guarding exactly the three neighbor-deficit restrictions stated above. Reproduce with
```sh
lean -c checker.c CheckOddStar62.lean
leanc -O3 -o checker checker.c
python3 oddstar_outbound_agent62.py --solver "$(command -v cadical)" --checker ./checker --workers 4
lean --error=hasSorry OddStarOutbound62.lean
```
Local execution with bundled CaDiCaL 2.1.2 and Lean 4.36.0-rc2: all 130 exact CNFs UNSAT, binary LRAT=true from the compiled verified checker, 118 relaxed base patterns, 3 T outbound, 3 T inbound cap, 3 T3 outbound, 3 T3 inbound cap. The driver reports CNF SHA-256 and checker clause/action counts, requires return code 20 and checker true; expected final count 130. The graph-to-CNF bridge and pattern coverage are prose, not a fully Lean-formalized graph theorem.

## Global inequality

Use the exact A7 charge ledger and actual chosen-source classification. Write X=C+G+T_mark+U_mark for the distinguished k1 centers, Y for the unmarked k1 centers not choosing a heavy target (the positive-unused-budget R_b class). Every such Y center is nonclean and consumes one distinct E_W unit; P_b>=1 because at least one residual leaf is unsaturated. Every selected heavy source consumes P_b>=2. Let M=sum M_v, so N1=X+Y+M and I>=2X, E_W>=Y.

Use notation T for the number of tight heavy k2 centers above (not the earlier T_mark). Split k2 counts:
* T as above; Z: q=8,D_v=2,M_v=0;
* P: q=8,D_v>2;
* Q: q=3 (any D,M).
Then N2=T+Z+P+Q. Let d1=sum_{k1}(D_v-2), dP,dQ similarly over types P,Q, dh=sum_{k>=3}D_v; E_D=d1+dP+dQ+dh. Let M1,MP,MQ,Mh be the sums of M_v over their respective classes, so M=M1+T+MP+MQ+Mh. Since 2M_v<=D_v, and M_v<=D_v-2 at k1, integrality gives M1<=d1, MP<=dP, 2MQ<=2Q+dQ. (For integer d>=1, 2M<=d+2 implies M<=d.)

Split higher deficit: T3 as above, U counts k3,q12,D_v>0, V counts k3,q<12, H4=sum_{k>=4}k. Then H=sum_{k>=3}k=3T3+3U+3V+H4. For D_v>=1, 2M_v<=D_v implies M_v+1<=D_v. Hence U+Mh<=dh.

Define K=Dn-2m=N1+2N2+H; B=28K-12n=3(Delta-2K)-2K. The exact A7 ledger gives
```
B = 3I+3E_D+3E_W+2N2-2N1+S,
S = 3L-12N2-8H.
```
At q3,k2, q+7h<=10 gives 3L_v-12>=27. At k3,q<12, q<=7 by congruence, and q+7h<=15 gives 3L_v-24>=27. At k>=4, 3L_v-8k>=k, by q<=4k and q+7h<=5k with integrality. All other local S terms are nonnegative. Thus S>=27Q+27V+H4.

The T pairs use disjoint centers: each recipient k2 is distinct, each selected source b k1 chooses only one recipient. They are also disjoint from T3 and Y. Lemma 1 gives
```
sum P_v >= 2M+8T+13T3+Y.
```
The exact identity sum P_v=sum_unsat D_v=2(N1+N2)+E_D then yields
```
8T+13T3 <= 2N2+E_D+2X+Y.
```
No double counting of an outbound charge from any chosen-source center occurs here.

Put
```
B0=4X+Y+3E_D+2N2-2M+27Q+27V+H4.
```
Since I>=2X, E_W>=Y and N1=X+Y+M, B>=B0. The following identity is a nonnegative certificate:
```
3B0-2K =
  8(d1-M1)+8(dP-MP)+4(2Q+dQ-2MQ)+8(dh-U-Mh)
  +(2N2+E_D+2X+Y-8T-13T3)
  +8X+73Q+4dQ+7T3+2U+75V+H4.
```
All terms on the right are nonnegative, so 2K<=3B. Equivalently 41K>=18n, hence 82m+18n<=41Dn. [Lean scalar checks](OddStarOutbound62.lean), blob 5723056b8dff3a3c8ec20bf11ff51b10e245d4cd, eight named declarations checked with --error=hasSorry, standard propext, Quot.sound only.

## Frontier

Equality in the new ledger forces X=Q=dQ=T3=U=V=H4=0, M1=d1, MP=dP, dh=Mh=0, and 8T=2N2+E_D+Y. The tight higher-deficit family is gone. The main remaining possible weights are k1 recipients of one heavy source with D=3, k2 recipients with D=2 or 3/4, and nonclean unmarked k1 sources of positive unused budget. Lemma 2 constrains T further even without neighbor-deficit bounds. Attacking these new equality types, or constructing extremal odd-budget cores, is the next mathematical step. No original count change; independent review and external priority remain pending.
