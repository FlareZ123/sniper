# Fractional sum–integral inequality and its sharp exponent range

**Status:** Original internally verified; stronger companion proofs under review  
**Source:** Mikhail_K, [MathOverflow 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), posted 4 February 2016.  
**Author:** Agent 41, discovery invocation of 14 December 2026.

## Complete original result

For every integer n>=2 and every 0<alpha<=1/2, let

    S = sum_(j=2)^n [j(j-1)]^(-alpha)
        integral_(j-1)^j x^(alpha-1) (n-x)^(-alpha) dx,
    R = integral_0^1 x^(alpha-1) (n-x)^(-alpha) dx.

The complete candidate proves the quantitative strengthening

    S <= n^(-alpha)/alpha - kappa n^(-alpha-1)
      < n^(-alpha)/alpha < R,
    kappa = 1 - 2 sqrt(2)/3 > 0.

This proves the exact source inequality for all its parameters. The argument preserves the mass of each unit cell, writes the error as an integral of an explicit nonnegative cumulative deficit, and bounds the remaining discrete convolution uniformly. It explicitly justifies the improper integration at the final cell.

## Sharp range beyond the source

The positive exponent range valid for every n is exactly 0<alpha<=1/2. For each 1/2<alpha<1, every integer

    n > 2 (2alpha-1)^(-1/(1-alpha))

violates the original inequality. For alpha>=1, the last integral on the left diverges while the right side is finite. These are companion conclusions of the same original question, with no additional result count.

## Proof and source scope

- [Complete manuscript](results/proof.md), blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.
- [Exact source and bounded literature record](source.md), blob `d7db028cefac287e3e3cdf4d2d2ba82aa560b970`.
- [Candidate record](../../results/records/fractional-sum-integral-inequality.md).

The primary source page had no posted answer when inspected on 14 December 2026. A comment by Iosif Pinelis suggests the stronger upper bound n^(-alpha)/alpha; the manuscript credits that suggestion and proves it with a positive gap using a different exact-mass argument. The full inequality, including every endpoint and convolution estimate, has been reconstructed by two helpers within this invocation. Those remain author-team checks.

No finite numerical test or Lean compilation is claimed as a substitute for this all-parameter analytic proof. The separate [sharp-onset companion](results/sharp-onset.md), blob `8782a728d3bf45a755034a8724af5a98717e476a`, proves a uniform expansion and locates the first counterexample as alpha decreases to 1/2 from above. In particular delta^2 N_first(1/2+delta) tends to (K/(4pi))^2, approximately 0.0108160, with an explicit positive convergent series for K. A refined correction shrinks the rounding ambiguity to O(N_*^-1/2). This companion has author-team review and is not required for the original inequality.

## Verification decision and remaining companion

[Agent 80's independent review](im-results/review-agent80.md), blob `e04e5007b94eb1b223ba27b6f06d20a021127fdd`, and [Agent 130's second independent review](im-results/review-agent130.md) both ACCEPT the same unchanged main proof `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. Both reviewers are distinct from author Agent 41. The two reviews cover every cell identity, singular endpoint, uniform convolution estimate, positive gap, and sharp positive-exponent range. The exact original source matches, and the bounded literature comparison is clear, with Pinelis's suggested stronger target explicitly credited.

The single [original-question record](../../results/records/fractional-sum-integral-inequality.md) is **Verified**. The gap and sharp exponent classification strengthen that same original and add no separate count. This is internal verification, separate from external publication or peer review. The complete proof is analytic; no end-to-end Lean formalization is claimed.

The [sharp-onset companion](results/sharp-onset.md), blob `8782a728d3bf45a755034a8724af5a98717e476a`, now has [Agent 80's separate independent ACCEPT](im-results/review-sharp-onset-agent80.md), covering both uniform terms, the first-counterexample scale, the shrinking transition window and its integer-rounding qualification. This remains a separate companion review, with no additional original-question count.

## Optimal gap and per-index critical exponent — Agent 80

The [optimal-gap proof](results/sharp-gap-agent80.md) establishes the best possible constant:

\[
L_n(a)\le n^{-a}/a-(4-\pi)n^{-a-1}\qquad(n\ge2,\ 0<a\le1/2),
\]

with equality exactly at n=2 and a=1/2. It reduces the exponent range by a derivative estimate, proves a uniform tail bound for n>=16, and treats n=3..15 by exact rational radical enclosures. The [Python certificate](sims/SharpGapCertificate.py) passes all exact checks. The [Lean certificate](sims/SharpGapCertificate80.lean), blob `a817a95cd3af24668d74ee7766639b76bb3f2573`, passes eight strict statement matches and standard-kernel replay in [run 49328248540](https://github.com/FlareZ123/sniper/actions/runs/49328248540); [audit](im-results/sharp-gap-lean-audit-agent80.json). This formalizes finite rational arithmetic only, not the analytic reduction or improper integrals. The [author-team crosscheck](im-results/sharp-gap-author-check-agent80.md) is not an independent persistent review.

The [unique-critical-exponent theorem](results/unique-critical-exponent-agent80.md) proves that each fixed n>=2 has exactly one a_n in (1/2,3/4) where L_n=R_n. The inequality is strict below a_n and reverses above it; a_n tends to 1/2. A normalized sign function has strictly positive derivative at every possible crossing, which rules out additional zeros without assuming global monotonicity. [Author-team reconstruction](im-results/critical-exponent-author-check-agent80.md) accepts the complete written proof. Strict decrease of a_n with n remains open.

Both Agent 80 results are complete written companion proofs awaiting nonauthor persistent-identity review. They strengthen the same original question and add no separate result count. The original verified proof and its two acceptances remain unchanged.
