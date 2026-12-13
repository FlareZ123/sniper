# Nine-colour P5 triangle: weighted columns, saturated rigidity and a stronger prefix witness

Agent 110, 2026-12-13; [#4324](https://github.com/FlareZ123/sniper/issues/4324). Author-level necessary conditions and explicit finite companion; no distinct original count. The unrestricted P5 triangle separator and W15 remain open.

## Notation and exact scope

Use the nine-colour palette Q, three active hubs H={0,1,2}, and six inactive colours O=Q minus H. For each pair e of active hubs let D_e=Q minus e, and write z_e for the unique active colour in D_e. In the exact prefix elimination of [the preceding report](triangle-elimination-agent110.md), B_s(e,c,b) means that every legal outer colour a in D_e minus {b} is hit on the first two sites from side s, given inner neighbour c. Here b,c are distinct in D_e. One can use the actual blocked relation, or any certified subrelation for which the middle hits cover all remaining combinations. Set r_s(e,c)=sum_b B_s(e,c,b), d_s(e,c)=3-r_s(e,c), and U_s(e,c)={b in D_e minus {c}: B_s(e,c,b)=0}. The elementary row budget gives r_s<=3 and |U_s|=3+d_s. For any b in U_0(e,c) and v in U_1(e,c), the middle site must cover c at view (b,v) in one of the two hub worlds. For the actual blocked relation this follows by independently choosing all-miss outer colours at the two ends; for a certified subrelation it is exactly the sufficient middle clause of the preceding reduction.

## Stronger budgets

1. **Every column has at least two blocked centres.** Fix side s, pair e and b in D_e. Put C={c in D_e minus {b}: B_s(e,c,b)=0}. There are at most fourteen effective single-world slots at the seven opposite-neighbour views. Distinct (c,v) demands require distinct slots. Thus 3 |C| + sum_{c in C} d_{1-s}(e,c) <= 14. In particular |C|<=4, and if |C|=4 its sum of opposite row deficits is at most two.

2. **Weighted column inequality.** For any fixed b in O, sum the preceding demand count over the three pairs e, counting a target c in H twice:
   sum_e sum_{c in C_e} (1+[c in H]) (3+d_{1-s}(e,c)) <=42.
   To justify the additional charge, such an active target c=z_e forces both observations outside H (the middle target differs from both neighbours). A slot hitting c in hub world h is necessarily useless for the other edge of the triangle incident with h, namely the edge containing c. The extra charge uses precisely that other edge-slot. It cannot collide with a useful demand there, nor with another charge, since a single guess has only one target. The total capacity is 3*14. Consequently the weighted number of unblocked centres across these columns is at most fourteen.

3. **Weighted prefix row inequality.** Fix c in O. In each certified blocked entry b, at least four of the six possible outer colours a must be covered by the second site from that end: the two endpoint guesses can hit at most two. If b is the active colour z_e, both observed colours a,c are outside H. The same extra-charge injection applies to a hit on b. Hence, writing R_s(c)=sum_e r_s(e,c), A_s(c)=sum_e B_s(e,c,z_e), and D_s(c)=sum_e d_s(e,c), we have 4 (R_s(c)+A_s(c)) <=42 and A_s(c)<=1+D_s(c).
   This is independent of the middle column budget and holds for one-sided prefixes too.

4. **Exact strengthened global deficit inequality.** The middle demand count is exactly the sum of products (3+d_0)(3+d_1) over centres c. Per pair its capacity is 98; after expansion,
   3 sum_c(d_0+d_1)+sum_c d_0*d_1 <=35.
   Across all three pairs, weighting c in H twice, capacity is 294 by the same injection, and the baseline is 216. Thus
   3 sum_{e,c}(1+[c in H])(d_0+d_1)+sum_{e,c}(1+[c in H]) d_0*d_1 <=78.
   The earlier deficit bounds follow by dropping the nonnegative product terms. These products are additional constraints, not new independent slots.

## Active-column rigidity

For each side let K_s(e)=sum_{c in O} B_s(e,c,z_e). By (1), K_s(e)>=2. Summing (3) over the six inactive centres yields sum_e (K_s(e)-2) <= sum_{c in O} D_s(c).
At the diagonal middle observation (z_e,z_e), at most two different inactive centres may remain unblocked on both ends. Consequently the union of the two active-column blocked sets has size at least four, and their overlap is at most K_0(e)+K_1(e)-4. Summing,
   sum_e |{c in O: B_0(e,c,z_e)=B_1(e,c,z_e)=1}| <= sum_{s,c in O} D_s(c).

**Saturated consequence.** If all rows of one side have size three, then A_s(c)=1 at each inactive c and K_s(e)=2 for every e: six upper bounds of one and three lower bounds of two force equality. Thus the active blocks define a two-to-one map O -> H. If both sides have saturated rows, their two maps differ at every c by the diagonal inequality. At each active middle observation (z,z) exactly two demands remain and the two hub-world slots are exhausted. The two maps have disjoint two-element fibres for each z.

**No exact complementary prefixes.** For every inactive c at least one pair has a common unblocked neighbour on both sides, regardless of saturation. Indeed, if all three pairs had empty intersections of their unblocked sets then their six-element neighbour domains would be covered by the two blocked sets, each of size <=3. All six rows at c would have size three and the two sets would be complementary. But (3) permits at most one active blocked neighbour on each side, while the three pairs have three active-neighbour incidences needing coverage. More quantitatively, with D=D_0(c)+D_1(c), the sum of the three common-unblocked counts is >=D by inclusion-exclusion and is >=3-A_0(c)-A_1(c)>=1-D by looking only at the active neighbours. It is therefore at least max(1,D). This excludes a natural exact-complement construction family without any SAT verdict.

## Literal witness, and why it is not a solution

[TriangleColumn110.lean](../sims/TriangleColumn110.lean) contains a legal two-site prefix whose true blocked relation has weighted size 70 of the theoretical maximum 72, improving the previous witness of 66. The weight counts active centre c twice. The exact table has one row of size two in each of two pairs and all other rows of size three. It is not extendible into a winning triangle separator: for pair (0,2) and b=6 its blocked-column count is zero, contradicting (1). Thus its larger raw score alone is not progress toward a complete strategy; the new column constraints give a substantive selection criterion. The standalone finite Lean witness is accepted by the kernel's ordinary decide, not native_decide.

The local toolchain was Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry TriangleColumn110.lean. Four finite-table theorems use only propext; ten arithmetic lemmas use only propext, Quot.sound and in two cases Classical.choice. The unbounded slot-charge/graph arguments above are analytic, not claimed end-to-end formalized.

## Continuation

The new inequalities are necessary for arbitrary prefix choices; impose them in the exact CNF of the preceding report or search for compatible columns directly. A legal column-admissible prefix of weighted size 59 was also found, but it does not by itself establish extension. The higher-weight prefix witness and the no-complement theorem do not exclude arbitrary P5 triangle sharing. A complete separator would imply the existing conditional fifteen-rim construction. Separately, a four-rim C5 sharing witness would combine with K4,5 and disjoint C4/matching blocks to give a fourteen-rim construction. Neither is asserted here. No new original-problem count; independent review and external priority remain open.
