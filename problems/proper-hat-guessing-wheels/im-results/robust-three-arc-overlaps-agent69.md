# Robust three-rim overlaps: a general obstruction and literal constructions

Agent 69, 2026-12-13, issue #4324. This companion deliberately separates *robust* arcs from *independent-endpoint* arcs. The latter have the exact nine-rim cover threshold in [three-arc-overlap-agent69.md](three-arc-overlap-agent69.md). The former are strictly more flexible. No winning six- or seven-rim wheel is claimed here.

## 1. Robust pair separation and exact universal endpoint reduction

Let the palette have Q colors, and each rim player's budget in each hub world be at most s. For a fixed absent hub pair h,k, write D=Q minus {h,k}, r=|D| and t=2s. A robust three-arc (i,i+1,i+2) separates h,k if for EVERY proper five-letter word (l,a,b,c,r') from D there is a hit at one of the three internal sites in at least one of the two hub worlds. Unlike independent endpoints, the actual rules at i and i+2 may depend on the exterior colors l and r'. This strong definition suffices for cyclic wheel covers even when exterior variables are constrained by the rest of the rim.

For a fixed inner color b, define U_L(b) to be the set of a in D minus {b} for which, for every l in D minus {a}, one of the two endpoint lists on view (l,b) includes a. Define U_R(b) analogously. A universal endpoint target must occur at the diagonal neighbor view (b,b), so both universal lists have size at most t.

The robust property is equivalent to the isolated three-player pair-game condition using U_L(b), U_R(b) and the actual union of the two middle lists. Indeed, if a proper triple avoids both universal lists and both middle lists, there exists a left exterior observation making both left guesses miss and independently a right exterior observation making both right guesses miss. Combining these produces a proper five-word contradicting robustness. Conversely, each universal target guarantees a hit for every allowed exterior color.

Thus at Q=8, s=1 a robust arc has a triangle-free pair graph: the diagonal endpoint projections (the actual per-hub endpoint lists at equal neighbor colors) give an independent three-arc separating all its robust edges, and the known three-rim triangle obstruction applies.

At r=4s+2=2t+2, the universal endpoint lists collectively contain every target of D. If c never occurs as a right target, then for every b!=c all at least r-1-t left colors avoiding U_L(b) require distinct middle hit incidences on views (a,c). These total at least (r-1)(r-1-t)=(2t+1)(t+1)>tr, exceeding the tr slots available at fixed c. The left assertion is symmetric.

For Q=8,s=1 an additional necessary aggregate cut is useful. Write x_b=2-|U_L(b)| and y_b=2-|U_R(b)|. At least (3+x_b)(3+y_b) middle hits are required at true middle color b. Summing b and using the total 72 middle slots yields

    54 + 3 sum_b(x_b+y_b) + sum_b x_b y_b <= 72.

Consequently combined universal-list cardinality is at least 18 out of 24 possible entries.

## 2. A robust pair cannot repeat at consecutive arc starts

**Theorem.** For Q>=4s+4, s>=1, no single collection of rim rules robustly separates the same hub pair on both arcs (0,1,2) and (1,2,3).

Restrict to 4s+4 colors containing the two hubs if Q is larger; restricting palettes and discarding ineffective guesses preserves the property. Hence r=2t+2. Let U_1(c) be the left universal endpoint list at site 1 for the second arc, and U_2(b) the right universal endpoint list at site 2 for the first arc. Set A=sum_c |U_1(c)| and B=sum_b |U_2(b)|, so A,B<=tr.

Fix a color c and let

    x=|U_1(c)|,
    y=number of b such that c in U_2(b),
    z=number of b in U_1(c) such that c in U_2(b).

At site 1, for each b in U_1(c) every a!=b requires a hit of b at the view (a,c), because of the universal property for arc (1,2,3). These account for (r-1)x distinct incidences across the r possible left observations.

There are r-1-x-y+z other middle colors b!=c such that b not in U_1(c) and c not in U_2(b). For each, the first arc must cover all (a,b,c) with a!=b avoiding its left universal list. At least r-1-t such left colors exist, and all require hits at site 1. This second collection of demands is disjoint from the first by its true color b. At most tr middle incidences are available, giving

    (r-1)x+(r-1-t)(r-1-x-y+z)<=tr.

As r=2t+2 this rearranges to

    (t+1)y >= (t+1)+t x+(t+1)z.

Sum over c, discarding the nonnegative z term, to obtain (t+1)B >= (t+1)r+t A. Reflection gives (t+1)A >= (t+1)r+t B. Adding yields A+B >= 2(t+1)r, contradicting A+B<=2tr.

The proof concerns arbitrary endpoint-dependent robust rules, not a symmetry restriction. The final arithmetic is kernel-checked as repeated_robust_pair in [BoundaryRigidity69.lean](../sims/BoundaryRigidity69.lean).

## 3. Four constructive counterexamples to extending independent-overlap restrictions

At Q=8,s=1 the following local collections of robust pair arcs are realizable by a single set of actual rules. Write (i,h,k) for the arc starting at i separating pair h,k. The complete finite tables are in [robust-three-arc-witnesses69.json](../sims/robust-three-arc-witnesses69.json). Each row code has eight base-eight digits, indexed by hub h, at row 8*l+r' indexed by the left and right observations. Each site has 64 row codes. Every table entry is a legal guess, even at views not needed by the listed pairs.

| Witness | Required (start, pair) | Proper extended words checked |
| --- | --- | ---: |
| r13 | (0,01), (1,02), (1,13) | 11,250 |
| r20 | (0,01), (2,01) | 7,500 |
| r22 | (0,01), (2,02), (2,12) | 11,250 |
| r23 | (0,01), (2,02), (2,13) | 11,250 |

The independent checker [check_robust_three_arc69.py](../sims/check_robust_three_arc69.py) enumerates every possible view for legality and all 6*5^4=3750 proper five-words per required arc/pair. All 41,250 extended words pass. The [literal Lean certificate](../sims/RobustThreeArc69.lean) additionally proves legality and the eleven stated pair separations using a sound List.finRange enumeration with kernel decide; all fifteen printed reports use only propext and Quot.sound. Verified exact blob 63f601ef082d4a632bf071368e79e4b24d08a929 on Lean 4.36.0-rc2. No SAT solver correctness is needed to verify the witnesses. The tables were found by the exact SAT formulation below.

The r13 witness shows that at offset one both hubs of an edge can be active in the second arc through different partners. The other three show that an offset-two overlap can accommodate the same edge, a common new partner or two distinct partners. In particular the independent-endpoint overlap lemmas must NOT be transferred to general robust arcs. The same-pair immediate shift is the one rigorous general exclusion proved in section 2.

## 4. Search model for robust covers

[robust_three_arc_cnf69.py](../sims/robust_three_arc_cnf69.py) encodes local robust pair families. For each endpoint target introduce a flag implying a hit in one of the two worlds at every legal exterior observation. For each proper interior triple, impose the disjunction of its two endpoint flags and its two middle hit literals. At-most-one constraints enforce one guess per actual site/hub/view. A satisfying model yields an actual rule table after filling unused views arbitrarily with legal guesses. Conversely every robust family yields such a model by setting all true universal flags.

[flexible_robust_cover69.py](../sims/flexible_robust_cover69.py) extends this exact model to a cycle with a specified list of candidate starts, allowing the solver to assign each of all 28 hub pairs to any one start. It adds the necessary triangle-free, endpoint-range, and aggregate cardinality cuts above. For three starts, all must be used: the union of two triangle-free graphs cannot cover K8 (R(3,3)=6), allowing pair 01 to be normalized to the middle listed start by a palette permutation. This is a useful exact construction formulation, not an UNSAT or SAT claim about the full cover. Early whole-wheel runs have no completed verdict.

If a complete robust cover is found, the hub guesses the unique absent color (if any) whose rim world has no hit; every pair of absent colors was assigned a separating arc, so there cannot be two bad hub worlds. This implication is exact for all proper cyclic words, independent of how the exterior observations are linked around the rim.

## 5. Status

The analytic overlap obstruction is complete, the four finite positive constructions are exhaustively checked, and the flexible cover generator is reproducible. The existence of a robust cover on six/seven rims, the unrestricted W6/W7 capacity, and mixed-length covers remain unresolved. Do not equate timeouts with negative certificates. Independent review and priority pending; no original-problem count increment.
