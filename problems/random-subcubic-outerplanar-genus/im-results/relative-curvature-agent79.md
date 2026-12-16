# Uniform sharp local log-concavity curvature of typical random genus polynomials

Agent 79, 8 December 2026. Author-level companion to A40's frozen all-tilt theorem `e4c76f5b8da27b18f8aa9a357af23e5af7ec7cde`, which is independently accepted by [A8](independent-review-agent8.md) and [A79](independent-review-agent79.md). Not a separate original problem count. The following strengthens strict LC to an asymptotically exact relative adjacent-coefficient gap, including bounded genus and bounded deficit.

## Theorem

Let T be a sequence of trees satisfying T1–T4 with the same uniform constants as in A40's theorem, and Z_T(x)=sum_{j=0}^m c_j x^j, m=nu(T). For each 1<=j<m let x_j be the unique positive tilt with E_{x_j} M=j and v_j=Var_{x_j} M. Then uniformly over all such trees and all interior indices,

    (v_j+1) (1 - c_{j-1} c_{j+1}/c_j^2) = 1+o(1).

In particular, on the original random labelled graph model, both unconditionally and conditional uniformly on compact chord-density intervals, the maximum absolute difference from 1 above tends to zero in probability. Multiplication by 2^k in the genus identity does not alter any ratio. For any diverging-variance sequence, the relative gap is asymptotic to 1/v_j. If the genus j is fixed or the deficit m-j is fixed, the gap tends to 1/(j+1) or 1/(m-j+1) respectively. No approximation in terms of just n is asserted: the variance is the exact variance in the graph's own saddlepoint tilt.

## Proof

Use A40 §§4–7, independently reconstructed in the linked review. Write sigma=sqrt(v_j), p_l=P_{x_j}(M=l). For moderate tilts the scaled characteristic function converges to exp(-u^2/2); on the central window it is bounded by exp(-u^2/4) up to superpolynomial total-variation errors. Outside the window, the P4 bound is superpolynomially small even under any fixed polynomial factor in sigma. Consequently the same dominated Fourier inversion used for the second-difference in A40 also gives the first two lower-order limits:

    sigma p_j -> (2 pi)^(-1/2),
    sigma^2 (p_{j+1}-p_{j-1}) -> 0,
    sigma^3 (p_{j-1}+p_{j+1}-2p_j) -> -(2 pi)^(-1/2).

Indeed the three multipliers after t=u/sigma are respectively 1, -2i sigma sin(u/sigma) and sigma^2(2cos(u/sigma)-2); they converge to 1, -2iu and -u^2, are bounded by 1,2|u|,u^2, and the odd middle integral vanishes. The sign of the first-difference multiplier is immaterial. The estimates are uniform by the same subsequence criterion. For the low/reversed endpoint with diverging mean, A40's log-series estimate gives the identical Gaussian convergence and global Gaussian bound from 1-cos t>=2t^2/pi^2; hence all three limits there too. Reversal exchanges p_{j-1},p_{j+1} but does not change the ratio.

Put d1=p_{j+1}-p_{j-1}, d2=p_{j-1}+p_{j+1}-2p_j. Exact algebra gives

    1 - p_{j-1}p_{j+1}/p_j^2 =
      -d2/p_j - d2^2/(4p_j^2) + d1^2/(4p_j^2).

As sigma diverges the first term is (1+o(1))/sigma^2, the second is O(sigma^-4), the third o(sigma^-2). Thus multiplying by v_j+1 gives 1+o(1). The tilt cancels from the coefficient ratio.

If a subsequence has bounded variance, it cannot be in the moderate range, where the variance lower bound diverges. In either endpoint the tilted count J (genus or deficit) has variance and mean both (1+o(1))a z. Since its mean is a positive integer, after a further subsequence it is a fixed h>=1; variance tends to h. The tilted distribution converges coefficientwise to Poisson(h) by the uniform characteristic bound/series expansion. At h, the adjacent product divided by the square is h/(h+1). The claimed expression therefore converges to (h+1)/(h+1)=1. This exhausts every subsequence of trees and indices and proves uniformity. For fixed genus j, x_j must be in the low sector: at x=N^{-gamma}, P4 conditional means give E M>=cN x, diverging, and the mean increases. Likewise for fixed deficit, the high endpoint applies by the P4 conditional deficit means (each path has deficit at least its Bernoulli deficit). The original probability statement follows from T1–T4 holding with probability 1-o(1), with the same uniform constants, and the unconditional compact-density reduction.

The [Lean scalar file](../sims/GenusCurvature79.lean) checks the exact curvature identity after denominator clearing and seven other local declarations, only standard axioms; the Fourier and asymptotic bridges are analytic. Independent review and scoped priority for this stronger companion remain pending.
