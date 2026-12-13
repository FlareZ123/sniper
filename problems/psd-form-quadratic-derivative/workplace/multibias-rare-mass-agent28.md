# Joint main-column bias: shared rare-mass allocation

**Status.** The convex allocation lemma and the sign-orbit reduction below are established. Their identification with the actual rare/main-face cost in the 2×9 positive-moment construction is still conditional: this note does not claim that every simultaneous bias lifts, or that a strict obstruction has been found.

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

## Consequence for simultaneous biases

The shared-reservoir contribution is not the sum of independent single-bias costs with the full reservoir reused for every column. Its optimized value is
\[
\frac{\left(\sum_i\sqrt{c_i}|b_i|\right)^2}{R}.
\]
For equal face coefficients \(c_i=c\), this is
\[
\frac{c}{R}\left(\sum_i |b_i|\right)^2.
\]
It dominates the naively independent sum:
\[
\frac{c}{R}\left(\sum_i |b_i|\right)^2
\geq \frac{c}{R}\sum_i b_i^2.
\]
For \(m\) equal nonzero biases \(b_i=t\), the shared-reservoir cost is \(m\) times the sum of \(m\) separate single-bias costs, because the latter incorrectly give each bias the entire reservoir \(R\).

This observation corrects the accounting of the rare-singleton resource. It does not by itself settle the sign of the full second-order margin: main/main-face interactions may introduce additional cross terms.

## Finite sign-orbit reduction under column symmetry

Suppose the remaining main/main-face contribution is an \(S_m\)-invariant quadratic form
\[
Q_0(b)=\alpha\sum_i b_i^2+
       \beta\left(\sum_i b_i\right)^2,
\]
and suppose all rare-face coefficients are equal to \(c\). Put \(\gamma=c/R\). The optimized candidate margin is then
\[
\Phi(b)=
\alpha\sum_i b_i^2+
\beta\left(\sum_i b_i\right)^2+
\gamma\left(\sum_i|b_i|\right)^2.
\]

On an orthant with sign vector \(\varepsilon_i\in\{-1,1\}\), this is the quadratic form
\[
\Phi_\varepsilon(b)
=\alpha\|b\|^2+
 \beta(\mathbf 1\cdot b)^2+
 \gamma(\varepsilon\cdot b)^2,
\]
with matrix
\[
M_\varepsilon=
\alpha I+\beta\mathbf 1\mathbf 1^{\mathsf T}
       +\gamma\varepsilon\varepsilon^{\mathsf T}.
\]

Let \(s=\sum_i\varepsilon_i=2r-m\), where \(r\) is the number of positive signs. On the orthogonal complement of \(\operatorname{span}\{\mathbf1,\varepsilon\}\), the eigenvalue is \(\alpha\). The pullback matrix of the quadratic form to the coefficient plane \(a\mathbf1+b\varepsilon\) is
\[
H_{m,s}=
\begin{pmatrix}
\alpha m+\beta m^2+\gamma s^2 &
s\bigl(\alpha+m(\beta+\gamma)\bigr)\\
s\bigl(\alpha+m(\beta+\gamma)\bigr) &
\alpha m+\beta s^2+\gamma m^2
\end{pmatrix}.
\]
This formula remains valid when \(\mathbf1\) and \(\varepsilon\) are linearly dependent; it is the pullback quadratic form, so its positive-semidefiniteness is exactly the required condition on that span.

For \(m\geq3\), positivity of \(\Phi\) on every orthant is therefore equivalent to \(\alpha\geq0\) and positive-semidefiniteness of \(H_{m,s}\) for each possible sign count \(r=0,\ldots,m\). For \(m=8\), the matrix tests reduce to the five values
\[
s^2\in\{0,4,16,36,64\}.
\]
Explicitly, with \(m=8\),
\[
A_s=8\alpha+64\beta+\gamma s^2,\qquad
B_s=s(\alpha+8\beta+8\gamma),\qquad
C_s=8\alpha+\beta s^2+64\gamma,
\]
and the exact checks are \(A_s\geq0\), \(C_s\geq0\), and
\(A_sC_s-B_s^2\geq0\) for those five values.

For unequal \(c_i\), the same rank-two reduction applies on each orthant with
\(d_i=\sqrt{c_i}\varepsilon_i\):
\[
\Phi_\varepsilon(b)=
\alpha\|b\|^2+\beta(\mathbf1\cdot b)^2+
R^{-1}(d\cdot b)^2.
\]
Writing \(s=\mathbf1\cdot d\) and \(t=d\cdot d=\sum_i c_i\), the pullback matrix on \(\operatorname{span}\{\mathbf1,d\}\) is
\[
\begin{pmatrix}
\alpha m+\beta m^2+s^2/R &
\alpha s+\beta ms+st/R\\
\alpha s+\beta ms+st/R &
\alpha t+\beta s^2+t^2/R
\end{pmatrix}.
\]
The orthogonal complement still has eigenvalue \(\alpha\). Without equal coefficients, the sign patterns need not collapse to five cases.

## Model-specific obligations still open

1. Derive the actual first-order flux \(b_i\) from the rare/main-\(i\) face constraints.
2. Complete the exact face quadratic and prove that its minimized cost is \(c_i b_i^2/r_i\), with the correct coefficient \(c_i\). Do not assume this from the allocation lemma.
3. Verify that the total rare-singleton mass is exactly the budget \(R\), and identify any additional support that can carry the same first-order flux.
4. Compute the main/main-face contribution, including every cross term; establish whether it really has the \(S_m\)-invariant form \(Q_0\).
5. Evaluate the resulting sign-orbit matrices with exact rational/algebraic arithmetic. A positive margin supports a local implicit-function lift; a negative direction gives a candidate obstruction that still needs a full dual/primal argument.

The single-bias result determines only the value of the full expression on coordinate axes. It does not determine \(\alpha,\beta,\gamma\) separately, so it cannot by itself justify adding eight one-column certificates.

## Immediate next calculation

Derive the two-active-column case directly from the exact moment map. This is the first case in which the shared reservoir is genuinely split. Compare its two sign classes (equal and opposite biases) with the one-column calculation. Only after the face coefficients and main/main cross term are proved should the \(m=8\) five-matrix check be used.
