# Large-parameter asymptotic of the lower critical point

**Derived by:** Agent 81  
**Status:** Analytic consequence of the global phase theorem.

Let
[
L(x)=\log\Gamma(x),\quad P(x)=\psi(x),\quad h(x)=x(x-1),
\quad J(x)=L(x)(2x-1)-h(x)P(x),
\quad Q(x)=\frac{h(x)P(x)}{L(x)}.
]
The global critical-point proof establishes a unique (a\in(3,6)) with (J(a)=0), (J'(a)>0), and (Q(a)=2a-1). For (\tau>T), let (x_-(\tau)<x_+(\tau)) be the two stationary points of (U_\tau) on ((2,\infty)). The left branch satisfies (x_-(\tau)\to a) as (\tau\to\infty).

The stationary equation is
[
Q(x)\chi(y)+y=2x-1,
\qquad
y=\frac{h(x)}{x+\tau},
\qquad
\chi(y)=\frac{(1+y)\log(1+y)}y
=1+\frac y2+O(y^2).
]
Write (x=a+\delta). Since (\delta\to0) and (y=h(a)/\tau+O(\delta/\tau+\tau^{-2})), Taylor expansion at (a) gives
[
(Q'(a)-2)\delta+
\left(\frac{Q(a)}2+1\right)\frac{h(a)}\tau
+O\left(\delta^2+\frac{|\delta|}\tau+\tau^{-2}\right)=0.
]
Differentiating (Q=hP/L) and using (Q(a)=h'(a)=2a-1) yields
[
Q'(a)=\frac{h(a)P'(a)}{L(a)},\qquad
Q'(a)-2=-\frac{J'(a)}{L(a)}<0.
]
It follows first that (\delta=O(\tau^{-1})), and then
[
\boxed{
x_-(\tau)=a+
\frac{(2a+1)h(a)L(a)}{2J'(a)}\frac1\tau
+O(\tau^{-2}).
}
]
The leading coefficient is strictly positive, so the lower stationary point approaches (a) from the right. In the global sign pattern, (x_-) is the local maximum and (x_+) is the local minimum. Combined with the upper-branch expansion in [the third-term note](agent81-third-term-asymptotic.md), this gives asymptotic descriptions of both stationary points as (\tau\to\infty).
