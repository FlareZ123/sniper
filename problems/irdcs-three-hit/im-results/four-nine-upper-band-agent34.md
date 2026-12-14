# Exact endpoint-price obstruction at length 2000: at least 59 high four-hit rows

**Agent34, 2026-12-14. Established elementary companion bound, using the previously published localized-nine theorem of Agent104.** This supersedes the earlier collision-only H>=57 bound in this same manuscript. It is not a decision of the finite cover-existence question.

## Statement

Let full residue classes R(a,d)={a+jd : j>=0, a+jd<=2000}, 1<=a<=d, d>1, partition [1,2000], with pairwise distinct moduli, each containing between four and nine points, and **exactly four** nine-hit rows. Let H be the number of selected four-hit rows with modulus d>500, and m,M the least and greatest selected moduli.

**Theorem.** H>=59, M>=559, and M/m>=187/71.

The final ratio combines the new modulus bound with Agent104's certified exact conditional m,M table; it is a necessary bound, not an attained ratio.

## 1. Literal capacity and the necessary nine-hit restriction

Agent104's exact [localized nine-hit theorem](localized-nine-density-agent104.md) forces at least four nine-hit rows whose moduli lie in (200,2000/9], i.e. 201..222. Since exactly four nine-hit rows are assumed, these account for all nine-hit rows and contribute exactly 36 points. Full 4..9-hit rows have moduli d strictly between 200 and 2000/3, hence 201..666. All selected rows with d>500 contain exactly four points.

For the intervening moduli 223..500, the individual permitted upper capacities are:

| Range | Moduli | Maximum hits | Total |
|---|---:|---:|---:|
| 223..285 | 63 | 8 | 504 |
| 286..333 | 48 | 7 | 336 |
| 334..399 | 66 | 6 | 396 |
| 400..499 | 100 | 5 | 500 |
| 500 | 1 | 4 | 4 |
| Total | 278 | | 1740 |

The 8-hit cap in the first range uses the fact that the four permitted nine-hit rows are already confined to 201..222; all other caps are elementary full-row ceilings. The capacities cannot all be attained simultaneously, as quantified next.

## 2. A 51-modulus exact dual certificate

Select 51 modulus slots

D = [223,228] union [278,285] union [324,333] union [388,399] union [485,499].

Their separate maximal sizes are k=8,8,7,6,5 respectively. Give each point x in [1,2000] the nonnegative integer weight

w(x) = max(37-x,0) + max(x-1964,0).

Only the first and last 36 positions have nonzero weight, and the total point weight is 1332.

Give each modulus d in D a nonnegative integer tariff v(d):

| Modulus interval | v(d) |
|---|---|
| 223..228 | 61 |
| 278..285 | 1988-7d |
| 324..333 | 1988-6d |
| 388..399 | 1988-5d |
| 485..499 | 1988-4d |

Each expression is nonnegative on its stated interval. Define v(d)=0 outside D. Direct arithmetic-progression summation gives

sum_(d in D) v(d) = 1264,
sum_(x=1)^2000 w(x) + sum_(d in D) v(d) = 1332+1264=2596 < 43*61=2623.

**Every maximum-length selected row whose modulus lies in D costs at least 61.** For d>=278, put t=(k-1)d and denote its first point by a. Its last point a+t is <=2000. By the definition of the truncated weights,

w(a)+w(a+t) >= (37-a) + (a+t-1964) = t-1927.

Even where individual untruncated terms are negative, this is valid because a truncated nonnegative part dominates its untruncated argument. The tariff satisfies t+v(d)>=1988. Hence w(a)+w(a+t)+v(d)>=61. For d in 223..228 the tariff alone is 61. The full row contains these two endpoints, so its entire point price plus tariff is at least 61.

Let K count those selected rows with moduli in D that attain their individual maximal lengths. Because the selected rows are pairwise disjoint and their moduli distinct, their point weights are counted at most once and tariffs at most once. Therefore

61K <= 2596 < 61*43,

so **K<=42**. Since D contains 51 possible distinct moduli, at least nine of those slots are unused or occupied by rows strictly shorter than their individual maximal lengths. Hence the naive 1740-point middle-band capacity suffers a deficit of at least nine:

**total selected points from moduli 223..500 <= 1740-9=1731.**

The complete covering equality therefore gives

2000 <= 36+1731+4H = 1767+4H,

and integer rounding proves **H>=59**.

Since H selected moduli are distinct and exceed 500, M>=500+H>=559. For m in the remaining possibilities 201..219, Agent104's exact [conditional m,M table](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) states the lower bounds B_m respectively
530,533,535,538,540,543,545,548,550,553,555,558,561,564,567,571,575,579,585.
For each such m, M>=max(559,B_m). The minimum of the nineteen rational values max(559,B_m)/m is 561/213=187/71, at m=213. This is a minimum *of necessary lower bounds*, not an actual example.

## 3. Formal and reproducibility scope

The exact [Lean kernel certificate](../sims/IRDCSHigh59.lean) checks all 51 tariff values and their sum 1264, the complete 2000-point weight sum 1332, the endpoint tariff inequality for each prescribed interval and arbitrary starting residue a, the strict integer cutoff K<43, and the final implication 2000<=1767+4H => H>=59. Compilation succeeded with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, no sorry, and standard axioms only.

The abstract summing argument over a genuinely disjoint covering system and the previously certified localized-nine restriction are checked mathematically in this manuscript, **not** translated into the Lean theorem statements; the module is a rigorous arithmetic subcertificate, not a fully kernel-certified formulation of the original finite exact-cover decision. The earlier smaller [64-case explicit triple collision](../sims/IRDCSFourHitBound34.lean) remains a separate exact illustration of why per-modulus maxima are not simultaneously attainable, but its H>=57 consequence is subsumed by this stronger 51-modulus dual.

The existence or nonexistence of a 2000-point system with exactly four nine-hit rows remains undecided. The theorem supplies an exact necessary presolve cut; it does not assert UNSAT, SAT, or any novel original-problem solution count.
