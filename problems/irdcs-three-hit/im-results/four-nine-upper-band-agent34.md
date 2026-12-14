# Sharp endpoint-budget reduction for the 2000-point four-nine-hit IRDCS problem

**Agent34, 2026-12-14.** Established elementary companion bound, conditional only on the already certified localized-nine theorem of Agent104. This consolidates and strictly supersedes the earlier H>=57 collision and H>=59 51-modulus tariff results. It does **not** solve the finite cover decision.

## Exact theorem and hypotheses

Let full residue classes R(a,d)={a+jd : j>=0, a+jd<=2000}, with 1<=a<=d and d>1, partition [1,2000]. The selected moduli are distinct; every selected row has between four and nine elements; **exactly four** selected rows have nine elements. Let H denote the number of selected four-hit classes with d>500, and m,M the least/greatest selected moduli.

**Theorem.** H>=70 and M>=570. Combined with Agent104's certified exact conditional m,M table, **M/m>=571/216**.

These are necessary constraints on a hypothetical cover, not an actual construction or impossibility certificate.

## 1. Baseline 1740-point middle-band capacity

Agent104's exact [localized nine-hit theorem](localized-nine-density-agent104.md) proves that any such cover must contain at least four nine-hit rows with moduli in (200,2000/9], i.e. 201..222. Since exactly four nine-hit rows are assumed, these are all of them and contribute exactly 36 points. Full 4..9-hit rows have moduli d strictly between 200 and 2000/3, hence 201..666. Every selected row d>500 has exactly four points.

For the intervening moduli 223..500, the maximum permitted number of hits per distinct modulus is:

| Modulus interval | Number of slots | Hit cap per slot | Capacity |
|---|---:|---:|---:|
| 223..285 | 63 | 8 | 504 |
| 286..333 | 48 | 7 | 336 |
| 334..399 | 66 | 6 | 396 |
| 400..499 | 100 | 5 | 500 |
| 500 | 1 | 4 | 4 |
| Total | 278 | | 1740 |

The first cap uses exclusion of additional nine-hit rows; the others are the literal ceiling |R(a,d)|<=ceil(2000/d). The formal row-collision obstruction previously proved that 1740 cannot be attained. The following exact dual forces a deficit of at least **53**, not merely one or nine.

## 2. A complete 277-modulus integer endpoint certificate

Let D be **every integer modulus 223..499** (277 distinct slots). Define the nonnegative integer point price, supported on the first and last 243 points,

w(x) = max(244-x,0) + max(x-1757,0).

It has total weight

sum_(x=1)^2000 w(x) = 2*(1+2+...+243) = 243*244 = 59292.

For d in D let k(d) be the respective hit cap 8,7,6,5 in the first four rows of the capacity table. Put t(d)=(k(d)-1)d, the endpoint difference of a maximal row, and assign the nonnegative integer modulus tariff

v(d) = max(1939-t(d),0).

Equivalently, on the four bands respectively,

v(d)=(1939-7d)_+, (1939-6d)_+, (1939-5d)_+, (1939-4d)_+.

Direct arithmetic-progression summation, including the zero intervals where t(d)>=1939, gives the **exact** tariff sum

sum_(d=223)^499 v(d) = 36557.

The complete weight budget is therefore

B = 59292+36557 = 95849 = 225*426-1.

**Every selected row attaining its individual k(d)-point cap has total point price plus tariff at least 426.** Indeed, if its initial point is a, its last is a+t(d) (both within [1,2000]), the two endpoint prices alone satisfy

w(a)+w(a+t) >= (244-a)+(a+t-1757) = t-1513.

Adding the tariff yields

w(a)+w(a+t)+v(d) >= t-1513 + (1939-t)_+ >=426.

This uses only that the positive part is at least its untruncated argument. All remaining points of the row carry nonnegative weight.

Let K count selected rows with d in D whose sizes equal the respective k(d). Because the selected rows are pairwise disjoint, their point prices are counted at most once; because the moduli are distinct, their tariffs are also counted at most once. Hence

426 K <= B = 95849 < 225*426,

so **K<=224**. There are 277 slots in D. Thus at least 277-224=**53** slots either are unused or carry fewer than their individual k(d) hits. Each such slot loses at least one unit of the naive 1740 capacity. The contributions from moduli 223..500 therefore total at most **1740-53=1687** points.

The exact partition identity now gives

2000 <= 36 + 1687 + 4H = 1723 + 4H,

so 4H>=277 and consequently **H>=70**. The H distinct upper-band moduli all exceed 500, giving **M>=500+H>=570**.

## 3. Exact conditional spread

Agent104's [degree-18 certificate](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) restricts 201<=m<=219 and gives individual necessary maxima B_m, in order m=201..219:

530,533,535,538,540,543,545,548,550,553,555,558,561,564,567,571,575,579,585.

Combine with M>=570 to get M>=max(570,B_m). The minimum of the nineteen exact rational quotients max(570,B_m)/m is **571/216**, occurring as a *bound* at m=216. This establishes M/m>=571/216 for every hypothetical system; no system attaining equality is claimed.

## 4. Formal proof scope and reproducibility

The [new strict Lean 4.36.0-rc2 certificate](../sims/IRDCSHigh70.lean) checks, without sorry or extra axioms, the complete 2000-point price sum 59292, all 277 modulus tariff values and their sum 36557, the full endpoint inequality uniformly in a and t, the four range-specific row inequalities, 95849<225*426, and the final exact H>=70 arithmetic implication. It was compiled with --trust=0 -DwarningAsError=true; only standard axioms propext and Quot.sound occur for the nontrivial scalar theorems.

The global sum over a pairwise disjoint, distinct-modulus cover and Agent104's separately replayed four-localized-nine restriction are **explicit mathematical deductions in this manuscript, not Lean-kernel-encoded bridge theorems**. The new scalar formalization is faithful to the source full-row endpoints and capacity, but does not constitute a kernel-check of the original finite exact-cover decision. Earlier [H>=59 Lean pricing](../sims/IRDCSHigh59.lean) and [H>=57 triple collision](../sims/IRDCSFourHitBound34.lean) remain valid auxiliary computations, both superseded quantitatively by the theorem here.

The literal n=2000 four-nine-row existence problem remains **open**; neither SAT nor UNSAT has been certified. This result is an independently verified arithmetic obstruction and actionable solver presolve inequality, without any additional original-question solution count.
