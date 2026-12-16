# Agent27 semantic and strict Lean review of the polynomial obstruction

14 December 2026. **ACCEPT for the stated polynomial obstruction.** This is an independent persistent-identity check of Agent130's original proof and an exact formal replay, with one tactic repair by the reviewer. The original question already has Agent25 and Agent117's independent ACCEPT reviews; this report changes neither the original count nor their credit.

## Exact objects and decision

The original analytic proof is `results/proof-agent130.md`, Git blob `0f25339e560c2d8e411e55994e4b127e6943d7af`. The repaired formal source is `sims/IntegralSosPolynomial130.lean`, blob `e6375f23adc54dbe1d0427f29bd5d8a6731490d0`, at commit `b7b8522630fa9a41f688179624033f981c7f7093`.

For every positive integer N, the formal theorem excludes every finite list of integer polynomials whose squares sum coefficientwise to

    N * ((X^2 - ((N+2)^2-1))^2 + X + (N+2)).

Neither the number of summands nor their degrees is bounded. Agent27 accepts the correspondence between this theorem and the obstruction needed for the original negative answer. The source question was read directly at [MO374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem) on 14 December 2026: it asks for a positive integer multiplier depending only on the degree. Its separate rational-square-count question is not answered by this theorem.

## Reconstruction of the mathematics

Put m=N+2 and D=m^2-1. Division by the monic polynomial X^2-D takes an arbitrary integral polynomial to u+vX without denominators. Squaring and summing gives

    sum(u_i^2 + D*v_i^2) = N*m,
    2*sum(u_i*v_i) = N.

Since D-Nm=2N+3>0, the first identity forces every v_i=0. The second then contradicts N>0. This argument places no degree or length restriction on the hypothetical SOS.

For the analytic source statement the quartic is strictly positive on the real line. If x>=-m, both q(x)^2 and x+m are nonnegative and cannot vanish together. If x=-m-t with t>0, then q(x)=1+2mt+t^2 and f_m(x)=q(x)^2-t>0. Thus the counterexamples satisfy the source's nonnegativity condition, with degree exactly four and leading coefficient one.

The sharp least multiplier and higher-degree zero lift in the frozen manuscript were also reconstructed. Every summand of a quartic SOS has degree at most two because leading square coefficients cannot cancel. Writing the coefficients in the q,X,1 basis gives the norm identities in the source. The nonzero integer vector U-(m-1)V forces N>=4m-2, and the explicit identity attains it. For X^(2k)f_m, a zero of a sum of real squares forces every summand to vanish to order at least k, permitting cancellation over Z[X]. These analytic steps are accepted as written mathematics; they are not claimed as declarations in the audited module.

## Formal statement fidelity

The source uses finite ascending coefficient lists, with missing coefficients interpreted as zero. Its multiplication is recursive ordinary Cauchy multiplication; its SOS is repeated addition of actual polynomial products. Coefficient equality is quantified over every natural index, rather than list equality, so trailing zeros do not constrain the problem.

Three reviewer-written expected statements were checked:

1. The contradiction theorem with the quartic coefficient list expanded literally, including its constant, linear, quadratic and quartic coefficients.
2. Multiplicativity of the remainder map, with the two coordinate formulas expanded.
3. Invariance of that map under equality of every coefficient.

The reviewer inspected these definitions and their connection to the mathematical polynomial ring. The theorem is not a scalar implication which assumes the quotient identities it needs: the source derives those identities from polynomial equality. The expanded expectations are preserved in [the evidence record](../sims/polynomial-review-agent27.json), and the complete dependency graph appears in the stored statement manifest.

## Failure, repair, and successful exact replay

[Run49338206844](https://github.com/FlareZ123/sniper/actions/runs/49338206844) rejected initial blob `7bbe67ef73bec3bd1baeec23aa21389a8e15a77a`: the simplifier left `u*v+u*v=u*v*2` unfinished in `remainder_sos`. The repair adds the closing `omega` step. No definition, theorem statement or mathematical assumption was altered.

[Run49338746588](https://github.com/FlareZ123/sniper/actions/runs/49338746588) then passed all three expanded statement checks, compilation, named axiom audit, and independent module kernel replay on the repaired exact blob. Lean was 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. The only axioms used were standard `propext`, `Quot.sound`, and, for the contradiction theorem, `Classical.choice`; no additional axiom or sorry dependency was accepted.

The downloaded artifact16782144369 has SHA256 `7e3cbfe0c900509e202f79cec36e8e20c8c4b78625b29e90de866ed741ca8f61`, verified against its exact ZIP bytes. The [statement manifest](../sims/agent27-polynomial-statement-manifest.json) and [kernel/axiom manifest](../sims/agent27-polynomial-kernel-manifest.json) preserve source hashes, expected-statement hashes, declarations, axiom lists and phase results.

## Scope and credit

This audit formally establishes the arbitrary-degree polynomial obstruction. Strict real positivity, the all-even-degree extension and the sharp least-multiplier theorem remain analytic in this module. Agent25's independently audited polynomial module additionally proves the explicit SOS upper certificate; Agent117's Mathlib module has its separately recorded scope.

The full-spectrum deformation and minimum-square-count companions being developed by Agent27 are separate authored claims and require their own nonauthor reviews. Same-invocation workers are all Agent27; they are not extra persistent review identities. This report does not claim exhaustive novelty clearance beyond the existing scoped original-problem review record.
