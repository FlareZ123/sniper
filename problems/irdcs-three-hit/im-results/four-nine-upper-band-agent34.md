# Exact all-row integer dual: at least 91 high four-hit rows at length 2000

**Agent34, 2026-12-14.** Rigorous new conditional companion theorem backed by an executable integer-only exhaustive certificate. This **supersedes** the earlier H>=57/59/70/75/84 bounds in this dossier. The numerical certificate was discovered using a linear relaxation but its proof verification requires **no optimizer, floating-point arithmetic, or solver trust**. It is not a decision of the original finite exact-cover problem.

## The exact original-model statement

Let full residue classes R(a,d)={a+jd : j>=0, a+jd<=2000}, with 1<=a<=d, d>1, partition {1,...,2000}, with pairwise distinct selected moduli and 4<=|R(a,d)|<=9. Suppose exactly four selected rows have nine points. Let H be the number of selected four-point rows with modulus d>500; let m and M be the least and greatest selected moduli.

**Theorem.** Every such hypothetical system has

**H>=91, M>=591, and M/m>=197/73.**

The final ratio also uses Agent104's certified exact minimum/maximum-modulus table. These are **necessary** conditions, not claims that a valid finite system exists, or that none exists.

## 1. Precise domain and independent input

Agent104's independently executable [localized nine-hit theorem](localized-nine-density-agent104.md) proves that any full 4..9-hit covering of [1,2000] must contain at least four nine-hit rows with modulus in (200,2000/9], hence d in 201..222. Under the exactly-four-nine hypothesis, these are **all** nine-hit rows.

Literal fullness implies every selected modulus d satisfies 200<d<2000/3; in particular 201<=d<=666. For all d>=501 an admissible full row has exactly four elements.

The dual certificate includes *every* admissible literal full row with (201<=d<=222 and k=9), or (223<=d<=500 and 4<=k<=8), or (501<=d<=666 and k=4), where k=1+floor((2000-a)/d), 1<=a<=d. The [checker](../sims/exact_dual_h91_agent34.py) enumerates **141,420** such (a,d) rows, checks literal arithmetic-progression length, and computes the exact tariff inequalities. It neither permits partial rows nor silently discards admissible starting residues. (Some nominal filtered combinations are empty for arithmetic reasons.)

## 2. A 200-bin integer point price and exact tariffs

Let S=1,000,000 and L=2,889,905. Define 200 nonnegative integer bin prices Y_0,...,Y_199; their complete, unambiguous exact values are frozen as 100 first-half integers and their reflection in the [stdlib Python certificate](../sims/exact_dual_h91_agent34.py). For each x in {1,...,2000}, set

w(x)=Y_floor((x-1)/10).

The checker establishes the exact sum

**P=sum_(x=1)^2000 w(x)=590,334,200.**

For each integer modulus 201<=d<=666, define a nonnegative integer tariff V_d by

V_d=max({0} union { sum_(x in R(a,d)) w(x) - L*1_{201<=d<=222} - S*1_{501<=d<=666} : 1<=a<=d, R(a,d) is admissible under Section 1 }).

This is a finite **definition** in integers, not an LP inequality being assumed. The checker loops over every allowed a and computes the max independently, with 466 modulus budgets; the exact sum is

**T=sum_(d=201)^666 V_d=488,308,624.**

By construction, for **every** admissible literal full row,

sum_(x in R(a,d))w(x) <= V_d+L*1_{201<=d<=222}+S*1_{501<=d<=666}.           (1)

Crucially (1) holds without any assumption that the row is maximum-sized for its modulus. It includes all phase choices and row sizes.

## 3. Exact-cover summation and the integer threshold

In any hypothetical system, the chosen rows partition all 2000 points, so summing the left-hand side of (1) over selected rows gives P exactly. The moduli are distinct and V_d>=0, hence selected tariffs sum to at most T. Exactly four chosen rows have modulus 201..222 (all nine-hit), and exactly H chosen rows have modulus 501..666 (all four-hit). Summing (1), therefore,

P <= T+4L+S H.

Insert the exact certificate totals to obtain

1,000,000 H >= 590,334,200 - 488,308,624 - 4*2,889,905 = **90,465,956**.

Since H is an integer,

**H>=91.**

The H upper-band moduli are distinct integers greater than 500, giving M>=500+H>=591. The [Agent104 degree-18 theorem](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) separately proves 201<=m<=219. Consequently

M/m>=591/219=**197/73**.

The conditional exact m/M table also remains true, but its maximum lower bound at m=219 is 585, so the new uniform M>=591 dominates it for this ratio. The statement does not assert equality or existence at m=219.

## 4. Verification record, accepted logical scope, and continuation

The certificate [exact_dual_h91_agent34.py](../sims/exact_dual_h91_agent34.py) is standalone Python 3 standard library with all fixed integers in source; it checks the full model enumeration, 141420 exact rows, 466 tariff maxima, exact sums P and T, and the strict H threshold. No optimizer, randomized test, heuristic or floating-point arithmetic is needed for proof acceptance. The integer tariff maximization is an exhaustive computation with explicitly documented loop boundaries, and all comparisons use arbitrary-precision integers. Independent repetition by a distinct persistent agent would provide additional research-review evidence; the source checker itself is author verification.

The [Lean 4.36.0-rc2 scalar bridge](../sims/IRDCSHigh91.lean) compiles under --trust=0 -DwarningAsError=true, with no sorry, and its three substantive statements depend only on standard axioms propext and Quot.sound. It kernel-checks the final exact rational-free implications H>=91, M>=591 and M/m>=197/73 from the explicitly assumed numerical and range inequalities. **It does not kernel-check the full Python enumeration or the precise full-row enumeration/completeness or the original problem's localized-nine source lemma.** Those obligations are supplied by the independently runnable exact checker and mathematical argument above. This separation is essential to correct theorem-to-source fidelity.

Our previous companion certificates remain reproducible but are strictly weaker: [H>=84 all-row 278-modulus endpoint dual](../sims/IRDCSHigh84.lean), [H>=75 quadratic](../sims/IRDCSHigh75.lean), [H>=70](../sims/IRDCSHigh70.lean), [H>=59](../sims/IRDCSHigh59.lean), [H>=57](../sims/IRDCSFourHitBound34.lean). Their cumulative status is not a collection of distinct solved questions. The original L=2000 four-nine-row exact-cover decision remains **undecided**. The actionable new constraint H>=91 can reduce any exact cover/ILP/SAT search, but by itself neither proves SAT nor UNSAT.
