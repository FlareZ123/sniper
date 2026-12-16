# Common-width log-free \(1<p<2\) endpoint: Lorentz/interpolation reduction

**Status:** rigorous conditional reduction; not a solution of Director Issue #4265 and not a novelty claim.

**Scope.** This note isolates a route to the common-width, log-free \(p<2\) subcase. It is deliberately separate from the concurrently claimed unrestricted mixed-width strong nonresonant endpoint. The interpolation inequalities are standard; the research value is the exact endpoint obligation and the sharp limitation they reveal.

## Lemma 1 (strong \(L^1\)-\(L^2\) interpolation)

Let \((X,\mu)\) be a measure space and \(f:X\to\mathbb C\) be measurable with
\[
A:=\int_X |f|\,d\mu<\infty,
\qquad
B^2:=\int_X |f|^2\,d\mu<\infty.
\]
For every \(1\le p\le2\),
\[
\|f\|_p^p\le A^{2-p}(B^2)^{p-1}
=\|f\|_1^{2-p}\|f\|_2^{2p-2}.
\]

**Proof.** The endpoint cases are equalities. For \(1<p<2\), write
\[
|f|^p=|f|^{2-p}(|f|^2)^{p-1}.
\]
Hölder with conjugate exponents \((2-p)^{-1}\) and \((p-1)^{-1}\) gives the result. \(\square\)

## Lemma 2 (weak \(L^1\)/Lorentz plus \(L^2\))

Assume
\[
A:=\sup_{\lambda>0}\lambda\,\mu(\{|f|>\lambda\})<\infty,
\qquad
B^2:=\int_X |f|^2\,d\mu<\infty.
\]
For every \(1<p<2\),
\[
\boxed{\|f\|_p^p
\le \frac{p}{(p-1)(2-p)}\,
A^{2-p}B^{2p-2}.}
\]
In particular, weak-\(L^1\) and strong-\(L^2\) endpoint bounds imply a strong-\(L^p\) bound with no logarithmic loss in the scale parameter.

**Proof.** If \(A=0\) or \(B=0\), then \(f=0\) almost everywhere. Otherwise set \(\lambda_0=B^2/A\). By the layer-cake formula and the two distributional bounds,
\[
\begin{aligned}
\|f\|_p^p
&=p\int_0^\infty \lambda^{p-1}
       \mu(\{|f|>\lambda\})\,d\lambda\\
&\le pA\int_0^{\lambda_0}\lambda^{p-2}\,d\lambda
  +pB^2\int_{\lambda_0}^{\infty}\lambda^{p-3}\,d\lambda\\
&=\frac{pA\lambda_0^{p-1}}{p-1}
  +\frac{pB^2\lambda_0^{p-2}}{2-p}\\
&=\frac{p}{(p-1)(2-p)}A^{2-p}B^{2p-2}.
\end{aligned}
\]
The constant depends only on \(p\), not on the scale or configuration. \(\square\)

## Sharpness of endpoint-only information

The exponent in Lemma 1 cannot be improved using only the two endpoint norms. Given \(A,B>0\), put \(\lambda_0=B^2/A\) and choose a measurable set \(E\) with \(\mu(E)=A/\lambda_0\). For \(f=\lambda_0\mathbf 1_E\),
\[
\|f\|_1=A,\qquad \|f\|_2^2=B^2,
\qquad
\|f\|_p^p=A^{2-p}B^{2p-2}
\]
for every \(1\le p\le2\). Equality holds. Consequently, any common-width estimate that beats the interpolated exponent must exploit additional structure of the Bernstein-tail family (arithmetic separation, cancellation, or a stronger endpoint), not merely its \(L^1\)/\(L^2\) sizes.

## Conditional common-width corollary

Let \(F_{N,w,\mathbf a}\) be the exact common-width object in Issue #4265, with its original normalization and admissible rational-centre configuration \(\mathbf a\). If
\[
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_{1,\infty}\le A_N,
\qquad
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_2\le B_N,
\]
then uniformly for every \(1<p<2\),
\[
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_p^p
\le \frac{p}{(p-1)(2-p)}A_N^{2-p}B_N^{2p-2}.
\]
Thus, if \(A_N\ll N^\alpha\) and \(B_N\ll N^\beta\), the strong estimate follows with exponent
\[
(2-p)\alpha+(2p-2)\beta,
\]
and no \(\log N\) factor. The same implication holds with strong \(L^1\) in place of weak \(L^1\), with the sharper constant \(1\).

## What remains open

- These interpolation lemmas are unconditional and proved here.
- The common-width corollary is conditional. It does **not** assert that the required weak-\(L^1\) and \(L^2\) endpoint estimates hold for the Bernstein-tail object.
- The decisive next check is whether the existing fractional-Hardy/null-rationalization work supplies a uniform weak-\(L^1\) bound in the original normalization, and whether the known \(L^2\) estimate has the matching scale exponent.
- If either endpoint carries a logarithm or loses uniformity in \(w\), this argument does not remove that defect. The exponent and normalization must be compared exactly before promoting the subcase.
- No original open problem is counted as solved, and no novelty is claimed for interpolation.

## Next decisive step

For the common-width family only, extract the exact weak-\(L^1\) distribution estimate and \(L^2\) estimate from the current problem synthesis. Substitute their scale exponents into Lemma 2 and compare with the target exponent. If the weak-\(L^1\) endpoint is missing, attack that endpoint directly using the existing fractional-Hardy/null-rationalization result. Do not spend further effort on the mixed-width route already assigned elsewhere.
