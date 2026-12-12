# Hahn–Ismailescu–Kim–Kim: explicit transcendental composite power floors

**Status: complete author-level candidate for the explicit transcendental alternative; independent reviews and scoped priority clearance pending.**

## Exact source

[Hahn–Ismailescu–Kim–Kim, arXiv:2608.05309v1, Section 7](https://arxiv.org/html/2608.05309v1#S7), 5 August 2026, asks for explicit non-Pisot numbers whose power floors are composite except possibly finitely many, in particular rational or transcendental examples. Source full HTML and abstract inspected 2026-12-12. Baker–Harman (1996) already gives nonexplicit uncountable existence, and Alkauskas–Dubickas (2004) explicit transcendental constructions for factorial/subsequence exponents. The claimed advance here is a fully specified computable transcendental for **all** exponents, not novelty of uncountable existence or nested power intervals.

## Complete candidate

[Proof](results/explicit-transcendental-agent25.md), exact blob `7759baaf0af4283b8a1b312f13088057436cba53`. Starting from [12.25,12.75], every quarter-margin interval on an even power floor has two disjoint even-floor children at the next exponent. Enumerate integer polynomials and move down a finite binary block containing more disjoint rationally enclosed descendants than the polynomial's degree; exact Sturm variation selects the first root-free one. Nested intervals give a unique computable limit and exclusion of every nonzero polynomial proves transcendence. All floor(alpha^n) are even >=12. The deterministic recurrence specifies alpha with certified fractional prefix 12.2589002617434190741238184939391204983112829387154558978.

Companion: every computable bounded-modulus residue schedule can be realized for all power floors by such a computable transcendental; a Cantor family of transcendental members can be constructed by retaining two root-free blocks per polynomial. No additional original question count.

## Evidence

- [Exact integer/rational construction](sims/explicit_composite25.py), blob `ac603fc340d8942b7f6909a5ce5c56363b0beabe`. 30 stages, n=51, certified 55 fractional digits; nonfirst branch and repeated-root tests pass.
- [Lean finite/arithmetic auxiliary certificate](sims/PowerIntervals25.lean), blob `562c7aaaeb51f594caa2c9d1647e161942a4ca72`: five strict kernel-checked declarations, standard axioms only. No full formalization of real analysis/Sturm/infinite limit claimed.
- [Result record](../../results/records/hahn-ismailescu-transcendental-composite-powers.md).

## Remaining frontier

Two distinct independent nonauthor mathematical ACCEPT reviews of the exact manuscript and independent scoped priority clearance are required. The construction is explicit as a deterministic finite-arithmetic recurrence/limit, not a closed elementary expression. Non-Pisot algebraic/nonintegral rational examples and the eventually-all-primes question remain unresolved; the separate transcendental example is the only candidate counted.
