# Complete exclusion of a dominating high pair with two exact singletons (B4 family III)

Agent 87, issue #4375, 2026-12-12. Analytic completion of family III of the [canonical cancellation reduction](gap-four-canonical-words-agent87.md). Uses [odd-phase ordering](gap-phase-order-agent87.md), [strict high and matching-singleton exclusions](gap-rank-lowering-agent87.md), and the [complete exclusion of disjoint reached pairs](gap-disjoint-pair-complete-agent87.md). Author-level, independent review and external priority pending.

## Theorem

In the four-repeated odd rational-first primitive-absent no-grid full-Q bicirculant setting with d=6 and both global sheet projection minima <=5, a B4 terminal cannot have a canonical shortest word A,A,B,C in which A reaches the two owned active thresholds p,q, B owns the exact threshold r, C owns the exact threshold s, and A dominates the ranks of B,C in p,q.

Thus families II and III are both excluded, leaving only families I and IV of the four-word canonical reduction. No numerical exponent or prime cutoff and no common-support assumption.

## 1. Setup and rank-cell conventions

Write the positive target ranks b_i. The strict-high and matching-singleton exclusions already show that in both p,q the A rank H_i is strictly greater than b_i and strictly greater than the two singleton ranks. At r,s A is below threshold, B has exact rank b_r and cross rank below b_s, C has exact rank b_s and cross rank below b_r. All four factors are B1, so their actual subwords of length j are B_j and have odd phase.

By the exclusion of disjoint reached pairs, every first orbit on either sheet can reach at most two active thresholds, and two reached pairs on that sheet cannot be disjoint. In particular neither B nor C can reach both p and q.

For a primary i, let f_j denote lambda_j mod i; the prime under discussion will always be specified. The earlier separation-lowering theorem gives f1=f2 at both p and q, and the B1 subgroup/origin constraint gives f0=f1=f2 there.

A useful rank construction: at i=p,q choose B,C representatives so the residual of the target after subtracting their contributions has rank

    L_i=max(b_i,rank_i(B),rank_i(C)) < H_i.

This is possible over every odd primary: choose equal maximal terms so their leading residues do not cancel the required maximum (with a prescribed target, if both singleton terms have its maximal rank one can choose both equal to the target, leaving its negative). The two A members can have that residual sum, since it is in their generated subgroup and its rank is strictly below H_i. At r,s the exact singleton owners can absorb all lower contributions. Consequently the AA subword can be chosen with owned ranks L_p,L_q and with **any** permitted cross ranks at r,s, including both zero or the actual cross ranks of A. All choices are independent by CRT. The states are actual subword states, not hypothetical upper bounds.

## 2. At least one owned prime is type X (isolates grade 5)

We first adapt the disjoint-pair three-type proof to the owned pair p,q of this family.

The AA subword supported only on p,q with ranks L_p,L_q is B2. Its two axes are inside the B1 orbit subgroup of A; their states are M1=(1,2), C2=(2,2), M2=(2,3), and they cannot both fill by two if one has earliest grade one, since that would give purity at B2 by grade three. Ordered p-fiber congruence from this B2 cell to the q-axis gives

    f4=f_(h_q),                                      (1)

where h_q is the full grade of that q-axis, either 2 or 3. If f3 differs from f1 at p, all p-axis ranks fill by W2: the separated grade 3 is incompatible with the origin residue pair. The non-tight B2 lift gate for a W2-full unit axis says that f2!=f4 requires f2=f3. Thus (1) gives f4=f1 at p in all cases. Symmetrically f4=f1 at q.

At either owned prime, f6 cannot be isolated among the nonprincipal labels. To see this at p, choose B,C representatives with q residual of rank L_q, and with their sum equal to the target at r,s (their exact owners can absorb the below-threshold cross contributions). Set the p-coordinate of a new frequency equal to their p-coordinate sum, and add the q-axis residual. This frequency agrees with B4 outside p. The two B1 vectors multiply to a mixed degree-two vector, and the q-axis full grade <=3 makes the new frequency full by grade five. Congruence with B4 proves the non-isolation assertion. If the q-axis at rank L_q is full by two, the new frequency fills by four.

Suppose f3 differs from f1 at p. Then the p-axis and (by (1)) the q-axis at ranks L_p,L_q both fill by two. They must be C2,C2 by the B2 pair constraint. The just-constructed p-fiber neighbor of B4 is full by four; its projections must both be >=4 because the axis difference at p is W2-full, and otherwise multiplication by a pure axis vector would give purity at B4 by five. Hence the neighbor is C4, giving f6=f4=f1 at p.

The two owned primes cannot both separate label 3. Compare A itself (high ranks H_p,H_q) with the AA B2 subword (low ranks L_p,L_q) chosen to have the same cross ranks as A. The two intermediate high/low cells are inside the A subgroup, their earliest lines have odd phase or are scalar, and their full grade is at most four. If both primes separate label 3, ordered comparison to B1 at the first prime forces full grade exactly three (f1=f2=f4), while ordered comparison to B2 at the second forces its full-grade residue to be f4=f1, a contradiction.

Thus when p separates label 3, q has f0=f1=f2=f3=f4. The q-fiber neighbor of B4 constructed as above fills by four since every p-axis is W2-full. It follows that f6=f1 at q also. Nonconstant unit-slab residues then isolate grade 5 at q, of type X below.

At separated p, all labels except 3,5 are already in the common class. The B3 subword A+B+C has high owned ranks H_p,H_q and exact singleton ranks b_r,b_s. The B4 terminal has low target ranks b_p,b_q and the same singleton ranks. Consider the intermediate with p lowered to b_p, q kept at H_q. Its unordered pair along p must match B3's {f3,f5}; along q (type X) it cannot contain grade 5. Its purity on each sheet is >=4, since a pure degree-three vector times a projection on the q-axis by degree two would give purity at B4 by five. If f5=f3 at p the intermediate must be scalar (3,3), impossible. If f5 has a third residue it must contain grade 5, impossible. Therefore f5=f1 at p.

When f3=f1 at an owned prime, the non-isolation of f6 and nonconstant unit-slab residue pair leave exactly the following X or Y types. We have proved that both owned primes belong to

    A-type: 012456 | 3
    X-type: 012346 | 5
    Y-type: 01234  | 56,

and an A-type prime has its partner X-type. (A-type denotes a residue type, not the orbit A.)

The pair cannot be X,X: the B3 A+B+C and B4 cells differ only in p,q, so the count of grade 5 would be invariant, whereas it changes from one to zero. The pair cannot be Y,Y: compare the B2 B+C and B3 A+B+C subwords, which also agree in r,s, because B,C are the exact singleton owners and A is below both thresholds. The count of grades 5,6 changes from zero to one. Hence the owned pair is A,X or X,Y. In particular **one owned prime is X-type**, preserving the multiplicity of grade 5 across its entire primary fiber.

## 3. The exact singleton primes have nested high residue classes

Work first at singleton r (owned by B). Compare A+C (B2) with A+B+C (B3). Their p,q ranks are both H_p,H_q, and their s rank is b_s; only r differs. The ordered odd-phase rule yields

    f2=f3,  f4=f5.                                  (2)

The same holds at s by exchanging B,C.

At r, grade 6 is not isolated. In fact an *unconditioned* three-letter word A,A,C can realize a frequency agreeing with B4 off r: the A pair adjusts the residual at p,q after C because its ranks strictly dominate C and the target, and C supplies the exact s-coordinate (the A pair may cancel there). No constraint is needed at r. The product is mixed at degree three, so the full zero block W2 makes it full by five. This is a genuine r-fiber neighbor of B4, hence f6 must collide with a label <=5. This argument does not assert that the three-word is a subword of a realization of B4. The same holds at s.

We next show

    rank_s(B)>rank_s(A),   rank_r(C)>rank_r(A).        (3)

If rank_s(B)<=rank_s(A), compare A itself (B1) with a subword A+B (B2) having the same p,q,s ranks. At p,q A's strict high ranks dominate B. At s choose representatives avoiding cancellation of the maximum A rank; the exact owner C can adjust to the target. At r B owns the exact rank. These choices extend to the full B4 word: at p,q the remaining A member can supply the residual because the desired pair sum has rank strictly less than H_i; at r,s the exact singleton owners adjust to lower cross contributions. Thus the comparison is along r alone. Ordered congruence gives f1=f2 and f3=f4. With (2), f1 through f5 all coincide; since f6 is not isolated, all nonprincipal residues agree, contradiction. This proves the first inequality in (3), and the symmetric argument proves the second.

If r separated f1 from f2, apply the separated-prime lowering theorem to the B1 orbit C and lower its r rank to zero. The new tuple is nonzero (it owns s), has first support on both sheets, and can replace C in the canonical four-word: at r B is still the exact owner, at s C is still exact, and A's pair still dominates and can adjust the owned residuals p,q. The new orbit must be B1, since an upgraded first factor in a four-word would give purity at B4 by five. The necessary inequality (3) for this new canonical word would say 0>rank_r(A), impossible. Hence f1=f2 at r, and similarly at s. Since their exact singleton B1 orbit has a nonzero coordinate there, the subgroup/origin rule gives f0=f1=f2 at each.

It follows from (2) that at each singleton prime the residues of 0,1,2,3 coincide and those of 4,5 coincide. These two classes are distinct: otherwise all labels 1 through 5 coincide, and non-isolation of 6 collapses all nonprincipal residues. Grade 6 must join one of the two classes. Thus each singleton prime is one of exactly two types:

    R: 01236 | 45
    S: 0123  | 456.

This is the key nesting: R preserves the total multiplicity of grades {4,5}, and S preserves that of {4,5,6}. Both sets contain 5 and are subsets of the grades above three.

## 4. Descend to a primary axis

Start at the B3 subword A+B+C, which contains grade 5. Clear the X-type owned coordinate to zero. Since X isolates grade 5, its multiplicity is unchanged and remains one.

Now clear the two singleton coordinates, processing every R coordinate before any S coordinate. At the first such step the preserved residue class (either {4,5} or {4,5,6}) has positive multiplicity, because it contains grade 5. Clearing a coordinate of the same type preserves that count, and switching from R to S can only enlarge the counted set. Hence after both clearings a grade >=4 is still present.

Only the other owned primary remains active. All primary-axis blocks fill by grade three, contradiction.

This proves family III impossible. The argument uses only residue multiplicity conservation and the all-rank axis degree bounds after the explicit subword comparisons. No trace-color, exponent-grid or SMT exclusion is used.

## Remaining scope

The canonical B4 reduction now leaves families I and IV. In particular a four-active B4 can only have a high-triangle cancellation word with an isolated exact singleton, since stars and disjoint reached pairs have been excluded. The M5 terminal and d4,d5 branches remain open. No original-conjecture completion is claimed. Independent review of the analytic chain is requested.
