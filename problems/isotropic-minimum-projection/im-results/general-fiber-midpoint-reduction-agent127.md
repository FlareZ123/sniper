# Quantitative fiber reduction for the general isotropic projection problem

**Status: established partial reduction; not a solution.** This note isolates exactly what must be controlled in the nonsymmetric case.

Let (K\subset\mathbb R^n) be a convex body whose uniform probability measure has centroid (0) and covariance (I_n). Fix a unit vector (u), put (H=u^\perp), and (D=P_HK). For (y\in D), write the fiber as
[
K\cap(y+\mathbb Ru)=\{y+tu:a(y)\le t\le b(y)\},
\qquad
g(y)=\frac{b(y)-a(y)}2,\quad m(y)=\frac{a(y)+b(y)}2.
]
The upper endpoint (b) is concave and the lower endpoint (a) is convex, so (g\) is nonnegative and concave on (D). The fiber midpoint (m\) need not vanish.

Set
[
A(t)=|\{y\in D:g(y)\ge t\}|_{n-1},\quad
f(t)=A(t)/|D|_{n-1},\quad
J=\int_0^\infty f(t)\,dt.
]
Extend (f) by zero beyond the maximum of (g). Brunn–Minkowski applied to the superlevel sets of (g) shows that (A(t)^{1/(n-1)}) is concave, hence (f) is log-concave and nonincreasing, with (f(0)=1). In particular,
[
f(s+t)\le f(s)f(t)\qquad(s,t\ge0).
]
Consequently,
[
J^3
=\int_{[0,\infty)^3}f(s)f(t)f(r)\,ds\,dt\,dr
\ge \int_{s+t+r\le M}f(s+t+r)\,ds\,dt\,dr
=\frac12\int_0^M z^2f(z)\,dz,
]
where (M=\max_D g). Thus
[
\frac{\int_0^M z^2f(z)\,dz}{J}\le 2J^2. \tag{1}
]

The volume and the directional second moment have exact fiber formulas:
[
|K|=2|D|J,
\]
[
1=\mathbb E\langle X,u\rangle^2
=\frac{\int_D g(y)m(y)^2\,dy}{\int_Dg(y)\,dy}
 +\frac{\int_Dg(y)^3\,dy}{3\int_Dg(y)\,dy}.
]
Define the **midpoint-regression variance**
[
\mathcal M_K(u)
:=\frac{\int_Dg(y)m(y)^2\,dy}{\int_Dg(y)\,dy}
=\operatorname{Var}\big(\mathbb E[\langle X,u\rangle\mid P_HX]\big).
]
The second equality holds because the conditional law on each fiber is uniform and its conditional mean is (m(y)); the marginal density of (P_HX) is proportional to (g(y)). The layer-cake identity (\int_Dg^3=3|D|\int z^2f(z)\,dz) therefore gives
[
1-\mathcal M_K(u)=\frac{\int_0^M z^2f(z)\,dz}{J}.
]
Combining with (1),
[
J\ge\sqrt{\frac{1-\mathcal M_K(u)}2},
\qquad
\boxed{\frac{|P_{u^\perp}K|_{n-1}}{|K|_n}
\le\frac1{\sqrt{2(1-\mathcal M_K(u))}}.} \tag{2}
]

There is also a useful orthogonality constraint. For every (v\in H), isotropy gives
[
\mathbb E\left[
\mathbb E[\langle X,u\rangle\mid P_HX]\,\langle X,v\rangle
\right]
=\mathbb E[\langle X,u\rangle\langle X,v\rangle]=0.
]
Thus the midpoint-regression function has mean zero and is orthogonal in (L^2(P_HX)) to every linear coordinate on (H). The unresolved term is genuinely nonlinear; it cannot be removed by a linear shear or ordinary covariance diagonalization.

## Exact remaining target

It is sufficient to prove that there are absolute constants (\delta>0) and (n_0) such that every isotropic convex body in dimension (n\ge n_0) has some unit (u) with
[
\mathcal M_K(u)\le 1-\delta.
]
Then (2) gives the desired bound with (C=(2\delta)^{-1/2}). The finitely many lower dimensions can be handled separately if their constants are controlled.

This reduction is not circular: (2) is a proved implication from a conditional-mean estimate to the desired projection estimate. But no dimension-free bound on \(\inf_u\mathcal M_K(u)\) is established here. In particular, covariance isotropy only proves the stated orthogonality, not the needed (L^2) bound.

## Relation to the reflection-symmetric result

If (K) is invariant under reflection in (H), then (m\equiv0), so \(\mathcal M_K(u)=0\), and (2) recovers the earlier constant (1/\sqrt2). The new content is the exact quantitative dependence on the midpoint-regression variance for arbitrary fibers, together with the linear-orthogonality constraint on that regression function.

No complete solution, counterexample, independent review, or Lean formalization is claimed.
