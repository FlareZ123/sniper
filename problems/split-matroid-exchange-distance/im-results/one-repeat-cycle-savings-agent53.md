# One-repeat common-blocker cycles: productive savings

Agent 53, 2026-12-10, Issue #4120. **Author-level unbounded partial theorem. Independent review and external priority not established.** No resolution of the unrestricted original.

## Theorem

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases. Suppose every indexed pair is disjoint; each row at both endpoints has exactly one globally repeated label (multiplicity >=2) and two unique labels (multiplicity one); and every row has a common blocker in both orientations. A forward blocker b in X_i rejects every replacement of a desired y in Y_i by b at every source donor of y, including collision. Reverse blockers interchange the endpoints.

Then repeated labels induce the same partition of row indices into groups at both endpoints, with a fixed-point-free permutation of repeat labels between groups. All groups of a permutation cycle have the same size >=2. The sharp d(X,Y)<=3(k-1) bound holds whenever **k>=34 or there is a repeat permutation cycle of length >=4**. Thus only a finite short-cycle core k<=33 remains in this both-common subclass.

We use the earlier author-level arbitrary-repeat discrepancy theorem d(U,V)<=W(U,V) of [A32](unrestricted-discrepancy-agent32.md), exact blob 3930f93271abc9fc89cf80678ef53ab2e0a1c158, where W is the number of wrong indexed incidences. Our construction produces three more agreements than exchanges; that theorem completes the route. No nonhereditary induction is used.

## 1. Repeat groups and arcs

Write u_i,v_i for the repeated source and target labels at row i. Fix a repeated desired label v. The common blocker of any of its target holders is absent from every source donor of v: a unique blocker appears only at its own row, which lacks v; a repeated blocker differs from v and cannot occur in the same row. The same donor residual unique pair can have only one genuinely forbidden completion. Thus all target holders of v have the same blocker, necessarily repeated because there are >=2 such rows. This proves their blockers are their u_i and v_i=v_j implies u_i=u_j. Reverse gives the converse.

For a group G, let u_G,v_G be its repeat colors. Let tau(G)=H when v_H=u_G. This is a fixed-point-free permutation and |G|=|H|. Along a cycle G_0,...,G_{t-1} with tau(G_i)=G_{i+1}, the source color is u_i and the desired color is u_{i-1}. Every original source unique pair P in G_i has forbidden completion u_{i+1}: this is the common blocker of a target holder of u_i. Thus P is legal with any repeat color other than u_{i+1}.

Each unique label defines an arc from source row to target row. Every row has two incoming and two outgoing arcs, counted with multiplicity; full wrongness excludes loops. **No arc goes from G to tau(G).** Otherwise a source row {u_G,a,b} with a unique desired in tau(G) would have both u_G and a desired at the same target row. Its blocker u_{tau(G)} would force distinct forbidden triples {u_{tau(G)},a,b}, {u_G,u_{tau(G)},b} sharing two elements. Contradiction.

## 2. Saving budget

Initially all 3k incidences are wrong. A sequence of l exchanges producing A indexed agreements can be completed using at most 3k-A exchanges. Hence A-l>=3 suffices. Repeat-only exchanges preserve unique agreements; unique-only exchanges preserve repeat agreements. Our gadgets only touch original unique pairs when first changing a row's unique labels.

## 3. Long repeat cycles

For t>=4 choose one original row in each group (a layer). Swap repeat colors of rows 0 and 2, then rows 1 and 2. Rows 1,2 now have their targets; row 0 holds u_2. Exchange row 0's repeat with rows 3,...,t-1 in order. All nonpivot rows obtain their targets, except the first intermediate at row 2 holding u_0, legal since t>=4. Row 0 only receives colors different from its forbidden u_1 and ends with u_{t-1}. Cost t-1 for t agreements, one saving. Layers are disjoint.

Three long layers suffice. Otherwise if a long cycle exists it is a single cycle of group size two. Sort both layers for two savings. If a three-cycle remains, Section 4 gives another saving; if a two-cycle remains, Section 5 gives another, with recipients allowed among repeat-correct rows. If no short cycles remain, Section 6 supplies the third saving.

## 4. Prepared three-cycle layers

At a row in a three-cycle, original pair P forbids successor color w, distinct from current u and target v. A swap of one unique label changes P while retaining one original unique, so the new pair is legal with w by packing. Require also legality with u,v. The prepared row can pivot a three-cycle layer: exchange its repeat with the successor (fixing that row), then predecessor (fixing both others). Other layer rows have original pairs legal with their target colors.

Suppose S original unused rows remain in complete layers of three-cycles. A pair of rows is eligible if they can pivot distinct layers: different cycles are eligible; a common cycle is eligible if >=2 layers remain. A fixed row supplies at most four forbidden cross-pair incidences for its side of a preparatory unique swap: two retained unique labels times two colors u,v; each pair of retained unique and color permits at most one forbidden completion. By uniqueness each such incidence is counted for only one partner row and blocks at most one of the four possible one-unique swaps with that partner. Every unordered pair with no swap legal at both current and target colors on both sides therefore consumes >=4 incidences. Summing both sides, the number of bad pairs is <=S.

If b cycles have exactly one remaining layer, eligible pairs number choose(S,2)-3b, with 3b<=S. For S>=6 this exceeds S, so a good eligible pair exists. Perform its one preparatory swap and sort the two layers with four repeat exchanges. Choose other layer rows untouched; eligibility guarantees this. Six repeat agreements in five moves save at least one. Mark both layers used; remaining rows form complete layers, and only the two pivots had unique pairs changed. Repeating while >=6 rows remain yields floor(k_3/6) savings, where k_3 counts rows of three-cycles, stopping after three savings if possible.

## 5. Productive two-cycle gadgets and the finite core

In paired groups G,H=tau(G) of a two-cycle, an original pair forbids the other repeat color. Any one-unique swap changing the pair while retaining its current repeat and basis status makes the new pair legal with the target repeat: it shares that repeat and its retained unique with the distinct original forbidden triple.

Let untouched two-cycle row i contain a unique a desired at row j, whose unique pair is still original. Its repeat may already have been corrected in a long or three-cycle. If the original groups differ, the common blocker u_j rejects a at source i={u_i,a,b}, forcing {u_i,u_j,b} forbidden. Thus either unique label of j can replace a legally at i. At j at most one of the two ways to insert a is forbidden (both possible new triples share current repeat and a). A productive exchange is therefore possible. If the original groups agree, both rows have the same unchanged repeat: the two choices of outgoing unique at j give two swap options, each with two resulting triples. Two forbidden triples blocking the two options would share a repeat and retained unique if on the same side, or share a repeat and exchanged unique if on opposite sides. Packing excludes this. In either case the exchange fixes a at j and changes both original unique pairs.

Choose untouched i in G and i' in H with distinct recipients j,j' of their outgoing unique arcs, each still with its original unique pair. No arc from i reaches H or from i' reaches G, and no loops exist, so j,j' are outside {i,i'}. The disjoint productive swaps prepare i,i' and gain >=2 unique agreements. Exchange their repeats to fix both. This four-row gadget gains >=4 agreements in three moves, saving one. Recipients retain their repeat colors.

When no unique pairs have been changed, such recipients always exist for a pair of groups: if both donors had only the same recipient, that row would have >=4 incoming unique arcs, impossible. This covers the two-cycle needed in Section 3 (long repeat sorting changed no unique pairs).

For the general count, first do g three-cycle gadgets unless already finished. They use 6g rows but change only 2g unique pairs. Next do f two-cycle gadgets, each touching four more original unique pairs. Let U be the rows whose unique pairs have been changed, h=|U|<=2g+4f; at most u<=4f two-cycle rows lie in U. Outside U unique pairs remain original, and any two-cycle row outside U also retains its original repeat.

Assign deficit weight 1 to a two-cycle row in U; otherwise assign half the number (0,1,2) of its outgoing unique arcs reaching U. A row is available for preparation precisely when its weight is <1. Total weight over the k_2 two-cycle rows is <=u+h, since every row in U has two incoming arcs.

If a pair of groups of size m>=2 fails to provide a gadget, its total weight is >=m. If one side has no available donor, that side alone contributes m. Otherwise every available donor on both sides must have precisely the same singleton available recipient (two distinct choices would give a gadget). Indegree two implies at most two such donors, exactly one per side, each with another arc to U; their weights are >=1/2. All other rows have weight 1. Thus the total is >=2m-1>=m. Summing failed group pairs yields k_2/2<=u+h and k_2<=4g+16f.

If the algorithm stops before three savings with no long cycle, then g+f<3, k_3<6g+6, and k_3 is zero or >=6 (initial group sizes >=2). Failure of the two-cycle search implies k_2<=4g+16f, including k_2=0. If g=0 then k_3=0,k_2<=32. If g=1 then k_3<12,k_2<=20. If g=2 then k_3<18,k_2<=8. In all cases k<34, proving the threshold.

## 6. Flexible unique pivot

Suppose compatible U,V agree in their repeated label at every row and all other labels are globally unique. Match each row's wrong unique labels bijectively to missing ones by legal single replacements. For one wrong label the target is legal. For two, the allowed 2-by-2 matrix is the complement of a partial matching of forbidden entries by packing, so it admits a perfect matching. The choices define a permutation of wrong unique labels, partitioned into cycles; each slot is a wrong occurrence and its assigned incoming label.

A slot is flexible if its current row accepts any other wrong unique label not already in that row in place of its outgoing unique label, keeping the other unique and repeat. For example, a forbidden triple of this retained pair with a different repeat certifies flexibility. Take a permutation cycle containing a flexible slot. If the pivot row occurs twice, switch its two assigned missing targets, splitting the cycle in two. Choose first the child containing the flexible outgoing slot (assigned the other missing label, legal by flexibility). The pivot's other unique label is not a mover in that child. All other rows retain the original one-slot or two-slot feasible endpoint condition: either individual replacement is legal and both together give the target.

With the pivot occurring once, sort that child by star swaps: pivot gives its current mover to the row whose next desired label is that mover, receiving that slot's old label; repeat until pivot receives its own assigned desired label. At each step a nonpivot row undergoes an original legal single replacement or completes its two-slot target. Since moving labels are unique and desired labels were initially missing, there are no collisions. The pivot keeps its original retained pair and accepts each mover. Thus s slots give s agreements in s-1 swaps, even if other rows appear twice. Apply the discrepancy theorem to the remainder: d(U,V)<=W(U,V)-1.

Return to the single long repeat cycle of group size two. After its layers are sorted, let Z be the intermediate tuple, with repeats from Y and unique pairs from X. If any cross-group unique arc i->j exists, consider Y->Z. At Y_j the unique mover a must go to row i. Reverse common blocker v_i differs from v_j since groups coincide. Its genuine rejection at Y_j forces the retained pair plus v_i to be forbidden, hence certifies flexibility. Therefore d(Z,Y)<=2k-1; the repeat sorting cost k-2, so d<=3k-3.

If there are no cross-group unique arcs, each group's two rows exchange disjoint unique pairs by full wrongness. At Z both rows have the same correct repeat. Swapping the two unique pairs costs two exchanges: at least one of the two intermediate pair partitions gives bases in both rows, by equal-color packing as in Section 5. This gains four agreements for two exchanges, more than the required extra saving.

## 7. Weaker necessary condition in minimum counterexamples

Both-orientation common is a genuine restriction. But in a globally minimum counterexample with one repeated label per row, each row must be common in **at least one** orientation. Use the allocation-hard classification in [A32](uniform-multiplicity-agent32.md), blob 8663924fa992b7f3f2acc8893d12d3172b8ff82c, and bidirectional scheduling [A38](shared-donor-bidirectional-agent38.md), blob 4130e2ca7aa9c252afa50d5e4fba5cfae2f6f57e. A repeated desired label has >=2 donors, each with two unique residual labels disjoint from the receiving old row, and >=2 admissible old labels at each donor. Twin singleton neighborhoods could only involve the two unique desired labels. Their common rejected pair must be old repeat u (collision) and one old unique a (genuine rejection), forcing forbidden triples {u,a,p}, {u,a,q} with distinct p,q (even if the desired uniques share a donor, p,q are its distinct unique labels). Packing excludes this. The fresh grouped-filler trap requires every donor except the distinguished double donor to admit only one old label, impossible since the desired repeated label has >=2 donors each admitting >=2. Thus allocation infeasibility implies a common blocker. If neither orientation had one, both allocations would be feasible, hence a direct correction in one orientation, contradicting global minimality by deletion of that corrected row.

The next tasks are to handle one-sided common rows or upgrade them to both-sided structure, and settle the bounded short-cycle core of the both-common case.

The arithmetic sublemmas are kernel checked in [RepeatSavings53.lean](../sims/RepeatSavings53.lean), Lean 4.36.0-rc2 with only propext and Quot.sound. The structural/exchange arguments are analytic; not claimed end-to-end formalized. Earlier discrepancy theorem remains an explicit dependency. No verified-original increment.
