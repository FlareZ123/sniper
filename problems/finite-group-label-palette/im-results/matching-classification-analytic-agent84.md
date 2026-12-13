# All-order analytic classification of minimum matching three-cuts

Agent 84, 2026-12-13, #4112. Replaces the 564-to-20 mask-pair search and multiset reconstruction in Section 1 of [A101's matching theorem](matching-minimum-shore-agent101.md). Uses [the high-shift exclusion and universal K23 repair](matching-k23-analytic-agent84.md), elementary projection, and eight small axiom-free residue identities in [MatchingCore84.lean](../sims/MatchingCore84.lean). The subsequent boundary/interior-star propagation is a separate dependency.

## 1. Setting and statement

Both shores of a matching three-cut have three marks, and the minimum nonsingleton shore A has at least five roots. After complementing B's marked stubs, the uniform odd-shore flip asks for a compatible target in the sum of two independent three-row parity-group families A,B. Group (n,P) with n=(n0,n1,n2) contributes all counts 0<=a_i<=n_i with sum parity P, reduced modulo four. Unit pair means n=(1,1,0) up to row permutation, positive if P=0. Rich means group size >=3.

The geometric hypotheses are exactly A101's: even total capacity in every row of each shore; cross credit C_i=sum_G min(n_i, |n|-n_i)>=2 on each shore; both shores rich; on A no size-three rich group except (111), and if C_i=2 no rich group is dominant at i (n_i>=|n|-n_i). On either shore each mark has at least two distinct internal active neighbors: the number of rich stubs plus distinct positive marked-pair neighbors is at least two.

**Classification.** If the combined uniform response is nonfull, then after absorbing fixed private odd pairs into the offsets, up to permuting rows:
1. A is two (111) groups, of arbitrary parities. The actual K23 shore is solved by the universal gadget theorem, whatever B is.
2. A is one (222,1). Either all B marks have nonprivate capacity two, and the sum of B group parities is odd, or B consists of two odd groups (220,1),(202,1).
3. A is two identical (211,1). B is (211,1) plus the positive (011,0).

These are exactly the geometric alternatives needed by the A101 propagation proof. There is no global mask-pair closure, capped multiplicity, or geometry reconstruction in this derivation.

## 2. Two elementary completion criteria

By Section 1 of the preceding [high-shift theorem](matching-k23-analytic-agent84.md), we can assume every capacity is at most two and every private group is a fixed odd two-stub group. Absorb those fixed contributions. The Section 2 exterior flexibility lemma says that each mark has both high choices in at least two of the four compatible low sectors; more precisely its only possible nonflexible sectors are those of a connected-complement mark of nonprivate capacity two with odd count, or the unique sector of a two-component complement with two odd size-two boundary blocks. In particular every shore's mask has at least six points: all four low sectors occur, with at least two points in at least two of them.

**Two-shift criterion.** Suppose in one shore we can set a doubled slot at row i and a doubled slot at row j even, in different groups or in one group of compatible residual parity. Each permits an independent high shift. Suppose after fixing these slot parities, there remains a cross group linking the third row k to any other row, with both stubs unfixed. Then the combined response is full.

Indeed pick a valid group assignment and flip one k stub and one of the other-row stubs in that residual group, preserving its parity. This produces two low triples differing at k, with both independent shifts still available. For any compatible target, the two opposite-shore low triples needed for completion differ at k. If its k-complement is connected and its k capacity is two, one of these sectors has even k count. If the complement splits, at most one sector is nonflexible. In all other cases every sector is flexible. Thus one of the two assignments permits either opposite-shore k high, so match the target at k; the two independent shifts then match the other highs. This proves the criterion.

**One-shift projection criterion.** Fix a doubled slot at i in a selected group G to even, enabling its high shift. Project all other groups onto rows j,k. For groups touching i, other than G, all j,k stubs are independently free: the i stubs can meet the parity. Let their total free capacities be L_j,L_k. The no-i groups and the remainder of G form a two-row parity family of cross credit C. It is enough for the resulting projected response to be all Z4^2, because the total parity fixes the low at i and G supplies both highs.

The following sufficient conditions apply:
* If either L_j>=3 and L_k+C>=3, or symmetrically, projection is full: one row is freely arbitrary, the other has an uninterrupted interval of at least four counts, by varying its cross-group stubs and free bits.
* If C>=3 and L_j+L_k>=3, projection is full. Extract three disjoint cross pairs from the two-row family, fixing their parities and all other contributions. If their signs are identical, the three pair flips generate all four points of a translate of K_+ or K_- (the order-four cyclic diagonal). The free rectangle [0,L_j] x [0,L_k] meets every quotient class because the sum or difference interval has at least four consecutive residues. If signs are mixed, two of one sign and one of the other give six distinct points of their parity coset, since the second direction is outside the cyclic subgroup of the first. If one free capacity >=3 use the first condition. Otherwise both positive with total >=3, the free rectangle has at least three points of either parity. For each target, one of these meets the six-point translated coset, of size eight.
* If L_j,L_k>=2 and the cross family has two disjoint pairs of the same sign, projection is full: the three translates 0,v,2v of the free 3-by-3 rectangle suffice, since each target coordinate forbids at most one of them.

Consequently, when L_j+L_k>=3 and both L_j+C,L_k+C>=4, a nonfull projection is possible only with L_j=L_k=C=2 and opposite signs for every extraction of the two cross pairs. To see this, C>=3 is covered; C<=1 gives both L>=3; C=2 gives both L>=2 and either a free capacity >=3 or the last case. This deduction uses actual disjoint stubs, not a capped state space.

## 3. Exclude all A groups with two or more doubled slots, except a lone odd six-port

If A has (222,0), all three slots can be set even independently, so B's arbitrary compatible low sector suffices. For (222,1), choose any row k to carry the odd count one and set the other two slots even. If any additional cross group touches k, the two-shift criterion applies. Hence a nonfull A containing (222,1) has exactly that one nonneutral group.

If A has (221) of either parity, its two doubled slots can both be even (the unit slot carries the remaining parity). The total capacity at its unit row must be even, so another cross group touches that row, as all private fixed groups have even capacity. The two-shift criterion applies.

If A has (220,0), set both doubled slots even; another group touches the third row by the credit bound, and the criterion applies. For odd (220) groups, two on the same row pair also suffice: choose the two shifts in different groups, leaving the third row's links untouched. If there are two odd (220) groups on different row pairs, say ij and ik, choose shifts at i in the first and k in the second. The remaining j must have another cross group beyond the first, since that first group is dominant at j and the minimum-shore filter forbids credit two. That group is untouched. Thus two odd (220) groups also force fullness.

If A contains a (211) group doubled at i and any other group with a doubled slot at a different row j, choose these two shifts. The (211) remainder links j,k, satisfying the criterion. Therefore all remaining doubled slots on A must be at i if A contains (211); no (220) can then occur.

## 4. A contains (211)

Select G=(211,P), doubled at i. Its dominance at i gives A credit >2 there, so the total number L_j+L_k of linked stubs outside G is at least three (B contributes credit >=2, and G contributes two). The remainder of G is a unit jk pair, contributing one credit to both rows. Every other linked group contributes no more cross credit at j or k than its corresponding free capacity. Thus L_j+C,L_k+C>=4, by the combined credit bounds. Section 2 forces L_j=L_k=C=2, with opposite signs in the extracted cross pairs. The combined credits at j,k must each be exactly four, hence both shores have credit two there.

All other A groups are (211) doubled at i, triples (111), or unit pairs. The selected G accounts for one j and one k stub, so the remaining cross groups on A must account for exactly one additional stub at each of j,k. The possibilities:
* a second (211) doubled at i;
* one (111), impossible since total i capacity would be odd;
* one jk pair, impossible since A's i credit would be two in violation of dominance;
* two unit pairs ij and ik.

In the last case both pairs must be positive: each of j,k has only one rich stub, so its distinct-active-degree condition requires that extra pair to be active. This is the diamond family. In either possible case, A contributes precisely one free j and one free k stub outside G, and has no jk-only cross groups. Thus B contributes precisely one linked stub at each of j,k and exactly one jk-only cross credit. Even row capacities force the latter group to be a unit pair: its capacities at j,k must both be odd and at most two. The linked stubs come either from a single (211) doubled at i or from two groups of capacity (210),(201) or (110),(101). The mixed choice of doubled and unit i capacity is excluded by even capacity at i, and two unit pairs with the jk pair would have no rich group. So B is either (211,Q) plus jk pair, or (210,Q),(201,R) plus jk pair. In both cases the jk pair must be positive by distinct active degree at j,k (each has just one rich stub).

The selected G restricted to jk has sign P, and the B jk pair sign zero. They must be opposite, so P=1. In the two-(211) case we can select either group and conclude both are odd. The only possible families now are finite constant-size ones. The axiom-free Lean identities diamond_211, diamond_210, double_211_210, and double_211_even give full 32-point response in every case except two odd (211) on A and one odd (211) plus positive jk pair on B (double_211_odd has 31 points). This is alternative 3.

## 5. A has a single odd (220) and no (211)

Let the doubled rows be i,j. Both have cross credit >2 by the minimum filter. All additional cross stubs on A at each row are unit slots (only triples or unit pairs remain); even capacity forces at least two additional stubs at each row. Thus C_i,C_j>=4 on A. Select the shift at i in G=(220,1); its j count is fixed one. Outside G the linked capacities have total at least four, since A contributes at least two i credit and B at least two. The projection bounds L_j+C>=4 (combined j credit >=6 minus G's two) and L_k+C>=4 again hold. Nonfull forces L_j=L_k=C=2.

A and B each contribute exactly two linked stubs outside G. On A these must be two unit pairs touching i: a triple touching i would use two linked stubs for only one i credit. Combined j credit is at most L_j+C+2=6, so A j credit exactly four and B j credit two. Combined k credit exactly four, so both k credits two. The additional two A i pairs and the jk-only pairs therefore give exactly two stubs at j and two at k. Necessarily A has one of each ij,ik,jk pair. B has one free linked stub in each j,k, and one jk cross credit; by the even-capacity and richness argument of Section 4, B is (211,Q) plus jk pair or (210,Q),(201,R) plus jk pair.

Now instead select the shift at j in G. The free capacities on i,k from A are one each (ij,jk). B's (211) case gives another two each (from the linked triple-row group and jk pair). Both free capacities are >=3, so projection is full. In the (210),(201) case the free capacities are at least three at i and two at k, and the no-j cross groups include A's ik pair and B's (201), giving credit at least two. The first projection criterion again gives fullness. Thus the single odd (220) case cannot obstruct.

## 6. A has only unit slots

The rich groups are now triples (111), and their number is even by the even total capacity sum. There are at least two. If there are at least four, the four_triples identity gives at least 29 points from four of them. Since B has at least six points, every compatible translated sum intersects (coset size 32), so the response is full.

Suppose exactly two triples. If no unit pairs remain, this is K23 (alternative 1). Otherwise the three multiplicities of unit pairs have the same parity, because each row's capacity is even. If all odd, take one of each pair: triangles_and_triangle gives at least 28 points, and B has at least six, so full. If all even, choose two pairs on one row pair ij. It suffices to show these four selected A groups (two triples plus two ij pairs) and B have full sum, since adding the remaining groups preserves fullness.

If B has a doubled slot at k, select its high shift. The A triples alone provide free capacities at least two each on i,j; the A ij pairs give cross credit at least two. If any additional free capacity at either row, the first projection criterion applies. Otherwise if the selected B group has both i,j stubs, its remainder gives another cross credit and the second criterion applies. If it has only one of i,j, all other links at the missing row on B must be ij groups (there are no additional linked stubs at k); its credit >=2 gives at least two more cross credit. Again full. Private doubled groups were excluded.

If B has a doubled slot at i or j but none at k, select, say, i. A gives free capacities at least four at j and two at k. B's k credit >=2 and the selected B group has at most one k stub, so some other B cross group supplies a variable k contribution. The first projection criterion gives full projection. Finally if B has no doubled slots, richness and even total capacity imply at least two triples in B. Four triples from both shores and even just one of the A ij pairs give all 32 points by four_triples_one_pair. Thus every case with extra unit pairs is full.

## 7. A is the lone odd six-port

It remains to classify B if A consists of (222,1). Suppose a compatible target t modulo four is missing. For each choice k of the odd row of A, set its count to one and the other two counts independently even. B must then use the low sector lo(t) XOR e_k. If B's high at k were flexible there, it would meet t_k-1 and the other A shifts would finish. Consequently each B row is nonflexible in its corresponding sector. The exterior flexibility lemma gives precisely two possibilities: all B rows nonprivate capacity two, or one high articulation h of capacity four with two size-two boundary blocks, and the others capacity two.

For a capacity-two row k, its nonflexibility requires odd count in that sector, so t_k has even low. Its fixed B count is one, and A count one, so combined count two. Failure forces t_k=0, not two. If all B rows are low, total target parity is even, hence the total B group parity is odd (A group parity odd). This is the first six-port case of alternative 2. Moreover the complement of any B mark is connected, because a split would need at least two stubs into each of the other rows.

In the high-articulation case both low targets are zero, and their B low counts in the h sector are even. Each of the two blocks at h is odd, by nonflexibility there, so the h reserve count is two, with even low. Then t_h is odd and, since combined h count is three, its missing value is one. The two B components after deleting h have one low mark each and each has exactly two h stubs and two low-mark stubs. The latter fact follows from that mark's nonprivate capacity two and absence of a link between the two low rows. Within such a block, with private fixed groups removed and capacities at most two, the only group multisets are one (22) group or two unit pairs between h and the low mark. Two unit pairs violate the low mark's required two distinct internal active neighbors. Thus each block is a single (22) group, odd because its boundary at h is odd and its other marked count even in the h sector. This is precisely (220,1),(202,1).

## 8. Scope and reproducibility

This proves the complete uniform matching classification needed by A101, without the 420/1194 closure, 564 failing-pair search, 20 geometry filter or multiset reconstruction. The K23 case is independently solved for arbitrary B by the previous analytic gadget theorem. The remaining two cases use the boundary/interior low-star propagation and final same-p counting argument of A101. Those local-star lemmas have their own certificate and are not established by this note.

The only finite identities used here are the eight constant-size statements in MatchingCore84.lean, all checked under Lean 4.36.0-rc2 with Std only, all eight axiom-free. They do not enumerate families of unbounded group counts or graph types. The proof reduces arbitrary families analytically to the listed identities. No original verified-problem count change; independent review pending.
