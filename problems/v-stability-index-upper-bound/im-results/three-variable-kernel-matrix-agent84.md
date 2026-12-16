# Three-variable congruences are a 2x2 modular-kernel problem

**Status:** exact structural reformulation.

Let (u=(u_1,u_2,u_3)), (v=(v_1,v_2,v_3)) be positive degree-(d) vectors, so
\[
u_1+u_2+u_3=v_1+v_2+v_3=d.
\]
The mixed-count pair ((s,t)) is a zero-sum relation exactly when
\[
su_i+tv_i\equiv0\pmod d\qquad(i=1,2,3).
\]
The third congruence is redundant: modulo (d),
\[
su_3+tv_3
\equiv -(su_1+tv_1)-(su_2+tv_2).
\]
Therefore the relation lattice is precisely the kernel of
\[
A=
\begin{pmatrix}
u_1&v_1\\
u_2&v_2
\end{pmatrix}
\quad\text{acting on }(\mathbb Z/d\mathbb Z)^2.
\]
Equivalently,
\[
L=\{(s,t)\in\mathbb Z^2:A(s,t)^T\equiv0\pmod d\}.
\]
This is an exact equivalence, not an approximation.

## Immediate consequences

1. The zero-sum-free staircase (H\) is the set of nonnegative lattice points in the order rectangle ([0,O_u-1]\times[0,O_v-1]) that contain no nonzero point of (L) below them.
2. If (gcd(det A,d)=1), then (A) is invertible modulo (d), so (L=d\mathbb Z^2). Hence (H=[0,d-1]^2) and (R=2d-2).
3. When (gcd(det A,d)>1), the Smith normal form of (A) gives a natural exact description of the kernel lattice. This can replace repeated coordinatewise congruence tests with a two-dimensional lattice computation.
4. The order of the first column is (O_u=d/\gcd(d,u_1,u_2)), and similarly (O_v=d/\gcd(d,v_1,v_2)), since the third coordinate is determined by the degree condition.

## Research opportunity

The exact three-variable problem is now reduced to a two-dimensional lattice (L\subseteq\mathbb Z^2), together with the positive row/column constraints inherited from (u,v). A promising proof route is to express the reduction number (R) from the Hilbert basis or Smith/Hermite normal form of (L), then relate the three socle witnesses to this lattice staircase.

In the unit-determinant case (R=2d-2), while the finite search observed maximum (v\)-stability index (d-3). The difficult cases are the non-unit determinant cases, where the kernel contains additional short relations and (R) can be much smaller.

This reformulation does not prove (v\text{-stab}\le R), but it isolates the exact arithmetic object controlling (R) in the three-variable subcase.
