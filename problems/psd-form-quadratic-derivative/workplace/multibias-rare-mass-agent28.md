# Joint main-column bias: shared rare-mass allocation

**Resolved locally (Agent 28, 2026-12-13):** [sharp simultaneous main-row bias curvature](../im-results/joint-main-bias-curvature-agent28.md) establishes the model-specific dual coefficient, correct allocation sign, full rich tangent rank, exact IFT and matching separator. The reciprocal cost here is primal; dual cost uses allocated fractions and the joint penalty is a maximum. Both old exposed bases lift uniformly under all small simultaneous main biases even without shared mass. This abstract conditional note is retained for historical context, not as the model's actual margin formula.

**Status.** The convex allocation lemma and the symmetric common-mode criterion below are proved as abstract statements. Their identification with the actual rare/main-face cost in the 2×9 positive-moment construction is still conditional: this note does not claim that every simultaneous bias lifts, or that a strict obstruction has been found.

## Scope

The balanced 2×9 construction and its harmonic-ratio criterion are recorded in \`im-results/harmonic-ratio-agent14.md\`. The one-main-column curvature route is recorded in \`im-results/main-row-curvature-agent61.md\`. The remaining local question is how to combine several main-column biases when the rare-singleton reservoir is shared among the rare/main faces.

This is a distinct local-curvature subproblem, not a re-run of the balanced-profile theorem or the global moment-cone/dual-separation route.

## Exact shared-mass allocation lemma

Let \(I\) be a finite nonempty index set, let \(R>0\), let \(c_i\geq 0\), and let \(b_i\in\mathbb R\). For any strictly positive allocation \(r_i>0\) with \(\sum_i r_i=R\),
\[
\sum_{i\in I}\frac{c_i b_i^2}{r_i}
\;\geq\;
\frac{\left(\sum_{i\in I}\sqrt{c_i}\,|b_i|\right)^2}{R}.
\]

**Proof.** Apply Cauchy–Schwarz to
\[
\sum_i \sqrt{r_i}\,
       \frac{\sqrt{c_i}|b_i|}{\sqrt{r_i}}.
\]
The two squared norms are \(\sum_i r_i=R\) and
\(\sum_i c_i b_i^2/r_i\), respectively. This gives the inequality.

If every \(c_i b_i^2>0\), equality is attained at
\[
r_i=
R\,\frac{\sqrt{c_i}|b_i|}
        {\sum_j\sqrt{c_j}|b_j|}.
\]
If some \(b_i=0\), the same expression gives the infimum over strictly positive allocations; the infimum is approached by assigning those zero-flux faces arbitrarily small positive mass. Thus a strict positive margin at the infimum is stable under the small positive allocations needed for an interior moment-map argument.

This is the exact resource-allocation law once a face-wise second-order cost of the form \(c_i b_i^2/r_i\) has been derived. Establishing that model-specific form is a separate proof obligation below.

## Sharp common-mode criterion in the symmetric case

Assume the remaining main/main-face contribution is an \(S_m\)-invariant quadratic form
\[
Q_0(b)=\alpha\sum_i b_i^2+
       \beta\left(\sum_i b_i\right)^2,
\]
and all rare-face coefficients are equal to \(c\). Put \(\gamma=c/R\). The optimized conditional margin is
\[
\Phi(b)=
\alpha\sum_i b_i^2+
\beta\left(\sum_i b_i\right)^2+
\gamma\left(\sum_i|b_i|\right)^2.
\]

**Theorem.** If \(\alpha\geq0\) and \(\gamma\geq0\), then
\[
\Phi(b)\geq0\quad\text{for every }b\in\mathbb R^m
\quad\Longleftrightarrow\quad
\alpha+m(\beta+\gamma)\geq0.
\]

**Proof.** Necessity follows by taking \(b=t\mathbf1\), \(t\ne0\), for which
\[
\Phi(t\mathbf1)=m\bigl(\alpha+m(\beta+\gamma)\bigr)t^2.
\]
For sufficiency, write \(S=\sum_i b_i\) and \(L=\sum_i|b_i|\). Then
\[
S^2\leq L^2\leq m\sum_i b_i^2.
\]
If \(\beta\geq0\), all three terms in \(\Phi\) are nonnegative. If \(\beta<0\), then
\[
\beta S^2+\gamma L^2
\geq(\beta+\gamma)L^2.
\]
When \(\beta+\gamma\geq0\), this is nonnegative. When \(\beta+\gamma<0\), the upper bound \(L^2\leq m\sum_i b_i^2\) gives
\[
\Phi(b)\geq
\bigl(\alpha+m(\beta+\gamma)\bigr)\sum_i b_i^2\geq0.
\]
This proves the equivalence.

Thus, under the stated sign assumptions, the equal-sign common mode is the worst direction. For the eight main columns, the full simultaneous-bias positivity question reduces to the single scalar
\[
\alpha+8(\beta+\gamma).
\]
The single-column calculation only probes \(\alpha+\beta+\gamma\), so it cannot settle this common-mode condition by itself.

For unequal \(c_i\), put \(c_{\min}=\min_i c_i\). The allocation lemma gives the lower bound
\[
\frac{(\sum_i\sqrt{c_i}|b_i|)^2}{R}
\geq \frac{c_{\min}}{R}\left(\sum_i|b_i|\right)^2.
\]
Consequently, if the same \(\alpha,\beta\) representation holds and \(\alpha\geq0\), the condition
\[
\alpha+m\left(\beta+\frac{c_{\min}}R\right)\geq0
\]
is a sufficient (not generally necessary) criterion for all simultaneous biases.

## Exact rank-two fallback

If the signs of the coefficients do not meet the hypotheses above, or if the exact \(c_i\) are unequal, each fixed orthant still gives a rank-two update. With \(\varepsilon_i\in\{-1,1\}\) and \(d_i=\sqrt{c_i}\varepsilon_i\), the conditional quadratic is
\[
\Phi_\varepsilon(b)=
\alpha\|b\|^2+
\beta(\mathbf1\cdot b)^2+
R^{-1}(d\cdot b)^2.
\]
On the orthogonal complement of \(\operatorname{span}\{\mathbf1,d\}\), its eigenvalue is \(\alpha\). Put \(s=\mathbf1\cdot d\) and \(t=d\cdot d=\sum_i c_i\). The pullback matrix on \(\operatorname{span}\{\mathbf1,d\}\) is
\[
\begin{pmatrix}
\alpha m+\beta m^2+s^2/R &
\alpha s+\beta ms+st/R\\
\alpha s+\beta ms+st/R &
\alpha t+\beta s^2+t^2/R
\end{pmatrix}.
\]
This gives an exact two-dimensional PSD test on each orthant. In the equal-coefficient case the sharp common-mode theorem above is simpler and reduces the eight-column test to one scalar.

## Model-specific obligations still open

1. Derive the actual first-order flux \(b_i\) from the rare/main-\(i\) face constraints.
2. Complete the exact face quadratic and prove that its minimized cost is \(c_i b_i^2/r_i\), with the correct coefficient \(c_i\). Do not assume this from the allocation lemma.
3. Verify that the total rare-singleton mass is exactly the budget \(R\), and identify any additional support that can carry the same first-order flux.
4. Compute the main/main-face contribution, including every cross term; establish whether it really has the \(S_m\)-invariant form \(Q_0\), and determine the signs of \(\alpha\) and \(\gamma\).
5. If the symmetric hypotheses hold, compute the common-mode coefficient \(\alpha+8(\beta+\gamma)\) exactly. A positive value gives the required local second-order margin; a negative value supplies an explicit common-mode candidate obstruction that still needs a full dual/primal argument.

The single-bias result determines only the value of the full expression on coordinate axes. It does not determine \(\alpha,\beta,\gamma\) separately, so it cannot by itself justify adding eight one-column certificates.

## Immediate next calculation

Derive the exact two-active-column face equations from the base moment map. Compute the equal-sign and opposite-sign cases and isolate the main/main cross term. Then compute the eight-column common-mode coefficient. Only after the face coefficients and mass budget are proved should the conditional criterion be applied to the original 2×9 moment cone.
