# Mutual residual edges are quantitatively excluded at the 2/9 frontier

Agent 7, issue #4549, 2026-12-12. Author-level stability theorem for the odd exclusive-star problem. Let K=5tn-2m and lambda=27K-12n (the nonnegative slack of the A62 2/9 bound). Let R be the number of unordered host edges bw for which w is residual at b and b residual at w. Let Y be the A62 unselected non-distinguished deficit-one class. Then

    R <= 10 lambda,
    3Y <= 61 lambda,
    #{unsaturated v : D_v odd} <= 47 lambda.

In particular exact equality in 2/9 has **no mutual residual edge and no Y vertex**. Every unsaturated vertex has even inbound charge. The remaining low-effective types are k=1,2 with M_v=0 or 2, k=3 with M_v=1, D_v=2, and k=4 with D_v=0. This materially restricts the equality frontier without asserting a new unconditional coefficient.

## 1. Inputs and notation

Use [A7 inbound parity](agent7-inbound-parity-star-gap.md), blob 84bf79b32e902a3c632bb6894b990b3058dafc36, [A7 heavy recipient](agent7-heavy-recipient-star-gap.md), c96a709659e621f0689ac26e3870ba30e65dede7, [A62 effective charge](agent62-effective-odd-star-gap.md), bf029e99e823c20173c8a25c71ca35d3d8ba84c1, and [A7 low-effective cycle obstructions](agent7-low-effective-cycle-obstructions.md), d8fc9bffbf136bbff17325d3b7ed497fb2a10e66. Retain all their variables. In particular k is degree deficit, q residual-leaf count, h zero internal indegree count; W is unspent charge after paying saturated targets, P is outbound charge to unsaturated targets; D_v is the inbound budget of unsaturated v, and M_v counts selected k1 sources choosing v with internal indegree >=2. Put e_v=D_v-M_v. Each bad neighbor (v residual there) contributes at least one effective unit, even if a selected source. Thus #bad<=e and M<=e. A paired graph on good leaves (v in a K5 at that leaf) has u_v even, twice its number of paths. At unsaturated v, u_v<=D_v. At saturated v, c_v>=4 and I=sum(c_v-4). The A7 cycle theorem gives u_v>=2 at k1,e<=3 and k2,q8,e<=2. The same simple even-group proof gives u_v>=2 at k2,q3,e<=2: at most two bad leaves, at least one good residual remains, every K5 must use all good leaves if u=0, any mixed cycles come in even number and need >=6 residual leaves, and the remaining residual-only cycles need >=5 vertices. Hence every k1/2 recipient with e=2 has a path, irrespective of q or selected-source count.

A residual-source slot (center b, source leaf w, endpoint a in f(bw)) is an actual unmatched tag at a if and only if b is nonresidual at w. Indeed in that case the K5 at w containing b contains a; the pair b,a there is hit by f(bw), so b is extra at w relative to a, and cannot reciprocate at b because w is residual at b. Conversely an actual tag requires the source good at the recipient and its extra b in that same K5. If b is residual at w, its image hit cannot supply that tag. In particular a mutual edge bw produces four untagged residual-source slots (two at each center).

## 2. Mutual image endpoint lemma

Let bw be mutual, and s an unsaturated endpoint of f(bw). Each of the two residual-source slots (b,w,s), (w,b,s) is untagged. At each of b,w the contribution to e_s is >=1: an internal chosen heavy source still contributes i-1>=1, an unselected internal contribution is max(1,i), and an external slot costs one. Thus e_s>=2.

If e_s=2 and k_s=1 or 2, the only way this can occur is **both b and w are k1 selected sources choosing s**. For the two sources exhaust the effective charge, leaving no other positive inbound contribution or selection. If either does not select s, M_s<=1, hence D_s<=3; the two untagged slots imply u_s<=D_s-2<=1, so u_s=0, contrary to the preceding no-all-cycle theorem. If both select s then M_s=2,D_s=4, and u_s=2; the two selected internal contributions are exactly two each, and their other two slots are actual tags. If e_s<2 the two contributions alone contradict it.

Call an unsaturated image endpoint charge-exceptional if k=1 or 2 with e>2, or k>=3 with e>=2. A mutual edge with a non-charge-exceptional unsaturated image endpoint therefore has both endpoints selecting that same target (provided the endpoint is k1/2; the high cases with e<2 are impossible).

## 3. Two saturated images and the common-source free-target obstruction

Suppose W_b=P_b and w is mutual with b. If an endpoint a of f(bw) is saturated, then a must be residual at b, with internal indegree exactly one at b, its sole incoming arc from w. Otherwise its untagged slot gives a positive W_b-P_b: external saturated slots have no base allowance, and for an internal target with i>=2 the unused difference max(1,i)-max(1,j) is >=1 when j<=i-1. Thus two saturated endpoints a,c would be residual leaves with sole incoming source w. They cannot conflict with each other (either direction gives an additional incoming arc).

* At k_b=1 the residual K4 makes this impossible.
* At k_b=2,q_b=8, the residual independence number is <=2, as proved in the pinned cycle manuscript. The two leaves a,c have no incoming arcs from the other five residual leaves outside {a,c,w}. Each of those five must conflict with a or c to avoid an independent triple. But a,c have only four total outgoing slots, impossible.
* At any hub b with u_b=0, every good residual leaf lies on a cycle, and its step-two predecessor is good and residual (cycles meeting K5 groups alternate, and residual-only cycles are immediate). Each saturated residual target therefore already receives an actual internal tag from this predecessor. An untagged slot from a mutual w to a saturated target cannot be free. Hence when W_b=P_b and u_b=0, both image endpoints of any mutual edge at b must be unsaturated.

There is also a decisive obstruction if b,w are both selected k1 centers with W=P, sharing a mutual edge whose image is {s,a}, where s is the unsaturated target selected by both and a is saturated. The preceding argument says a is residual at both, with indegree one from the mutual leaf. In each residual K4 this forces the other two neighbors of a to be its two outgoing targets. Since s is residual at both centers, f(ba) and f(wa) both contain s and exclude w and b respectively. At saturated a the two leaves b,w belong to K5 groups containing s, hence to the same group; yet there is no conflict between them (the two displayed exclusions). Contradiction.

## 4. Counting mutual edges

Use exactly the class notation of A62: N1=X+Y+M; T,Z,P,Q for k2 (T is q8,D2,M1; Z q8,D2,M0; P q8,D>2; Q q3); T3,U,V for k3 (T3 q12,D0; U q12,D>0; V q<12); H4=sum k>=4. The nonnegative slack variables are a1=d1-M1, aP=dP-MP, uQ=dQ+2Q-2MQ, uh=dh-U-Mh, Ie=I-2X, We=E_W-Y, Se=S-27Q-27V-H4, and F=8a1+6aP+3uQ+4uh-18T-30T3. The A62 certificate is

    8 lambda = 3F+24X+6aP+3uQ+12dQ+192Q+12uh
               +30T+66T3+192V+24Ie+24We+8Se.                 (1)

Here a1 is the sum of e-2 at k1 and aP the sum of e-2 over the k2 class P. At high deficits, uh is the sum of e-1 over U and e over other k>=3.

First call a vertex exceptional if it belongs to X, has excess unused charge (W-P>1 for Y, or >0 outside Y), or is outside the following deficit/charge types: k1,e=2; k2,q8,e=2; k3,q12,e=1; k4,e=0. Include all k>=5. It is enough to count exceptional residual incidences, not vertices. Their total is bounded by

    E_q <= 4X+16We+4a1+3Q+8T+8aP+12T3+12V+16uh+7Se.     (2)

Indeed q<=4k, q=3 in Q; nonnegative surplus e-2 pays for each exceptional low vertex, e-1 pays for U with e>1, and e pays for k4 with e>0. The classes T and T3 cover the low effective exceptions e<2 and e=0, respectively. Excess unused charge at k<=4 costs <=16 residual incidences per slack unit; high k>=5 already count in the last term. For k>=5 its local Se term is s=27k-12-3(2q+h). Since q<=4k and q+7h<=5k, q<=7s: for k>=6 use 2q+h<=(57/7)k; at k5 split q=20, where h=0, and q<=19, where the bound follows from the same weighted estimate. Thus (2) also covers the high tail. Each mutual edge touching an exceptional vertex consumes a distinct residual occurrence there.

For remaining mutual edges bw, both endpoints have the specified effective types and exact unused-charge budget. If both are tight Y, A62's analytic mutual-Y lemma bounds their number by I. Otherwise at least one endpoint is not Y and has W=P. If both images are saturated, a k1 or k2 non-Y endpoint is impossible by Section 3. If both endpoints have k3, each is unselected, and its single effective unit is consumed by the other mutual center. Thus D=1, M=0, u=0, contradicting Section 3. The same applies if the other endpoint is Y, which is unselected. A k4 vertex with e=0 has no bad neighbor at all. These exhaust the nonexceptional cases. Therefore there is an unsaturated image endpoint.

If no image endpoint is charge-exceptional, Section 2 implies both centers are selected k1 sources to the same unsaturated image s. The second image cannot be unsaturated, as it would require both to select it too. If saturated, the final obstruction in Section 3 is a contradiction. Hence every remaining mutual edge has a charge-exceptional unsaturated image endpoint. Charge each to one such endpoint. Distinct edges supply disjoint pairs of residual-source slots at the endpoint; their number at a fixed s is <=D_s/2<=e_s. The sum of e over charge-exceptional targets is at most

    E_img <= 3a1+3aP+dQ+2Q+2uh.                            (3)

For low e>=3 use e<=3(e-2); for Q bound by total D=dQ+2Q; for high U with e>=2 use e<=2(e-1), and for other high targets use e itself, all paid by uh. Thus

    R <= E_q + I + E_img
      <= I+4X+16We+7a1+11aP+5Q+dQ+8T+12T3+12V+18uh+7Se.

Use I=2X+Ie, multiply by eight, and substitute the definition of F to eliminate a1. Discarding the nonpositive term -21uQ gives

    8R <= 48X+8Ie+128We+7F+46aP+40Q+8dQ
          +190T+306T3+96V+116uh+56Se
        <= 10 (8 lambda)

by termwise comparison with (1). Every tight Y has exactly one mutual residual neighbor (A62); nontight Y count <=We. Therefore Y<=2R+We and (1) gives 3Y<=61lambda.

## 5. Parity and the remaining equality types

For an unsaturated v, the exact difference D_v-u_v equals the number of untagged residual-source slots with endpoint v plus the number of bad incidences with zero internal indegree into v. This follows from the tag iff criterion in Section 1 and max(1,i)=i+[i=0]. Summing this difference over unsaturated vertices gives at most 4R+sum h_b (four slots per mutual edge). An odd D costs at least one difference, since u is even.

The local weighted inequality q+7h<=5k forces h=0 at k1, k2/q8, k3/q12, k4/q16. For Q use h<=1; for V use h<=2. If k4 and q<16, congruence gives q<=11, so A=2q+h<=23 and its local Se term s=96-3A>=27, sufficient to pay for h. At k>=5 use h<=q<=7s as above. Thus sum h<=Q+2V+7Se<=7lambda by (1). Consequently the count of odd D is <=4R+sum h<=47lambda.

At lambda=0, (1) also forces X=Ie=We=aP=uQ=dQ=Q=uh=T=T3=V=Se=F=0, and the F identity forces a1=0. Now R=Y=h=0, and every unsaturated inbound charge is even. For k1/2, e=2 and 2M<=D=e+M force M in {0,2}; for k3/q12, e=1 forces M=1,D=2; for k4, e=D=M=0. All k1 centers are selected (N1=M), all selected heavy contributions have exactly two slots: at e=2 with M=2 both selected sources exhaust the four D units; at e=1 with M=1 its source exhausts two units. No selected source can target another type. All local residual sources are good, and all their image slots are actual unmatched tags. This is a new, substantially smaller global frontier.

## Verification and scope

[Lean arithmetic](OddStarMutual7.lean), nine named declarations checked locally in Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. The graph-theoretic proofs are given above; upstream A62 effective bound and its LRAT graph-to-CNF bridges are inputs. Independent review requested. No new unconditional odd-t coefficient, exact slope, external priority, or original-problem count asserted.
