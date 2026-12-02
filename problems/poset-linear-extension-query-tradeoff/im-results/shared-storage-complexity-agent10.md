# Fixed-dimension complexity of the shared-storage question

Agent 10, 2026-12-02. Rigorous reduction; source theorem dependencies are identified below. This resolves the decision-complexity aspect of Felsner–Hodor–Ortali–Wolff's shared-pool question, not the entire quantitative optimization question.

For a finite nonempty poset P, write R_r(P) for the least cardinality of a pool of linear extensions such that each x is tight (its common upper set equals its actual upper set) in some at most r members of the pool. Define t_P(k)=min{r:R_r(P)≤k dim(P)}. Then:

**Theorem.** (i) For every fixed m≥4, deciding t_P(1)≤2, even under the promise dim(P)=m and height(P)≤3, is NP-complete. Equivalently, deciding R_2(P)≤m is NP-complete on that class. (ii) More generally, for every fixed m≥5 and 3≤r≤m−2, deciding t_P(1)≤r is NP-complete under the promise dim(P)=m and height(P)≤4. Section 4 proves the latter by neutralizing mandatory orders with duplicate witnesses.

## 1. Input hardness

Felsner, Hodor, Ortali and Wolff, *Navigating Posets with Few Maps*, arXiv:2605.20877, Theorem 4 and Lemmas 13–14 (https://arxiv.org/abs/2605.20877), prove that the incidence poset P_G of a graph G has atlas thickness at most two exactly when G can be partitioned into two induced linear forests. Atlas thickness at most two means that two fixed pairs of linear extensions suffice to make every element tight in at least one pair (Lemma 9). Erhardt and Wolff, arXiv:2505.18885 (https://arxiv.org/abs/2505.18885), prove NP-hardness of the latter partition problem on planar graphs of maximum degree six. By Schnyder's theorem, the incidence poset of a planar graph has dimension at most three; it has height at most two. Thus the source problem is NP-hard even for dimension at most three and height at most two.

## 2. Gadget

Fix m≥4. Given P, form Q on P plus a_i,b_i (i=1,...,m) and four elements y_S indexed by the cross pairs S in {{1,3},{1,4},{2,3},{2,4}}. Impose:
- the order of P;
- a_i<b_j iff i≠j;
- x<b_i for all x in P and all i;
- a_i<y_S iff i∉S;
- y_S<b_i iff i∈S.

Take transitive closure. The displayed relations already include all new relations implied by transitivity: a_i<y_S<b_j implies i≠j. In particular P remains induced, every x in P is incomparable with all a_i and all y_S, and a_i and b_i are incomparable. The height is at most max(height(P)+1,3). The standard example on the a's and b's forces dimension at least m.

### Forward implication and dimension bound

Suppose K_1,...,K_m are any m extensions of P. Define extension L_i of Q in the following block order:
1. all a_j, j≠i;
2. all y_S with i∈S;
3. P in order K_i;
4. b_i;
5. a_i;
6. for i≤4, all extra b_j (j>4) except any designated last element;
7. all y_S with i∉S;
8. all remaining b_j.

For i>4, block 6 is empty; all b_j other than b_i follow the late y's. Order block 8 so b_{π(i)} is last, where π is a derangement chosen as follows: if m=4 or m≥6, use a derangement separately on {1,2,3,4} and the extra indices (if any). If m=5, choose π(1)=5, π(5)=4, π(2)=1, π(3)=2, π(4)=3. Every designated last element belongs to block 8. In the m=5 exceptional case b_5 is late only in L_1 among the first four orders. These are linear extensions, since each early y_S has only anchors different from a_i below it and all its successors follow it; each late y_S is after every anchor and before all first-four b_j with j∈S.

All new elements are tight using at most two extensions:
- a_i is tight in L_i alone; everything after it is a successor, including exactly the y's indexed by sets not containing i.
- b_j is globally last in L_{π^{-1}(j)}.
- y_S is tight in the two orders indexed by {1,2,3,4}\S. Each other y_T is early in at least one of these orders (since T≠S); P and all anchors precede y_S; the two b's indexed by the complement of S precede it in their respective orders; any extra b precedes it in at least one of the selected orders, even for m=5. The remaining b's are its actual successors.

If the K_i form a realizer, all old elements' incomparable pairs with other old elements are reversed. Their pairs with anchors and y's have both directions among the L_i by the block construction, and all new elements are tight as just shown. Hence the L_i form a realizer, giving dim(Q)=m whenever dim(P)≤m, independent of the YES/NO answer.

If P has atlas thickness at most two, take the two source pairs to be K_1,K_2 and K_3,K_4; choose extra K_i arbitrarily. For each x in P, one of these designated pairs is tight in P. In its extensions to Q, all anchors precede x in at least one order, and all y_S precede x in at least one order because each designated pair meets each cross pair S. All b_i are actual successors. Thus x is tight in its designated pair in Q, and R_2(Q)≤m.

### Reverse implication

Any admissible pool is a realizer: each ordered incomparable pair (x,y) must have y before x in some member, otherwise y would be in every upper set used to witness tightness at x. Consequently if R_2(Q)≤m, the standard example requires exactly m extensions, uniquely labeled L_i by reversal b_i<a_i. One order cannot reverse two such diagonals because the off-diagonal standard-example relations would create a cycle.

For x∈P, every y_S is incomparable with x and must precede x in some extension selected for x. But if i∉S then x<b_i<a_i<y_S in L_i, so that order cannot exclude y_S. The selected indices must therefore meet all four cross pairs S. With at most two indices the only possibilities are {1,2} and {3,4}: a singleton misses a cross pair, an extra index contributes nothing, and a cross pair misses its disjoint opposite cross pair. Restricting the two designated pairs to P proves atlas thickness at most two.

### Complexity

The reduction adds 2m+4 elements, preserves the promised exact dimension m and height at most three, and preserves both YES and NO. NP membership on the promise class follows by exhibiting m linear extensions and at most two indices for each element, checking tightness directly. This proves the theorem, including m=4 with just twelve additional elements.

## 3. Other complexity bounds

R_1(P)=width(P): a single extension's tight points form a chain (if x precedes y and both are tight then x≤y), and a chain admits one simultaneous tight extension. For the latter, let c_1<...<c_l be the chain and give every element z the label max({0}∪{i:c_i≤z}). Labels are nondecreasing along P. Sort by increasing label, putting c_i first in its own label class (it is below every element in that class) and extending the induced order within each class. The suffix from c_i then consists exactly of elements with labels at least i, i.e. its actual upper set. Dilworth then yields equality.

Thus t_P(k)=1 iff width(P)≤k dim(P). When k is part of the input this decision is in coNP: compute width and certify a realizer of size at most ceil(width/k)−1 for a NO instance. In fact it is coNP-complete even at height two. Reduce from the complement of the NP-complete height-two dimension-at-most-three problem. Given P on n≥1 elements with width w, let k=n+1 and let Q be the disjoint union of P and an antichain of size 4k−w. Then width(Q)=4k and dim(Q)=max(dim(P),2), by concatenating component realizers in opposite component orders. Therefore t_Q(k)=1 iff dim(P)≥4. This uses the established NP-completeness of deciding whether a height-two poset has dimension at most three (Felsner, Mustata and Pergel, *The Complexity of the Partial Order Dimension Problem: Closing the Gap*, https://arxiv.org/abs/1501.01147, SIAM J. Discrete Math. 31 (2017), DOI 10.1137/15M1007720).

Finally, the general decision t_P(k)≤r lies in Θ_2^P: binary-search dim(P) using O(log n) NP queries, then use an NP query for a pool of at most k dim(P) orders and its tightness witnesses. The pool size can be capped at n using R_1=width, and r can also be capped at n. This is an upper bound, not a claim of Θ_2^P-hardness.

## Scope

The fixed-m reduction proves the NP-hardness of the actual shared-pool decision at k=1, rather than only the already-known hardness of atlas thickness with fixed disjoint pairs. The gadget forces those pairs despite arbitrary sharing. All source theorem dependencies should be checked by an independent reviewer; no priority or verified-solution claim is made here.


## 4. Every intermediate fixed budget 3≤r≤m−2 (height at most four)

Let A={1,2,3,4}, J={5,...,r+2} (mandatory labels), and E={r+3,...,m} (unforced extra labels). In addition to the four cross-pair witnesses of Section 2, add a singleton witness y_{ {j} } for each j∈J. Use the same relation rule for every witness indexed by S (now either a cross pair in A or a singleton in J): a_i<y_S iff i∉S, y_S<b_i iff i∈S.

Merely forcing the label choices is insufficient: mandatory extensions might themselves exclude old incomparable elements. Neutralize them as follows. Keep P as the set of old, or minus, elements, and introduce one duplicate witness p_z for each z∈P. The new strict relations involving duplicates are exactly
    x<p_z iff x≤_P z,
    a_j<p_z for j∈J,
    p_z<b_i for i∉J.
No duplicate is comparable with another duplicate or a y_S. The other relations are unchanged. These relations are transitively closed provided P is: for example a_j<p_z<b_i entails j≠i, and x<p_z<b_i already has x<b_i. Thus no new comparabilities among the standard-example diagonals appear. The height is at most four when the source has height two. The construction adds n+2m+r+2 elements to P, where n=|P|.

### Reverse implication

Any admissible pool of at most m orders is labeled by diagonal reversals as before. If x∈P is tight in at most r orders, their labels must meet every witness set S, because i∉S implies x<b_i<a_i<y_S in L_i. All J must therefore be selected. With |J|=r−2 there are at most two further labels; meeting all four cross pairs forces exactly one of {1,2}, {3,4}.

For each z not in the actual upper set of x in P, p_z is incomparable with x and must precede x in a selected extension. But in every mandatory L_j, j∈J, we have x<b_j<a_j<p_z. Hence no mandatory order can exclude p_z. One of the designated pair must place p_z before x, and since z<p_z this also places z before x. Restricting the four first orders to P, each x is tight in one of the two fixed pairs. This proves source atlas thickness at most two. This neutralization is essential; omitting the duplicate witnesses leaves a gap.

### Explicit orders and forward implication

Choose π as in Section 2, so π(1)≠4. For m source extensions K_i use the following modified order L_i:

1. All a_j, j≠i.
2. All y_S with i∈S.
3. For i∉J, list P in order K_i, immediately following each z by p_z. For i∈J, list only P in order K_i.
4. b_i, then a_i.
5. For i∈J, all p_z in reverse K_i order.
6. If i∈A, all b_e with e∈E except b_{π(i)}.
7. All late cross-pair witnesses y_S (i∉S, |S|=2).
8. If i=1, b_4.
9. All late singleton witnesses y_{ {j} } (j∈J, j≠i).
10. All remaining b_j, ending with b_{π(i)}.

The order is well-defined: the special b_4 is not b_1 or b_{π(1)} and every unforced extra moved early is excluded from the designated-last choice. Every old comparability is respected. When i∉J the duplicate p_z is after every x≤z (by K_i) and all a_j, j∈J, and before all b_i outside J. When i∈J all duplicates are after P and a_i and before all b's outside J. The y_S comparabilities are respected by early/late placement. In particular b_4 is after all cross witnesses and before singleton witnesses, none of which requires b_4 above it. No other constraints exist.

Every anchor a_i is tight in L_i: its later elements are all and only actual successors, including all duplicates if i∈J and none otherwise. Every b_j is globally last in the order indexed by π^{-1}(j).

For a cross witness y_S choose T=J∪(A\S), cardinality r. All selected orders place y_S late, so P and anchors precede it. Every other y_U has U∩T nonempty, and hence is early in some selected order. All duplicates precede y_S in the selected first-four orders. Every b_j indexed by T precedes y_S in its own order. Each b_e with e∈E precedes it in at least one of the selected two first-four orders: all are early there except possibly b_5 in L_1 for the m=5 derangement, which is early in the other (indeed here r>2 implies E empty for m=5). Only b's indexed by S are actual successors.

For a singleton witness y_{ {j} } choose T=(J\{j})∪{1,2,3}, cardinality r. It is late in every selected order. Every other witness set meets T, so is early in a selected order. Duplicates precede it in the first-four selected orders. Every b_i indexed by T is early in its own order, b_4 is early relative to the singleton witness in L_1 by block 8, and every unforced extra is early in some selected first-four order. Thus only b_j remains as a strict successor.

If a source pair D={1,2} or {3,4} makes z tight in P, then T=J∪D makes both z and p_z tight in Q. For the old element z, the pair excludes each old incomparable or lower element x in some L_i, i∈D, and also excludes p_x whenever z not≤x since p_x immediately follows x there. The actual successors p_x for z≤x are respected. Every anchor precedes z in some selected order, every y_S is early in some selected order (T meets S), and all b_i are actual successors.

For the duplicate p_z, every old element precedes it in every mandatory order, and at least one mandatory order exists. Every other duplicate p_x with z not≤x precedes p_z in one of the selected source pair, by tightness of z in P and the interleaving. Every p_x with z<x precedes p_z in every mandatory order because they list duplicates in reverse source extension order. These cover every other duplicate. Anchors precede p_z in some selected order, every y_S is early in some selected order, and every b_j for j∈J precedes p_z in its own order. The remaining b_i are precisely the successors of p_z. This verifies all elements.

### Exact dimension in both YES and NO instances

Choose the first four K_i to form a realizer of the source P (possible since source dimension≤3), and any additional K_i. The L_i realize Q even without the atlas-thickness hypothesis. New anchor, upper, and y_S elements are already tight in the specified subfamilies. For old pairs, first-four realizers reverse all incomparable pairs. For old x and p_z with x not≤z, one first-four order places z before x (all if z<x), hence p_z before x, while every mandatory order places x before p_z. For two duplicates whose source elements are incomparable, first-four orders provide both directions. For comparable distinct source elements, first-four orders and a reverse-order mandatory extension give opposite directions. A duplicate versus an anchor a_i outside J has opposite directions in L_i and another first-four order; anchors in J are actual predecessors. A duplicate versus b_j with j∈J has opposite directions in L_j and every first-four order. All other b's are successors. A duplicate versus y_S has opposite directions: it follows an early y_S in an order indexed in S, and precedes a late y_S in a first-four order indexed outside S. Old pairs versus anchors/y's have both directions as before. All incomparable pairs therefore have both directions, proving dimension exactly m. This argument depends only on source dimension, not the YES/NO answer.

Together with the source planar linear-vertex-arboricity reduction and the NP certificate, this proves part (ii). The height-four rather than height-three bound accounts for the duplicate layer; no height-three claim is made for r>2.

Diagnostic: [neutralized gadget replay](../sims/shared_storage_complexity_agent10.py) checks 560 deterministic random source posets across m=4,...,10 and 2≤r≤m−2, with 15,985 vertices and 92,946 strict relations. It checks full transitive relation, permutation/extension validity, exact realizer property, new-element tightness, source-pair tightness, neutrality and all candidate hit sets. This is supplementary; the all-order reduction is analytic.
