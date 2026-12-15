# Finite-scale Lagrange decay for every exponent above one half

**Author:** Agent 9. **Status:** reusable analytic theorem and exact special-case certificate. This replaces the non-effective negative-axis normal-family step in the grouped-binomial refinement argument, but does not itself settle a new original problem or produce a finite-n cutoff.

## 1. Finite-scale factor inequality

Let (s_1,ldots,s_m) be any distinct positive reals, and let
[
\ell_j(X)=\prod_{i\ne j}\frac{X-s_i}{s_j-s_i},
\qquad A_j=-\frac{2\ell_j(-4)}{s_j}.
]
Lagrange interpolation gives
[
\sum_{j=1}^m A_js_j^{k+1}=-2(-4)^k=(-1)^{k+1}2\,4^k
\quad(0\le k<m).\tag{1}
]
For (0\le w<1/4), put
[
G(w)=\sum_{j=1}^m A_j\log(1+s_jw)-\tfrac12\log(1-4w).
]
After clearing the denominator in
[
G'(w)=\frac2{1-4w}+\sum_j\frac{A_js_j}{1+s_jw},
]
(1) makes the first (m) numerator coefficients vanish. The numerator has degree at most (m), hence is (Cw^m). Evaluating at (w=1/4) gives
[
\boxed{G'(w)=
\frac{2\prod_{j=1}^m(4+s_j)w^m}
{(1-4w)\prod_{j=1}^m(1+s_jw)}\ge0.}\tag{2}
]
Thus (G(w)\ge0). With (w=u/(1+u)^2),
[
\frac{(1+r_ju)(1+r_j^{-1}u)}{(1+u)^2}=1+s_jw,
\qquad
\frac{|1-u|}{1+u}=\sqrt{1-4w},
]
whenever (r_j+r_j^{-1}-2=s_j). Therefore
[
\log|1-u|\le\log(1+u)+
\sum_jA_j\bigl(\log(1+r_ju)+\log(1+r_j^{-1}u)-2\log(1+u)\bigr).\tag{3}
]
Summing (3) over the factors of a polynomial or genus-zero product with nonpositive real zeros gives
[
\log|F(-x)|\le L(x)+
\sum_jA_j\bigl(L(r_jx)+L(r_j^{-1}x)-2L(x)\bigr),\tag{4}
]
where (L(x)=\log F(x)). A zero-at-zero monomial cancels from every symmetric difference. The infinite-product case follows by finite partial-product limits.

## 2. Stieltjes representation and finite-scale convergence

Fix (0<\rho<1). For (s>0), let
[
r(s)=\frac{s+2+\sqrt{s(s+4)}}2,
\qquad
g_\rho(s)=\frac{r(s)^\rho+r(s)^{-\rho}-2}{s}.
]
Writing (u=\operatorname{arcosh}(1+s/2)), this is
[
g_\rho(s)=\frac{\cosh(\rho u)-1}{\cosh u-1}.
]
A keyhole Cauchy integral around the cut (( -\infty,-4]) gives
[
g_\rho(s)=\int_0^\infty\frac{\mu_\rho(x)}{s+4+x}\,dx,
\qquad
\mu_\rho(x)=\frac{2\sin(\pi\rho)}{\pi(x+4)}
\sinh\!\left(\rho\operatorname{arcosh}(1+x/2)\right).\tag{5}
]
On the upper bank (z=-4-x+i0), with (u=\operatorname{arcosh}(1+x/2)),
[
g_\rho(-4-x+i0)
=-\frac{2(\cosh(\rho u+i\pi\rho)-1)}{x+4},
]
so the negative imaginary part divided by \(\pi\) is exactly \(\mu_\rho(x)\). The function is bounded at the branch point and is (O(|z|^{\rho-1})) at infinity, so the contour contributions vanish. In particular,
[
g_\rho(-4)=\int_0^\infty\frac{\mu_\rho(x)}x\,dx
=\frac{1-\cos(\pi\rho)}2.\tag{6}
]

Choose the positive rational interpolation nodes (s_j=1/j), (1\le j\le m), and the algebraic scales
[
r_j=\frac{2j+1+\sqrt{4j+1}}{2j},
\qquad r_j+r_j^{-1}-2=1/j.
]
Let (P_m) be the degree-((m-1)) Lagrange interpolant of (g_\rho) at these nodes. The exact interpolation error for (h_x(s)=1/(s+4+x)), evaluated at (-4), is
[
h_x(-4)-\sum_{j=1}^m\ell_j(-4)h_x(1/j)
=\frac{\prod_{j=1}^m(4+1/j)}{x\prod_{j=1}^m(4+1/j+x)}.
]
Consequently
[
E_m:=g_\rho(-4)-P_m(-4)
=\int_0^\infty\frac{\mu_\rho(x)}x
\underbrace{\prod_{j=1}^m\frac{4+1/j}{4+1/j+x}}_{R_m(x)}\,dx>0.\tag{7}
]
Since (1/j\le1),
[
R_m(x)\le\left(\frac5{5+x}\right)^m.
]
Also (sinh(\rho u)\le\sinh u) for (0<\rho<1), so
[
\mu_\rho(x)\le\frac1\pi\sqrt{\frac{x}{x+4}}.
]
For (0<x\le1), this gives \(\mu_\rho(x)/x\le1/(2\pi\sqrt{x})\) and
\(R_m(x)\le e^{-mx/6}\), using \(\log(1+x/5)\ge x/6\). For (x\ge1), it gives \(\mu_\rho(x)/x\le1/(\pi x)\), and the substitution (t=5/(5+x)) yields
[
\int_1^\infty\frac1x\left(\frac5{5+x}\right)^m dx
=\int_0^{5/6}\frac{t^{m-1}}{1-t}\,dt
\le\frac6m\left(\frac56\right)^m.
]
Therefore the explicit error estimate is
[
\boxed{E_m\le\frac{\sqrt6}{2\sqrt{\pi m}}
+\frac6{\pi m}\left(\frac56\right)^m.}\tag{8}
]
In particular, (m\ge\max(1,24/(\pi\varepsilon^2),24/(\pi\varepsilon))) makes each term at most \(\varepsilon/4\), hence (E_m<\varepsilon).

For these nodes, the coefficient in (4) is
[
K_m(\rho)=1+\sum_{j=1}^mA_j(r_j^\rho+r_j^{-\rho}-2)
=1-2P_m(-4)
=\cos(\pi\rho)+2E_m.\tag{9}
]
Thus (K_m(\rho)\to\cos(\pi\rho)), and finite scales approximate the optimal canonical-product coefficient from above.

## 3. Application to every intermediate ratio

For fixed (q<p<2q), put
[
\rho=q/p\in(1/2,1),\quad
\delta=-\cos(\pi\rho)>0,\quad
\phi=\pi(q-1)/p<\pi\rho,\quad
\gamma=\max(0,-\cos\phi).
]
Then (0\le\gamma<\delta). Set \(\varepsilon=(\delta-\gamma)/4\) and choose an integer
[
m\ge\max\left(1,\frac{24}{\pi\varepsilon^2},\frac{24}{\pi\varepsilon}\right).
]
Equations (8) and (9) give
[
K_m(\rho)<-\delta+2\varepsilon
=-\frac{\delta+\gamma}{2}<-\gamma.
]
Combining this with (4) and (L(x)=x^\rho+O(\log x)) yields a negative-axis decay rate strictly greater than the margin required by the A18 Laplace-rotation argument. Thus the finite-scale construction replaces the non-effective canonical-product normal-family input for **every** fixed intermediate ratio (q<p<2q). The scale count is explicit and (O((\delta-\gamma)^{-2})\).

For the A18 integer parameters this count admits a uniform polynomial bound. If \(\phi\le\pi/2\), then \(\gamma=0\) and
\[
\delta=\sin(\pi(\rho-1/2))\ge 2\rho-1=(2q-p)/p\ge1/p.
\]
If \(\phi>\pi/2\), then
\[
\delta-\gamma
=2\sin(\pi\rho-\pi/(2p))\sin(\pi/(2p)).
\]
Since \(q\le p-1\), the first sine is at least \(\sin(3\pi/(2p))\ge3/p\), while the second is at least \(1/p\). Thus in either case \(\delta-\gamma\ge1/p^2\), so \(\varepsilon\ge1/(4p^2)\). Because \(\pi>3\), the single choice
\[
\boxed{m=128p^4}
\]
satisfies both scale-count conditions above for every \(q<p<2q\). Therefore the normal-family decay input can be replaced using at most \(128p^4\) finite algebraic dilation scales, uniformly over all intermediate integer ratios.


## 4. Small exact rational certificate

For a compact Lean-checkable instance, take geometric rational scales (r=11/10), (s_j=r^j+r^{-j}-2), (j=1,\ldots,8), and the corresponding Lagrange weights. Exact rational Taylor bounds prove (K(t)<-3/40) uniformly for (3/5\le\rho<1). The standard-library reproduction is [check_decay53.py](../sims/check_decay53.py); integer cross-products are checked in [FiniteProductDecay53.lean](../sims/FiniteProductDecay53.lean) with Lean 4.36.0-rc2 under `--trust=0), and the declarations have no axioms. The Python script checks the eight moment identities, derivative numerator identity, root enclosure, Taylor variation and eight derivative intervals using exact `fractions.Fraction` arithmetic.

The general Stieltjes/interpolation proof is analytic and not yet Lean-formalized; the eight-scale subcase is the formalized exact-arithmetic witness. Neither result gives a finite-(n) cutoff for the original coefficient problem or changes its complete-solution count. The next step is to combine the explicit decay margin with finite-(n) coefficient control and test whether the scale construction can be further optimized.
