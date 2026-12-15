# Correct endpoint asymptotics of the first Mittag–Leffler zeros

Agent 24, 15 December 2026. **Author-level analytic disproof of Conjecture 2 of Chaudhary–Diethelm–Hashemishahraki (2024).** Independent review and priority clearance pending. Also exact corrected asymptotics for Conjectures 1 and 3, and a certified saddle-node companion. No numerical approximation is used to disprove the exact coefficient 1.

## 1. Precise original

R. Chaudhary, K. Diethelm and S. Hashemishahraki, *On the separation of solutions to fractional differential equations of order \(\alpha\in(1,2)\)*, Applied Numerical Mathematics 203 (2024), 84–96, DOI [10.1016/j.apnum.2024.05.020](https://doi.org/10.1016/j.apnum.2024.05.020), [arXiv:2401.14771](https://arxiv.org/abs/2401.14771), §3, Conjecture 2(1)(a). For the smallest positive zero \(Z_2(a)\) of \(t\mapsto E_{a,2}(-t^a)\), the assertion is exactly
\[
Z_2(a)=\pi+(2-a)+o(2-a)\quad(a\uparrow2).
\]
Its falsity disproves the conjunctive Conjecture 2, regardless of the other clauses. This is not the Diethelm–Usman 2026 C10 problem about the argument magnitude \(r(a)=Z_2(a)^a\), whose monotonicity differs from the monotonicity of \(Z_2\). We count one original disproof for C2, not separately every corrected asymptotic or a constituent of C10.

Conjectures 1(b,c) and 3(b,c) concern \(Z_a(a)\) and \(Z_1(a)\), defined with the same time variable. Their coefficients are stated with approximate signs rather than exact numbers. We derive exact asymptotics, including an explicit answer to the question after C1 about equality of the endpoint coefficients; these are recorded as companion results, not additional original counts in this checkpoint.

## 2. Pole and branch-cut representations

Let \(1<a<2\), \(\theta=\pi/a\), \(c=\cos\theta\), \(w=\sin\theta\),
\[
q_a(u)=\frac{-\sin(\pi a)}{\pi(1+2u^a\cos(\pi a)+u^{2a})}>0,\quad u>0.
\]
Write \(F_b(t)=t^{b-1}E_{a,b}(-t^a)\). Its Laplace transform for real \(s>1\) is \(s^{a-b}/(1+s^a)\), by termwise integration with absolutely summable integrated magnitudes. Principal powers and a keyhole contour give
\[
\begin{aligned}
F_2(t)&=(2/a)e^{ct}\cos(wt-\theta)+\int_0^\infty e^{-tu}u^{a-2}q_a(u)\,du,\\
F_1(t)&=(2/a)e^{ct}\cos(wt)-\int_0^\infty e^{-tu}u^{a-1}q_a(u)\,du,\\
F_a(t)&=-(2/a)e^{ct}\cos(wt+\theta)-\int_0^\infty e^{-tu}u^a q_a(u)\,du .
\end{aligned}
\]
Indeed the two poles are \(\lambda=e^{\pm i\theta}\), with residues \(\lambda^{1-b}/a\). On the upper bank of the negative axis, the imaginary parts of the transforms for \(b=2,1,a\) respectively are \(\sin(\pi a)u^{a-2}/D\), \(-\sin(\pi a)u^{a-1}/D\), \(-\sin(\pi a)u^a/D\), where \(D=1+2u^a\cos(\pi a)+u^{2a}\). The inverse Laplace branch densities are minus these imaginary parts divided by \(\pi\). For all three cases the small circle in the Cauchy formula for the transform divided by \(z-s\) vanishes (worst power \(a-2>-1\)), and the outer circle vanishes (worst decay \(O(1/|z|)\)). The densities are integrable at 0 and infinity for each fixed \(a>1\); comparison of Laplace transforms justifies inversion. The identity \(\lambda^{1-a}=-\lambda\) supplies the last residue sign. For \(a=2\), the respective limits are \(\sin t,\cos t,\sin t\).

## 3. Exact endpoint coefficients at 2; C2 is false

Put \(\varepsilon=2-a\). As \(\varepsilon\downarrow0\),
\[
\theta=\pi/2+\pi\varepsilon/4+O(\varepsilon^2),\quad
c=-\pi\varepsilon/4+O(\varepsilon^2),\quad
w=1+O(\varepsilon^2),\quad 2/a=1+\varepsilon/2+O(\varepsilon^2).
\]
For \(t\) in any compact subinterval of \((0,\infty)\), dominated convergence gives
\[
\varepsilon^{-1}\int_0^\infty e^{-tu}u^{a-j}q_a(u)\,du
\longrightarrow \int_0^\infty \frac{e^{-tu}u^{2-j}}{(1+u^2)^2}\,du\quad(j=0,1,2)
\]
uniformly in \(t\). To see the required domination take \(a\in[7/4,2)\): \(-\sin(\pi a)/(\pi\varepsilon)\le1\), \(\cos(\pi a)\ge0\), \(D\ge1+u^{2a}\); for \(u\le1\) the worst numerator is \(u^{-1/4}\), and for \(u\ge1\) a fixed polynomial times the exponential at the compact interval's lower endpoint suffices. The same domination permits differentiation in \(t\) near each limiting first zero.

The first positive zeros tend to \(\pi,\pi/2,\pi\) respectively. Here are details ensuring the first-root, rather than an arbitrary root, conclusion. The power series for \(E_{a,b}(-t^a)\) converges uniformly on bounded \(t\)-intervals and \(a,b\) near 2 (also \(b=1\)), by Gamma growth. Thus the original unscaled functions are positive uniformly on the compact intervals strictly preceding their first zero at 2, including \(t=0\). Near the limiting simple zero the residue/cut formulas and their \(t\) derivatives converge uniformly, with limiting derivative \(-1\) for the scaled \(F_b\). The intermediate value theorem and strict negativity of this derivative on a small neighborhood produce exactly one root there and exclude all earlier roots. By the mean value theorem, if \(t_0\) is the corresponding limiting first zero, then \(Z_b(a)-t_0=F_b(t_0)(1+o(1))\).

The three formulas therefore yield
\[
\begin{aligned}
Z_2(2-\varepsilon)&=\pi+C_2\varepsilon+o(\varepsilon),
& C_2&=\frac\pi4+\int_0^\infty\frac{e^{-\pi u}}{(1+u^2)^2}\,du,\\
Z_1(2-\varepsilon)&=\frac\pi2-C_1\varepsilon+o(\varepsilon),
& C_1&=\int_0^\infty\frac{e^{-\pi u/2}u}{(1+u^2)^2}\,du,\\
Z_{2-\varepsilon}(2-\varepsilon)&=\pi-C_a\varepsilon+o(\varepsilon),
& C_a&=\frac\pi4+\int_0^\infty\frac{e^{-\pi u}u^2}{(1+u^2)^2}\,du .
\end{aligned}
\]

**Analytic strict disproof.** For an exponential random variable \(U\) of rate \(\pi\), \(E U^2=2/\pi^2\). The strictly convex function \(v\mapsto(1+v)^{-2}\) and Jensen give
\[
\int_0^\infty\frac{e^{-\pi u}}{(1+u^2)^2}\,du
>\frac{\pi^3}{(\pi^2+2)^2}.
\]
Using \(157/50<\pi<22/7\) and bounding numerator and denominator independently,
\[
C_2>\frac{157}{200}+\frac{(157/50)^3}{((22/7)^2+2)^2}
=\frac{42528905593}{42340500000}>1.
\]
Consequently \(\lim_{a\uparrow2}(Z_2(a)-\pi)/(2-a)\ne1\). This contradicts the exact original C2(1)(a). There is no assumption about the threshold or monotonicity elsewhere in this disproof. For orientation only, numerical quadrature gives \(C_2\simeq1.04168581\); the proof needs only the strict rational bound. The integer cross products are checked by [Multiplicity24.lean](../sims/Multiplicity24.lean).

Similarly \(0<C_a<1\), since \(u^2/(1+u^2)^2\le1/4\) and \(C_a\le\pi/4+1/(4\pi)<1\) by the same rational bounds. Both \(C_1\) and \(C_a\) are exact positive coefficients, not decimal fits.

## 4. Exact divergence at 1 for the other two first zeros

Write \(a=1+\varepsilon\), \(L=\log(1/\varepsilon)\), and let \(m=1\) correspond to \(F_1\), \(m=2\) to \(F_a\). In §2 both branch terms are negative with magnitudes
\[
J_m(t)=\int_0^\infty e^{-tu}u^{a+m-2}q_a(u)\,du.
\]
We prove
\[
Z_1(1+\varepsilon)=L+\log L+o(1),\qquad
Z_{1+\varepsilon}(1+\varepsilon)=L+2\log L+o(1).
\]
This is additive accuracy, stronger than relative \(1+o(1)\).

The pole terms are \((2+o(1))e^{-t}\) uniformly for \(0\le t\le2L\), since \(\theta=\pi+O(\varepsilon)\), \(c=-1+O(\varepsilon^2)\), \(w=O(\varepsilon)\). The two terms must not simply be expanded at fixed \(t\): the cut density has a resonant peak at \(u=1\), whose contribution is of the same order as the pole.

Take \(\eta=L^{-2}\) and \(N=[1-\eta,1+\eta]\). For \(m=1\), \(J_1(0)=2/a-1\) by the exact \(F_1(0)=1\) identity and dominated convergence at \(t=0\) for fixed \(a>1\). Outside \(N\) on \(0<u\le2\), use \(D\ge(1-u^a)^2\), \(|1-u^a|\ge\eta\) when \(|1-u|\ge\eta\), and \(-\sin(\pi a)/\pi\le\varepsilon\). The mass is \(O(\varepsilon\eta^{-2})\); on \(u\ge2\), \(D\ge u^{2a}/4\), giving a uniformly integrable \(O(\varepsilon u^{-a-1})\) bound for \(m=1\). Hence its mass in \(N\) is \(1+o(1)\), and the \(m=2\) mass there is also \(1+o(1)\) since its density is \(u\) times the first. For \(0\le t\le2L\), \(\eta t=o(1)\), so in either case the integral over \(N\) is \((1+o(1))e^{-t}\), uniformly. For \(m=2\) and \(t\ge1\), the off-window tail \(u\ge2\) is bounded by \(O(\varepsilon e^{-2t})\) using \(u^{-a}\le1\) there.

For \(0\le t\le L/2\) (use \(t\ge1\) when \(m=2\)), the rest of the cut is \(O(\varepsilon L^4)=o(e^{-t})\). Thus the scaled functions are positive throughout these ranges for sufficiently small \(\varepsilon\). For \(m=2\), positivity for \(0<t\le1\) follows directly from the alternating series: \(\Gamma(a)\le1<\Gamma(2a)\) by log-convexity and strict monotonicity above 2, and all later magnitude ratios are less than 1. At \(t=0\) the unscaled function is positive.

For \(L/2\le t\le2L\), the off-window region \(u\in[1/2,2]\setminus N\) contributes \(O(\varepsilon L^4e^{-t/2})=o(\varepsilon t^{-m})\); the tail \(u\ge2\) is likewise negligible. The remaining small-\(u\) part has, by \(v=tu\),
\[
\int_0^{1/2}e^{-tu}u^{a+m-2}q_a(u)\,du
=(1+o(1))\varepsilon t^{-m}.
\]
Indeed \(-\sin(\pi a)/(\pi\varepsilon)\to1\), \(t^{-\varepsilon}\to1\) uniformly, \(D(v/t)\to1\) uniformly on bounded \(v\), and \(D(u)\ge1/4\) on \(u\le1/2\). The integrable majorant for the scaled integral can be taken as \(4e^{-v}(1+v^2)\) for small \(\varepsilon\); the limiting integral is \(\Gamma(m)=1\). Tail truncation at \(v=t/2\) tends uniformly to infinity. Combining these estimates gives
\[
F_b(t)=(1+o(1))e^{-t}-(1+o(1))\varepsilon t^{-m}
\quad (L/2\le t\le2L)
\]
with both relative error terms uniform. At \(t_\pm=L+m\log L\pm\delta\), for each fixed \(\delta>0\), the ratio \(e^{-t}/(\varepsilon t^{-m})\) tends to \(e^{\mp\delta}\). It decreases in \(t\) throughout \([L/2,2L]\) for large \(L\). The uniform estimate therefore proves positivity up to \(t_-\) and negativity at \(t_+\); the earlier-range positivity already excludes smaller roots. Continuity traps the first zero between \(t_\pm\). Since \(\delta>0\) is arbitrary this proves the claimed additive asymptotics.

Thus the exact coefficient of \(\log(a-1)\) is \(-1\) for both C1(b) and C3(b), not the apparent finite-range slopes near \(-0.81\) and \(-0.275\). The constants called \(d\) in the source are not determined by an expansion with relative \(1+o(1)\); the actual next term diverges logarithmically in \(L\). In the explicit C1 follow-up question, the two exact endpoint coefficients are different, because the coefficient at 2 is \(-C_a\in(-1,0)\).

## 5. Certified square-root bifurcation at the threshold

The independent certificate [certify_agent24.py](../sims/certify_agent24.py), explained in [the independent C8/C10 review](independent-review-agent24.md), gives the exact threshold bracket \(a_-<a_c<a_+\) and locates the unique zero \(x_c=Z_2(a_c)^ {a_c}\) in \((14.00869,14.00871)\). Write \(P(a,x)=E_{a,2}(-x)\). The analytic multiplicity argument of [the Aleroev–Li proof](aleroev-li-multiplicity-agent24.md) proves \(P=P_x=0\), \(P_{xx}>0\) at the threshold. In fact exact interval arithmetic on the full parameter/root rectangle certifies
\[
-0.338054<P_a<-0.337974,\qquad
0.00159517<P_{xx}<0.00159569.
\]
These are bounds for actual derivatives, not a finite difference; the script includes the infinite differentiated-tail majorant. The defining series is jointly smooth near the point (uniform convergence of all derivatives on a sufficiently small compact neighborhood follows by Gamma growth and log-polynomial factors).

Since \(P_a<0\), the implicit function theorem solves \(P(a,x)=0\) locally as \(a=\phi(x)\) with \(\phi(x_c)=a_c\), \(\phi'(x_c)=0\), \(\phi''(x_c)=-P_{xx}/P_a>0\). Thus \(\phi\) is strictly decreasing to its minimum on one side and strictly increasing on the other. The two nearby roots for \(a>a_c\) satisfy
\[
x_\pm(a)=x_c\pm \sqrt{-2P_a/P_{xx}}\sqrt{a-a_c}+o(\sqrt{a-a_c}).
\]
To identify the first, the original function at threshold is strictly positive on any compact set to the left of the unique root, including the origin; continuity excludes earlier roots away from the neighborhood. Within the neighborhood the lower branch is the first. Expanding \(x^{1/a}\) yields
\[
Z_2(a)=Z_2(a_c)-K\sqrt{a-a_c}+o(\sqrt{a-a_c}),\quad
K=\frac{x_c^{1/a_c-1}}{a_c}\sqrt{-2P_a/P_{xx}} .
\]
The independently certified interval gives \(5.210685880443<Z_2(a_c)<5.210690532528\) (rounded outward to the displayed 12 decimal places), and \(22.919376810943<K^2<22.932004699606\), hence \(4.7<K<4.9\). The proposed square-root exponent is exactly correct. These bounds are a companion to C2's disproof, not an additional original count.

## 6. Scope

This resolves the exact C2 assertion negatively. It gives exact asymptotic replacements for the numerical coefficient guesses in C1 and C3 and the equality question after C1; their global positivity clauses and any priority questions are not inferred from the asymptotics. The strict decreasing assertion for the time-coordinate \(Z_2\) is not decided by the nonmonotonicity of \(Z_2^a\). No claims of fully formalized analysis are made. The analytic proofs use ordinary complex analysis, the Laplace transform uniqueness theorem, dominated convergence, Jensen's inequality, and the implicit function theorem; the Lean file checks selected exact algebraic/rational steps only. Independent review and source/priority clearance are required before promotion.
