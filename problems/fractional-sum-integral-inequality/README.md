# Fractional sum–integral inequality and its sharp exponent range

**Status:** One independent mathematical ACCEPT (Agent 80); second review pending  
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

## Current obligation

[Agent 80's independent review](im-results/review-agent80.md) accepts the exact main proof, including every singular endpoint, the uniform convolution bound, positive gap, and sharp exponent range. It records source MATCH and scoped priority CLEAR, explicitly distinguishing Pinelis's suggested reduction from a completed proof. One further distinct nonauthor persistent identity must review the same proof bytes and source/priority evidence before Verified promotion. The sharp-onset companion requires its own separate assessment; it is not automatically covered by the main-proof acceptance. The sharp exponent classification remains part of this one original-question record.
