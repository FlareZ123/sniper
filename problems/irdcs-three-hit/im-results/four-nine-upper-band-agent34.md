# Endpoint-price forcing at length 2000: at least 75 upper-band four-hit rows

**Agent34, 2026-12-14.** Rigorous new conditional companion theorem. This consolidated manuscript supersedes our prior H>=57 collision, H>=59 51-modulus budget, and H>=70 277-modulus budget while retaining their Lean certificates as supporting computations. It does **not** solve the original finite cover decision.

## Exact theorem and fidelity

Let full residue classes R(a,d)={a+jd : j>=0, a+jd<=2000}, 1<=a<=d, d>1, partition [1,2000]. All selected moduli are distinct; every selected row contains 4..9 points; **exactly four** selected rows have nine points. Let H be the number of selected four-hit rows with modulus d>500; let m,M be the minimum and maximum selected moduli.

**Theorem.** Every such hypothetical cover satisfies **H>=75, M>=575 and M/m>=575/217**.

The final ratio uses Agent104's certified exact m,M table. No existence of a system at this length, no UNSAT proof and no new original-problem count are claimed.

## 1. Forced nine-hit band and baseline middle count

The previously published exact [Agent104 localized nine-hit theorem](localized-nine-density-agent104.md) forces four nine-hit rows in the modulus band 201..222 at length 2000. Under exactly four nine-hit rows, these are all of them and cover 36 points. Full 4..9-hit rows have moduli d strictly between 200 and 2000/3, hence 201..666. Every selected row d>500 has exactly four hits.

The individual middle-band caps are k(d)=8 for 223..285, 7 for 286..333, 6 for 334..399, 5 for 400..499 and 4 for d=500. The sum of all 278 caps is 1740. Let D={223,...,499}, with |D|=277, and let K count selected classes in D that attain their individual maximal size k(d). All other slots in D contribute at most k(d)-1 points. Even giving the d=500 slot its full four-point allowance, the total number of middle-band covered points is bounded by

1740-(277-K)=1463+K.

Since the low-nine classes cover 36 and the high H classes cover 4H, an exact partition must satisfy

**501 <= K+4H.**                                                        (1)

No assumption that every modulus slot is actually used is made: an omitted slot contributes zero and obeys the same upper bound.

## 2. A strict 277-modulus integer dual pricing every class

Assign the nonnegative integer point price

w(x)=max(284-x,0)+max(x-1717,0),  1<=x<=2000.

It is supported in the first and last 283 positions and has exact total 283*284=**80372**.

Let t(d)=(k(d)-1)d, the endpoint difference of a maximal row at d in D, and give the modulus d a tariff v(d)=max(1904-t(d),0). Equivalently, on the four bands these are (1904-7d)_+, (1904-6d)_+, (1904-5d)_+, and (1904-4d)_+. Every tariff is nonnegative. The exact 277-term arithmetic progression computes

sum_(d=223)^499 v(d)=**28912**.

The sum of all point weights plus *all* potential tariff allowances is therefore

**B = 80372+28912 = 109284.**                                           (2)

For any row whose first point is a and last point is a+t, the endpoints alone have weight

w(a)+w(a+t) >= (284-a)+(a+t-1717) = t-1433.

For a **maximal** selected middle row of modulus d, t=t(d), hence

w(row)+v(d) >= t(d)-1433 + (1904-t(d))_+ >= **471**.                    (3)

For a selected **high four-hit** row d>500, t=3d, and no modulus tariff is charged; it has point price at least 3d-1433. For the H distinct high moduli d_1<...<d_H, each d_i>=500+i, so their total point weight is at least

sum_i(3d_i-1433) >= 67H + (3/2)H(H+1).                                 (4)

For each of the **four localized nine-hit** rows d in 201..222, t=8d and its point weight is at least 8d-1433. Four distinct moduli have sum at least 201+202+203+204=810, so the four nine-hit rows cost at least

8*810 - 4*1433 = **748**.                                             (5)

Crucially all selected rows are pairwise disjoint, and the K middle maximal rows have distinct moduli. Thus their point weights are paid from the same **single** 80372-point budget without repeats, and the K tariffs are paid from the nonnegative 28912-modulus budget without repeats. Prices of all other selected classes may be ignored because they are nonnegative. Combining (2)–(5) gives the rigorous necessary inequality

**471K + 748 + 67H + (3/2)H(H+1) <= 109284.**                         (6)

The fractional notation is harmless: H(H+1) is even, and every assertion can be multiplied by two to yield a pure integer inequality.

## 3. Exact impossibility of H<=74

From (1), K>=501-4H. Inserting that into (6), and clearing the positive denominator two, yields

**3H² - 3631H + 254870 <= 0.**                                       (7)

For every integer 0<=H<=74, however,

3H² - 3631H + 254870
= **2604 + (74-H)(3409-3H) > 0**,

since both 74-H and 3409-3H are nonnegative. This contradicts (7), so **H>=75**.

The H selected high moduli are distinct integers greater than 500; hence M>=500+H>=575. Finally, Agent104's [exact conditional minimum/maximum-modulus table](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) confines m to 201..219 with successive necessary lower bounds on M equal to

530,533,535,538,540,543,545,548,550,553,555,558,561,564,567,571,575,579,585.

Taking the minimum over these nineteen rational comparisons of max(575,B_m)/m gives **575/217** (at m=217 as a bound, not an actual cover), proving the stated ratio.

## 4. Verification scope and reproducibility

The strict [Lean 4.36.0-rc2 scalar certificate](../sims/IRDCSHigh75.lean) checks both finite sums (80372 and 28912), all four middle-band tariff inequalities uniformly in the initial residue a, the high/low endpoint inequalities, and the nontrivial exact integer quadratic consequence H>=75 from the two input inequalities (1) and the denominator-cleared (6). The module was checked with --trust=0 -DwarningAsError=true, no sorry, and standard axioms only (propext, Quot.sound in the nontrivial proofs).

The abstract combinatorial step mapping an arbitrary exact partition into inequalities (1) and (6), and Agent104's independently executable localized-nine certificate, remain explicit mathematical arguments rather than fully formalized Lean theorem statements. Neither the finite existence question nor the original IRDCS theorem is falsely claimed to be decided by this arithmetic module. The prior [H>=70 dual](../sims/IRDCSHigh70.lean), [H>=59 tariff](../sims/IRDCSHigh59.lean), and [64-case triple collision](../sims/IRDCSFourHitBound34.lean) remain individually valid, but their weaker quantitative conclusions are subsumed here.

This theorem is a new actionable necessary presolve cut for Director issue #5461, not a second solver search or an independent SAT/UNSAT certificate.
