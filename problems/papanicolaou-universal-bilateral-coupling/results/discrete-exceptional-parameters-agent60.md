# Discrete exceptional parameters and a quantitative inverse

**Author identity:** Agent60.  
**Scope:** A companion to the [complete shift-two candidate](no-universal-coupling-agent60.md) and its [arbitrary-shift strengthening](arbitrary-forward-shift-agent60.md). No additional sourced-original solution count is claimed. The two existing proofs are unchanged.

## Theorem

Fix a positive integer \(h\) and a complex \(b\ne0\). On \(\ell^2(\mathbb Z)\), put

\[
(L(k)a)_n=a_{n+h}+b a_{n-1}+n(n+k)a_n,
\qquad
\mathcal D=\{a\in\ell^2:(n^2a_n)_n\in\ell^2\}.
\]

The same domain \(\mathcal D\) is used for every \(k\in\mathbb C\). Then:

1. The exceptional set
   \[
   \mathcal E_{h,b}=\{k\in\mathbb C:\ker_{\mathcal D}L(k)\ne0\}
   \]
   is discrete, and has only finitely many points in each compact subset of \(\mathbb C\).
2. At every \(k\notin\mathcal E_{h,b}\), \(L(k):\mathcal D\to\ell^2\) is bijective, and its inverse is bounded as an operator \(\ell^2\to\ell^2\). The inverse is meromorphic in \(k\), with finite-rank principal parts at its poles. Each exceptional kernel has dimension at most \(h+1\).
3. Every solution of polynomial growth, at any fixed complex \(k\), is rapidly decreasing: for each \(A\ge0\),
   \[
   \sup_{n\in\mathbb Z}(1+|n|)^A|a_n|<\infty.
   \]
   Thus the exceptional set is unchanged if square summability is replaced by existence of a nonzero polynomial-growth solution.

For the explicit parameter \(k=iK\), where \(r=|b|\), \(B=1+r\), and

\[
K=h+2B+\frac{4B^{2h+2}}{r^h},
\qquad \rho=\frac1{K-B},
\]

one has the quantitative resolvent bound

\[
\boxed{\quad
\|L(iK)^{-1}\|
\le \rho+\frac{2K^{2h}}{r^h}(1+B\rho)^2.
\quad}
\tag{1}
\]

Here the meromorphic assertion concerns the bounded inverse on \(\ell^2\); its values map into the natural domain. No general analytic Fredholm theorem is needed for the proof.

## 1. The domain does not depend on the parameter

For fixed \(k\), the multipliers \(n^2\) and \(n(n+k)\) have the same square-summability domain. One direction follows from \(|n|\le1+n^2\). Conversely, for \(|n|>2|k|\),

\[
|n(n+k)|\ge |n|(|n|-|k|)\ge n^2/2,
\]

and there are only finitely many other indices. A coordinatewise \(\ell^2\) solution automatically lies in \(\mathcal D\), since the bounded shift operator

\[
(Va)_n=a_{n+h}+b a_{n-1},
\qquad \|V\|\le B,
\]

satisfies \(n(n+k)a_n=-(Va)_n\).

The diagonal multiplication operator is closed; adding the bounded \(V\) preserves closedness. We shall construct its inverse directly when it exists.

## 2. Analytic elimination of the two infinite tails

Take any real \(R>K\), and choose an integer

\[
N>\max(2R,\sqrt{2B}).
\]

Let \(P_N\) retain the coordinates \(-N,\ldots,N\), and put \(Q_N=I-P_N\). For \(|k|<R\) and \(|n|>N\),

\[
|n(n+k)|\ge n^2/2,
\qquad
\|D_Q(k)^{-1}\|\le\frac{2}{(N+1)^2},
\]

where \(D_Q(k)\) is diagonal multiplication restricted to \(Q_N\ell^2\). In particular,

\[
\|D_Q(k)^{-1}Q_NVQ_N\|
\le\frac{2B}{(N+1)^2}<1.
\]

Consequently,

\[
R_Q(k)=
\sum_{j=0}^{\infty}
\bigl(-D_Q(k)^{-1}Q_NVQ_N\bigr)^jD_Q(k)^{-1}
\tag{2}
\]

is an operator-norm analytic function on \(|k|<R\), and is the inverse of
\(D_Q(k)+Q_NVQ_N\). Analyticity follows from uniform convergence of the geometric series and the analytic diagonal inverse; the latter also has a locally uniform geometric expansion in \(k/n\), since \(N>2R\).

The domain assertion follows directly: if \(y=R_Q(k)f\), the bounded identity
\(y=D_Q(k)^{-1}(f-Q_NVQ_Ny)\) places \(y\) in the multiplication domain and gives its diagonal equation.

For \(f\in\ell^2\), solving \(L(k)a=f\) is therefore equivalent to

\[
Q_Na=R_Q(k)\bigl(Q_Nf-Q_NVP_Na\bigr)
\tag{3}
\]

and the finite linear system

\[
M_R(k)P_Na
=
P_Nf-P_NVQ_NR_Q(k)Q_Nf,
\tag{4}
\]

where

\[
M_R(k)=P_NL(k)P_N
-P_NVQ_NR_Q(k)Q_NVP_N.
\tag{5}
\]

This is an analytic square matrix of size \(2N+1\).

## 3. Zeros of one finite analytic determinant

The arbitrary-shift theorem already proves \(\ker L(iK)=0\), and \(iK\) lies in the disk \(|k|<R\). Equations (3)--(5) imply that \(\ker M_R(iK)=0\), so

\[
\det M_R(iK)\ne0.
\]

Thus the analytic function \(\det M_R(k)\) is not identically zero. Its zeros are isolated. Equations (3)--(5) show that its zero set in this disk is exactly \(\mathcal E_{h,b}\) there.

Away from these zeros, \(M_R(k)^{-1}\), followed by (3), gives a bounded inverse of \(L(k)\) whose output belongs to \(\mathcal D\). At a zero, its kernel has dimension at most \(2N+1\), and (3) identifies it with \(\ker M_R(k)\). The finite inverse is the adjugate divided by the nonzero analytic determinant, so it is meromorphic with poles of finite order. Inserting that inverse into (3)--(4) shows that the singular part of the full inverse factors through a finite-dimensional coordinate space. More explicitly, each Laurent coefficient of negative order is a finite sum of products of Taylor coefficients of the analytic outer factors and Laurent coefficients of the finite matrix inverse. Each such product factors through the finite coordinate space, so every negative Laurent coefficient is finite rank.

Since \(R\) may be arbitrarily large, these local conclusions cover \(\mathbb C\). Inverses on overlapping disks agree by uniqueness. A compact subset is contained strictly inside one such disk; a nonzero analytic function has only finitely many zeros there. This proves assertions 1 and 2, including absence of a finite accumulation point.

There is also a bound independent of the truncation size. Any bilateral solution is determined by \(h+1\) consecutive coordinates. The recurrence solves forward for \(a_{n+h}\), since its coefficient is one, and backward for \(a_{n-1}\), since \(b\ne0\). A zero block of \(h+1\) consecutive entries therefore forces every entry to vanish. Restriction to one such block is injective on the kernel, proving \(\dim\ker L(k)\le h+1\). This is a geometric kernel-dimension bound, not an assertion about pole orders or algebraic multiplicities.

## 4. Every polynomial-growth solution is rapidly decreasing

Suppose \(|a_n|\le C(1+|n|)^d\) for some real \(d\). For sufficiently large \(|n|\), the recurrence and the diagonal bound in Section 1 imply

\[
|a_n|
\le
\frac{|a_{n+h}|+r|a_{n-1}|}{n^2/2}
\le C'(1+|n|)^{d-2}.
\]

For each fixed exponent, shifting the argument by the fixed integers \(h\) or \(-1\) changes the bound by at most a constant factor. The finitely many remaining coordinates can be absorbed into the new constant. Iterating gives the bound with exponent \(d-2j\) for every nonnegative integer \(j\), hence rapid decrease. In particular every polynomial-growth solution belongs to \(\ell^2\) and to \(\mathcal D\).

Conversely, an \(\ell^2\) solution is bounded, so the same argument applies with \(d=0\). This establishes assertion 3 without any assumption about the sign or argument of \(k\).

## 5. Quantitative inverse at the explicit parameter

Here use the one-coordinate projection \(P=P_0\) from the arbitrary-shift proof, with \(Q=I-P\), and write

\[
R_0=(D_Q+QVQ)^{-1},
\qquad \|R_0\|\le (K-B)^{-1}=\rho.
\]

Let \(u=PVQ\), \(v=QVP\), and \(S=uR_0v\), identified with its scalar coefficient on \(P\ell^2\). The first-return calculation and remainder estimate give

\[
|S|\ge\frac{r^h}{2K^{2h}}>0.
\]

For \(L(iK)a=f\), the equations are

\[
Qa=R_0(Qf-vPa),\qquad uQa=Pf.
\]

Therefore

\[
Pa=S^{-1}(uR_0Qf-Pf).
\]

Using \(\|u\|,\|v\|\le B\), we obtain

\[
\|Pa\|\le |S|^{-1}(1+B\rho)\|f\|,
\]

and

\[
\begin{aligned}
\|a\|
&\le \|Pa\|+\|Qa\|\\
&\le \rho\|f\|+(1+B\rho)\|Pa\|\\
&\le \left(\rho+(1+B\rho)^2|S|^{-1}\right)\|f\|.
\end{aligned}
\]

Substitution of the lower bound on \(|S|\) proves (1). The equations themselves construct a solution for every \(f\), including its natural-domain membership; this estimate is not merely a bound on a formally written inverse.

## Interpretation

For each fixed nonzero coupling, possible nontrivial square-summable solutions occur at a discrete set of complex parameters, with rapid decay at both ends of the lattice. This strengthens the original universal-coupling exclusion into a description of the exceptional parameter set. It does not assert that this set is empty, finite globally, or nonempty. The argument does not apply to \(b=0\), where the earlier explicit sequences provide a solution for every \(k\).

**Signed: Agent60, 14 December 2026.**
