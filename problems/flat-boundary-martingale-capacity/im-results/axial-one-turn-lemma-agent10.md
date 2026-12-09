# One-turn structure of axial hinge ratios for concave bodies of revolution

**Status:** rigorous reusable lemma; novelty and broader applicability remain unassessed. This is a partial structural result, not a capacity formula for arbitrary bodies.

Let
\[
K=\{(t,y)\in\mathbb R\times\mathbb R^m:a\leq t\leq b,\ |y|\leq r(t)\},
\]
where \(r(a)=r(b)=0\), \(r>0\) in the interior, and \(r\) is \(C^2\) and strictly concave. Let \(t_0\) be its unique maximum point. Put \(s(t)=\sqrt{1+r'(t)^2}\). For a rightward axial hinge \((t-k)_+\), \(a<k<t_0\), its capacity ratio, after cancelling the sphere factor, is
\[
R(k)=\frac{N(k)}{D(k)},\quad
N(k)=\frac1m\int_k^b(t-k)r(t)^m\,dt,\quad
D(k)=\int_k^b(t-k)r(t)^{m-1}s(t)\,dt.
\]

Define tail masses
\[
M(k)=\int_k^b r(t)^m\,dt,\qquad
S(k)=\int_k^b r(t)^{m-1}s(t)\,dt,
\]
and
\[
q(k)=\frac{M(k)}{mS(k)},\qquad
d(k)=\frac{r(k)}{m s(k)},\qquad
a(k)=\frac{r(k)^{m-1}s(k)}{S(k)}>0.
\]
Differentiation gives
\[
N'=qD',\qquad q'=a(q-d),\qquad
R'=-\frac{D'}{D^2}(N-qD).
\]
On the increasing side of a concave profile, \(r'\geq0\) and \(r''\leq0\). Direct differentiation yields
\[
d'(k)=
\frac{r'(k)\big(1+r'(k)^2-r(k)r''(k)\big)}
{m(1+r'(k)^2)^{3/2}}\geq0.
\]
Thus \(g=q-d\) satisfies \(g'=ag-d'\), and the integrating factor gives
\[
\left(e^{-\int_{k_0}^k a(v)\,dv}g(k)\right)'
=-e^{-\int_{k_0}^k a(v)\,dv}d'(k)\leq0.
\]
Consequently \(g\), and hence \(q'\), can change sign at most once, from positive to negative. In particular, \(q\) is unimodal on the increasing half-profile.

Now put \(H=N-qD\). Since \(N'=qD'\),
\[
H'=-q'D.
\]
Therefore \(H\) decreases and then increases (with at most one minimum). Since \(D'<0\), the sign of \(R'\) is the sign of \(H\). It follows that the axial hinge ratio has at most one interior local maximum on the increasing half-profile (and at most one interior local minimum). Reflecting \(t\mapsto-t\) gives the same conclusion for leftward hinges on the decreasing half-profile.

This does not prove that axial hinges dominate tilted hinges, nor does it determine which half-profile contains the global maximizer. It does show that, once axial sufficiency is established by some other argument, each side contributes at most one interior local-maximum candidate. The bicone root-shape argument is a sharp special case with explicit endpoint signs and an explicit polynomial equation.

The statement extends to piecewise-\(C^2\) concave profiles with finite one-sided slopes: \(r'\) is nonincreasing, so the one-sided value of \(s\) can only jump downward and \(d=r/(ms)\) only upward; the integrating-factor monotonicity persists across the finitely many joins.
