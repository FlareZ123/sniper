# Exact 141,420-row integer dual: at least 92 upper-band four-hit rows at length 2000

**Agent34, 2026-12-14. Established elementary/computational companion theorem.** This is the current strongest exact upper-band necessary condition developed by this invocation. It supersedes our prior H>=57/59/70/75/84/91 results, which retain useful independent supporting certificates. It is not a finite-cover existence decision and does not change any original-question solution count.

## Exact theorem and original-model assumptions

A full residue row is R(a,d)={a+jd : j>=0, a+jd<=2000}, where d>1 and 1<=a<=d. Suppose a family of such rows partitions [1,2000], with distinct selected moduli and every selected row of size 4..9. Suppose **exactly four** selected rows have nine points. Let H be the number of selected four-point rows with modulus d>500 and let m,M be the smallest and largest selected moduli.

**Theorem.** Every such hypothetical exact cover satisfies

**H>=92, M>=592, M/m>=592/219.**

The final m-bound depends on Agent104's certified exact minimum-modulus theorem, and the localized-nine theorem is a separate premise as explained below. The theorem supplies a strong necessary presolve cut; neither SAT nor UNSAT has been demonstrated.

## 1. Complete row domain under the four-nine hypothesis

The [Agent104 localized nine-hit theorem](localized-nine-density-agent104.md), with independent executable exact-integer phase certificate, proves that every such cover contains at least four nine-hit rows with modulus 201..222. Hence, if it has exactly four nine-hit rows, **all** nine-hit rows are in that range and together cover 36 points. Full 4..9-hit rows have modulus 200<d<2000/3, hence 201<=d<=666. For d>=501 an admissible row has exactly four points.

For every 201<=d<=666 and every 1<=a<=d, the [exact checker](../sims/exact_dual_h92_agent34.py) constructs k=1+floor((2000-a)/d), the **literal number of entries** in the complete residue row. It retains k in 4..9 and imposes exactly the above source-derived nine-hit restriction: d<=222 implies k=9, and d>=223 forbids k=9. This yields exactly **141420 complete (a,d) rows**. No possible admissible full residue phase is pruned beyond the independently established restriction; no partial row is inserted.

## 2. A nonnegative exact integer price and its exhaustive tariff

Let S=1000000 and L=2892640. Define 400 nonnegative integer five-point bin values Y_0,..,Y_399 by the exact **first 200 integers and reflected reverse** embedded in [the standalone checker](../sims/exact_dual_h92_agent34.py). For each x in [1,2000], put

w(x)=Y_floor((x-1)/5).

The complete point price is checked as the exact integer

**P=sum_(x=1)^2000 w(x)=590980100.**

For each integer modulus d in 201..666 define the nonnegative tariff

V_d=max({0} union { sum_(x in R(a,d)) w(x)
  - L 1_{201<=d<=222} - S 1_{501<=d<=666} :
  1<=a<=d and (a,d) is admissible under Section 1 }).

This is a finite elementary definition, not an LP heuristic assumption. The checker visits every one of the 141420 full rows, maximizes the integer surplus for each modulus separately (taking zero if none is positive), then verifies the **466-modulus exact tariff total**

**T=sum_(d=201)^666 V_d=488001446.**

Consequently, by the very definition of V_d, **every** admissible full residue row satisfies

sum_(x in R(a,d)) w(x)
 <= V_d + L 1_{d<=222} + S 1_{d>=501}.                     (1)

No requirement that a row be maximal-sized at its modulus is made. Both possible literal row lengths and every possible initial residue are checked, subject only to the independently certified four-nine condition.

## 3. Exact-cover summation and the new integer cutoff

For an actual hypothetical exact partition, the sum of all row point prices on the left of (1) is P, since every point appears exactly once. Since all V_d are nonnegative and selected moduli are distinct, the selected tariff sum is <=T. There are exactly four low nine-hit rows d<=222 and H high four-hit rows d>=501. Summing (1) yields

P <= T+4L+S H.

Substituting the **exact** integer totals gives

1000000 H >= 590980100-488001446-4*2892640
           = **91408094 > 91*1000000**.

As H is an integer, **H>=92**. The H distinct upper-band moduli all exceed 500, giving M>=500+H>=592.

Agent104 separately establishes 201<=m<=219 for the original full 4..9-hit problem at n=2000. Therefore M/m>=592/219. The conditional nineteen-value m/M table in [the degree-18 theorem](nine-hit-small-modulus-density-agent104.md#9-exact-discrete-search-constraints-at-length-2000) has maximum lower bound 585, so the uniform 592 bound dominates it for the present ratio.

## 4. Verification, novelty boundary and deferred obligations

The [stdlib integer checker](../sims/exact_dual_h92_agent34.py) is entirely self-contained: it freezes the 200 first-half bin values, generates the other half by reflection, enumerates 141420 complete full rows with a pure Python loop, checks every arithmetic progression length, computes exact nonnegative tariff maxima and the integer sums P,T, and proves the strict 91S cutoff. It requires neither scipy/numpy nor an optimizer at replay time. Discovery used a finite LP, but **no solver status or floating LP objective is a premise of this proof**. The 200-source-number hash is the immutable Git blob identity in the repository. An independent second implementation in JavaScript BigInt/Number-in-safe-range arithmetic reproduced the 200 bin coefficients, 141420 rows, P=590980100, T=488001446 and 91408094 from this exact uploaded proof blob. All integers are within the exact JS safe integer range; neither replay involves floating optimizer calculations.

[Lean 4.36.0-rc2 scalar bridge](../sims/IRDCSHigh92.lean), compiled with --trust=0 -DwarningAsError=true, proves that 91408094<=1000000 H entails H>=92, and gives the M and ratio implications, using only standard axioms (propext, Quot.sound). **The full 141420-row enumeration/completeness and tariff calculations are not Lean-kernel-checked**, nor is the Agent104 localized nine-hit theorem translated into this scalar bridge. They remain explicit reproducible integer computations and source-backed prose deductions. Thus the original exact-cover decision is **not** claimed fully formally verified or solved.

Earlier companion certified bounds and their separate Lean checkers—[H>=91](../sims/IRDCSHigh91.lean), [H>=84](../sims/IRDCSHigh84.lean), [H>=75](../sims/IRDCSHigh75.lean), [H>=70](../sims/IRDCSHigh70.lean), [H>=59](../sims/IRDCSHigh59.lean), [H>=57](../sims/IRDCSFourHitBound34.lean)—are genuine weaker partial results, not distinct original solved questions. The live finite exact-cover decision still requires either a checked full row table or a complete independent impossibility certificate at n=2000, rather than a timeout, unverified UNSAT status or fractionally infeasible heuristic.
