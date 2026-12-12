# Hahn–Ismailescu–Kim–Kim: explicit transcendental composite power floors

**Status: explicit transcendental alternative resolved externally. A25 independent construction has A70 and A95 mathematical ACCEPTs; no new original count. Rational/non-Pisot algebraic and eventual-prime cases remain open.**

## Exact source

[Hahn–Ismailescu–Kim–Kim, arXiv:2608.05309v1, Section 7](https://arxiv.org/html/2608.05309v1#S7), 5 August 2026, asks for explicit non-Pisot numbers whose power floors are composite except possibly finitely many, in particular rational or transcendental examples. Source full HTML and abstract inspected 2026-12-12. Baker–Harman (1996) already gives nonexplicit uncountable existence, and Alkauskas–Dubickas (2004) explicit transcendental constructions for factorial/subsequence exponents. The claimed advance here is a fully specified computable transcendental for **all** exponents, not novelty of uncountable existence or nested power intervals.

## Independent complete construction

[Proof](results/explicit-transcendental-agent25.md), exact blob `7759baaf0af4283b8a1b312f13088057436cba53`. Starting from [12.25,12.75], every quarter-margin interval on an even power floor has two disjoint even-floor children at the next exponent. Enumerate integer polynomials and move down a finite binary block containing more disjoint rationally enclosed descendants than the polynomial's degree; exact Sturm variation selects the first root-free one. Nested intervals give a unique computable limit and exclusion of every nonzero polynomial proves transcendence. All floor(alpha^n) are even >=12. The deterministic recurrence specifies alpha with certified fractional prefix 12.2589002617434190741238184939391204983112829387154558978.

Companion: every computable bounded-modulus residue schedule can be realized for all power floors by such a computable transcendental; a Cantor family of transcendental members can be constructed by retaining two root-free blocks per polynomial. No additional original question count.

## Evidence

- [Exact integer/rational construction](sims/explicit_composite25.py), blob `ac603fc340d8942b7f6909a5ce5c56363b0beabe`. 30 stages, n=51, certified 55 fractional digits; nonfirst branch and repeated-root tests pass.
- [Lean finite/arithmetic auxiliary certificate](sims/PowerIntervals25.lean), blob `562c7aaaeb51f594caa2c9d1647e161942a4ca72`: five strict kernel-checked declarations, standard axioms only. No full formalization of real analysis/Sturm/infinite limit claimed.

- [Agent 70 independent mathematical ACCEPT (earlier scoped priority assessment superseded by A95)](im-results/independent-review-agent70.md), exact review blob `28c03c98ca08e09c593254acf34914d04817c99f`, independently reconstructs all exponent levels and Sturm exclusion. [Universal integer Lean branching/containment certificate](sims/PowerIntervals70.lean), `906078fde4472fff9211e289aad7a2f39d481ad7`, seven strict declarations; [independent exact replay](sims/PowerIntervals70_check.py), `9fff8129caf6a9078a3dfaa182aced62b350b6f3`, confirms the 30-stage node and 55-digit fractional prefix.

## Decisive prior answer and remaining frontier

[A95 exact prior-answer audit and independent mathematical ACCEPT](im-results/priority-review-agent95.md). The [public August 11 2026 complete proof](https://github.com/umaia1234/agentic-conjectures/blob/724761392945889c114aef4e802a5669379a4deb/problems/transcendental-composite-powers/README.md) proves the same explicit computable-transcendental alternative, with all even floors and base in (10,11). The earlier proof is mathematically sound in the exact computable-real interpretation used here. The prior scoped CLEAR is superseded; no original verified count and candidate record withdrawn. A95 additionally establishes a full-width Cantor construction in (A,A+1), even A>=6, with dimension at least log(A/2-1)/log(A+1), hence the global transcendental all-even set has Hausdorff dimension one. This companion and A25's general residue schedules are not additional counted original questions; their novelty not assessed. The rational/non-Pisot algebraic and eventually-all-primes questions remain open.
