# Arbitrary analytic Hopf gauges have infinite Morse index and coindex

Agent 5, 2026-12-14. Author-level variational consequence for the smooth
four-dimensional Schneider problem; independent review pending. Every exact
real-analytic first-Hopf solution has infinite gauge Morse index and coindex,
with no anisotropy or derivative bound on its positive Hopf-invariant gauge.
This does not prove nonexistence of such solutions. The underlying localized
variation theorem also applies to general smooth gauges as stated below.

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

The variations need not be Hopf invariant. All index and coindex assertions
below concern this full space of even gauge variations, including when the
critical gauge itself has Hopf symmetry.

The coindex of the Hessian of \(\Phi_F\) on this tangent space is infinite:
for every positive integer \(N\), there is an \(N\)-dimensional space on which
the Hessian is positive definite. If \(C\) has a negative direction at even
one point, its index is also infinite, in the analogous sense.

**Arbitrary analytic Hopf gauges.** Suppose in addition that \(E,F\) are real
analytic, \(E(e^{it}z)=E(z)\), and \(F=\operatorname{Re}G\) for a weight-one
function \(G(e^{it}z)=e^{it}G(z)\). Then \(C\) necessarily has a negative
direction somewhere. Consequently both the index and coindex are infinite,
for every such positive gauge. No smallness, pinching, or gauge derivative
bound is required. The proof uses the positive-index critical fibers and
the exact angular cubic; it is given below. Real analyticity is essential to
the stated proof, and no all-gauge smooth conclusion is asserted.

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

If analytic variation directions are desired, approximate a basis of each
chosen finite-dimensional primitive space in \(C^2\) by even spherical
polynomials. Restore the constraint by replacing each approximation \(p\)
by \(p-\ell(p)/\ell(1)\); here \(\ell(1)>0\). Definiteness and linear
independence persist for sufficiently close approximations, because they
are open conditions on the finite Gram matrix. Thus the same unbounded
index and coindex can be realized using even spherical-polynomial
directions, while still allowing non-Hopf-invariant variations.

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

## A circle criterion that needs no gauge derivative bound

For a first-Hopf solution with Hopf-invariant \(E\), suppose one noncollapsed
fiber has six simple zeros of \(\det Q_F\), and the relative trace
\(\tau(t)=\operatorname{tr}(A^{-1}Q_F(e^{it}z))\) is not identically zero
on that fiber. Then \(C\) has a negative direction near that fiber, so the
critical point has infinite index and infinite coindex for this arbitrary
positive gauge. The six-root hypothesis is precisely the positive binary
cubic discriminant in the [circle classification](hopf-singular-circle-geometry-agent5.md).

To prove the criterion, pull the tangent tensors back by the Hopf rotation.
The gauge is then fixed and the odd tensor is a real two-dimensional pencil
of angular frequency one. Consequently \(\tau\) is a nonzero frequency-one
sinusoid, with exactly two zeros. At least one of the six simple determinant
zeros therefore has \(\tau\ne0\). At that zero the relative spectrum is
\(x<y=0<z\), with \(xz=-d\). The middle eigenvalue is simple, and a simple
determinant zero forces it to change sign. The corresponding eigenvalue of
\(\operatorname{cof}S+dI\) is

\[
xz+d=-y(x+z)=-y(\tau-y).
\]

Since \(\tau\ne0\) at the crossing, this expression is negative on one
side. Congruence transfers that negative direction to \(C\), and the
localized variation argument above applies.

Thus a globally positive-semidefinite \(C\) would force the relative trace
to vanish identically on every six-simple-angle fiber. The trace condition
cannot simply be omitted: if the relative trace vanishes throughout a
fiber, then \(\operatorname{cof}S+dI=S^2\ge0\) there, regardless of the
number of determinant zeros. This criterion does not assume or prove that
every hypothetical solution has such a fiber.

## Positive-index fibers force six simple angles nearby

For every smooth first-Hopf pair with strictly negative Hopf-invariant
defect, the [critical-fiber theorem](hopf-critical-fiber-agent5.md) supplies
an isolated zero of \(p=PG\) of positive local degree. At such a zero,
using the Schur quantities \(u,V,W\) of the
[circle classification](hopf-singular-circle-geometry-agent5.md),

\[
V^2=uW,\qquad U:=|u|>|W|=:T.
\]

There are noncollapsed fibers arbitrarily near this zero having six simple
determinant zeros. Here is the phase argument, including the case of a zero
of higher positive multiplicity.

Without normalizing the phase of a nonzero \(p\), the determinant formula is

\[
\det Q_F(e^{it}z)
=-4|p|^2\operatorname{Re}(\alpha e^{3it}+\beta e^{it}),
\qquad
\alpha=u e^{2i\arg p},\quad
\beta=2V+\overline W e^{2i\arg p}.
\tag{H1}
\]

This follows from the same real Schur shear as the phase-normalized circle
formula. Equivalently, its denominator-free cubic coefficients are
\(p^2u\) and \(2|p|^2V+p^2\overline W\).

First suppose \(T>0\). At the zero write

\[
u=Ue^{i\gamma},\quad W=Te^{i\omega},\quad
V=\sqrt{UT}e^{i\delta},\qquad 2\delta=\gamma+\omega\pmod{2\pi}.
\]

Choose the approaching phase of \(p\) to be
\(\varphi=(\omega+\delta)/2\). After translating the circle parameter
by \(-\delta\), the limiting coefficients in (H1) become

\[
\alpha_0=U,\qquad \beta_0=2\sqrt{UT}+T.
\]

Put \(s=\sqrt{T/U}\in(0,1)\). Then
\(r=\beta_0/U=2s+s^2\in(0,3)\), and the binary cubic discriminant is

\[
\mathcal D_0
=4U^4(3-r)^3(1+r)
=4U^4(1-s)^3(s+3)^3(s+1)^2>0.
\tag{H2}
\]

If \(T=0\), then \(V=0\); after a parameter shift the limiting
coefficients are \(U,0\), giving \(\mathcal D_0=108U^4>0\) for any
approaching phase.

The chosen approaching phase is realized by actual nearby points. Take a
small base disk centered at the zero, containing no other zero. The local
degree of \(p\) on its boundary is a positive integer. Every complex target
of magnitude smaller than the minimum of \(|p|\) on that boundary has the
same nonzero degree and hence has a preimage inside the disk. Applying this
to successively smaller disks and targets on the ray
\(\mathbb R_{>0}e^{i\varphi}\) gives nonzero values with the desired phase
at points converging to the zero. Continuity of \(u,V,W\) and (H2) makes the
discriminant strictly positive at all sufficiently near points in this
sequence. Strict positivity persists on an open set of noncollapsed base
points. This argument uses local degree, not a claim that the zero must be
simple or that a prescribed base ray has the required image phase.

## Analyticity rules out a globally semidefinite characteristic tensor

Assume now that \(E,F\) are real analytic and satisfy the exact constant
equation. Suppose for contradiction that \(C\ge0\) everywhere. The open
set of six-simple-angle fibers just constructed, together with the circle
criterion, forces the relative trace to vanish throughout every such fiber.
Thus the real-analytic function

\[
\tau(u)=\operatorname{tr}(A(u)^{-1}B(u))
\]

vanishes on a nonempty open subset of \(S^3\). The sphere is connected, so
the real-analytic identity theorem gives \(\tau\equiv0\). In particular
\(\operatorname{cof}A:B=(\det A)\tau=0\) everywhere.

Mixed-volume symmetry now gives a strict contradiction:

\[
\begin{split}
0
&=\int_{S^3}F\,\operatorname{tr}(\operatorname{cof}A\,B)\,d\omega\\
&=\int_{S^3}E\,\operatorname{tr}(\operatorname{cof}B\,A)\,d\omega\\
&=-d\int_{S^3}E\det A\,d\omega<0.
\end{split}
\tag{H3}
\]

Both middle integrals equal \(12V(E,E,F,F)\), so no mixed-volume
normalization factor is missing. Positivity uses \(E>0\), which follows for
the even positive-curvature support. Therefore \(C\) has a negative
direction somewhere. The arbitrary finite-dimensional primitive negative
spaces constructed above give infinite index, while (2) already gives
infinite coindex.

The semidefiniteness obstruction itself has a slightly broader scope. One
may replace the constant \(d\) by the positive Hopf-invariant function
\(d(u)=-\sigma_2(A^{-1}B)\), provided the defect is strictly negative and
Hopf invariant. The circle and positive-index arguments are unchanged, and
the last integral in (H3) remains strictly negative. Thus no such analytic
pair has \(\operatorname{cof}B+d(u)\operatorname{cof}A\ge0\) everywhere.
The constant equation is retained for the variational stationarity and
Morse-index conclusion.

The [circle checker](../sims/SchneiderHopfCircle5.py) verifies the general
phase formula, its alignment at a positive-index zero, and discriminant
factorization (H2), in addition to the earlier determinant identities. The
local-degree argument, analytic continuation, and mixed-volume symmetry are
analytic parts of the proof. This theorem establishes infinite index for
arbitrary analytic Hopf pairs; it does not exclude hypothetical solutions
of infinite index or establish the same conclusion for all smooth gauges.

## Appendix: why an adapted norm does not remove the gauge derivative locally

The following is a limitation of a particular attempted proof, not a local
solution of the constant-density equation. A smooth even positive gauge and
a smooth odd perturbation can have all of the following properties at one
point: the exact equation and all three of its first derivatives hold;
the tensor \(C\) is positive semidefinite; an adapted strictly convex norm
of the perturbation's gradient has a strict local maximum; and the relative
outer-eigenvalue sum crosses in the direction opposite to the sign used by
the round-gauge argument. The full third jets are realized by support
functions, so Codazzi compatibility is included.

First, let \(\Phi\) be any fixed smooth strictly convex function on an open
set containing the relevant gradient image. At a local maximum of
\(\Phi\circ\Psi_F\), put

\[
\Psi_F=\nabla_{\mathbb R^4}\widetilde F,
\quad n=\nabla\Phi(\Psi_F),\quad M=D^2\Phi(\Psi_F),
\quad n=\alpha u+\beta k,
\quad \beta>0,\quad |k|=1.
\]

Stationarity gives \(Bk=0\). The Hessian at this contact is

\[
\nabla^2(\Phi\circ\Psi_F)
=BMB+\beta\nabla_kB-\alpha B\le0.
\tag{3}
\]

Indeed \(d\Psi_F=B\), the normal component of the derivative of a tangent
vector is its negative inner product with the direction of differentiation,
and the Codazzi identity makes \(\nabla B\) fully symmetric. Suppose the
other two generalized eigenvalues are \(x=-t,z=t\), with \(t>0\), and
choose their eigenvectors \(e_x,e_z\) to have unit \(A\)-length. Applying
(3) to these eigenvectors and differentiating the generalized eigenvalues
gives

\[
\begin{split}
\beta k(x+z)\le{}&
-t^2\sum_{j=x,z}(Ae_j)^T M(Ae_j)\\
&+\beta t\bigl((\nabla_kA)(e_x,e_x)
                 -(\nabla_kA)(e_z,e_z)\bigr).
\end{split}
\tag{4}
\]

The last line survives even when \(\Phi\) is chosen from the convex body
with support function \(E\). Its data at the image point need not control
the third jet of \(E\) at the source normal \(u\).

Here is an explicit realization. Let \(u_0=e_4\), use affine coordinates
\(q=(q_1,q_2,q_3)\) near this normal, and consider degree-one homogeneous
extensions \(H(x,x_4)=x_4h(x/x_4)\), with \(x_4>0\). At \(u_0\),

\[
Q_h=D^2h(0),\qquad \nabla Q_h=D^3h(0).
\tag{5}
\]

For (5), restrict the ambient Hessian of \(H\) to tangent vectors and
differentiate once. All correction terms contain the radial vector in an
ambient Hessian slot and vanish by degree-one homogeneity. Thus the fully
symmetric third derivative of the affine function is exactly the covariant
derivative of its support Hessian.

Fix \(m>1\) and \(0<\varepsilon<1\). Prescribe the affine support germs

\[
\begin{split}
e(q)&=1+\tfrac12(q_1^2+q_2^2+q_3^2)
                         +q_1^2q_2-q_2q_3^2,\\
f(q)&=\varepsilon\left(
 mq_2+\tfrac12(-q_1^2+q_3^2)
 -\tfrac12q_2(q_1^2+q_3^2)-\tfrac16q_2^3\right).
\end{split}
\tag{6}
\]

They give

\[
A=I,\quad B=\varepsilon\operatorname{diag}(-1,0,1),
\quad d=\varepsilon^2,\quad k=e_2,
\quad\Psi_F(u_0)=\varepsilon m e_2.
\tag{7}
\]

The nonzero entries of the fully symmetric tensors \(T^A=\nabla A\) and
\(T^B=\nabla B\) are exactly all permutations of

\[
T^A_{112}=2,\quad T^A_{233}=-2,
\qquad T^B_{112}=T^B_{222}=T^B_{233}=-\varepsilon.
\tag{8}
\]

In particular,

\[
\nabla_kA=\operatorname{diag}(2,0,-2),\qquad
\nabla_kB=-\varepsilon I.
\]

The residual \(R=\operatorname{tr}(A\operatorname{cof}B)+d\det A\)
vanishes at this point. For every coordinate direction \(i=1,2,3\),

\[
\partial_iR
=\varepsilon\bigl(T^B_{i11}-T^B_{i33}\bigr)
 +\varepsilon^2\bigl(T^A_{i11}+T^A_{i33}\bigr)=0.
\tag{9}
\]

Thus all first derivatives of the constant equation hold, not just its
derivative along the kernel. Nevertheless the three simple relative
eigenvalues have kernel-direction derivatives

\[
(k(x),k(y),k(z))=(\varepsilon,-\varepsilon,\varepsilon),
\qquad k(x+z)=2\varepsilon>0.
\tag{10}
\]

With \(\Phi(p)=|p|^2/2\), the contact is a strict local maximum because

\[
\nabla^2(\Phi\circ\Psi_F)(u_0)
=\varepsilon^2\operatorname{diag}(1-m,-m,1-m)<0.
\tag{11}
\]

Also \(C(u_0)=\varepsilon^2\operatorname{diag}(1,0,1)\ge0\), and
\(A\pm B>0\) there.

These jets can be realized by globally smooth supports with the required
parities and strict convexity. Modify the round support only in a small
cap about \(e_4\) and its antipode, using an even cutoff and the germ
\(e(q)-\sqrt{1+|q|^2}\). Its derivatives through order two become uniformly
small as the cap shrinks, while its third jet at \(e_4\) remains (8).
This gives an even \(E>0\) with \(Q_E>0\), equal to one near \(\pm e_2\).
Use the global linear support \(\varepsilon m u_2\) for the linear part
of (6), and extend the remaining germ with an odd cutoff across the two
caps. For sufficiently small \(\varepsilon>0\), its bounded support
Hessian satisfies \(A\pm B>0\) globally.

Let \(K\) be the centrally symmetric convex body with this support \(E\),
and let \(\rho_K\) be its Minkowski functional. Because \(E=1\) near
\(e_2\), the Gauss parametrization \(Eu+\nabla E\) is the unit sphere
there. Consequently \(\rho_K(p)=|p|\) on a cone about the ray through
\(e_2\). The adapted choice
\(\Phi(p)=\rho_K(p)^2/2\) therefore has exactly the same strict local
maximum (11). The norm can be adapted while its local data remain
independent of the source third jet in (8).

The companion [SchneiderContactJets5.py](../sims/SchneiderContactJets5.py)
checks the full tensor symmetry, (7)--(11), and all three residual
derivatives by exact arithmetic. The construction imposes only the value
and first jet of the constant equation at \(u_0\); it does not solve that
equation on a neighborhood or globally. It also does not assert a global
maximum of the adapted norm or positive semidefiniteness of \(C\) away
from the contact. What it excludes is a proof of the required crossing
sign using only the local norm-contact inequality, Codazzi compatibility,
and the first derivative of the constant equation. An argument using
global information or higher differentiated equations remains possible.
