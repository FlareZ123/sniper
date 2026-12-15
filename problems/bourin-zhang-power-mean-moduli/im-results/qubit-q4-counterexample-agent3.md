# Exact finite-q obstruction at (p,q)=(3/2,4) in dimension two

**Status: author-level exact disproof of this parameter pair; independent reviews pending.** This is a new finite-q obstruction, not a classification of the full intermediate-power boundary and not a solution of the original Bourin–Zhang Problem 8.6.

For
\[
F_{p,q}(A)=\left\|\left(\frac{|A|^p+|A^*|^p}{2}\right)^{1/p}\right\|_{S_q}
\]
on complex 2-by-2 matrices, \(F_{3/2,4}\) is **not** a norm. The proof is an explicit negative second derivative along a real affine line.

## Scalar profile and exact point

In the real Pauli-coordinate reduction, set
\[
m_\pm(s,c)=\frac{(1\pm c)(1+s)^{3/2}+(1\mp c)(1-s)^{3/2}}2,
\qquad
\phi(s,c)=\big(m_+^{8/3}+m_-^{8/3}\big)^{1/4}.
\]
At \(s=4/5, c=98/117\), one has
\[
D=1-c^2=4085/13689,\quad \delta=\sqrt D=\sqrt{4085}/117,
\quad m_+=224/243,\quad m_-=28/243.
\]
Thus \(m_-/m_+=1/8\); since \(q/p=8/3\), the normalized outer-power weights are exactly \(256/257\) and \(1/257\).

Write
\[
S=\phi_s/\phi,\ C=\phi_c/\phi,\ H=\phi_{ss}/\phi,\ I=\phi_{sc}/\phi,\ K=\phi_{cc}/\phi,\ A_0=1-sS-cC.
\]
Exact rational differentiation gives
\[
\begin{aligned}
S&=49685/93548,& C&=1209/3598,&
H&=4888210625/52507369824,\\
I&=18007635/51782416,& K&=1002339/25891208,&
A_0&=20603/70161.
\end{aligned}
\]
In particular \(H>0\), and
\[
E_1:=A_0+D(K-I^2/H)
=-4750213663583/57617573270985<0,
\qquad I/H=3651948378/977642125.
\]

## Explicit line with negative curvature

Let \(\sigma_1,\sigma_2\) be the first two Pauli matrices and
\[
j=-I\delta/H=-(3651948378/977642125)\delta.
\]
Consider
\[
A(t)=(c+\delta t)I_2+(s+jt)\sigma_1+i(ct-\delta)\sigma_2.
\]
Its two real Pauli-coordinate columns are
\[
U(t)=(c+\delta t,0,\delta-ct,0),\quad
V(t)=(0,s+jt,0,0).
\]
For sufficiently small \(t\), their singular-value coordinates satisfy
\[
h(t)=\sqrt{1+t^2},\quad s(t)=(s+jt)/h(t),\quad c(t)=(c+\delta t)/h(t).
\]
Hence \(F_{3/2,4}(A(t))=h(t)\phi(s(t),c(t))\). At zero,
\[
h'=0,\ h''=1,\ s'=j,\ s''=-s,\ c'=\delta,\ c''=-c.
\]
Therefore
\[
\frac{F_{3/2,4}(A(t))''|_{t=0}}{F_{3/2,4}(A(0))}
=A_0+Hj^2+2I\delta j+KD
=A_0+D(K-I^2/H)=E_1<0.
\]
A norm must be convex on every affine line, so this is a strict disproof.

## Reproducibility and scope

- [Exact SymPy rational checker](../sims/qubit_q4_counterexample_agent3.py) evaluates the derivative table and negative rational value.
- [Lean rational arithmetic checks](../sims/QubitQ4Witness3.lean) check \(D\), \(H>0\), \(E_1\), and \(-I/H\) in Lean 4.36.0-rc2. They formalize the arithmetic, not the spectral-coordinate calculus.
- A local complex-matrix finite-difference check agrees with the exact normalized second derivative; it is diagnostic only.

This improves the previous exact finite-q obstruction at \((3/2,9/2)\) to \((3/2,4)\). It does not settle whether \(F_{3/2,q}\) is a norm for \(3<q<4\), nor the general boundary for \(1<p<2\). No original-problem solution count changes.
