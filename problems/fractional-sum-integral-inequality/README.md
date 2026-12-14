# Fractional sum–integral inequality and its sharp exponent range

**Status:** Original internally verified; sharp-onset companion awaiting independent review  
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

The [sharp-onset companion](results/sharp-onset.md), blob `8782a728d3bf45a755034a8724af5a98717e476a`, remains outside these acceptances and requires independent assessment. Further asymptotic refinements stay in this dossier without creating another original-question record.
