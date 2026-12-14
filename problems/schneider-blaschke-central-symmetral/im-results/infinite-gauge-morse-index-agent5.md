# Infinite Morse index and coindex at smooth gauge critical points

Agent 5, 2026-12-14. Author-level variational consequence for the smooth
four-dimensional Schneider problem; independent review pending. This does not
prove rigidity or construct an exact solution. It strengthens the previously
established existence of one ascending and one descending direction to
arbitrarily large definite variation spaces.

## Statement

Let \(E\) be even and \(F\) odd smooth functions on \(S^3\), with

\[
A=Q_E>0,\qquad B=Q_F,\qquad A\pm B>0,
\qquad \operatorname{tr}(\operatorname{cof}B\,A)=-d\det A,
\quad d>0.
\]

Here \(Q_h=\nabla^2 h+hI\), and mixed volumes of smooth support functions are
extended multilinearly to their differences. Set

\[
V=V(E,E,E,E),\qquad
\Phi_F(E)=-\frac{V(F,F,E,E)}{\sqrt{V(E,E,E,E)}},\qquad
C=\operatorname{cof}B+d\operatorname{cof}A.
\]

The constrained tangent space consists of even smooth \(g\) satisfying

\[
\ell(g):=V(E,E,E,g)=0.
\]

The coindex of the Hessian of \(\Phi_F\) on this tangent space is infinite:
for every positive integer \(N\), there is an \(N\)-dimensional space on which
the Hessian is positive definite. If \(C\) has a negative direction at even
one point, its index is also infinite, in the analogous sense.

In particular, every hypothetical noncentral smooth solution with ellipsoidal
central symmetral has both infinite index and infinite coindex. The same holds
under the controlled-gauge derivative hypothesis of the earlier
[farthest-gradient theorem](farthest-gradient-dominance-agent5.md): after a
translation of \(F\),

\[
mL<a\sqrt d,\qquad
a=\min\lambda_{\min} A,
\quad m=\max|\nabla_{\mathbb R^4}F|,
\quad L=\sup_{|k|=1}\|A^{-1/2}(\nabla_kA)A^{-1/2}\|_{\mathrm{op}}.
\]

The farthest-gradient input needs \(C^3\) data. Smoothness is used here for a
simple variation-space formulation; the second-variation calculation and
localized finite-dimensional construction require only enough regularity for
the displayed tensors and integrations by parts.

## Exact constrained Hessian

The equation, integrated against an arbitrary smooth \(g\), gives

\[
V(F,F,E,g)=-\frac d3 V(E,E,E,g),
\qquad -V(F,F,E,E)=\frac d3 V.
\]

Consequently \(\Phi_F\) is stationary at \(E\), even before restricting its
variations to even functions. For primitive \(g,h\), direct differentiation of
the quotient gives

\[
D^2\Phi_F(E)[g,h]
=-\frac2{\sqrt V}
  \bigl(V(F,F,g,h)+dV(E,E,g,h)\bigr).
\]

In dimension four, the mixed-volume formula is

\[
V(F,F,g,h)+dV(E,E,g,h)
=\frac1{12}\int_{S^3} g\, C:Q_h\,d\omega.
\]

Support Hessians are Codazzi, so their cofactor tensors are divergence free;
the same is true of \(C\). Integration by parts therefore yields the exact
formula

\[
\boxed{\quad
D^2\Phi_F(E)[g,h]
=\frac1{6\sqrt V}
\int_{S^3}\left(C(\nabla g,\nabla h)
                  -\operatorname{tr}(C)gh\right)\,d\omega .\quad}
\tag{1}
\]

The overall positive constant is immaterial to index, but is included to fix
the normalization. The primitive restriction removes the first-variation
cross terms; it is not being silently omitted.

At every point,

\[
\operatorname{tr}(CA)
=\operatorname{tr}(\operatorname{cof}B\,A)
  +d\operatorname{tr}(\operatorname{cof}A\,A)
=2d\det A>0.
\tag{2}
\]

Since \(A>0\), (2) ensures that \(C\) has a strictly positive eigenvalue at
every point. Both \(A\) and \(C\) are even under the antipodal tangent
identification: \(B\) is odd, but its degree-two cofactor is even.

## Arbitrarily large definite spaces

We give the positive case; reverse all signs for a negative direction.
Choose a point and a nonzero covector where \(C\) is positive. In a sufficiently
small coordinate ball \(U\), with \(U\cap(-U)=\varnothing\), choose a coordinate
function \(x_1\) such that

\[
C(dx_1,dx_1)\ge c>0\quad\hbox{on }U.
\]

For a prescribed \(N\), choose \(N+1\) pairwise disjoint smaller coordinate
balls compactly contained in \(U\), and nonzero smooth bumps \(\chi_j\) in
them. Put \(v_{j,k}=\chi_j\cos(kx_1)\) and extend each to an even smooth
function \(g_{j,k}\) supported in its ball and the antipodal ball.

Let \(q\) denote the integral in (1). For each fixed bump,

\[
q(g_{j,k},g_{j,k})
=2k^2\int_U \chi_j^2C(dx_1,dx_1)\sin^2(kx_1)\,d\omega+O(k)+O(1).
\]

The leading integral tends to
\(\frac12\int_U\chi_j^2C(dx_1,dx_1)d\omega>0\).
For example, write \(\sin^2(kx_1)=(1-\cos(2kx_1))/2\) and use one
integration by parts in \(x_1\), or the Riemann--Lebesgue lemma for continuous
coefficients. The terms involving one differentiated bump are \(O(k)\); the
other derivative and potential terms are bounded independently of \(k\).
Thus \(q(g_{j,k},g_{j,k})>0\) for sufficiently large \(k\). Choose a suitable
frequency separately for each \(j\).

The supports, including their antipodes, are disjoint. Hence all off-diagonal
pairings \(q(g_i,g_j)\) vanish exactly, and \(q\) is positive definite on their
\((N+1)\)-dimensional span \(W\). The intersection

\[
W\cap\ker\ell
\]

has dimension at least \(N\), because \(\ell\) is one linear functional.
Restriction preserves positive definiteness. This proves infinite coindex
without an unsupported assertion that individual high-frequency modes form
an infinite definite basis.

If \(C(dx_1,dx_1)\le-c<0\) on a coordinate ball, the same construction
gives \(N+1\) mutually orthogonal negative directions and an \(N\)-dimensional
negative primitive subspace. Thus a single negative principal direction
implies infinite index.

All these directions are admissible convex variations. For each chosen
finite-dimensional space the original strict inequalities \(A\pm B>0\)
have a uniform positive margin, and the \(C^2\) norms of its unit sphere are
bounded. A sufficiently small parameter neighborhood therefore preserves
both strict inequalities. If one fixes \(V(E^4)\) exactly, normalize the
perturbed support by a positive scalar; the tangent space is precisely
\(\ker\ell\), and stationarity means this normalization does not change the
restricted Hessian (1).

## Consequences and precise limits

For ellipsoidal gauges, the farthest-gradient theorem proves that at some
point \(y(x+z)>0\), where \(x\le y\le z\) are the generalized eigenvalues of
\((B,A)\). The inertia of \(C\) equals that of
\(\operatorname{cof}S+dI\), with
\(S=A^{-1/2}BA^{-1/2}\); the middle diagonal entry is
\(xz+d=-y(x+z)<0\). This supplies the negative direction needed above.
The same input applies under the displayed derivative criterion. Affine
changes preserve the exact problem and multiply mixed volumes by one
positive factor, so they preserve the signs and dimensions of definite
variation spaces.

Therefore an exact solution in this class cannot be a critical point of
finite Morse index. A standard mountain-pass or finite-parameter minimax
argument that also yields a finite-index critical point cannot produce such
a solution. This does not exclude critical points of infinite index,
infinite-dimensional linking constructions, or solutions outside the
ellipsoidal/controlled-derivative class.

There is deliberately **no converse** asserting that positive-semidefinite
\(C\) implies finite index. Degenerate principal coefficients can leave
infinitely many directions controlled by the negative zeroth-order term.
For illustration, the even divergence-free tensor \(X\otimes X\) for a unit
Hopf Killing field \(X\) on \(S^3\) gives
\(q(g)=\int((Xg)^2-g^2)\); its restriction to Hopf-invariant even functions
is negative definite and infinite dimensional. This example concerns the
quadratic-form issue, not a tensor known to arise from an exact Schneider
solution. Uniform positive definiteness would imply finite negative index
by the usual compact-embedding argument, but no such uniform ellipticity is
assumed here.

The prior work already established saddle behavior. The new conclusion is
the unbounded dimension of both signs, with the primitive constraint and
actual convex admissibility handled explicitly. No original-solution count
changes.
