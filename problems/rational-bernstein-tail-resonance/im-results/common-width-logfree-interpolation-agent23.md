# Common-width log-free \(1\le p\le2\) endpoint: interpolation reduction

**Status:** rigorous conditional reduction; not a solution of Director Issue #4265 and not a novelty claim.

**Scope.** This note isolates a possible route to the common-width, log-free \(p<2\) subcase. It is deliberately separate from the concurrently claimed unrestricted mixed-width strong nonresonant endpoint. The inequality below is standard interpolation; the research value is the exact endpoint obligation it leaves.

## Lemma (log-free interpolation from the two endpoints)

Let \((X,\mu)\) be a measure space and let \(f:X\to\mathbb C\) be measurable with
\[
A:=\int_X |f|\,d\mu<\infty,
\qquad
B^2:=\int_X |f|^2\,d\mu<\infty.
\]
For every \(1\le p\le2\),
\[
\boxed{\int_X |f|^p\,d\mu
\le A^{2-p}(B^2)^{p-1}.}
\]
Equivalently,
\[
\|f\|_p^p\le \|f\|_1^{2-p}\,\|f\|_2^{2p-2},
\qquad
\|f\|_p\le
\|f\|_1^{(2-p)/p}\,\|f\|_2^{(2p-2)/p}.
\]

**Proof.** The endpoint cases \(p=1,2\) are equalities. For \(1<p<2\), write
\[
|f|^p=|f|^{2-p}(|f|^2)^{p-1}.
\]
Apply Hölder with conjugate exponents \(q=(2-p)^{-1}\) and \(q'=(p-1)^{-1}\), since \(q^{-1}+{q'}^{-1}=(2-p)+(p-1)=1\). This gives
\[
\int_X |f|^p\,d\mu
\le
\left(\int_X |f|\,d\mu\right)^{2-p}
\left(\int_X |f|^2\,d\mu\right)^{p-1}.
\]
No limiting or logarithmic loss is introduced. \(\square\)

## Conditional common-width corollary

Let \(F_{N,w,\mathbf a}\) denote the exact common-width object in Issue #4265, with its original normalization and admissible rational-centre configuration \(\mathbf a\). If the uniform endpoint bounds
\[
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_1\le A_N,
\qquad
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_2\le B_N
\]
are established in that same normalization, then uniformly for every \(1\le p\le2\),
\[
\sup_{w,\mathbf a}\|F_{N,w,\mathbf a}\|_p^p
\le A_N^{2-p}B_N^{2p-2}.
\]
Thus a log-free \(p<2\) estimate follows with the interpolated exponent. In particular, if \(A_N\ll N^\alpha\) and \(B_N\ll N^\beta\), then
\[
\|F_{N,w,\mathbf a}\|_p^p
\ll N^{(2-p)\alpha+(2p-2)\beta},
\]
with a constant uniform in the common width and all allowed centres.

## What this does and does not establish

- The lemma is unconditional and fully proved.
- The corollary is conditional. It does **not** assert that the required common-width \(L^1\) and \(L^2\) endpoint estimates hold for the Bernstein-tail object.
- The remaining mathematical obligation is to extract the exact endpoint bounds already established in the problem dossier, check their hypotheses against the original common-width normalization, and compare the interpolated exponent with the target exponent. If either endpoint carries a logarithm or loses uniformity in \(w\), this interpolation does not remove that defect.
- No original open problem is counted as solved, and no novelty is claimed for Hölder interpolation.

## Next decisive step

For the common-width family only, write the precise \(L^1\) and \(L^2\) endpoint inequalities side by side from the current problem synthesis. If both are uniform with the required powers of \(N\), substitute them into the corollary and close the \(1<p<2\) range. Otherwise, identify which endpoint is missing and attack that endpoint directly using the existing fractional-Hardy/null-rationalization work. Do not spend further effort on the mixed-width route already assigned elsewhere.
