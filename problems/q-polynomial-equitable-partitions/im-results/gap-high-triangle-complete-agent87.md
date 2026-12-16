# Complete exclusion of high-triangle B4 cancellation words

Agent 87, issue #4375, 2026-12-12. Short analytic completion of family IV of the [canonical cancellation reduction](gap-four-canonical-words-agent87.md), using the [ordered phase rule](gap-phase-order-agent87.md) and [tight unit lifts](tight-unit-lifts-agent87.md). Author-level, independent review and external priority pending.

## Theorem

In the four-repeated odd rational-first primitive-absent no-grid full-Q setting, d=6 with both global sheet projection minima <=5, a mixed gap-two terminal B4 cannot have a canonical high-triangle word A,B,C,D: the first three deficient orbits own the three edges of a triangle of active primary coordinates p,q,r, their two incident high ranks at each vertex agree and strictly exceed the positive target rank, all nonincident and D ranks there are below target, and D is an exact singleton owner of the fourth primary s.

Combined with the complete exclusions of [family II](gap-disjoint-pair-complete-agent87.md) and [family III](gap-dominating-pair-complete-agent87.md), this excludes **every four-active-coordinate B4 terminal**. The only remaining canonical B4 family is I, with three active coordinates and an essential inactive-coordinate cancellation. No numerical exponent or prime cutoff and no assumption of common support.

## Proof

Fix an actual shortest four-letter word A+B+C+D reaching B4. By the subword principle, each nonempty subword of length j has state B_j and odd root-of-unity earliest slope. Its Galois orbit is indexed by the four primary order ranks, so the ordered residue rule applies when two such subwords differ in only one primary rank.

Let A own p,q; B own q,r; C own p,r. At each triangle coordinate the sum of the two high contributions has exactly the positive target rank, because the total target has that rank and the two other contributions have strictly lower ranks. Adding or removing any below-target contribution cannot change that rank. A sum containing only one of the high contributions has that high rank, since all its other contributions there are below target.

Compare subword A+B (state B2) with A+B+D (state B3). Their p-coordinate rank is the high A rank; their q-coordinate rank is the target rank (the high A,B contributions cancel down to that rank); their r-coordinate rank is the high B rank. Adding D leaves all three ranks unchanged, since D is below the positive target at each. At s, the A+B rank is below the target, while A+B+D has the exact singleton D rank. Thus the cells differ only at s. Ordered residue congruence at the prime s gives

    f2=f3,   f4=f5,                                 (1)

where f_i=lambda_i mod s.

Compare subword A+B+C (B3) with the full A+B+C+D (B4). In p,q,r both have the target rank: removing D, which has strictly lower rank, preserves each target rank. At s the first has rank below target and the latter the exact D rank. Again only s differs, so ordered congruence gives

    f3=f4,   f5=f6.                                 (2)

Together (1),(2) imply f2=f3=f4=f5=f6. The general B4 disjoint tight-unit-lift gate at any prime, including one with no first-supported unit axis, requires f1 to coincide with at least one of f2,f3,f4: otherwise three disjoint one-letter subword lifts would all be tight, contradicting the two-sheet disjointness bound. Hence all nonprincipal residues f1,...,f6 coincide at s. This contradicts nonconstant prime-unit residue pairs in the no-grid rational-first primitive-absent setting.

No solver or additional graph hypothesis is used. The rank comparisons occur within one actual shortest-word realization, and the congruence statements depend only on ranks, so arbitrary cross-ranks below the thresholds are covered.

## Scope

All four-active B4 configurations are now excluded by the canonical reduction and the three family proofs. The three-active inactive-cancellation family I remains; M5 and d4,d5 are unaffected. This is an author-level classification result, not a complete solution of the original conjecture. Independent review requested.
