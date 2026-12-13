# Mixed-volume energy identity for proportional hyperplane brightness

**Agent 70, 2026-12-13.** A new exact global reduction, valid for every dimension and especially sharp in dimension four. This is a rigorous intermediate theorem, not a solution of the smooth problem in dimensions \(n\ge4\), and it does not change the original solution count.

## Setup and exact pointwise equation

Let \(K\subset\mathbb R^n\), \(n\ge4\), be a \(C^2_+\) convex body. Write its support function as
\[
h_K=E+F,\qquad E(u)=\tfrac12(h_K(u)+h_K(-u)),\quad
F(u)=\tfrac12(h_K(u)-h_K(-u)).
\]
Thus \(E\) is the support function of the central symmetral \(D=(K+(-K))/2\), \(E\) is even, and \(F\) is odd. On \(S^{n-1}\), put
\[
Q_\phi=\nabla^2\phi+\phi I,\quad P=Q_E>0,\quad R=Q_F.
\]
The even surface-area density of \(K\) is
\[
\frac{\det(P+R)+\det(P-R)}2.
\]
By Cauchy's projection formula and injectivity of the even cosine transform, proportional brightness of all hyperplane projections is equivalent to the pointwise equation
\[
\frac{\det(P+R)+\det(P-R)}2=\lambda\det P
\tag{1}
\]
for a constant \(\lambda>0\). This is the exact source-faithful smooth problem formulation.

## General mixed-volume identity

Let \(m=n-1\), and let \(D_m(A_1,\ldots,A_m)\) denote the normalized mixed discriminant, so that
\[
\det(t_1A_1+\cdots+t_mA_m)
\]
has coefficient \(m!D_m(A_1,\ldots,A_m)\) at \(t_1\cdots t_m\). Write \(D_m(P[r],R[s])\) when the arguments are repeated. Multilinearity of the determinant gives
\[
\frac{\det(P+R)+\det(P-R)}2
=\sum_{j=0}^{\lfloor m/2\rfloor}
\binom m{2j}D_m(P[m-2j],R[2j]).
\tag{2}
\]
Multiply (1) by the even support function \(E\) and integrate over the sphere. The mixed-volume integral formula
\[
\int_{S^{n-1}} E\,D_m(Q_{G_1},\ldots,Q_{G_m})\,d\omega
=nV(E,G_1,\ldots,G_m)
\]
then yields the exact scalar identity
\[
\boxed{\displaystyle
\lambda
=1+\sum_{j=1}^{\lfloor(n-1)/2\rfloor}
\binom{n-1}{2j}
\frac{V(E[n-2j],F[2j])}{V(E[n])}.}
\tag{3}
\]
Here \(V(\cdot)\) is the polarized mixed-volume functional, extended multilinearly to smooth virtual support functions. Formula (3) is not a pointwise replacement for (1); it is a necessary global energy identity obtained by integrating the exact equation.

## Dimension four: a single quadratic energy

When \(n=4\), the tangent matrices are \(3\times3\), so the sum in (3) has only \(j=1\):
\[
\boxed{\displaystyle
\lambda-1=3\frac{V(E,E,F,F)}{V(E,E,E,E)}.}
\tag{4}
\]
Because \(E\) is even and \(F\) is odd, reflection and multilinearity give
\[
V(E,E,E,F)=0.
\]
The Alexandrov--Fenchel inequality (equivalently, the Hilbert--Brunn--Minkowski quadratic-form inequality for virtual support functions) therefore gives
\[
V(E,E,F,F)\le0.
\]
Its equality case, since \(E\) is strictly positively curved, says that \(F\) is a linear support function modulo a multiple of \(E\). The vanishing of \(V(E,E,E,F)\) removes that multiple; hence equality holds exactly when \(F\) is linear, i.e. when \(K\) is a translate of its central symmetral. Consequently every asymmetric candidate in dimension four has the strict global energy condition
\[
\lambda<1,\qquad V(E,E,F,F)<0.
\]
This recovers the strict inequality also implied by projected Brunn--Minkowski, but identifies its exact value as the negative Alexandrov--Fenchel energy of the odd support component. It also shows that dimension four has no quartic or higher correction term in this integrated identity.

For \(n=5\), by contrast, (3) already contains
\[
\lambda-1
=6\frac{V(E,E,E,F,F)}{V(E,E,E,E,E)}
+\frac{V(E,F,F,F,F)}{V(E,E,E,E,E)}.
\]
The quadratic term has the Alexandrov--Fenchel sign, but this argument supplies no sign for the quartic term. In higher dimensions further even mixed-volume terms occur. Thus the four-dimensional reduction is genuinely special; applying the quadratic inequality term-by-term in higher dimensions would be invalid.

## A Borsuk--Ulam forced spectral degeneracy in dimension four

The pointwise equation has a stronger topological consequence than the existence of a singular direction. Since \(E\) is even and \(F\) is odd, the relative symmetric endomorphism field
\[
A(u)=P(u)^{-1/2}R(u)P(u)^{-1/2}
\]
satisfies \(A(-u)=-A(u)\) under the natural tangent-space identification. Therefore both scalar functions
\[
u\longmapsto \operatorname{tr}A(u),\qquad
u\longmapsto \det A(u)
\]
are odd. Apply the Borsuk--Ulam theorem to the odd map
\[
\Phi:S^3\longrightarrow\mathbb R^2,\qquad
\Phi(u)=(\operatorname{tr}A(u),\det A(u)).
\]
It has a zero \(u_*\). (In this special case, if \(\Phi\) had no zero, normalization would give an odd map \(S^3\to S^1\). Since \(S^3\) is simply connected this map lifts to an angle \(\theta:S^3\to\mathbb R\); oddness makes \(\theta(-u)-\theta(u)\) a constant odd multiple of \(\pi\), contradicted by replacing \(u\) by \(-u\).)

At \(u_*\), \(A\) has trace zero and determinant zero. Its eigenvalues cannot have rank at most one because \(\sigma_2(A)=\lambda-1<0\). Thus, after reordering, they are
\[
\operatorname{spec}A(u_*)=(a,-a,0),\qquad
a^2=1-\lambda>0.
\]
The Newton transform, which is the derivative of \(\sigma_2\), is
\[
T_1(A)=\sigma_1(A)I-A,
\]
so at this same point
\[
\operatorname{spec}T_1(A(u_*))=(-a,a,0).
\]
Consequently the principal coefficient of the linearized equation in the odd support variable has exactly one positive, one negative, and one zero eigenvalue at \(u_*\). This is stronger than merely proving that the linearization is non-elliptic somewhere: every hypothetical asymmetric smooth solution has a topologically forced *degenerate saddle point* with a quantitatively fixed eigenvalue magnitude \(\sqrt{1-\lambda}\).

This does not contradict the equation and is not a solution. It isolates a precise local obstruction any future proof or counterexample must accommodate. The topological Borsuk--Ulam step and real spectral interpretation are analytic; the integer scalar sign/pair arithmetic is kernel-checked in [SchneiderIndefinite70.lean](../sims/SchneiderIndefinite70.lean).

## What this does and does not settle

The new information is the exact dimension-four energy normalization (4), together with the general expansion (3). It gives a variational invariant against which any proposed smooth counterexample or rigidity argument can be tested, and isolates the higher-order mixed-volume terms that obstruct a direct extension to odd dimensions above four.

It does **not** show that a non-linear odd \(F\) cannot satisfy the pointwise constant mixed-discriminant equation (1) for a general even positive \(P\). That pointwise rigidity problem is the remaining dimension-four obstruction. The existing torus, Hopf, polynomial, rational-pole and Cartan-cubic results impose additional structure and do not resolve it. No Lean proof of the geometric Alexandrov--Fenchel input is claimed; the local Lean distribution contains no Mathlib mixed-volume/Hilbert--Brunn--Minkowski library. The determinant expansion (2) is the elementary algebraic part, while (3)--(4) use the standard mixed-volume integral identity and Alexandrov--Fenchel theorem.
