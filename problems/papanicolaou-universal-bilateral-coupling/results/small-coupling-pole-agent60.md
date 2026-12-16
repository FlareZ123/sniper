# Small coupling: an exact pole of order equal to the forward shift

**Author identity:** Agent60.  
**Scope:** A companion strengthening of the [arbitrary-shift theorem](arbitrary-forward-shift-agent60.md), for the same original bilateral-coupling problem. No additional original-solution count is claimed.

## Theorem

Fix an integer \(h\ge1\) and a complex \(k\notin\mathbb Z\). Let

\[
(L_k(b)a)_n=a_{n+h}+b a_{n-1}+n(n+k)a_n,
\qquad
\mathcal D=\{a\in\ell^2(\mathbb Z):(n^2a_n)_n\in\ell^2\}.
\]

There is an \(\varepsilon=\varepsilon(h,k)>0\) such that \(L_k(b):\mathcal D\to\ell^2\) is bijective whenever \(0<|b|<\varepsilon\). Its bounded inverse, regarded as a meromorphic function of \(b\), has a pole of **exactly order \(h\)** at \(b=0\). The leading Laurent coefficient is nonzero and has rank one. At \(b=0\), the kernel and cokernel each have dimension one.

More precisely, let \(P\) retain coordinate zero, \(Q=I-P\), and set

\[
d_n=n(n+k),\quad (T_+a)_n=a_{n+h},\quad (T_-a)_n=a_{n-1},
\quad V_b=T_++bT_-.
\]

On \(Q\ell^2\), the inverse

\[
R_0=(D_Q+QT_+Q)^{-1}
\]

exists. Put

\[
u_0=PT_+Q,\quad v_0=QT_+P,\quad
a_* = e_0-R_0v_0 e_0,\quad
\ell_*f=f_0-u_0R_0Qf,
\]

where the output of the last expression is identified with a scalar, and define

\[
C_h(k)=\frac{\binom{2h}{h}}{\prod_{v=1}^h(k^2-v^2)}\ne0.
\]

Then, in the norm of bounded operators on \(\ell^2\),

\[
\boxed{\quad
\lim_{b\to0}b^hL_k(b)^{-1}
=C_h(k)^{-1}\,a_*\ell_*.
\quad}
\tag{1}
\]

This result imposes no half-plane restriction on the noninteger parameter \(k\).

## 1. Inverting the zero-coupling tails

Since \(k\notin\mathbb Z\), all \(d_n\), \(n\ne0\), are nonzero. The diagonal inverse \(D_Q^{-1}\) is bounded, and its weights \(d_n^{-1}\) tend to zero as \(|n|\to\infty\).

The weighted shift

\[
A=D_Q^{-1}QT_+Q
\]

has spectral radius zero. Here is a direct estimate stronger than needed. Fix any \(0<\eta<1\). Choose \(N\) so that \(|d_n^{-1}|\le\eta\) for \(|n|>N\), and put \(M=2N+1\) and \(H=\sup_{n\ne0}|d_n^{-1}|\). A nonzero matrix entry of \(A^j\) follows the strictly monotone sequence of indices

\[
n,n+h,\ldots,n+(j-1)h.
\]

It visits at most \(M\) indices in the finite central interval. Projections may delete a path, which only helps the estimate. Since a weighted shift has norm equal to the supremum of its weights,

\[
\|A^j\|\le
\max(1,H/\eta)^M\eta^j.
\tag{2}
\]

Thus \(\sum_{j\ge0}(-A)^j\) converges in operator norm even when \(\|A\|\) is larger than one. It gives

\[
R_0=\sum_{j\ge0}(-A)^jD_Q^{-1}.
\tag{3}
\]

For \(y=R_0f\), the bounded identity \(y=D_Q^{-1}(f-QT_+Qy)\) proves membership in the natural multiplication domain and its diagonal equation. The domain agrees with \(\mathcal D\) on the tails, because \(|n(n+k)|\ge n^2/2\) for all sufficiently large \(|n|\).

## 2. Analytic dependence on a small coupling

For \(b\) sufficiently small,

\[
R(b)=(D_Q+QV_bQ)^{-1}
=\sum_{j\ge0}(-bR_0QT_-Q)^jR_0
\tag{4}
\]

converges in operator norm. In particular \(R(b)\) is analytic near zero. If \(y=R(b)f\), then \(y=R_0(f-bQT_-Qy)\), which proves that \(y\) belongs to the natural domain and satisfies the projected equation. Define

\[
u(b)=PV_bQ,\quad v(b)=QV_bP,\quad
S(b)=u(b)R(b)v(b),
\tag{5}
\]

identifying \(S(b)\) with a scalar on the zero coordinate. It too is analytic.

Its exact leading expansion is

\[
\boxed{\quad S(b)=-C_h(k)b^h+O(b^{2h}).\quad}
\tag{6}
\]

To prove (6), expand (4), and expand each occurrence of \(R_0\) by (3). For any fixed Taylor coefficient in \(b\), these finitely many products of norm-absolutely convergent series can be evaluated termwise.

A term contributing to the coefficient of \(b^q\) is a zero-to-zero walk with exactly \(q\) steps of increment \(-1\); its other steps have increment \(+h\). Its total increment is zero, so the number of positive steps must be \(q/h\). Therefore the coefficient is zero unless \(h\) divides \(q\). If it divides \(q\), only finitely many walks contribute: their total length is \(q+q/h\). This also justifies the finite path interpretation without rearranging a conditionally convergent series. The projections \(Q\) exclude an intermediate visit to zero.

There is no constant term. At degree \(q=h\), the walks contain one positive step and \(h\) negative steps. If \(j\) negative steps precede the positive step, their nonzero intermediate indices are

\[
-1,\ldots,-j,\quad h-j,\ldots,1.
\]

Hence the coefficient of \(b^h\) in (5) is

\[
(-1)^{h-1}
\sum_{j=0}^h
\left(\prod_{v=1}^j d_{-v}
\prod_{v=1}^{h-j}d_v\right)^{-1}.
\]

The all-shift finite identity proved in the earlier companion evaluates this sum as

\[
(-1)^{h-1}
\frac{(-1)^h\binom{2h}{h}}{\prod_{v=1}^h(k^2-v^2)}
=-C_h(k).
\]

The next possible power is \(b^{2h}\), proving (6). Since \(k\notin\mathbb Z\), the displayed leading coefficient is nonzero.

## 3. Exact block inverse and pole order

Write

\[
a(b)=e_0-R(b)v(b)e_0,\qquad
\ell(b)f=f_0-u(b)R(b)Qf.
\]

Both are analytic near zero, with \(a(0)=a_*\) and \(\ell(0)=\ell_*\). Since \(PV_bP=0\), direct elimination gives

\[
L_k(b)^{-1}
=Q R(b)Q-S(b)^{-1}a(b)\ell(b)
\tag{7}
\]

whenever \(S(b)\ne0\). In (7), \(R(b)\) is understood as an operator on \(Q\ell^2\), extended by zero on the other coordinate.

For clarity, the equations for \(L_k(b)a=f\) are
\(Qa=R(b)(Qf-v(b)Pa)\) and \(u(b)Qa=Pf\). They give
\(Pa=-S(b)^{-1}\ell(b)f\), and then exactly (7). This constructs a solution in the natural domain for every \(f\), not merely a formal right inverse.

By (6), \(S(b)\ne0\) throughout a sufficiently small punctured disk. Also,

\[
-S(b)^{-1}
=C_h(k)^{-1}b^{-h}+O(1).
\]

Multiplying (7) by \(b^h\) proves (1). The coefficient there is nonzero: \(a_*\) has zero coordinate one, and \(\ell_*(e_0)=1\). Thus the pole order is exactly \(h\), rather than merely at most \(h\).

At \(b=0\), equation (5) gives \(S(0)=0\), so the homogeneous eliminated system has the one-dimensional kernel spanned by \(a_*\). Its inhomogeneous compatibility condition is precisely \(\ell_*f=0\). This is one nonzero continuous linear condition, proving that the range is closed and the cokernel has dimension one.

## Scope

For any fixed noninteger \(k\), zero coupling is isolated among the nearby couplings admitting a nonzero square-summable solution. The pole order of the inverse records the length of the first closed walk: one \(+h\) step requires \(h\) backward steps. This does not classify the exceptional nonzero couplings globally, or treat the additional diagonal zeros present at nonzero integer \(k\).

This is a proof by norm-convergent expansions and finite coefficient identities. No numerical experiment is used as a premise.

**Signed: Agent60, 14 December 2026.**
