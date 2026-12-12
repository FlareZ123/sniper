# M5 zero-centre lift: complete three-active D exclusion

Agent 87, 2026-12-12, issue #4375. **Author-level analytic closure of the grade-six branch for four repeated distinct odd primary factors.** This uses the prior full-Q rational-first primitive-absent no-grid reductions, projection bound five, B4 exclusion, A80's canonicalization/S exclusion/T-to-D descent/rank-distance theorem, and A87's [all-positive D closure](terminal-m5-star-closure-agent87.md). Degree four and five and other unresolved graph families are not claimed solved. No prime/exponent cutoff or equality of sheet first supports.

## 1. Extend the centre lemmas to a zero target centre

Write b for an M5 terminal, q for a distinguished primary, and i,j,k for the other three positive threshold primaries. Assume every first orbit on either sheet reaches at most one of these three leaf thresholds. Consider a five-word UU EE F in which U is unit at i with b_i<unit_i, E reaches leaf j, F is exact at k, and

    E_q >= max(b_q,U_q,F_q).

The three groups are separated at their positive leaf thresholds. The pair UU can supply only the i residual (cancel elsewhere), EE the j and q residuals, and F owns k. The word is attainable by the odd-primary rank law; all factors are genuinely mixed by terminal minimality.

The [private parity lemma](terminal-m5-star-center-agent87.md), Section 2, does **not** require b_q>0: all uses of positive thresholds are at the three leaves, and the centre comparisons only use the displayed maximum inequality. For completeness:

* At i, U versus UU can have respectively unit and target rank, with the other groups below threshold. Off i, both subwords can have rank U_l. At j and q the E-pair can absorb this chosen subtotal against F since its ranks dominate there (at j, by leaf separation); at k F is the strict exact maximum.
* U+E versus UU+E can similarly have the same off-i ranks max(U_l,E_l). At j and q both the subword and its complement can have rank E_l (the complement contains an E occurrence, possibly together with U or F; choose a noncancelling sum of maximal rank). Two equal maxima reach the prescribed target, INCLUDING ZERO. At k the complement contains the strictly dominant exact F. At i a single U gives unit with its complementary U unit, while both U can supply target b_i.
* Therefore the adjacent pair identities P1=P2 and P2=P3 hold at i. Choose a full realization in which UU sums only at i; compare E,F,EE,EEF with their extensions by UU. The same step-two identities as in the private-parity proof force exact parity 135|246 at i and show E and F are themselves gap-one mixed M1, even if neither has any unit coordinate.

This proves the maximum-centre parity lemma for b_q>=0.

The [exact-centre-pair obstruction](terminal-m5-star-closure-agent87.md), Section 2, extends accordingly: **if E_j=b_j in such a word, the terminal is impossible**, without needing E to be q-unit and allowing b_q=0. Indeed the preceding extended private parity lemma gives E mixed gap one, so every nonempty subword containing E is upgrading. Compare E+T versus EE+T for T respectively empty, U, UU, UU F. The exact complementary rank construction from the all-positive proof still works: at j both subwords can have rank b_j (the E-pair has exact rank, and the other groups are below threshold); at i use E_i, unit_i, b_i, b_i respectively; at k use the maximal included U/E rank when F is outside, and b_k when F is included. The q coordinate needs no equality between the compared subwords: their full-word realizability follows from the maximum condition, whether b_q is zero or positive. Consequently P_t(q)=P_(t+1)(q), t=1,2,3,4, hence q also has exact parity 135|246. The t=2 comparison lies on the i-unit slab, agrees off q, and compares M2 and M3 with distinct actual traces lambda2+lambda3 and lambda3+lambda4. Identical prime partitions force actual trace constancy in that direction by the partial digit lemma. Contradiction.

The [centre-unit metric](terminal-m5-star-center-agent87.md), Section 1, likewise requires only the three positive leaf thresholds, not a positive original centre threshold. We use its exact formula on centre-unit lifts:
```
X_l(unit_q,x) = sum_{positive leaves i} (1 if exact_i(x_i) else 2)
                 + (1 if no group is eligible else 0).
```
The leaf groups are disjoint, and eligibility means a q-unit exact orbit for a cost-one leaf or a q-unit reaching orbit for a cost-two leaf.

## 2. Three-active normalized D

Suppose a normalized D terminal AA BB C has precisely three positive ranks. There cannot be fewer: two unit pairs at the positive coordinates would give a word of length at most four, cancelling all zero coordinates.

The [three-residual theorem](terminal-m5-three-residual-refinements-agent80.md) says C differs from b in exactly three coordinates. Its exact owner r is positive. Its private paired coordinate p satisfies b_p>max(B_p,C_p), hence positive. Therefore the zero coordinate q is one of the two residuals supplied by BB, and we call the other s. In particular C_q>0 and B_q>=C_q, while C_r=b_r>0 on both sheets because C is mixed.

At the three positive thresholds p,s,r, **no first orbit on either sheet reaches two thresholds**. Otherwise take two copies of that orbit and two copies of a unit witness at the third positive coordinate on the same sheet. At every coordinate a pair can attain any rank up to its own rank, and two pairs can attain any rank up to their maximum. They attain all three positive targets and rank zero in q. This is a forbidden four-word. Thus the separated leaf groups of Section 1 apply.

## 3. Every sheet has exactly two deficient positive thresholds

At least one deficiency is necessary on each sheet: with three exact witnesses, duplicate one having maximum q rank (if all q ranks zero, duplication is unnecessary). Each positive leaf still reaches its target, and the repeated maximum can cancel at q, yielding at most four letters.

Suppose exactly one leaf i is deficient on a sheet. Choose a unit witness U there, and exact witnesses E,F in the two other groups. Swap E,F so E_q>=F_q. The four-word UU E F reaches every positive leaf by separation. It fails only at q. By the odd-primary rank law, q=0 would be attainable if U_q>=E_q (the maximal U rank occurs twice), or if E_q=F_q (when they are maximal, also repeated). Hence failure implies

    E_q > max(U_q,F_q), and E_q>0.

Duplicate E. Then UU EE F reaches the zero-centre terminal. The deficient leaf is strictly nonunit, and E is exact in its own leaf. This is the extended exact-centre-pair obstruction of Section 1. Contradiction.

Since original C is exact at r on both sheets, both p and s are deficient on both sheets. In particular both b_p and b_s are strictly below their respective units.

At the cell (unit_q,b_p,b_s,b_r), the leaf cost sum is five on both sheets, so the global projection bound forces some eligibility and projection five on each. All conclusions below use the exact metric, not any assumption about zero-centre projection costs at other tuples.

## 4. Force a forbidden M5 lift

There are two cases.

### A q-unit first orbit reaches p or s

Choose one, E, at leaf j in {p,s}, on whichever sheet it occurs. Let i be the other paired leaf. With a unit witness U at i on that sheet and the original mixed exact C at r, the word UU EE C realizes b: the pairs supply their separate leaf residuals, and E's q-unit pair cancels the centre against C while U's pair cancels there. It is a shortest five-word, hence E and U are mixed and available on both sheets. The extended private parity lemma gives parity at i.

At (unit_q,b_p,b_s,b_r), both projections are five as above. Lift i further to unit. Its local leaf cost becomes one, and j remains eligible (deficient with q-unit reaching witness E) on both sheets, so both new projection grades are four. The parity fiber argument rules out scalar C5 at the q-unit cell, forcing M5 there.

But at this q-unit M5 cell, the same word UU EE C supplies all four positive ranks and is a normalized D word: the U-pair supplies the private i residual, the E-pair the other two, and C exact owns r. By terminal minimality every pair group is required, and the canonical D normalization/rank-distance statements apply. This contradicts the previously proved all-positive D exclusion.

### No q-unit first orbit reaches either p or s

They are ineligible on both sheets. The cost sum five therefore forces r eligible at its exact rank b_r on both sheets. In particular there exists a q-unit first orbit Z with Z_r=b_r.

On a fixed sheet take E of maximal q rank H among the p,s groups, attained at leaf j. We have H>=B_q>=C_q by the original mixed nonprivate pair B. Let U be a unit witness at the other paired leaf i; U_q<=H. Then UU EE C reaches b by separation and maximum-centre cancellation. Both p,s are deficient and the private parity lemma applies, giving parity at i.

At (unit_q,b_p,b_s,b_r), both projections are five. Lift i to unit: r stays eligible and the cost becomes four on both sheets. Thus the q-unit cell must again be M5 (not scalar C5). The first orbit Z agrees with this terminal in both q and r, contradicting A80's rank-distance-at-least-three theorem.

Both cases are impossible. This excludes every three-active normalized D terminal.

## 5. Grade-six conclusion

Under the previously established projection-five and B4-exclusion inputs, any grade-six graph must have an M5 terminal. A80's S exclusion and graph-level T-to-D descent imply existence of a normalized D terminal. Such a terminal has either four positive order ranks (excluded by the all-positive proof) or three (excluded here). Thus **no grade-six graph exists in the standing four-repeated odd rational-first primitive-absent no-grid lane**; equivalently the remaining grade is at most five. This is an author-level proof chain for arbitrary odd primary sizes and exponents, no finite search. In particular it leaves only grades four and five in the earlier A110 reduction; it is not the full original Liu conjecture.

## 6. Formal boundary

[ZeroCenter87.lean](../sims/ZeroCenter87.lean) checks eight discrete declarations: repeated-maximum cancellation arithmetic, uniqueness of the maximal exact centre singleton, the metric implications, and two matching ranks. All locally PASS in Lean 4.36.0-rc2 with standard axioms only. The previous Star87 and StarClosure87 declarations check the residue/parity and trace arithmetic. The Fourier graph bridge, rank-word constructions, and earlier chain are analytic, not fully kernel formalized. Independent mathematical review and scoped novelty remain pending; no new complete-original count.
