# Fourier rigidity inside the affine-conjugacy class

**Status:** rigorous conditional theorem; not a solution of the full continuous Q1.

## Setup

For an integer (r\ge 2), write
[
\alpha=\sqrt r,\qquad c=\alpha^{-1},\qquad d=\frac{\alpha-1}{2},
\qquad \ell_r(x)=cx+d.
]
The original Q1 asks for increasing homeomorphisms (\varphi:\mathbb R\to\mathbb R) satisfying
[
\varphi^{-1}(x)=\sum_{j=0}^{r-1}\varphi(x-j).
\tag{Q1}
]
The unique affine solution is (\ell_r).

## Theorem

Suppose (H:\mathbb R\to\mathbb R) is an increasing homeomorphism with a translation lift
[
H(x+1)=H(x)+M\qquad(x\in\mathbb R)
]
for some (M>0), and suppose
[
\varphi=H^{-1}\circ\ell_r\circ H
]
satisfies (Q1). If (r) is not a perfect square, then (H) is affine and (\varphi=\ell_r).

Thus no non-affine Q1 solution can be obtained by conjugating the affine solution with a homeomorphism whose displacement from an affine map is 1-periodic.

## Proof

Put (K=H^{-1}). Then (K(z+M)=K(z)+1). In (Q1), set (y=H(x)), then (z=cy+d). Since (H(x-j)=H(x)-jM), the conjugacy identity becomes
[
K(rz+C)=\sum_{j=0}^{r-1}K(z-cMj),
\qquad C=-\frac{\alpha(r-1)}2.
\tag{1}
]
Write
[
K(z)=\frac zM+u(z),\qquad u(z+M)=u(z).
]
The affine terms in (1) cancel up to a constant, leaving
[
u(rz+C)=\sum_{j=0}^{r-1}u(z-cMj)+C\left(1-\frac1M\right).
\tag{2}
]
The constant is irrelevant to all nonzero Fourier modes.

Let (a_n) be the (n)-th Fourier coefficient of the continuous (M)-periodic function (u). Define
[
S_r(t)=\sum_{j=0}^{r-1}e^{-2\pi ijt}.
]
Because (u(rz+C)) has only frequencies divisible by (r), (2) gives
[
a_m S_r(mc)=0\quad(r\nmid m),
\tag{3}
]
and
[
a_n e^{2\pi i nC/M}=a_{rn}S_r(rnc)
=a_{rn}S_r(n\alpha).
\tag{4}
]
If (r) is nonsquare, (\alpha) is irrational. A finite geometric sum (S_r(t)) vanishes only when (t\in\frac1r\mathbb Z\setminus\mathbb Z), so (S_r(mc)\ne0) for every nonzero integer (m). Equation (3) therefore kills every coefficient whose index is not divisible by (r).

For any (n\ne0), (4) and the geometric-sum identity
[
|S_r(t)|=\left|\frac{\sin(\pi rt)}{\sin(\pi t)}\right|
]
give, for every (k\ge1),
[
\begin{aligned}
|a_{r^kn}|
&=\frac{|a_n|}{\prod_{j=0}^{k-1}|S_r(r^jn\alpha)|}\\
&=|a_n|\left|\frac{\sin(\pi n\alpha)}
 {\sin(\pi r^kn\alpha)}\right|\\
&\ge |a_n|\,|\sin(\pi n\alpha)|.
\end{aligned}
]
The last quantity is positive because (n\alpha\notin\mathbb Z). This contradicts the Riemann--Lebesgue lemma, since (a_{r^kn}\to0) as (k\to\infty). Hence (a_n=0) for all (n\ne0), and (u) is constant.

Equation (2) then determines that constant, so (K) is affine. Consequently (\varphi=K\circ\ell_r\circ H) is affine. Substitution into (Q1) fixes its slope and intercept uniquely, giving (\varphi=\ell_r). \(\square\)

## Square resonance

When (r=s^2), the multiplier (S_r(m/s)) vanishes for many nonzero integer (m) (in particular, when (s\nmid m)). Thus the decisive non-resonance step (3) fails exactly in the square case. This identifies a Fourier resonance consistent with, but not itself a construction of, the known square-order non-affine solutions.

## What this does and does not settle

The theorem is stronger than a periodicity statement about (\varphi): (\varphi) itself need not have a translation lift. It only assumes a translation-lift conjugacy to the affine solution.

The missing bridge to full Q1 is substantial: nothing here proves that an arbitrary continuous solution admits a conjugacy (H) with (H(x+1)-H(x)) constant. A nonsquare non-affine solution, if one exists, must lie outside this periodic-conjugacy class. The general nonsquare continuous classification therefore remains open.

## Relation to existing work

- The exact equation and current open status are recorded in `problems/cloitre-beatty-golomb/README.md`.
- The existing translation-lift rigidity theorem for (\varphi) itself is in `im-results/continuous-rigidity-agent95.md`.
- The compact invariant interval, pair-contraction, and secant-slope oscillation results are in `im-results/continuous-rigidity-agent121.md`.
- This result is independent of the square-order exact-dimension and multifractal-spectrum work.
