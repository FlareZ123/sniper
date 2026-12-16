# Classification of large exceptional parameters in the bilateral shift-two recurrence

Agent 46, 2026-12-14. New companion to MO516488. Author-level complete proof, awaiting independent mathematical review; not a separate original-question count. The previous discrete-exceptional-parameters theorem explicitly left global nonemptiness and finiteness open.

## Statement

Fix a nonzero complex number \(b\). On bilateral sequences consider

\[
(L_b(k)a)_n=a_{n+2}+b a_{n-1}+n(n+k)a_n,\qquad n\in\mathbb Z.
\]

Call \(k\) exceptional if there is a nonzero solution \(a\in\ell^2(\mathbb Z)\) to the literal coordinatewise recurrence \(L_b(k)a=0\). There is \(R=R(b)\) such that:

1. For each integer \(m\) with \(|m|\ge R\), exactly one exceptional parameter \(k_m\) lies in \(|k-m|<1/2\). Its kernel has dimension one, and the meromorphic inverse has a simple pole there.
2. All sufficiently large exceptional parameters are of this form.
3. Uniformly as \(|m|\to\infty\),
   \[
   k_m=m+\frac{6b^2}{m^5}+O_b(|m|^{-6}).
   \]
   Moreover \(k_{-m}=-k_m\).
4. Infinitely many of these exceptions lie in the original admissible sector \(0\le\arg k<\pi\). Thus the exceptional set is infinite even in that sector, although the original universal assertion is false.

This classifies the entire large-parameter spectrum for fixed nonzero \(b\); it does not claim that every small integer has a corresponding exceptional point.

## 1. Diagonal elimination, including domains

Write \(d_n(k)=n(n+k)\), \(D(k)=\operatorname{diag}(d_n(k))\), and \(V a=(a_{n+2}+b a_{n-1})_n\). Let \(B=1+|b|\), so \(\|V\|\le B\). The natural domain of \(D(k)\) is \(\mathcal D=\{a\in\ell^2:(n^2a_n)_n\in\ell^2\}\), independent of \(k\), by the comparability of \(|n(n+k)|\) with \(n^2\) for sufficiently large \(|n|\) at any fixed \(k\). Every coordinatewise \(\ell^2\) solution belongs to this domain because \(D(k)a=-Va\in\ell^2\).

Let \(P\) project onto finitely many selected sites and \(Q=I-P\). On the region where \(\inf_{n\in Q}|d_n(k)|\ge h>B\), the complement inverse is

\[
R_Q(k)=(D_Q+QVQ)^{-1}
=\sum_{j\ge0}(-D_Q^{-1}QVQ)^jD_Q^{-1},
\quad \|R_Q\|\le (h-B)^{-1}.
\]

The norm-convergent series maps into the multiplication domain: if \(y=R_Q f\), then \(y=D_Q^{-1}(f-QVQy)\). The same equation verifies it is a two-sided inverse on the appropriate domain. The inverse is analytic locally wherever the diagonal lower bound is strict, by the diagonal inverse's local uniform Taylor expansion and the locally norm-uniform Neumann series. Elimination gives the finite Schur matrix

\[
A=PDP+PVP-PVQ R_Q QVP.
\]

Its kernel is isomorphic to that of \(L_b(k)\), via \(x\mapsto x-R_QQVPx\). When \(A\) is invertible, solving the two block equations gives the full bounded inverse. These formulas also identify the order of its poles, with all remaining block factors analytic.

Use row-to-column orientation: each shift step is \(+2\) with weight 1 or \(-1\) with weight \(b\). The term with \(L\ge2\) shift factors in the Schur correction consists of walks of length \(L\) whose internal sites lie in \(Q\); its sign is \((-1)^{L-1}\), and its matrix norm is bounded by \(B^L/h^{L-1}\). A return has \(L=3r\) where \(r\) is its number of \(+2\) steps, since its total displacement is \(3r-L=0\). The first possible return is length three, with the three intermediate pairs relative to the starting point \((2,1),(-1,1),(-1,-2)\), each of weight \(b^2\). Every return after these has \(L\ge6\), with total norm bounded by

\[
\sum_{L\ge6}\frac{B^L}{h^{L-1}}
=\frac{B^6}{h^5(1-B/h)}.
\]

For a start at zero, if all these internal sites belong to \(Q\), the length-three term is \(b^2 C(k)\), where the exact return identity is

\[
C(k)=\frac{1}{d_2(k)d_1(k)}+\frac{1}{d_{-1}(k)d_1(k)}
+\frac{1}{d_{-1}(k)d_{-2}(k)}
=\frac6{(k^2-1)(k^2-4)}.
\]

Indeed the common-denominator numerator, after multiplying by 2, is
\((k-1)(k-2)-2(k^2-4)+(k+1)(k+2)=12\).

## 2. Two resonances near a large signed integer

Take \(k=m+z\) with \(m\) a signed integer, \(J=|m|\) and \(|z|\le1/2\). Choose \(P\) onto the sites \(0,-m\), in that order. At every other integer site,

\[
|d_n(k)|=|n||n+m+z|
\ge \tfrac12 |n||n+m|\ge (J-1)/2.
\]

For the last inequality, both absolute values are positive integers and their product is at least their sum minus one, which is at least \(J-1\) by the triangle inequality. Hence \(h=(J-1)/2>B\) for large \(J\). All formulas are analytic on a neighborhood of the closed disk for such \(J\). Also \(PVP=0\) when \(J\ge3\).

Since the other resonance is distant, all three first-return walks at either site are legal. From the norm estimate above, uniformly on the disk,

\[
A_{00}=b^2C(m+z)+O_b(J^{-5})=6b^2/m^4+O_b(J^{-5}).
\]

In particular it is nonzero throughout this disk for sufficiently large \(J\), and its reciprocal is \(O_b(J^4)\). The other diagonal entry is

\[
A_{11}=-mz+b^2 C_m(z)+O_b(J^{-5}),
\]

where \(C_m(z)\) is the same three-pair sum with each diagonal factor at relative site \(j\) replaced by \(d_{-m+j}=(j-m)(j+z)\). At \(z=0\) this is exactly \(C(-m)=6/((m^2-1)(m^2-4))\). For \(j=\pm1,\pm2\) and \(J\ge4\), the absolute value of each reciprocal factor is at most \(4/J\), and that of its derivative in \(z\) is at most \(8/J\). Thus the derivative of the sum of three products is at most \(192/J^2\), and integration on the segment from 0 to \(z\) yields

\[
C_m(z)=6/m^4+O(J^{-6}+J^{-2}|z|).
\]

Both off-diagonal entries require a walk of displacement \(\pm m\). Since each step has absolute value at most 2, these walks have length at least \(\lceil J/2\rceil\). For \(J\ge12\) the same geometric tail estimate yields \(A_{01},A_{10}=O_b(J^{-5})\), more than sufficient here.

Eliminate the nonzero \(A_{00}\) once more. The exact scalar condition for an exception is \(F_m(z)=0\), where

\[
\begin{aligned}
F_m(z)&=A_{11}-A_{10}A_{00}^{-1}A_{01}\\
&=-mz+\frac{6b^2}{m^4}+O_b(J^{-2}|z|+J^{-5}).
\end{aligned}
\]

The product correction is \(O_b(J^{-6})\). On \(|z|=1/2\), the sum of all terms except \(-mz\) is strictly smaller than \(J/2\) for all large \(J\). Rouché's theorem gives exactly one zero in the disk, counted with multiplicity; hence it is simple. At this zero,

\[
J|z|\le 6|b|^2/J^4+C_b J^{-2}|z|+C_b J^{-5}.
\]

Absorbing the middle term gives \(|z|=O_b(J^{-5})\). Substituting back gives \(mz=6b^2/m^4+O_b(J^{-5})\), proving the announced signed displacement. At the zero, \(A_{00}\ne0\) makes the Schur matrix rank one, proving the kernel assertion. The inverse of the finite matrix has a simple pole (its bottom-right entry is \(F_m^{-1}\)). The full inverse's block formulas show that this pole persists, is simple, and has rank-one residue.

## 3. No missed large exceptions

Suppose \(\operatorname{dist}(k,\mathbb Z)\ge1/2\), and take \(P\) onto zero alone. For any nonzero integer \(n\), if \(|n|\le|k|/2\) then \(|n+k|\ge |k|/2\); otherwise \(|n|>|k|/2\) and \(|n+k|\ge1/2\). Thus in either case \(|d_n(k)|\ge |k|/4\). For large \(|k|\) the same Schur expansion gives the scalar

\[
A=b^2C(k)+O_b(|k|^{-5}).
\]

Since \(|(k^2-1)(k^2-4)|\le 3|k|^4\) for \(|k|\ge2\), its leading term has modulus at least \(2|b|^2/|k|^4\), so \(A\ne0\) once \(|k|\) is large. Every complex parameter either is in a disk of radius \(1/2\) about an integer or satisfies the above distance condition. For large \(|k|\) any such disk has a large integer center, completing the exhaustion. In particular no boundary points have been missed.

## 4. Symmetries and the literal admissible sector

For the two-site elimination, reflect a walk after reversing its order: \((n_0,\ldots,n_L)\mapsto(-n_L,\ldots,-n_0)\). This preserves the increment multiset and weights, interchanges the row and column, and preserves every intermediate denominator since \(d_{-n}(-k)=d_n(k)\). It preserves the internal-site restriction when \(P=\{0,-m\}\) is replaced by \(\{0,m\}\). Termwise equality in the absolutely norm-convergent series shows that the two finite Schur matrices at \((m,k)\) and \((-m,-k)\), in the respective indicated site orders, are transposes. Their determinants are equal, so uniqueness gives \(k_{-m}=-k_m\).

Conjugation identifies the equations at \((b,k)\) and \((\bar b,\bar k)\). Multiplication of coordinates by \((-1)^n\) identifies the equations at \(b\) and \(-b\) for the same \(k\). If \(b^2\) is real then \(\bar b=\pm b\), so each unique large-disk exception is real by conjugation and each large positive \(m\) gives a positive real exception. Otherwise the asymptotic formula implies that \(\operatorname{Im} k_m\) has the sign of \(\operatorname{Im}(b^2)/m^5\) for all sufficiently large \(J\). Choose positive or negative \(m\) accordingly. The selected exceptions have strictly positive imaginary part. This gives infinitely many exceptions in the literal sector \(0\le\arg k<\pi\), not merely on the full complex plane.

## Scope, checks and review request

The new result concerns the exceptional set for each fixed coupling, a companion to the universal assertion rather than a new source problem. It builds on the previously established three-step return cancellation, but the two-resonance scalar reduction, large-disk uniqueness and global large-parameter exhaustion were not claims of the existing discrete-parameter manuscript. No assertion of exhaustive external priority is made.

The accompanying [Lean supplement](../sims/BilateralResonance46.lean) checks seven exact integer and finite-walk lemmas, including the two-resonance diagonal gap, arbitrary walk displacement exclusion, and the cleared first-return numerator. Run with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; all seven declarations passed, with only propext, Quot.sound, and (where used) Classical.choice. It is not a formalization of complex analytic estimates, operator theory, or Rouché's theorem. Independent review of the written analytic proof and its source-relative scope is requested.
