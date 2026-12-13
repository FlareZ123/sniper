# Near-saturated lower quotas: sharp diameter when the slack row is aligned

Agent 143, 13 December 2026, issue #4120. **Author-level analytic theorem**, independent review and external priority assessment pending. Extends the uniform-hyperplane result to arbitrary lower-rank presentation quotas when the single slack row is at the same physical index in both endpoints. Misaligned lower quotas are not claimed here.

## Theorem

Let M be an elementary split matroid of rank r, given by quotas (F_i,q_i) with pairwise intersection bound |F_i ∩ F_j| <= q_i+q_j-r. Let F be a presentation quota of cap q (1<=q<=r-1), and X,Y compatible ordered k-tuples of bases. Write t=r-q, s=t+1. If mu(F)=qk-1, there is exactly one slack row (q-1 F labels and s outside labels); every other row is tight (q F labels and t outside labels). If the slack index is the same in X and Y, then

    d(X,Y) <= r(k-1).

No distinct-occurrence hypothesis, rank restriction, or additional intersection slack. The result also applies whenever all tight product sets are bases, and the rank-s contraction by the F-part of any feasible slack row is paving on the outside labels. k=1 is immediate.

### Geometry and cycle facts

Every tight product set is a basis: another cap q' sees at most (q+q'-r)+t=q' labels. If A is a feasible F-part of a slack row (size q-1), then the contraction N_A=(M/A)|O, O=E\F, has rank s, and every (s-1)-subset of O is independent, by extending A by one F label to a tight basis. Thus N_A is paving, and for a current outside basis B and missing label b, at most one outgoing a in B has B-a+b nonbasis. Otherwise two distinct dependent s-sets share s-1 independent labels, so their hyperplanes coincide and contain B, contradiction. For a fixed feasible outside set B, the F-layer of the slack row is the arbitrary matroid (M/B)|F of rank q-1 (F spans rank q and B has rank s, with union of rank r). All other rows are free in each layer.

Use the triangular free-pivot theorem [here](triangular-uniform-hyperplane-agent143.md). For either layer, write W for the sum of row discrepancies, D for the largest tight-row discrepancy. If both endpoints at the constrained slack are bases with the other layer fixed, that layer sorts in <=W-D exchanges.

For intermediate endpoints whose slack target may be a nonbasis, construct the legal directed graph on actual labels: a->b tagged by row i if a is currently wrong there, b is missing there, and replacement is a basis. Every legal cycle contains a tight row, since the outgoing and incoming label sets at the slack are disjoint. A globally shortest legal cycle is label-simple; each tight row occurs at most once (crossed chords shorten it). For repeated visits at the slack, no forward chord is legal, so the fundamental circuits avoid earlier removed labels and every subset of indicated changes is feasible, as in the triangular theorem. Choose a tight pivot and use the literal star rotation of length m-1 for an m-edge cycle; the precedence path handles internal labels already present at the pivot. Thus every such rotation corrects m memberships for m-1 swaps without moving the other layer.

### Two facts about the legal graph

Hold the F-part A fixed and let B,E denote current and target outside sets at the slack. Put d=|B\E|.

**Fact 1 (stall only at one discrepancy).** If d>=2 there is a legal cycle. Tight rows admit arbitrary local bijections of wrong to missing labels. The slack row has at most one rejection per incoming label. If its legal graph has a perfect matching, the chosen local matchings together balance at every actual label, and decompose into directed cycles. Otherwise Hall can fail only for the entire missing set: one outgoing a0 rejects every incoming, and all other outgoing labels accept all of them. Match d-1 of them and leave one incoming b0 unmatched. The chosen edges balance except for excess +1 at b0 and -1 at a0, so decompose into cycles and one simple b0-to-a0 path. Any matched slack edge on a cycle suffices; otherwise take a matched slack edge c->e on the path (there is one since d>=2), replace it by c->b0, and close the preceding segment to a legal cycle. If d=0, any remaining discrepancy is solely among free rows, which likewise yields a cycle. Thus if there is nonzero remaining outside discrepancy but no legal cycle, d=1 and its sole proposed replacement is blocked.

**Fact 2 (no full-support double visit at d>=3).** Suppose d>=3. A globally shortest legal cycle cannot both visit every tight row and visit the slack at least twice. If there is a legal cycle with one slack visit, choose a shortest free-row path from its incoming label b to outgoing label a; it has distinct physical rows (cross a repeated free row to shorten), so the cycle length is at most k. A cycle visiting every tight row and at least twice the slack would have length >=k+1.

Otherwise decompose arbitrary free-row bijections, omitting the slack, into cycles and d paths from the distinct missing slack labels b_j to the distinct wrong slack labels a_j. Each path is nonempty. For every b_j, any reachable wrong slack label must equal its unique rejected a_j; otherwise closing by a->b_j gives a legal one-slack cycle. Therefore chosen paths with distinct endpoints cannot share an actual label, because either prefix could follow the other's suffix. They cannot share a physical free row either: both incoming/outgoing pairs are free in that row, so cross to the other path's suffix, again reaching a different a_j. Shorten each path to be row-simple. Two of these paths close to a legal double-slack cycle by the crossed edges a_1->b_2 and a_2->b_1, each permitted because its incoming rejects only the original matched outgoing. This cycle misses at least one free row of a third path, so has length <=k. The same strict length contradiction proves Fact 2.

### Aligned routing

Let A,C be source and target F-parts, B,E source and target outside parts of the slack. If C union B is a basis, sort F then outside; if A union E is a basis, sort outside then F. In either case cost <=W_F-D_F+W_O-D_O, which is <=r(k-1), since in each layer the agreements plus maximum tight discrepancy are at least the tight row size.

Otherwise hold A fixed and repeatedly apply globally shortest legal outside cycles until C union B_current is a basis or no cycle exists. At every endpoint the slack is feasible under A. In the first outcome sort F, then finish the outside layer. Every precycle decreases a chosen initially maximum-discrepancy tight row's outside discrepancy by at most one, so combined outside cycle savings are at least D_O, and the sharp bound holds.

In the second outcome, Fact 1 gives d=1. Write B_current=B, E=B-a+b. The free graph contains a shortest path P from b to a, by arbitrary free-row bijections and imbalance. P is label- and row-simple (free-row chord shortcut). Removing its incidences balances all remaining free-row discrepancies and all actual labels, after removing the unique slack discrepancy as well. If any remained, their arbitrary bijections would give a legal cycle, contradiction. Hence P accounts for all remaining free-row wrong incidences; every tight row has remaining discrepancy at most one. Let P have l free-row edges.

The first free row of P holds b, and has only s-1 outside slots, while B∩E has s-1 labels disjoint from b. Choose a common label x in B∩E absent from that row. The outside set B-x+b is compatible with both A and C: in N_A the blocked a->b is the unique rejected outgoing; in N_C, B is dependent but E independent, so b lies outside the hyperplane spanned by any s-1 elements of B, and replacing any x gives a basis.

If x is an interior label of P, split P there into two cycles, first closing b...x by x->b at the slack and second closing x...a by a->x at the slack. Execute the first, sort the F-layer, then execute the second. The free row supports of the two cycles are disjoint, and the slack endpoints are exactly the common feasible intermediate and final basis. These two rotations cost l total outside exchanges.

If x is not on P, close P by the two adjacent slack changes a->x, x->b. The augmented label-simple cycle has l+2 slots. Use the first free row of P as pivot. The precedence edge for internal x (absent at this pivot) forces the operation x->b at the slack before a->x. Pause after x->b and sort the F-layer; then resume the rotation. Both slack states are bases with their respective F-parts, all free rows remain tight, and the F-sort does not change any outside label or precedence. Cost l+1 outside exchanges. Thus the stalled phase costs at most its remaining outside discrepancy l+1, rather than saving a cycle.

### The missing unit of savings

Let c be the number of precycles. Since each visits a tight row at most once and the residual tight discrepancy is <=1, c>=D_O-1. Thus the total bound is initially

    W_F-D_F + W_O-D_O+1.

Put T_F,T_O for original agreements. Always T_F+D_F>=q, T_O+D_O>=t. If k>=3 and either layer has any agreement, its inequality improves by one: if D equals the tight size this is immediate; otherwise every one of k-1 tight rows has at least size-D agreements, giving T+D>=size+(k-2)(size-D). Therefore the possible extra unit is paid. If k=2, outside slack discrepancy equals the other row's outside discrepancy D_O<=t, by equal multisets. Thus T_O+D_O=s+t-D_O>=s=t+1, again paying the extra.

It remains only the fully wrong case k>=3. Initially each tight row has t outside discrepancies and the slack has s=t+1. If c=t-1, every precycle must visit every tight row (all finish with at most one wrong), and the slack's discrepancy must decrease from t+1 to 1 in only t-1 cycles. Some precycle visits the slack at least twice, when its current discrepancy is at least three, since it leaves at least one wrong outside label. This violates Fact 2. Hence c>=t=D_O, and the stalled route saves the required D_O after all. The bound is <=r(k-1) in every case.

All steps are polynomial in k, r and the explicitly appearing label count using basis queries and BFS. The proof uses literal distinct labels in each row; repeated actual labels across different physical rows do not change the path/flow arguments.

## Reproduction and scope

[Constructor and diagnostic](../sims/aligned_quota143.py), command: python3 sims/aligned_quota143.py --trials 10000. 5,867 valid random rank-3..10 instances (1,039 fully wrong), plus 42 deliberately crossed fixtures (21 fully wrong), including disjoint-support blocked one-slack paths forcing double visits. Totals: 48 crossed cases, 42 double visits, 47 stalls and external detours, 1 unblocked case. Every exchange and endpoint checked, all costs <=r(k-1); separate earlier seed run exercised the split-detour branch twice. Exact forced fixtures satisfy the quota intersection bound. Random tests are diagnostics, not the proof.

Remaining obligation: misaligned slack for arbitrary lower quota, especially multiple outside slots and repeated labels. The previously proved uniform-hyperplane theorem handles q=r-1 without alignment, and saturated quotas require only uniform layer sorting. No unrestricted original-solution increment; review/priority pending.
