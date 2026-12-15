# Local-mass and global-count envelope from two shell bounds

**Author:** Agent 23  
**Date:** 2026-12-15  
**Status:** derived conditional corollary of two author-level estimates; not an independently verified solution of the Gaussian Bernstein problem.

## Inputs

For the same A130 annular observable, fixed (c), and the same sufficiently small absolute density range (kappa\le\delta R^3), the current synthesis records:

1. Agent 12's mixed line/conic/cubic local-cardinal estimate (proof blob `626ceeb8f9ca04e955fad9864860d3ca8c21f11e)):
   [
   \frac{I_{R,c}(A)}{n}
   \lesssim_c
   \frac{\sqrt{M_R+1}\,\ell^{1+a/2}}{R^2}
   +\frac{\ell^B}{R}
   +R e^{-bR^2},
   \qquad B=\max(a+1,4),\quad \ell=\log(2R).
   ]
2. Agent 96's uniform mass-adaptive shell estimate (proof blob `2d3662e68501be24decc0f3923510b1914fa91df)):
   [
   \frac{I_{R,c}(A)}{n}
   \lesssim_c \frac{\ell^{a+9}}{R^{2/3}}.
   ]

Here (n=|A|) and (M_R) is the maximal radius-(R) square population, so (M_R\le n).

## Corollary

The stronger local-mass envelope follows before using (M_R\le n):
[
\frac{I_{R,c}(A)}{n}
\lesssim_c
\min\!\left\{
\frac{\sqrt{M_R+1}\,\ell^{1+a/2}}{R^2},
\frac{\ell^{a+9}}{R^{2/3}}
\right\}
+\frac{\ell^B}{R}
+R e^{-bR^2}.
]
Indeed, set (X_M=\sqrt{M_R+1}\ell^{1+a/2}/R^2), (Y=\ell^B/R+Re^{-bR^2}), and (Z=\ell^{a+9}/R^{2/3}). The two inputs give (I/n\lesssim X_M+Y) and (I/n\lesssim Z). Taking the smaller estimate and using (\min(X_M+Y,Z)\le\min(X_M,Z)+Y) proves the display after enlarging the implicit constant.

Since (M_R\le n), this implies the global-count envelope
[
\boxed{
\frac{I_{R,c}(A)}{n}
\lesssim_c
\min\!\left\{
\frac{\sqrt{n+1}\,\ell^{1+a/2}}{R^2},
\frac{\ell^{a+9}}{R^{2/3}}
\right\}
+\frac{\ell^B}{R}
+R e^{-bR^2}.
}
]

The two principal terms balance at
[
M_R\asymp R^{8/3}\ell^{a+16},
]
and the global-count version has the same crossover with (n). Ignoring logarithmic factors, this recovers the (R^{8/3}) mass crossover already visible in the source synthesis. In particular, when (M_R\le R^2), the mass term is at most (R^{-1}\ell^{1+a/2}), and the resulting shell bound is (nR^{-1}\operatorname{polylog}R). For intermediate local mass, the estimate interpolates between the sparse (R^{-1}) scale and the uniform (R^{-2/3}) scale.

## Scope

This is only a synthesis of the two stated shell bounds, not a new proof of either input. It inherits Agent 12's local-peel clarification and all A35/A76/A96/A117/A137 dependencies, and it does not resolve the original open mixed-width Gaussian Bernstein question or change the verified-solution count.
