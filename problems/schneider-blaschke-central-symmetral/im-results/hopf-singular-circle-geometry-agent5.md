# Singular directions on Hopf circles and their convex-hull geometry

Agent 5, 2026-12-14. Companion to the first-Hopf-weight critical-fiber theorem;
author-level, independent review pending. This is a geometric restriction,
not an existence or rigidity theorem for arbitrary smooth bodies.

Use the notation of the [critical-fiber theorem](hopf-critical-fiber-agent5.md): \(E>0\) is Hopf invariant,
\(G\) has weight one, \(F=\operatorname{Re}G\), \(A=Q_E>0\), and the even
density defect is strictly negative and Hopf invariant. Write

\[
p=PG,\quad u=Q^2G,\quad V=QPG-2( Q\log E)p,
\quad W=P^2G+4(P\log E)p.
\]

The already-derived pointwise equations are

\[
V^2-uW=4sp^2,\qquad
2|V|^2-|u|^2-|W|^2-8\ell|p|^2=-4dE^2(\ell^2-|s|^2),
\quad \ell>|s|.
\tag{1}
\]

## 1. Exact cubic classification on every noncollapsed circle

Fix a Hopf circle with \(p\ne0\). Choose its angular origin so that \(p>0\)
is real there, and evaluate \(u,V,W\) at that origin. Then

\[
\boxed{\quad
\det Q_F(e^{it}z)
=-4p^2\operatorname{Re}\bigl(u e^{3it}+
                         (2V+\overline W)e^{it}\bigr).\quad}
\tag{2}
\]

To check the formula, apply the determinant-one real Schur shear of the gauge
to the curvature matrix. Its vertical entry is zero and its real cross vector
is \(2p(-\sin3t,\cos3t)\). The determinant of a block matrix
\(\left(\begin{smallmatrix}H&c\\c^T&0\end{smallmatrix}\right)\)
is \(-c^T\operatorname{cof}(H)c\). Pairing \(H\) with the unit vector
\((\cos3t,\sin3t)\) perpendicular to \(c\), and using the weights
(u:-3,V:1,W:5), gives (2). The shear does not change the determinant.

Set \(\beta=2V+\overline W\), \(u=a+ib\), and \(\beta=c+id_0\).
For \(x=\cos t,y=\sin t\), the real part in (2) is the binary cubic

\[
P(x,y)=(a+c)x^3-(3b+d_0)x^2y+(c-3a)xy^2+(b-d_0)y^3.
\tag{3}
\]

If \(u=\beta=0\), the whole noncollapsed circle has rank two. Otherwise
the distinct singular angles are exactly two, four or six. More precisely,
let

\[
\mathcal D
=108|u|^4-72|u|^2|\beta|^2-4|\beta|^4
  +32\operatorname{Re}(u\overline\beta^{3}).
\tag{4}
\]

This is the ordinary discriminant of (3). Thus:

* If \(\mathcal D>0\), there are six simple angles, in three antipodal pairs.
* If \(\mathcal D<0\), there are two simple angles, in one antipodal pair.
* If \(\mathcal D=0\) and the cubic is nonzero, either it has one triple
  projective root (two angles of multiplicity three), or one double and one
  simple projective root (four distinct angles, one double antipodal pair).

The elementary real-cubic classification applies on the real projective
line, so it includes a root at infinity and does not assume the coefficient
of \(x^3\) or \(y^3\) is nonzero. Strict negativity in (1) excludes curvature
rank below two. Also \(Q_F Z\ne0\) when \(p\ne0\), so every singular direction
on these circles has a non-Hopf kernel. With \(C^3\) supports, a simple angular
root belongs to a regular rank-two surface transverse to the Hopf fiber.

### The density equations do not select one cubic alternative by themselves

The failure of such a selection is exact, even with a round gauge jet. Put

\[
E=1,\quad \ell=\tfrac12,\quad s=0,\quad p=1,
\quad u=1,\quad V=t_0,\quad W=t_0^2,
\]

with \(t_0\) real. The first equation in (1) holds, and the second holds with
\(d=(1-t_0^2)^2+4>0\). Formula (2), after its nonzero factor is removed, is

\[
\cos3t+(2t_0+t_0^2)\cos t.
\]

The choices \(t_0=0,2,-1,1\) give respectively six simple angles, two simple
angles, four angles with a double pair, and two triple angles. The separate
choice \(p=1,u=V=W=s=0,\ell=1/2\) gives an identically singular circle and
\(d=4\). Multiplying \(G\) and its displayed derivatives by a sufficiently
small positive constant preserves the alternatives and makes \(I\pm Q_F\)
positive definite along the entire chosen circle; \(d\) scales quadratically.

These are compatible exact fiber jets, not global solutions. They can be
realized by a smooth weight-one function: near \(z=(1,0)\), use the
degree-one extension

\[
\widetilde G=z_1\phi(z_2/z_1,\overline{z_2/z_1}),\qquad
\phi(w,\bar w)=\bar w+\tfrac12u w^2+Vw\bar w+
                                      \tfrac12W\bar w^2,
\]

and multiply by a smooth base-chart cutoff equal to one near zero. At that
fiber its jets are precisely the specified \(p,u,V,W\). The construction
does not assert (1) off that fiber. It proves that excluding one of the cubic
cases requires a differential or global argument beyond the pointwise
positive-gauge and two density equations.

## 2. Circle images and collapsed fibers

The support-gradient map is

\[
\Psi_F(z)=F(z)z+\nabla_{S^3}F(z)
         =\nabla_{\mathbb R^4}\widetilde F(z).
\]

Identifying a real gradient with its two complex components, Wirtinger
differentiation gives

\[
\Psi_F=\overline{\partial\widetilde G}
                         +\bar\partial\widetilde G.
\]

The first summand has Hopf weight zero, the second weight two. Complex
homogeneity gives \(\sum_j\bar z_j\partial_{\bar z_j}\widetilde G=0\), so
the second vector lies in the complex horizontal line. Hence every Hopf
fiber maps onto an ordinary Euclidean circle

\[
\Psi_F(e^{it}z)=a+e^{2it}b,
\qquad |b|=|PG(z)|=|p(z)|.
\tag{5}
\]

The parameter traverses it twice; it collapses exactly at a zero of \(p\).

## 3. Every collapsed image point lies strictly inside the gradient hull

Let

\[
\mathcal K=\operatorname{conv}\Psi_F(S^3).
\]

Every collapsed Hopf fiber maps to an interior point of the full-dimensional
convex body \(\mathcal K\). In particular none of the finitely many collapsed
images is exposed, or even belongs to the boundary.

Here is a \(C^2\) proof. Suppose a collapsed fiber, the unit circle of a complex
line \(L\subset\mathbb R^4\), maps to \(q\), and that a nonzero vector \(n\)
supports \(\Psi_F(S^3)\) at \(q\). Thus

\[
H(u)=n\cdot\Psi_F(u)\le n\cdot q,
\]

with equality at every \(u\in S^3\cap L\). Since \(d\Psi_F=Q_F\),

\[
Q_F(u)n_T=0.
\]

At a collapsed fiber the curvature has rank exactly two and kernel precisely
the Hopf tangent (Zu\). Therefore

\[
n\in\operatorname{span}_{\mathbb R}(u,Zu)=L.
\]

Take \(u_*=n/|n|\), which belongs to that same fiber. At this point the height
has the second-order expansion

\[
H(u_*+tv)=H(u_*)-\frac{|n|}{2}t^2
                         Q_F(u_*)(v,v)+o(t^2),
\quad v\perp u_*.
\tag{6}
\]

The homogeneous gradient has degree zero, so using \(u_*+tv\) instead of its
spherical normalization is legitimate. Formula (6) follows directly from
the \(C^2\) Taylor formula for \(\widetilde F\) and Euler's identity; no
third derivative of \(F\) is needed. A maximum would force \(Q_F(u_*)\) to be
positive semidefinite. Its two nonzero eigenvalues have opposite signs by
strict negative defect, a contradiction.

Every boundary point of a compact convex set has a supporting vector. Thus
\(q\) is not a boundary point. The same argument also rules out a
lower-dimensional hull (then every point has a nonzero constant supporting
height). Hence \(\mathcal K\) is full dimensional and \(q\) is interior.
Since the critical-fiber theorem gives finitely many collapsed fibers, their
image points have a positive minimum distance from \(\partial\mathcal K\).

## 4. All supporting contacts use the non-Hopf rank-two locus

More generally, at any supporting height contact \(u\), the tangent component
\(n_T\) is nonzero: otherwise (6) gives the same indefinite contradiction.
The equality \(Q_F n_T=0\) therefore forces rank exactly two. Section 3
excludes collapsed fibers, so \(p(u)\ne0\), and its kernel is not the Hopf
tangent.

Moreover the supporting height on the circle (5) has a strict nondegenerate
maximum in the Hopf direction. Indeed if \(n\) were perpendicular to the
circle plane, the height would be constant on the whole orbit. At every
point of that orbit, its stationarity would imply \(Q_F n_T=0\). Since the
circle plane is the complex horizontal line, such an \(n\) lies in the
fiber's complex line \(L\). Choose a point of the orbit where \(n_T\ne0\);
then \(n_T\) is Hopf tangent, whereas \(Q_F Z\ne0\), a contradiction. Thus
the projection of \(n\) to the circle plane is nonzero, and the height is a
nonconstant sinusoid of angular frequency two. At each maximum,

\[
\frac{d^2}{dt^2}H(e^{it}u)
=-4|p(u)|\,|\operatorname{proj}_{L^\perp}n|<0.
\]

This separates the two singular mechanisms: the finite index-counted
collapsed circles lie inside the hull, while every supporting contact lies
on a noncollapsed rank-two branch with a strict Hopf-direction height
maximum. The latter branches, rather than the collapsed fibers alone, must
be controlled to obtain rigidity. No claim is made that their cubic roots
must be simple, or that the pointwise fiber-jet alternatives assemble into
global solutions.

## Exact algebra checks

The companion [SchneiderHopfCircle5.py](../sims/SchneiderHopfCircle5.py) checks
the determinant, binary-cubic conversion and discriminant identities, and the
four nonzero-cubic strict-negative fiber-jet examples. All checks passed with
exact SymPy arithmetic. It does not formalize the support-height argument,
classify a global solution or replace the real-cubic root theorem.
