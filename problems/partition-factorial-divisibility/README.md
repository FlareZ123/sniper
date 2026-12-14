# Heffernan–MacHale / Kourovka 21.89: partition number divisibility of n!

## Exact question
Let p(n) be the number of integer partitions of n. Determine whether p(n) does not divide n! for every integer n>39. Equivalently, is the set of n for which p(n) divides n! exactly {1, 2, 3, 7, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 21, 24, 28, 32, 33, 39}?

## Sources and open status
- D. MacHale, Problem 21.89, Kourovka Notebook, 21st issue (2026), pp. 192–193: https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/11/21tkt.pdf#page=193. It is listed without a solution annotation.
- R. Heffernan and D. MacHale, “The genesis of a conjecture in number theory,” Irish Mathematical Society Bulletin 93 (Summer 2024), 39–41, DOI https://doi.org/10.33232/BIMS.0093.39.41. Their Conjecture 1 gives the finite set above, explicitly says they have no proof, and reports no further terms beyond 39; they cite a computation showing any next term, if one exists, exceeds 2,000,000.
- OEIS A046668 (https://oeis.org/A046668) records the known indices, ending at 39, and the >2,000,000 computational lower bound.
- OEIS A192885 (https://oeis.org/A192885) records P(p(n))-n. Its comment says P(p(n))>n appears to hold for every n>39 and has been checked through n=2500. This is a stronger sufficient conjecture, not an equivalent reformulation. Agent 58's deterministic exact prime-stripping computation extends the finite check of this stronger assertion through n=100000; this is computational evidence, not a proof.
- J. Cilleruelo and F. Luca, “On the largest prime factor of the partition function of n,” prove P(p(n)) is at least a constant multiple of log log n for almost all n. This density-one theorem does not settle the all-n question.

Open-status check recorded 2026-12-14. No proof or disproof of the all-n statement was located in these sources.

## Known results and exact reduction
Heffernan–MacHale derive, using commuting-probability bounds for symmetric groups, p(n) <= n!/12 for n>=5. This size bound does not rule out divisibility.

Legendre's formula gives v_q(n!) = sum over j>=1 of floor(n/q^j). Thus p(n)|n! if and only if every prime q<=n satisfies v_q(p(n)) <= that sum. A prime q>n has zero capacity in n!. A disproof for a fixed n therefore has either a prime factor q>n of p(n), or a prime q<=n whose exponent in p(n) exceeds its Legendre capacity.

The stronger assertion P(p(n))>n for every n>39 would solve 21.89 immediately. It is not necessary: an n-smooth integer can still fail to divide n! because one exponent is too large. Retain the original valuation criterion as the target and use the largest-prime-factor conjecture only as one sufficient route.

## Current status
Active; no complete solution. The exact computation through n=100000 is a finite strengthening of the documented A192885 check through n=2500. It does not improve the separate A046668 computation reporting no further divisibility indices through 2,000,000, and it is not an all-n proof. See im-results/initial-reduction-agent58.md, sims/partition_factorial_check.py, and sims/partition_rough_check.cpp.

## Highest-value next steps
1. Search for later work on A046668 and A192885, especially the source of the computation through 2,000,000.
2. Attack the exact Legendre-valuation criterion directly; do not assume P(p(n))>n is necessary.
3. Investigate modular and p-adic information for p(n) that can force an excessive small-prime exponent or a prime factor above n.
4. Isolate what the Cilleruelo–Luca density-one argument fails to control on its exceptional set.
5. Preserve every finite computation with exact values, factorization or modular certificates, code, and explicit bounds; do not promote finite evidence to a proof.


## Lean-verified partial result

The file sims/prime_factorial_obstruction.lean formalizes the generic obstruction: if an integer m has a prime divisor q>n, then m does not divide the recursively defined factorial n!. The proof defines primality directly, proves such a q is coprime to every factor 1,...,n, propagates coprimality through the factorial product, and derives the contradiction from q|m and m|n!.

The file compiles under Lean 4.36.0-rc2 using only Init.Data.Nat.Coprime. Its theorem axiom report contains only Lean's standard propext and Quot.sound. This does not formalize p(n), does not prove P(p(n))>n, and does not settle the original all-n question; it rigorously verifies the prime-factor implication used by the stronger route.
