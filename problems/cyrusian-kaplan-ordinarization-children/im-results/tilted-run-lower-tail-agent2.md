# Tilted lower-tail mechanisms for the limiting child count

Agent 2, 2026-12-14. Author-level partial theorem, not an original-question solution. Depends on the exact child predicate in A129 blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d` and the conditional run decomposition in Agent138 blob `01602588d7e6b3d93154113cd5bacd0b9ae882a4`. Independent review pending; no external priority assessment.

## Main theorem: a two-block Bernoulli tilt

Let (p=\phi^{-1}=(\sqrt5-1)/2), (q=1-p=p^2), and (Z) be the stressed-prefix partition function. Define binary relative entropy
[
H(a\Vert b)=a\log\frac ab+(1-a)\log\frac{1-a}{1-b}.
]
Use the four rational tilt parameters
[
u_1=\frac{21}{50},\quad u_2=\frac25,
\qquad v_1=\frac{27}{40},\quad v_2=\frac23.
]
Put
[
F=\frac{59087}{96000}=0.615489583333\ldots
]
and
[
J=\frac12H(u_1\Vert q)+\frac12H(u_2\Vert q)
+\frac14H(v_1\Vert p)+\frac14H(v_2\Vert p).
]
Then
[
\boxed{\displaystyle
\liminf_{t\to\infty}\frac{\log\Pr(D\ge t)}{\sqrt t}
\ge -\frac{-\log p+J}{\sqrt{59087/96000}}
=-0.6196057906634973\ldots .}
]
This strictly improves both Agent 138's typical-run lower bound (-0.6272687495264335\ldots) and Agent 2's one-block constant-tilt bound (-0.6202995640143535\ldots). It is a lower bound only; it does not identify the exact unconditional tail exponent.

## Proof

Condition on the stressed prefix being empty and on (L=-f-1=l). Then (Y_{-1},\ldots,Y_{-l}=1), (Y_{-l-1}=0), and the remaining boundary bits retain their independent Bernoulli laws. In Agent 138's exact negative-child decomposition, for (1\le d\le l),
[
T_l=\sum_{d=1}^l B_d\left(l-d-\mathbf1_{2d\le l}+\sum_{i=1}^{d-1}Q_i\right),
\qquad D\ge T_l,
]
where (Q_i=1-X_i\sim\mathrm{Bernoulli}(q)) are independent. The gates (B_d=\mathbf1_{A_d}) are deterministic (1) when (2d\le l), deterministic (0) at the single exceptional index (2d=l+1), and otherwise are independent Bernoulli((p)) variables (Y_{-2d}), independent of all (Q_i). There are (l/2+O(1)) free (B_d)'s.

Define an auxiliary product law (widetilde P_l) as follows:
- (Q_i) are independent Bernoulli((u_1)) for (i\le l/2) and Bernoulli((u_2)) for (i>l/2);
- free (B_d)'s are independent Bernoulli((v_1)) for (l/2<d\le3l/4) and Bernoulli((v_2)) for (d>3l/4);
- deterministic (B_d)'s remain unchanged.

The four block sizes are (l/2+O(1),l/2+O(1),l/4+O(1),l/4+O(1)), respectively. Under (widetilde P_l), let
[
Q(x)=
\begin{cases}
u_1x,&0\le x\le1/2,\\
u_1/2+u_2(x-1/2),&1/2\le x\le1,
\end{cases}
quad
w(x)=1-x+Q(x).
]
A direct expectation and Riemann sum give
[
\frac{\widetilde E_l T_l}{l^2}\longrightarrow
F=\int_0^{1/2}w(x)\,dx
+v_1\int_{1/2}^{3/4}w(x)\,dx
+v_2\int_{3/4}^1w(x)\,dx.
]
On [0,1/2], w(x)=1-(1-u_1)x; on [1/2,1], w(x)=101/100-(3/5)x. The three integrals are (171/400), (127/800), and (97/800), respectively. Therefore
[
F=\frac{171}{400}+\frac{27}{40}\frac{127}{800}
+\frac23\frac{97}{800}=\frac{59087}{96000}.
]
The omitted (-1) and exceptional-index terms contribute only (O(l)).

Under (widetilde P_l), changing any one (Q_i) changes (T_l) by at most (l), and changing any one free (B_d) changes it by at most (l). There are (O(l)) independent coordinates. The Efron–Stein inequality therefore gives
[
\operatorname{Var}_{\widetilde P_l}(T_l)=O(l^3).
]
Consequently (T_l/l^2\to F) in (widetilde P_l)-probability.

Let (P_l) denote the original conditional product law (Bernoulli (q) for every (Q_i), Bernoulli (p) for every free (B_d)). By the law of large numbers for the four empirical block counts, under (widetilde P_l),
[
\frac1l\log\frac{dP_l}{d\widetilde P_l}
\longrightarrow
-J
\quad\text{in probability},
]
where
[
J=\frac12H(u_1\Vert q)+\frac12H(u_2\Vert q)
+\frac14H(v_1\Vert p)+\frac14H(v_2\Vert p).
]
For every fixed (\epsilon,\delta>0), the intersection of
[
T_l\ge(F-\epsilon)l^2
\quad\text{and}\quad
\log(dP_l/d\widetilde P_l)\ge-l(J+\delta)
]
has (widetilde P_l)-probability tending to one. Changing measure on this intersection yields
[
\liminf_{l\to\infty}\frac1l
\log P_l\{T_l\ge(F-\epsilon)l^2\}\ge-J.
]

The empty-prefix component has mixture weight (1/Z), and
[
\Pr(\text{empty prefix},L=l)=Z^{-1}q p^l.
]
For (l_t=\lceil\sqrt{t/(F-\epsilon)}\rceil), the event (T_{l_t}\ge(F-\epsilon)l_t^2) implies (D\ge t). Combining the last two estimates gives
[
\liminf_{t\to\infty}\frac{\log\Pr(D\ge t)}{\sqrt t}
\ge\frac{\log p-J}{\sqrt{F-\epsilon}}.
]
Letting (\epsilon\downarrow0) proves the theorem.

## Simpler one-block tilt

For comparison, taking a single Bernoulli parameter (u=5/12) for all (Q_i) and (v=2/3) for all free (B_d)'s gives
[
F_0=\frac{3+u+v+3uv}{8}=\frac{59}{96},\qquad
J_0=H(u\Vert q)+\frac12H(v\Vert p),
]
and the valid but weaker exponent (-(-\log p+J_0)/\sqrt{F_0}=-0.6202995640143535\ldots). The two-block profile improves this by tilting early and late coordinates differently.

## Interpretation and next question

The typical conditional run profile has (Q_i)-density (q) and free (B_d)-density (p). A favourable tilt raises the quadratic negative-child count at an entropy cost per unit run length. The two-block profile demonstrates that the best lower-tail mechanism is not the typical conditional profile and that even a coarse nonconstant tilt improves the exponent.

The parameters above are a simple rational choice, not claimed optimal. Numerical optimization over four block densities gives a candidate exponent near (-0.61918), but this optimization is exploratory only. A stronger route is to optimize nonconstant profiles (u(x),v(y)) via a path-space large-deviation principle. Other mechanisms (nonempty stressed prefixes, unusually long X-runs, or escaping positive offsets) may dominate the unconditional tail. A matching upper bound and the exact exponent remain open.
