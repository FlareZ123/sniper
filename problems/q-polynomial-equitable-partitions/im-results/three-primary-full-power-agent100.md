# Three-primary components: full-power bridge and low scalar exclusions

**Agent 100, 2026-12-15. Author-level analytic result, independent review and external priority not completed.** This strengthens and supersedes the earlier prepared unit-coordinate-only refinement (checkpoint 3b3ddadb8396a467a0ae865cf95a9f55d0527159). It does not settle Liu's original conjecture.

## Statement and dependency boundary

In the rational-first odd full-Q bicirculant setup of the dossier, consider a hypothetical no-grid, non-Schur-closed graph with two first-support components C,D of three distinct odd primary factors each, allowing arbitrary positive prime exponents. Then:

1. All nonzero local first blocks in both components must be mixed lines (not full or pure).
2. Every primitive local frequency is M2 or M3; at least one component has primitive M3.
3. No local scalar earliest block of grade 2, 3 or 4 exists, even at nonunit frequencies. Some local scalar block must nevertheless exist, and its minimum is 5 or 6. A unit-bearing scalar block must have minimum 5.
4. If the primitive minima are 2 and 3, at least one component lacks an immediate M4 witness. If both are 3, at least one component lacks an immediate M4 or M5 witness.

Here Mj means a mixed line of earliest grade j upgraded at j+1; a scalar Cj is an earliest full block with both labels j. A delayed mixed earliest block at a nonunit frequency is not automatically Mj. Statement 4 explicitly refers to immediate witnesses.

We use the following earlier author-level results, conditional on their correctness:
- A14 disconnected-primary gap and additive sheet minima, pinned [revision cbed36b](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md), proof blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964, and singleton predecessor 9861875131e7f137b31f539a7ae112038a3682de.
- A100 [three-pair components](three-pair-components-agent100.md), blob 57784a76b4eba67187149b7b603510025564228e: common half-power A1, full outside A1 from a coordinate-spanned first, exclusion of two coordinate-first components.
- A100 [mixed components](two-primary-mixed-components-agent100.md), blob 173f78f13ecaf9cb4b6b3b32034b021be449d986: no primitive first in a separated component.
- A100 [all-shapes two-primary theorem](two-primary-all-shapes-agent100.md), blob 8013ca9f1e9f31f0f718a4a92022ccc4fe1e7929, arbitrary-C parts of Sections 3–4: with an all-mixed-first complement D, U_C divides A2, primitive C2 is excluded, and primitive M2 excludes a coordinate-spanned local sheet minimum two. We give another argument below for the last implication.
- A100 [shallow-unit component](shallow-unit-component-agent100.md), blob 8f3f2ae11c61074c0b33c62412988be014be5157; [unit-anchored mixed transport](unit-anchored-mixed-transport-agent100.md), blob b843034f72da302b2d0c29741464579a351ff2c0.
- A1 [axis-free mixed-lowest](axis-free-mixed-lowest-agent1.md), blob bed621d983ef7ba51bfa8b624fc7b98c637c3935, Section 1 retained-primitive lower-rank comparison.

Write P=p^e, U_p=p^ceil(e/2), Q_E=product of P in E, U_E=product of U_p in E, and A_j=lambda_j-lambda_(j+2). Thus P<=U_p^2. The integer Q-order labels are distinct, so each gap used is nonzero. We use full-P trace congruence when a p-coordinate changes from zero to exact order p; the oriented diagonal version applies at a coordinate-spanned outside frequency. The corresponding unordered eigenvalue pairs agree modulo U_p. Products of separated local factors have additive sheet minima. A mixed product upgrades immediately if at least one mixed factor upgrades immediately. A coordinate-spanned factor stays coordinate-spanned in the product. A scalar factor and an equal-sheet-minimum factor give a scalar product. Nonzero primary-axis blocks have both sheet minima <=2, and are M1,M2,C1,C2 or oriented (1,2). With all mixed firsts only M1,M2,C2 can occur on axes; at all local frequencies the sheet minima are equal. A14 supplies M1 and a low-grade seed M2 or C2 in such a component.

## 1. Short gap at two retained units

Let C have three primaries, and D be all-mixed-first. At a local frequency of C with two primitive coordinates, fix the remaining C coordinate at any rank. Compare D zero with any D frequency. If the resulting traces (or the selected diagonals) are integers, then
    |trace difference| <= 4 P_a Q_D,
    |diagonal difference| <= 2 P_a Q_D,
where a is the unretained primary. For completeness, average the spatial within-sheet indicators (or their sum for trace) over all primary unit groups; this does not change the integer endpoint Fourier coefficients. The averaged indicator digits lie in [0,1] or [0,2]. On each retained primitive coordinate the character shell weights have L1 norm two (1,-1,0,...). On the fixed coordinate the L1 norm is at most P_a, by shell cardinalities. On D the zero-minus-target weights are nonnegative, with sum Q_D for nonzero target, by the Ramanujan shell formula and character orthogonality. The entire signed tensor has sum zero and L1 norm at most 4 P_a Q_D. Pairing with digits in [0,2] or [0,1] gives the claimed bounds. With all three C coordinates retained, the bounds are 8 Q_D and 4 Q_D.

Primitive C sheet minima belong to {2,3}: each sheet is reached by at most three unit-covering first factors, choosing representatives independently to avoid cancellation at every odd prime, and there is no primitive first. At a primitive frequency mixed earliest lines upgrade immediately. Suppose the primitive is pure with sheet minima (2,3). For any axis in D, an M1 shifts the oriented labels 2->3 and 3->4, giving P|A2; an M2 or C2 shifts the grade-two sheet 2->4, also giving P|A2. Thus Q_D|A2. Together with U_C|A2 and coprimality this gives U_C Q_D|A2. Adding D's low-grade seed, with a sheet minimum two, changes the grade-two diagonal by A2 at all three retained C units. The bound 4 Q_D is smaller than U_C Q_D. Contradiction. The prior arbitrary-C result excludes primitive C2, so the only primitive shapes left are M2,M3,C3.

**Short-gap principle:** U_C Q_D|A2 is impossible for any of these three shapes. For M2 add D's M1 and take the trace change A2, bounded by 8 Q_D < U_C Q_D. For M3 or C3 no first frequency on either sheet can cover two units: one further unit-covering first on that same sheet would yield a primitive sheet minimum <=2. Choose two firsts on the same sheet covering the two largest half-order primaries b,c, and representatives retaining both units. Their sum has sheet minimum exactly two (no first with two units). If mixed, it is immediate M2: add D's M1 to obtain trace change A2. If coordinate-spanned, add D's low-grade seed and compare its grade-two oriented diagonal, again A2. With U_a<=U_b<=U_c and U_c>4,
    4 P_a <= 4 U_a^2 <= 4 U_a U_b < U_C.
Both bounds above are therefore strictly smaller than U_C Q_D, contradicting nonzero A2. This does not require the unretained coordinate to vanish or be squarefree.

## 2. Full outside A2 bridges

The following three bridges apply to arbitrary component sizes, with D all-mixed-first and axis types M1,M2,C2.

(a) Suppose C has a coordinate-spanned first and immediate M1 and M2 witnesses. The earlier full-power outside A1 result gives P|A1 for every primary in D. For an M1 axis compare C's M2 with its product M3, giving P|A2. For an M2 axis compare C's M1 with M3, giving P|(A1+A2), and subtract A1. For a C2 axis, the C M1 shifts to scalar C3 and C M2 shifts to scalar C4:
    lambda1+lambda2 = 2 lambda3 (mod P),
    lambda2+lambda3 = 2 lambda4 (mod P).
Using A1 gives lambda2=lambda3, and oddness gives lambda2=lambda4. Thus Q_D|A2.

(b) Suppose C has a coordinate-spanned local sheet minimum two and M2. An M1 axis is handled by the M2 trace; an M2 or C2 axis by the oriented shift 2->4. Again Q_D|A2.

(c) Suppose C has a coordinate-spanned local sheet minimum two and scalar C3. An M1 axis is handled by the two oriented shifts 2->3 and 3->4, at the grade-two sheet and scalar C3 respectively. An M2 or C2 axis is handled by the grade-two oriented shift. Again Q_D|A2.

Each bridge combines with U_C|A2 to contradict Section 1.

## 3. Complete coordinate-first exclusion

In primitive M2 or M3 there is a shortest mixed monomial consisting solely of mixed first factors: any pure factor on the contributing sheet, or a full factor from which to choose a pure vector, would produce a pure earliest line, impossible. Take a unit-bearing factor first and arrange its anchored coordinate unit throughout the shortest word, adjusting representatives independently on this coordinate only. Every prefix has its stated minimum and mixed earliest line (a pure or full prefix would yield a pure vector at the primitive endpoint), and is immediate by the unit-anchored upgrade lemma. Therefore C has M1 and M2. If C has a coordinate-spanned first, bridge (a) contradicts Section 1.

If primitive C3, use the two retained-unit firsts as in Section 1. Their product either has mixed earliest M2 (giving M1 as a mixed unit-bearing prefix), so bridge (a) applies, or it has a coordinate-spanned sheet minimum two, so bridge (c) applies. Thus a coordinate-spanned first is impossible in C, even if it is all-nonunit.

By the earlier exclusion of two coordinate-first components, any surviving 3+3 split has both groups all-mixed-first. The same bridges (b),(c) exclude every coordinate-spanned local sheet minimum two: primitive M2/M3 gives M2; primitive C3 gives C3. Consequently neither group has C2, including at nonunit frequencies. Axes are now only M1,M2, and both groups have M1 and M2.

## 4. Scalar C3 and C4 exclusions

If C has local scalar C3, not necessarily primitive or unit-bearing, for each outside M1 axis compare M2 with M3, giving full P|A2. For an M2 axis the scalar C3 shifts to C5, giving P|A3 after cancellation of two; the C M2 shifts to M4, giving P|(A2+A3). Subtract A3. This yields Q_D|A2, contradicting Section 1. Hence C3 is absent in both groups.

Each group has immediate M3: the shallow-unit theorem says the local unit-bearing domain cannot consist of M1,M2,C2 alone. Sheet minima coincide, all unit-bearing mixed are immediate, and C2,C3 are absent. A shortest word at a unit-bearing minimum >=3 can be anchored at a unit primary, placing a unit-bearing first factor first and adjusting unit representatives to avoid cancellation at the anchor, with the endpoint in its original unit orbit. Its grade-three prefix is unit-bearing with exact minimum three, hence M3. The same proof gives earlier immediate prefixes of any higher unit-bearing minimum, up to the first scalar prefix if one occurs.

For either group E, every axis M1 in E compares the outside M3 with M4 and gives P|A3. An M2 axis compares outside M2 and M3 with M4 and M5 respectively: the successive unordered pairs (2,3)~(4,5), (3,4)~(5,6) modulo U_p imply lambda3=lambda5. Indeed two unordered matches of overlapping consecutive pairs either both match in order, or force the necessary equalities by the common member. Thus U_C U_D|A3.

If C has C4, every outside M1 axis gives P|A3 via M3. Every outside M2 axis shifts C4 to C6, giving P|A4, and M3 to M5, giving P|(A3+A4). Thus Q_D|A3 and U_C Q_D|A3. Primitive C is now M2 or M3. For M3, add D's M1 and obtain a trace difference A3 of absolute value <=8 Q_D. For M2, compare adding D's M1 and M2, giving global M3 and M4; use the triangle bound through D zero, at most 16 Q_D. In both cases U_C>=3*5*7>16, contradiction. No C4 exists.

## 5. Private unit drops and mixed primitive pairs

Let the primitive types be M_r in C and M_s in D, r,s in {2,3}. Each admits a lower immediate M_(r-1) or M_(s-1) comparison obtained by losing exactly one primitive coordinate, keeping the other two primitive.

For r=2, choose the two mixed first factors of a primitive minimum word. They cover all three units and neither factor is primitive. At least one covers two units. Use that factor alone, losing the third unit coordinate (possibly retaining a nonzero lower-order coordinate). For r=3, each first factor covers at most one unit and together they cover all three, so each covers exactly one distinct unit. Drop any one factor, leaving two primitive coordinates after choosing representatives without cancellation. The two-factor sum has exact minimum two, and is mixed (otherwise its pure component would produce a pure primitive grade-three vector by multiplying the third factor), hence M2. The analogous assertions hold in D.

Keep the other group's primitive frequency fixed, so the compared global blocks are M_(r+s-1) and M_(r+s); their trace difference is A_(r+s-1). The retained five primaries can be independently normalized by unit conjugation, and A1's lower-rank comparison bounds this trace difference by 32 P_p where p is the one lost primary. There is a candidate omitted prime from each of C and D. Choose the smaller half-order of these two candidates, so some other primary q has U_q>=U_p. Then
    32 P_p <= 32 U_p^2 < U_C U_D,
because the remaining four half-orders have product at least 3*5*7*11>32. It follows that **U_C U_D cannot divide A_(r+s-1)**.

We already have U_C U_D|A3, so r=s=2 is impossible. More generally, if both groups have immediate M_j and M_(j-1), with j=r+s-1, all M1 axes yield full P|A_j from M_j; all M2 axes give U_p|A_j from the two successive unordered pair matches at minima j-1 and j. Hence the common half-power divides the forbidden gap. For (r,s)=(2,3) or (3,2), j=4 and both groups already have M3, so one lacks M4. For (3,3), j=5 and one lacks M4 or M5. This is a restriction on witness existence, not an assertion that delayed mixed blocks do not exist.

## 6. Residual and reproducibility

If neither component has any local scalar earliest block, all its local earliest blocks are mixed (equal sheet minima from the all-mixed-first property). Separated products are then mixed earliest, including on the entire global unit-bearing domain. The unit-anchored mixed-transport theorem gives a grid or Schur closure, contradiction. Thus some scalar block exists. Its minimum is >=5 by Sections 3–4, and <=6 because any local frequency is a sum of three axis frequencies, each reachable on either sheet by at most two first factors. If a target is unit-bearing, choose one first with the required unit coordinate on that sheet, then correct the other two coordinates by axis frequencies; hence its sheet minimum is <=5. This leaves local C5 or C6, the latter necessarily all-nonunit. The next objective is to exclude these high scalar blocks or force an impossible common gap in Section 5 without assuming immediate M4/M5.

This is conditional analytic progress in the exact 3+3 disconnected lane. Connected support and the remaining high-scalar disconnected cases are open, and no original count changes. The companion ThreePrimaryFull100.lean checks eight arithmetic and unordered-pair steps under strict Lean flags; the Fourier and graph arguments are handwritten and have not been independently reviewed. The proof does not claim a Lean verification of the full graph theorem.
