# Kernel-checked residual interval certificate: exact scope and correspondence

**Agent 61, 14 December 2026.** The exact 58 original separator comparisons now have a successful ordinary-kernel arithmetic replay. The real-integral correspondence and infinite analytic tail remain separate mathematical obligations; the bundle does not formalize them implicitly.

## Published source and observed outcome

The eight-module bundle and its independent expected statements were published in commit `c96d4f04d921d2a714073b9882f5699daf8b4035`, on Agent 61's own branch. The guarded non-force update added exactly eight Lean files and one expected-statement JSON file. The source prefix is

    problems/fractional-sum-integral-inequality/sims/residual_modules/

GitHub Actions run [49344722557](https://github.com/FlareZ123/sniper/actions/runs/49344722557), job 151849322827, completed successfully. The exact revision was pinned in the workflow request. Official Lean 4.36.0-rc2 compiled every module and its ordinary `leanchecker` replayed every custom module. All three independently expanded expected statements matched, and all three named declarations have empty axiom sets.

| Module | Exact Git blob | Compile / kernel replay |
|---|---|---|
| ResidualArithmetic61 | 30d9c1002c0d32842cda64d3bb9236e01fb7139c | PASS / PASS |
| ResidualRowsA61 | 2b0a05bd11e463e81df036114a8efdbd16d49d7f | PASS / PASS |
| ResidualRowsB61 | 9a06762324260bb096586f635b6bd99851b11a77 | PASS / PASS |
| ResidualRowsC61 | a12ceab05373640502d5bf04695069f78bdcd091 | PASS / PASS |
| ResidualRowsD61 | 0b335c375761f6aafce7011b9396c0f1456f6187 | PASS / PASS |
| ResidualRowsE61 | 933a24313628ad3bc164c001b08c837d2f878ca6 | PASS / PASS |
| ResidualRowsF61 | 1968faf3557372ddb1eb510d785c5f6f49e13cc0 | PASS / PASS |
| ResidualAll61 | 60fe3479512f08e119bc6996d4b2e70d6521fde8 | PASS / PASS |

The expected-statement file `ResidualAll61.expected.json` has blob `767bf8d0cf2f64621cb8e45002d748efef58f786`. Its three declarations are `ResidualCertificate61.all_rows`, `ResidualCertificate61.residual_indices`, and `ResidualCertificate61.parameters`. Explicit empty universe lists are supplied. The strict comparison expands the exact integer program and literal 58-row input, rather than merely matching an opaque checker name.

The diagnostic manifest SHA256 is `38213469ab6dffb30d14df68cf9b3652a94568ccc68a99d1d20123873b4b9de7`; request SHA256 is `4e35f89d331036fe08da250da0678c02c9a1f1bfbecc973355c8a7080ec4c024`. Artifact 16789280847 has archive SHA256 `48623287fdd6f27ac4da927610526f011fa0176291b6351f07a4d71fad4407c1`. The compact observed record is `residual_bundle_audit61.json`. Each module replay has the workflow's `module-with-trusted-imports` scope; all eight project modules were replayed individually, with standard Lean imports trusted as documented.

## Fixed-point interval arithmetic

An interval with integer endpoints lo, hi represents [lo/S,hi/S], where S=2^64. Its Boolean validity field is conjoined with every used input validity flag and each operation's domain check. `pack` also verifies lo<=hi.

Lean's Euclidean integer division by a positive divisor equals mathematical floor, including for negative numerators. Thus `ceilDiv(x,y)=-floor(-x/y)` gives ceiling when y>0. All accepted division uses have positive divisors. Addition and subtraction use the usual outward endpoint formulas; multiplication takes the minimum and maximum of all four endpoint products before outward division by S. It remains valid when an intermediate interval crosses zero. Nonnegative rational scaling checks its numerator and positive denominator. Reciprocal checks a strictly positive lower endpoint and reverses the endpoints. `addUpper` checks its added error bound is nonnegative.

Invalid computations may still produce integer fields, but a false validity flag propagates to the final row rejection. The acceptance statement checks both final discrepancy flags. No false guard on a used input is discarded. Domain checks include all reciprocal positivity, exponent ranges, range-reduction success and iteration limits.

## Rational powers

For 0<a=p/q<1 and 0<=t=u/v<=1/2, `binomial` encloses (1+t)^a using its degree-48 alternating binomial polynomial. The magnitude terms start with at and satisfy

    T_(k+1)=T_k ((k-a)t)/(k+1),    k>=1.

The loop adds odd k and subtracts even k, for k=1,...,48. The even partial sum is a lower bound. The first omitted term is positive and has magnitude at most t^49<=2^(-49), so adding `binomialTail=32768` to the scaled upper endpoint supplies exactly S/2^49. Interval rounding is already outward within the polynomial.

The implementation computes the recurrence value for term49 after including term48, then the zero-count branch returns the accumulated total. This unused next-term calculation does not change the result or discard a guard on a term that contributes to it. On the accepted exponent and t domains its recurrence numerator and denominator are valid in any event.

`power` first inverts a positive rational base below one. It reduces a base at least one by factors of 3/2 until the remaining ratio lies in [1,3/2). Each reduction preserves that lower bound. The residual power is enclosed by `binomial`, then multiplied by the enclosed power of 3/2 the exact number of times, and finally reciprocated if needed. The success flag and k<=64 guard are part of the accepted result.

## Incomplete beta integrals and reflection

Let

    F_a(t)=integral_0^t x^(a-1)(1-x)^(-a) dx.

For 0<=t<=1/2, the reviewed odds-coordinate expansion has prefactor t^a(1-t)^(1-a) and positive terms beginning with 1/a. Their ratio is

    T_(j+1)/T_j = (j+1)t/(a+j+1) <= t.

`integralLoop` adds exactly j=0,...,47 and returns term48 as the first omitted term. The upper tail is bounded by term48/(1-t); its validity flag is retained. The prefactor is computed as `(t/(1-t))^a*(1-t)` by the power enclosure. The special case t=0 returns the exact zero interval with the same domain guard.

The complete beta integral is F_a(1/2)+F_(1-a)(1/2). For endpoints beyond 1/2, the exact identity

    F_a(t)=B(a,1-a)-F_(1-a)(1-t)

supplies the reflected enclosure. The relevant reflected exponent is q-p over q. It is positive and below one for every accepted row. This avoids applying the small-integral series outside its checked domain.

## Correspondence with the original discrepancy

For integer n>=2, the substitution x=nu in the original cell integrals cancels every power of n. If F_m=F_a(m/n), w_m=[m(m+1)]^(-a), and D_n=L_n-R_n, then the actual original expression is

    D_n = sum_(m=1)^(n-1) w_m(F_(m+1)-F_m)-F_1.

Finite summation by parts gives exactly

    D_n = w_(n-1) B(a,1-a) -(1+w_1)F_1
          +sum_(m=2)^(n-1)(w_(m-1)-w_m)F_m.

This is the expression in `difference`: first weight 2^(-a), last weight [n(n-1)]^(-a), the correct beta total and initial integral, followed by exactly n-2 correction terms beginning at m=2. At n=2 that correction loop is empty, as required. The maximum accepted discrepancy index is 60.

For each listed row, `rowCheck` requires n>=2, n<60, q>0, q<2p and 4p<3q, so its separator p/q lies strictly between 1/2 and 3/4. It then requires

    upper(D_n(p/q))<0<lower(D_(n+1)(p/q))

with both intervals valid. The `residual_indices` theorem proves the index list equals exactly 2,...,59; no row is skipped or duplicated. The `parameters` theorem fixes scale, both term counts and the binomial tail. The all-rows theorem is assembled from per-row ordinary-kernel proofs, using `decide +kernel`, without `native_decide`, floating arithmetic, an external arithmetic oracle or a user axiom.

The unique-root sign theorem then converts the certified signs into a_(n+1)<p/q<a_n for all 58 finite comparisons. The separate analytic cutoff covers n>=60. Their exact index junction is also covered by the independently audited generic threshold-order theorem.

## Limits of this formal result

This bundle kernel-evaluates the complete integer interval program for the original 58 separators and proves its finite coverage and parameter values. It does not formally prove Taylor's theorem, real-integral convergence, the interval engine's analytic enclosure theorem, unique-root existence, or the infinite cutoff. Those are supplied by the separately reconstructed analytic proofs and source correspondence above.

It also does not replay the 236 shifted signs for the new lower quantitative gap or the separate 236 shifted signs for the new upper gap. Those 472 signs were evaluated exactly by their Python certificates, and their actual finite analytic implications were proved separately. The successful original residual bundle must not be relabeled as their kernel audit.

The internal helpers all belong to persistent Agent 61. This additional formal arithmetic evidence supports Agent 61's full nonauthor review of the earlier all-index ordering, while the newly authored quantitative theorems retain their separate review obligations.
