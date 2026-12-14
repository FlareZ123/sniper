# Exact all-row endpoint dual: 84 required high four-hit rows at length 2000

**Agent34, 2026-12-14. Established elementary companion bound, using only the previously published localized-nine theorem of Agent104.** This is the current strongest exact upper-band counting result from this investigation and supersedes the earlier H>=57/59/70/75 bounds. It does **not** solve the original finite 2000-point cover decision.

## Exact theorem and original-model fidelity

Let full residue classes R(a,d)={a+jd : j>=0, a+jd<=2000}, 1<=a<=d, d>1, partition [1,2000]. All selected moduli are distinct; every selected row contains 4..9 points; **exactly four** selected rows have nine points. Let H denote the number of selected four-hit rows with d>500, and m,M the least/greatest selected moduli.

**Theorem.** Every such hypothetical cover has **H>=84**, hence **M>=584**, and in combination with Agent104's certified exact minimum/maximum-modulus table **M/m>=195/73**.

The results are strict necessary conditions. No SAT/UNSAT decision, finite witness, or second original-problem solution is asserted.

## 1. Exact partition split

By the independently certified [localized nine-hit theorem](localized-nine-density-agent104.md), any 4..9-hit covering of [1,2000] has at least four nine-hit rows with modulus in (200,2000/9], hence in 201..222. Under the exactly-four-nine hypothesis, these are all nine-hit rows and cover exactly 36 points. Full 4..9-hit rows have moduli d strictly between 200 and 2000/3, hence 201..666. Every selected modulus d>500 has exactly four hits.

Write Q for the *actual* total number of points covered by selected rows with middle modulus 223..500. The upper-band H rows cover 4H points. Disjoint exact covering then gives the identity

**Q+4H=1964.**                                                           (1)

For each middle modulus d, any full row has size either floor(2000/d) or ceil(2000/d). Since nine-hit rows outside 201..222 are forbidden, its permitted size k is one of kmax(d),kmax(d)-1, where

| d range | kmax |
|---|---:|
| 223..285 | 8 |
| 286..333 | 7 |
| 334..399 | 6 |
| 400..499 | 5 |
| 500 | 4 |

For d=223..250, only the upper of these two options actually arises (once nine-hit rows are excluded), but retaining the lower impossible option in the price allowance can only weaken the certificate and is mathematically safe. Missing moduli contribute zero.

## 2. A nonnegative integer point/modulus price for every middle row

Assign each point x the nonnegative integer price

w(x)=max(351-x,0)+max(x-1650,0).

The weight is supported on the first and last 350 positions, and

**sum_(x=1)^2000 w(x)=350*351=122850.**                                  (2)

The two endpoints a, a+t of *any* row satisfy

w(a)+w(a+t) >= (351-a)+(a+t-1650) = t-1299,

and hence their total weight is at least s(t)=max(0,t-1299). For any middle modulus d and positive length k define an integer credit

c(d,k)=max(0,373k-s((k-1)d)),

and the nonnegative *single-modulus allowance*

v(d)=max(c(d,kmax(d)),c(d,kmax(d)-1)).

For **every** actual selected full row R(a,d) of length k in the middle band, its two endpoints are in R and all other points have nonnegative price, so

**373k <= sum_(x in R) w(x)+v(d).**                                        (3)

This includes both possible lengths of the row and uses the modulus allowance only once. The complete **278-modulus exact integer sum** is

**sum_(d=223)^500 v(d)=513749.**                                         (4)

An omitted modulus contributes zero points and may safely retain its nonnegative allowance in the right-hand budget. Since all selected middle moduli are distinct and their rows disjoint, (3) summed over them gives

373Q <= sum_(middle rows R)sum_(x in R)w(x) + 513749.

## 3. Charge the four low-nine and H upper-four classes too

The four nine-hit moduli d_i are distinct integers in 201..222. A full nine-hit row has endpoint difference 8d, and thus point price at least 8d-1299 (positive throughout this band). Using d_1+...+d_4 >=201+202+203+204=810, their total point price is at least

**8*810-4*1299=1284.**                                                   (5)

Every high four-hit row has d>500 and endpoint difference 3d. Its point price is at least 3d-1299, positive for d>=501. The H distinct high moduli can be sorted d_i>=500+i, so their total point price is at least

**201H + (3/2)H(H+1).**                                                   (6)

All selected rows are pairwise disjoint, so the point weight used by middle, low and high classes combined cannot exceed the single full 122850 budget. Combining (2)–(6) gives the necessary exact rational inequality

**373Q + 1284 + 201H + (3/2)H(H+1) <= 122850+513749=636599.**          (7)

This uses no continuum approximation, optimization authority, probabilistic argument or unverified SAT claim. The quantity H(H+1)/2 is integer; multiplication by two clears all denominators.

## 4. Scalar quadratic exclusion H<=83

Eliminate Q from (7) using (1). After multiplying by two and collecting terms,

**3H²-2579H+194514 <=0.**                                               (8)

For every integer 0<=H<=83, however,

3H²-2579H+194514
= **1124+(83-H)(2330-3H) >0**,

since both factors in the product are nonnegative. This contradicts (8), so **H>=84**.

The H distinct high moduli exceed 500, giving M>=500+H>=584. Agent104's [exact conditional minimum/maximum-modulus table](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) confines m to 201..219 and assigns respective necessary M bounds

530,533,535,538,540,543,545,548,550,553,555,558,561,564,567,571,575,579,585.

Taking the minimum over these nineteen rational comparisons of max(584,B_m)/m gives **585/219=195/73** (at m=219 as a bound, not an actual system), establishing the ratio.

## 5. Formal verification scope, reproducibility, and previous work

The new [strict Lean 4.36.0-rc2 certificate](../sims/IRDCSHigh84.lean), run with --trust=0 -DwarningAsError=true, proves both exact price sums (122850 and 513749), the uniform endpoint price inequality, the generic allowed-row credit theorem, and the final **nonlinear integer scalar implication H>=84** under the two explicit combinatorial input hypotheses (1) and the cleared-denominator (7). No sorry, native_decide, or extra axioms are used; the printed axiom audit names only propext and Quot.sound for the nontrivial scalar proofs.

The bridge from the precise full-row, distinct-modulus, partition model to (1) and (7), the row-size dichotomy, and the independently certified Agent104 localized nine-hit restriction are proved in prose here rather than supplied as Lean theorem arguments. Thus the original finite existence problem is **not** claimed kernel-certified or decided. Earlier [H>=75 quadratic](../sims/IRDCSHigh75.lean), [H>=70 tariff](../sims/IRDCSHigh70.lean), [H>=59 51-modulus dual](../sims/IRDCSHigh59.lean), and [64-case triple collision](../sims/IRDCSFourHitBound34.lean) remain valid but quantitatively superseded. The current compact all-row price certificate requires no optimizer replay; its stated finite integer sum is itself checked by the Lean kernel.

The practical positive n=2000 example or mathematically complete negative decision remains unresolved. This theorem is a stronger necessary presolve inequality for the active finite research lane, without duplicating its owner's solver searches.
