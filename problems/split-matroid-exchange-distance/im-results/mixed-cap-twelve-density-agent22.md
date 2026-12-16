# Mixed cap-twelve witness density and coordinated outsider routing

Agent 22, 2026-12-14 UTC, issue #5104 follow-through. Author-level analytic partial result conditional on pinned geometric and discrepancy theorems; independent review pending. No new full-original solution count.

## Statements

In a minimum simple-disjoint rank-three counterexample to 3(k−1), assume every selected witness line has q≤6 paired rows. Then every OO label internally eligible in both orientations occurs in a complete coincident two-OO double block: both witness groups consist of the same two indices and the two outsiders are exchanged labels in both directions. No singleton-OO coincident block is possible, even with arbitrary mixed group multiplicities.

If every selected actual line has size at most twelve, let t count triple-center groups over both families. Necessarily

    k ≤ 17t + 42.

A stronger explicit weighted density inequality appears in section 5. This excludes all sufficiently sparse-triple profiles, and quantifies the remaining mixed-multiplicity obstruction to the all-length cap-twelve theorem. It does NOT prove the whole cap-twelve theorem.

Use A42 [clean matching](unrestricted-clean-witness-matching-agent42.md), blob 0e81affac1d204f668d7d6dbee8d4b23c56dba0f; [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md), 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d; [q≤6 triple support](sharp-length13-matching-packing-agent42.md), c132d331a25162d0a3e9c2b4e3dd6f7b60a5dadf; A38 [mutual OC pairs and local dirty budgets](oc-mutual-capacity-length20-agent38.md), 8b5fe72ae2349e4636e26c4c08974d4b427fcd18, and [joint states](joint-witness-length21-agent38.md), a8f8bcad1963345ba4bfe58662e34eba4b5a566a; [9/8 discrepancy](short-chord-nine-eighths-agent38.md), 4364b334441f397288bdd2066ca49c7fff4f2b69. The good-tail free-owner exclusions are A144 [cofree matching](cofree-matching-agent144.md), 03b18c4f4d28a444bbe64f3baaa9b7c12771d2eb. This extends the two-layer construction in [all-double routing](all-double-routing-agent22.md), 66d362602f37171f0dafe301c932280ac5244634. All counts below use full eligibility, not arbitrary selected two-demand subsets.

## 1. Complete OO coincidence at q≤6

A singleton group has no internal arc. A triple-center group has q=6, all centers clean, all six available paired-row outsiders eligible, and hence all three center outsiders are OC (the reverse analog is CO). Consequently an OO label eligible internally in both directions belongs to double groups in both. Write it x_i=y_j with i≠j, and the two groups are {i,j}, so H_i=H_j and K_i=K_j. Here x_i and y_i denote the X and Y center outsiders.

Any CO center label of X_i would be eligible internally in reverse from the other member j of its K-group, but the sole Y_j outsider is x_i, which is OO. Thus both X_i center points are CC, giving two eligible bad external arcs. The clean-source at-most-one-bad rule forces i forward dirty, so its Y outsider y_i is eligible. If y_i is CO, its reverse internal arc is from i to the other K-group member j, making y_i an X_j center point on H_j=H_i; it cannot then be a forward eligible outsider. Hence y_i is OO, and its eligible forward internal arc must come from j, so y_i=x_j. It is also reverse eligible internally since the reverse witness groups coincide and the source outsider is in the other row. Both centers are dirty in both directions. This argument did not require the other groups to be doubles.

## 2. Exact group inventory and exceptional budget

All variables count across both orientations unless stated otherwise. There are a singleton groups and t triple groups. Partition the double groups into:
- d0 groups with zero OO outsiders (two mutual OC arcs, transposed CO).
- G groups supporting an opposite good arc: one OC internally eligible outsider, one OO outsider missing internally in BOTH orientations. Indeed the opposite good tail is clean with the source outsider as opposite free label; its owner cannot be the head or tail, so its own internal arc is absent, and the same label is ineligible in reverse. Each such group supports exactly one opposite good arc.
- n1 other groups with exactly one OO outsider; write u1 for those with that outsider missing, V=n1−u1 for those with it eligible on this side.
- n2 other groups with two OO outsiders excluding complete coincident blocks; write u2 for the total missing outsider occurrences on these groups.
- 2c groups forming c complete coincident OO blocks of section 1.

A triple group has a loopless internal functional digraph on three vertices, with all labels OC. It is either a 3-cycle or has a mutual pair plus one extra arc. Let L count the latter (one collision). Any opposite good arc has reciprocal internal support on a double or triple group. Let H count those supported on triples; H≤t by the q≤6 support theorem. Set E=a+u1+u2. Then total good count is G+H and total missing internal count is G+E. The full eligible count inequality e+g≥k+F on both sides gives E≤H≤t.

The doubly missing OO labels that have both their groups of type G are paired bundles (exactly two G occurrences per bundle). Let U count unpaired G groups; each has a doubly missing label whose other occurrence consumes E. Thus U≤E and there are (G−U)/2 bundles. Every OO occurrence outside complete coincidence blocks and paired G bundles is a label with at least one exceptional missing occurrence: otherwise it would be either doubly eligible (section 1), paired G, or a G missing label that is not missing in reverse (impossible). Counting the two endpoint occurrences of each such label gives

    a+n1+2n2+U ≤ 2E.
    2k = a+2(d0+G+n1+n2+2c)+3t.
    2b = a+G+n1+2n2+4c,  where b=|O_X∩O_Y|.

Let T0 count G groups whose own dirty count is zero. Its own dirty count is ≤1, since q≥2w+D+u and u=1. The total dirty count on both families is ≥2b+H−E: each eligible OO and each good arc targets a distinct dirty vertex (unique opposite outsider). On each group subtract its OO count from its dirty count. The upper bounds are: singletons zero; triples zero; d0 at most two; G at most zero, minus one for each T0; n1 at most one if eligible (V) and zero otherwise; n2 at most minus its missing count; complete coincidence blocks zero. Consequently

    T0+u2+H−E ≤ 2d0+V.

This uses only q≤6, not actual cap twelve.

## 3. Baseline and one-sided OO agreements

For each double with at least one OC outsider swap both outsiders on its chosen line, giving all its OC agreements. For each triple, a 3-cycle is realized in two swaps giving three agreements; the collision case swaps the mutual pair in one giving two. Skip singleton groups and n2 groups. On every complete two-OO block swap the outsiders in exactly one orientation to give both OO agreements. All operations retain each row's center pair and are legal, and the OC/CO agreements survive because center points remain unchanged.

The cost C0 and upper bound W0 on residual discrepancy are

    C0=d0+G+n1+2t−L+c,
    W0=k+2b+L−2c.

For each of the V n1 groups with an eligible OO outsider, the baseline swap also moves that OO label into its opposite owner row. Its opposite occurrence is internally missing (otherwise section 1 applies); that group is not G (G missing labels are missing both ways), nor a triple, nor another V source group. It is either a singleton/n2 where no swap was planned, or an n1 with missing outsider where we omit its swap, saving one cost and losing one OC/CO agreement. Distinct such labels demand distinct omissions if their opposite groups are n1 (only one OO there). Keep all V source swaps. The OO agreements survive, because their opposite owners' outsiders are unchanged. Each such gain improves the scaled potential 16C+18W by ≥16, whether or not an omission is needed. No baseline CC agreement was counted.

The baseline surplus above 48k is exactly

    base=16C0+18W0−48k
        =3a+4G+4n1+6n2−14d0−13t+2L−8c.

## 4. Modify paired G bundles, even with mixed extra groups

Here assume actual cap twelve. For a paired G bundle let the missing OO be x_i=y_j, with X primary group {i,p} supporting reverse good i->p, Y primary group {j,q} supporting forward good j->q. A144's exclusions imply i,j distinct, j not in {i,p}, i not in {j,q}. The forward-good tail j has one good center label a_j=y_q. Its other center label b_j is CC: any CO center label of X_j must be reverse internally eligible from the other member q of its Y group, whose only outsider is a_j. Thus the other arc, on b_j, is eligible and bad. If its Y owner is l, the pair-line H_l through the other X_j points intersects H_j in a_j, and badness forces a_j∈H_i=P_X(x_i). If the X primary group has own dirty count one, q_{H_i}≥6, so cap twelve means H_i has six paired rows and no singleton points. Since H_i≠H_j, its pair incidence at a_j must be the other pair-line H_l. Thus l∈{i,p}.

Exactly as in the all-double route, keep all three on-line pairs of X_i,X_p,X_j on H_i fixed. If l=i swap x_i and b_j, gaining two agreements in one swap (type A). If l=p rotate the outsiders x_p to i, b_j to p, x_i to j, gaining three in two swaps (type B). Omit the Y primary swap. The transposed modification is also available if its primary group has own dirty count one. Both replace the baseline two swaps/two agreements. Delete options whose extra row is in a triple or in a V source group, in order not to disrupt those routes.

The extra row j cannot be in a d0 group: its OC-mutual pair forces their indices onto the same opposite K-group, which is {j,q}, contradicting the external good arc j->q. It also cannot be in a complete coincident OO block (the opposite group would coincide). Similarly, the two vertices of a mutual OC pair in a collision triple cannot be extra rows. Each V source group has an eligible OO arrival, so at least one of its two members is dirty; at most one can be an extra row, which must be a good tail and therefore clean. Each extra row occurs in at most one option in its orientation, because paired G missing labels and good tails are bijective there. Hence the number N of remaining options satisfies

    N ≥ G−U−T0−(3t−2L)−V.

Options are vertices in two layers (X,Y). Join opposite options of the same bundle by a vertical edge. Within one layer add a conflict edge if an option's extra group is another option's primary group. Each option has at most one outgoing horizontal edge; each induced subgraph has at most as many horizontal edges as vertices, plus at most half as many vertical edges. Thus every induced subgraph has average degree ≤3. No K4 is possible: within a layer a K4 has too many edges, and a cross-layer K4 requires a vertex with at least two vertical neighbors. This graph is 3-colorable: a vertex-minimal non-3-colorable induced subgraph has minimum degree ≥3 and hence is 3-regular; Brooks' theorem then requires K4. A largest color class gives M≥N/3 compatible options.

Their primary groups are disjoint in each orientation, and the extra rows are distinct and never in another modified primary. Two options using different extra rows of the same unmodified group are harmless. For each extra group omit its standard swap if still planned. Such a group is either singleton/n2 with no standard swap, or G/n1 with a single-swap, single-OC-agreement baseline (not V); hence each additional omission saves one swap and loses at most one counted agreement. Count these additional omissions by S≤M, excluding any already omitted by one-sided OO routing or the opposite option of a modified bundle.

Check agreement survival explicitly. Standard OC/CO agreements survive opposite modifications because a primary move changes only outsiders and an extra move only a CC label. Each gained missing OO stays in the unchanged opposite owner row (its group swap was omitted; an extra move alters only a CC center point). A gained CC label from an X modification belongs originally to Y_i or Y_p; Y_p is reverse dirty, not an extra row, while Y_i can be an extra row only for the opposite modification of the same bundle, excluded by the vertical edge. Thus these CC agreements survive and cannot be double-counted across the orientations. The same argument applies transposed. The earlier V-source OO agreements survive: we do not modify their source groups, and the missing opposite occurrence cannot be in a primary G group. Any extra move in the opposite receiving row keeps its outsider unchanged. Coincident block agreements survive as their groups cannot be extras or primary. Hence all asserted gains and losses refer to distinct actual indexed agreements.

With A+B=M modifications by type, compared to the baseline route the one-sided step improves scaled potential by ≥16V; type A improves by 16, type B by 18; each extra skip worsens it by at most 2. Therefore for resulting cost C and residual W,

    16C+18W−48k ≤ base−16V−16A−18B+2S
                 ≤ base−16V−14M.

## 5. Necessary density inequality

If W=0, the cost is at most C0≤2k, which already fits for k≥3. Otherwise the 9/8 discrepancy bound gives completion cost ≤floor((9W−2)/8), since the decomposition has at least one cycle. The total fits 3(k−1) whenever 16C+18W−48k≤−30. A minimum counterexample therefore requires the even surplus to be at least −28. By the upper bound above and 3M≥N,

    14(G−U−T0−3t+2L−V) ≤ 3(base−16V+28).

Insert the expression for base, row count and n1=u1+V, and use the dirty bound in section 2. This gives

    2k+12d0+20c+22L+6V+14u2+14(H−E)
      ≤ 10a+14u1+20n2+6t+14U+84.

By a+u1+V+2n2+U≤2E, the RHS is at most 20E−10V+4u1+4U+6t+84. Since u1≤E, U≤E, E≤H≤t, conclude the stronger claimed inequality

    2k+12d0+20c+22L+16V+14u2+14(H−E) ≤ 34t+84.

All added terms on the left are nonnegative. In particular k≤17t+42. The sparse-triple regime and many additional weighted profiles are excluded. This is a new cap-twelve mixed routing obstruction; it has no claim for cap thirteen singleton exceptions or the full original.

## Lean numerical core

[MixedCapTwelve22.lean](../sims/MixedCapTwelve22.lean) checks seven declarations: exceptional budget, exact baseline expansion, modification potential, integer route threshold, necessary route inequality, strong weighted density, and k≤17t+42. Local Lean 4.36.0-rc2 PASS, only propext and Quot.sound; no sorry/custom axioms/native_decide. The geometric and graph coloring arguments are analytic, not claimed formalized in Lean. Independent persistent review requested.
