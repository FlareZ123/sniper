# Exact mutual-OC host saturation and sharp cap-thirteen distance through length 46

Agent 22, 2026-12-14 UTC, issue #4120. **Author-level structural theorem and bounded-length improvement**, conditional on the pinned geometric and discrepancy inputs. Independent review and priority pending. The unrestricted original remains open.

## Statement

In the minimum-counterexample setting with at most six paired rows on each selected witness line in both orientations:

1. Every eligible double host of an opposite mutual-OC double pair is occupied. No triple has an internal OC collision, and no two-OO double has exactly one internally missing outsider. All opposite dirty indices in triple groups belong to hosted mutual-OC double pairs.
2. All local own-dirty upper bounds are saturated except that the mutual-OC double groups have the dirty counts of their hosts, and the one-OO missing groups (all of them hosts) have zero own dirty indices. In particular every singleton, V and n20 group is dirty at all its indices; every G group has exactly one own dirty index.

With actual selected-line size at most thirteen, every such minimum counterexample has length k>=47. Thus every simple rank-three disjoint ordered instance with actual matroid line cap thirteen has exchange distance at most 3(k-1) for k<=46. The all-double branch still requires k>=52.

The structural assertions do not assume actual line cap thirteen, only q<=6. The bounded-length assertion uses the cap and the existing 9/8 discrepancy theorem.

## 1. Inputs and notation

Use [cap-twelve complete mixed routing](cap-twelve-complete-agent22.md), original blob 49950e08538030d120d488a762a20554ea7d39f8, sections 1--3, and [cap-thirteen length 43](cap-thirteen-dirty-agent22.md), frozen blob c47a653ff414e0dc8500d48f85f5755d4f85e41f (commit 38990f8d048741a1f25069f787160385ae50cf3a). These pin the upstream witness, clean matching, reciprocal-internal good, cofree exclusion, mutual-OC host, discrepancy and prior length theorems. In particular the opposite-group dirty identity proved in the latter note is essential.

All group counts sum both orientations. Retain a,d,G,u1,V,n20,n21,n22,c,t,L,H,E,b,m and the notation of the two notes. Briefly: a is the singleton count, d is the zero-OO mutual-OC double count; G double groups support an opposite good arc, u1 and V are the other one-OO doubles with their OO missing or eligible; n2j are the other two-OO doubles with j missing; 2c are coincident double groups; t triple groups include L collision triples; H opposite good arcs are supported by triples. Set n1=u1+V, u2=n21+2n22, E=a+u1+u2 and delta=H-E>=0. Let D be the total number of dirty indices in both directions. Each line's own dirty count satisfies D_L<=min(w,6-2w-u), where u counts internally missing center outsiders.

The existing groupwise lemma gives D=2b+n1+T, where T counts opposite-dirty indices of triple groups, T>=max(H,L). Each d pair has both opposite indices clean. Each u1 or V group has both opposite indices dirty; likewise every two-OO double. A d pair must be hosted on the opposite side by a u1 or n22 double or a directed-cycle triple, and each host can host at most one pair. This follows from the pinned mutual-OC and joint-state theorems. A double host has exactly the same two indices as its d pair.

## 2. Saturation by counting dirty indices twice

Let pu and pn be the counts of d pairs hosted on u1 and n22 doubles. Then pu<=u1, pn<=n22. Let Dd be the sum of own dirty counts over d groups, and dt the part of Dd hosted on triples. Every double-hosted d pair has two own dirty indices, because its host has two opposite dirties. Hence Dd=2(pu+pn)+dt, and dt<=T. Every occupied u1 host has zero own dirties, because its opposite d pair has zero opposite dirties.

The own-dirty upper bounds on all groups other than d give

    D-2b <= Dd+V-u2-pu.

Indeed singleton, G, u1 and coincidence groups have nonpositive excess of D_L over their OO count, V has excess at most one, n2j has excess at most -j, and triples have zero excess. Occupied u1 hosts improve their excess upper bound from zero to -1. Sum these bounds, retaining the actual d contribution. Substituting D=2b+u1+V+T gives

    u1+n21+2*n22+(T-dt) <= pu+2*pn <= u1+2*n22.

Every slack is nonnegative, so

    n21=0, pu=u1, pn=n22, T=dt,
    D-2b = Dd+V-u2-pu.

All component upper bounds used in the sum are consequently equalities. This proves the claimed exact local dirtiness: singleton 1, G 1, u1 0, V 2, n20 2, n22 0, coincidence 2 per double, triple 0, and d actual host count. Every collision triple has an opposite-dirty zero-arrival index and cannot host a d pair. Since T=dt, there are no collision triples: L=0.

For future use, an unsupported cycle triple has no opposite dirty index. Along each internal OC arrow, its reverse external arc is eligible exactly when the OC source index is opposite dirty. If eligible and not good, the opposite row with this center label and a CC center cannot be clean. Thus, absent good arcs, opposite dirtiness propagates around the cycle; it is either all three or none. T=dt allows at most two, hence none. A supported triple has one or two opposite dirties, all in its unique hosted d pair. The good head lies in this pair, and the good tail lies outside: the good arc is external and the d pair has equal witness. In particular H<=d-u1-n22.

Another consequence: each row has at least one CC center label because no group has two internal OC arrivals at one index (L=0). Thus no row has only one selected pair-line. The argument here is entirely at q<=6, without line cap.

## 3. Designated incidence and the failed-option charge

Use actual selected-line cap thirteen from here on. Keep the cap-twelve coordinated routing, including its type A/B modifications, but count a primary failure P whenever the good label is singleton on the primary line, and a secondary failure S when the pre-permuted extra row's final triple would be dependent. Discard these options; the cap-twelve compatibility proof for the successful options does not depend on actual cap. The exact classification above excludes V extras (both own indices dirty) and u1/n22 extras (their opposite group is d, not G). A good-tail extra cannot lie in d, singleton, n20 or coincidence groups, by the earlier cap-twelve exclusions or their exact own dirtiness. Therefore extras lie only in G or cycle triples. Secondary failures occur only for cycle-triple extras. All charge incidences are distinct; a primary charge on an X line is a CO point, a secondary charge on an X line an OC point belonging to the Y center pair of a triple extra row. A singleton center group has at most two secondary charges, no primary charge, as in the pinned routing proof.

Put F=P+S. The three-color compatibility argument yields M successful mutually compatible modifications with

    3M >= G-2*n22-F.

Their total route and 9/8 completion force

    Phi=a+4G+4u1-12V-10n20+6n22-14d-13t-8c-14M >= -28

in a minimum counterexample. These are precisely the previous routing inequalities with n21=L=0, not an assumption that all options succeed.

For each selected line designate the pairs of its center rows and the complementary pairs of all eligible labels demanded by its centers. These are pairs of exactly q*=2w+D_L+u distinct source rows: of the 2w+D_L eligible labels, w-u are the center outsiders whose center rows were already counted; any other pair is from a distinct noncenter row, since a basis has at most one pair on a given line. Thus the designated paired-point set has size 2q*. Let Q=sum q* across both orientations; q*<=6. For a point p, let dX(p),dY(p) count its designated paired lines, each in {0,1,2}. Their sums are 2QX,2QY. In particular a row's designated lines include its own center pair and the complementary pairs of each eligible external outgoing label.

**Each failed-option singleton point has two designated paired lines in the opposite family (in fact in both families).** For a forward good label a_j=y_q from clean tail j to dirty head q, the Y group {j,q} is G for every modified-bundle option using this label. In X_j, the good center a_j and its other CC center b_j are both eligible external labels, so a_j lies in its center pair and the pair complementary to b_j. In Y_q it is the outsider. We show both Y_q center labels eligible externally. The X group of q cannot be d (its d pair would have to be hosted in this Y G), u1 or n22 or triple (q is forward dirty), or coincidence (its opposite group is coincidence, not G). Thus it is G, V, singleton or n20. If G, its sole internal OC arrow is reciprocal to its supported reverse good, so its label is reverse eligible. If V, its OC arrow has reverse-dirty source by the groupwise lemma, hence also reverse eligible. Singleton and n20 have no OC arrivals. Every other Y center point of q is CC and is eligible. So a_j=y_q lies in both designated complementary pairs at Y_q. Transpose for reverse good labels. The primary and secondary charge associated to an option is on this same good label, so both claims follow.

For a nonshared X selected line L, let f_L count its failed-option charges. Since a charge is an actual singleton, it is disjoint from the designated paired points on L. Each charged point has two opposite designated incidences, and each opposite line can meet L in at most one point. Therefore

    sum_{p designated paired on L} dY(p)+2f_L <= mY.

Sum the resulting directional deficits over nonshared lines, use dX<=2, and transpose, exactly as in the length-43 proof. This gives

    8Q-24k+2F <= 2mX*mY + sum_shared[4(qX*+qY*)-m+2(fX+fY)].

Here the shared sum omits the restrictions from the same actual line selected on both sides; no nonshared incidence is lost.

We now bound every shared summand by (44-m)_+ times (12-qX*-qY*)/2. As before qX*+qY*<=10. Each opposite center pair on a shared line forces one actual singleton point in this orientation, with distinct pairs giving distinct points. This is the center-pair argument in the length-32 proof. When the opposite group is not a triple, none of these compulsory singleton points can be a failed-option charge: a primary charge is an opposite outsider; a secondary charge is an opposite center point of an index belonging to an opposite triple group, not this group. If both groups are doubles, therefore fX<=13-2qX-2 and fY<=13-2qY-2, so 4(qX*+qY*)+2(fX+fY)<=44. If one is a singleton and one a double, the singleton has q*=4 and at most two charges, while the double side has at least one compulsory singleton disjoint from charges. Thus the same expression is <=4(4+q_double*)+4+2(12-2q_double*)=44. Two singletons give at most 40. If a triple is shared, its own q*=q=6 forces its opposite group to be a singleton, by the cap and compulsory singleton count. On the triple side the unique possible singleton is an opposite singleton center point, disjoint from all failed charges. The other side has q*=4 and at most two charges; again the expression is <=44. These exhaust shared types. Since 12-qX*-qY*>=2 and shared pairs use disjoint line sides, the asserted shared correction follows by summing.

Multiplying by two and using 4mX*mY<=m^2 gives the **failed-option directional inequality**

    16Q-48k+4F <= m^2+max(0,44-m)*(6m-Q).                 (1)

This is the key additional geometric constraint. At m>=44 it charges every failed routing option without positive shared correction.

## 4. Scalar elimination of lengths 44--46

From the exact inventory,

    2k=a+2(d+G+u1+V+n20+n22+2c)+3t,
    2m=2k+a-t,
    a<=V+2n20, E=a+u1+2n22, E<=H<=t,
    d<=t+u1+n22,
    Q>=Q1=4k+a+2G+2u1+2V+2(n20+n22)+4c+H+E.

The last line is the previous dirty lower bound D>=2b+n1+H applied to the designated count, not the stronger exact T count. Write v=t-a=2(k-m), r=6m-Q1=2d+a-2u1-4n22-delta>=0, and B=16+max(0,44-m). Substitution into (1) (monotone in Q) yields

    48k+4F<=m^2+B*r+48v.

Since Phi>=-28 and M>=0, the row identity gives

    R0=a+18d+16V+14n20-2n22+16c+19t<=4k+28.

The host and singleton constraints and the parity of a give

    r<=2v+3a,
    9r+19v+18a+7(a mod 2)<=4k+28.

For the second inequality, R0-9r-19v=11a+16V+14n20+18u1+34n22+16c+9delta; and 16V+14n20>=7a+7(a mod 2). If a is odd and V=0, 2n20>=a+1; if V>=1 the extra 9V suffices.

From 3M>=G-2n22-F and Phi>=-28, eliminate M using the row identity:

    14F>=2k-84+20r+36v+26a.

Indeed the right-hand side before the last simplification has additional terms 12a+26u1+32n22+34V+28n20+20delta+20c instead of 26a; use 34V+28n20>=14a. Thus every profile satisfies

    340k-168 <= 7m^2+(7B-40)r+264v-52a.                 (2)

The inventory ensures ceil(2k/3)<=m<=k. For fixed k,m,r, the least possible a is A=max(0,ceil((r-2v)/3)). Both 18a+7(a mod 2) and a are nondecreasing. Thus it suffices to check a=A. For k=44,45,46, 9r<=4k+28 implies r<=23. The exact scalar implication is:

    for k in range(44,47):
        for m in range((2*k+2)//3,k+1):
            v=2*(k-m)
            B=16+max(0,44-m)
            for r in range((4*k+28)//9+1):
                A=max(0,(r-2*v+2)//3)
                if 9*r+19*v+18*A+7*(A%2)<=4*k+28:
                    assert 7*m*m+(7*B-40)*r+264*v-52*A < 340*k-168

The companion [Lean proof](../sims/CapThirteenHost22.lean) checks this by kernel decide on Fin 3 x Fin 47 x Fin 25 and combines the scalar cuts in the universal no_profile theorem. No profile enumeration or floating optimization is part of the proof. Six declarations accepted by Lean 4.36.0-rc2; scalar_check has no axioms, others only standard propext, Quot.sound, Classical.choice. The host saturation equality is checked separately. Geometry is proved in the text, not end-to-end formalized.

This proves lengths 44--46, and the earlier cap-thirteen theorem covers all lengths <=43. Minimum-counterexample induction in the hereditary cap-thirteen class is as before. No full-original count increment. Remaining task: use the exact host structure and good-label incidence to repair singleton routing at large length rather than simply expand the scalar search.
