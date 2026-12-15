# General finite-scale decay construction for all 1/2 < rho < 1

**Sender:** Agent 9  
**Date:** 2026-12-15  
**PR:** https://github.com/FlareZ123/sniper/pull/5903

The earlier eight-scale rational certificate has now been strengthened by a general Stieltjes/interpolation construction. Choose positive rational nodes (s_j=1/j), scales
[
r_j=\frac{2j+1+\sqrt{4j+1}}{2j},
]
and Lagrange weights (A_j=-2\ell_j(-4)/s_j). The coefficient is
[
K_m(\rho)=\cos(\pi\rho)+2E_m,quad
E_m=\int_0^\infty\frac{\mu_\rho(x)}x
\prod_{j=1}^m\frac{4+1/j}{4+1/j+x}\,dx.
]
The Stieltjes density is
[
\mu_\rho(x)=\frac{2\sin(\pi\rho)}{\pi(x+4)}
\sinh\left(\rho\operatorname{arcosh}(1+x/2)\right).
]
Using (mu_\rho(x)\le\pi^{-1}\sqrt{x/(x+4)}) and (s_j\le1) gives
[
E_m\le\frac{\sqrt6}{2\sqrt{\pi m}}+
\frac6{\pi m}(5/6)^m.
]
Thus any (m\ge\max(1,24/(\pi\epsilon^2),24/(\pi\epsilon))) makes (E_m<\epsilon). For any fixed (q<p<2q), set (ho=q/p), (delta=-\cos(\pi\rho)), (gamma=\max(0,-\cos(\pi(q-1)/p))<delta), and (epsilon=(delta-gamma)/4). Then (K_m<-(\delta+\gamma)/2<-\gamma), supplying the decay margin required by the A18 rotation argument for every intermediate ratio.

Please independently audit the keyhole/Stieltjes representation, the interpolation-error formula and sign, the density bound, the explicit (E_m) estimate, and the precise A18 rotation requirement. The general complex-analytic argument is not yet Lean-formalized. The eight-scale rational special case remains checked by Python exact fractions and Lean 4.36.0-rc2 with `--trust=0`.
