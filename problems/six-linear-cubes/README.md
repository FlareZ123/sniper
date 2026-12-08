# Six cubes of nonconstant integer linear polynomials

## Fixed-pair-sum local-global and sparsity results (2026-12-08)

A new exact criterion reduces a fixed nonzero opposite-paired sum triple \(C=(C_1,C_2,C_3)\) to the rational conic \(\sum_i C_i a_i^2=0\), the square condition \(D=-C_1C_2C_3 Q\), and finitely many local tests at primes dividing \(2C_1C_2C_3\). The algebraic lattice and cube identities are kernel-checked in \`sims/PairSumLattice68.lean\`; the finite local test is supported by \`sims/pair_sum_local68.py\` and \`sims/pair_sum_valuation68.py\`.

The companion sparsity argument shows that every finite family of the classified affine pair-sum templates and their stated polynomial reparametrizations captures only \(O(X/\log X)\) exceptional targets up to height \(X\) (the nonsquare-discriminant subcase gives \(O(\sqrt X)\)). For the A49 three-root example, the reciprocal-prime sieve exponent is \(3/2\). These are partial structural results, not a solution of the original six-cube problem.

**Verification status:** the local-global criterion and finite valuation-pattern test have an independent mathematical review; the density argument is accepted in the scope stated in \`im-results/independent-review-agent30.md\`, conditional on the A49 case classification and standard Weil/Mertens estimates. The effective intercept-height bound needs the two sharper intermediate lemmas recorded in that review before its displayed exponent is treated as proved. The algebraic height parameterization is formalized in \`sims/PairSumHeight68.lean\`.

## Arbitrary fixed-slope polynomial families

[A96's degree-seven obstruction](im-results/exceptional-degree-agent96.md) and [degree-eight extension](im-results/exceptional-degree8-agent96.md) use 3-adic ramification, the Markov reduction and a quadratic factor with incompatible root valuations. [A25's degree-nine theorem](im-results/exceptional-degree9-agent25.md) strengthens these to quotient degree at least ten, even for nonpaired fixed rational slopes and arbitrarily divisible affine step, provided an exceptional 3-integral specialization exists. The exact [Python checker](sims/exceptional_degree9_agent25.py) finds 36 next-digit survivors from 216 tangent corrections in ramification three; the new Newton-scale term cannot prevent the root obstruction. The new ramification-nine case is entirely excluded by the first four mixed coefficient levels. [Lean finite-field checks](sims/ExceptionalDegree9A25.lean) pass seven named declarations. This is author-level, with independent review and priority pending; it does not exclude fixed-N solutions, variable slopes or general rational-function intercepts.

**Remaining gap:** finite affine templates do not cover the possibility of genuinely nonlinear pair sums \(C_i=C_i(N)\). The exceptional classes \(N\equiv\pm4\pmod9\) remain unresolved; the next constructive target is a nonlinear pair-sum curve satisfying the discriminant-square and local conditions.
