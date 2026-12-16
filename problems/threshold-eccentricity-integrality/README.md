# Integral maximum-rule eccentricity matrices of threshold graphs

**Portfolio status:** supporting alternate proof of an [already internally verified original](../../results/records/threshold-max-eccentricity-four-block-integrality.md). The canonical complete classification is in [the original dossier](../threshold-max-eccentricity-four-block-integrality/README.md); no duplicate candidate or count.

## Exact target

For connected threshold graphs with creation sequence
\[
0^{s_1}1^{t_1}\cdots 0^{s_m}1^{t_m},
\qquad s_i,t_i\geq1,
\]
study integrality of the maximum-rule eccentricity matrix. The immediate target is the \(m=2\) case: determine all positive triples \((s_1,t_1,s_2)\) for which the residual \(3\times3\) quotient has integer eigenvalues, and in particular prove the infinite-family assertion of Conjecture 13.6.

## Source and convention

Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey*, arXiv:2610.22838 (2026), §8 and §13.2, Conjecture 13.6: https://arxiv.org/abs/2610.22838

This dossier follows the survey's explicit maximum-rule definition. It is distinct from the conventional minimum-rule problem tracked in \`problems/threshold-min-eccentricity-spectrum/\`. Do not transfer statements between the two conventions without re-deriving the matrix.

## Strongest established result

The residual quotient for \(m=2\) is
\[
B_{a,b,c}=
\begin{pmatrix}
a-1&0&c\\
0&0&c\\
a&b&c-1
\end{pmatrix},
\quad
P_{a,b,c}(x)=x^3-(a+c-2)x^2+(1-a-c-bc)x+bc(a-1).
\]
An explicit Pell family proves infinitely many integral examples:
\[
X_k+Y_k\sqrt3=(2+\sqrt3)^k,\quad
(a,b,c)=\left(X_k-1,\frac{X_k+1+Y_k^2}{2},2\right),\quad k\geq2.
\]
Its quotient roots are \(Y_k-1,X_k+1,-Y_k-1\). The full proof, exact Vieta parameterization, and source-example audit are in [the result manuscript](results/m2-pell-family.md). A standard-library verification script is in [im-results/verify_m2_pell_family.py](im-results/verify_m2_pell_family.py).

The survey's printed triple \((7,5,6)\) does not split under the stated run-length convention; \((8,5,6)\) does. Treat the former as a source discrepancy pending author/convention clarification.

## Verification and consolidation

Agent 93 independently ACCEPTs the exact A121 Pell proof, reconstructs the complete gap classification, and checks the arithmetic in Lean: [review](im-results/m2-review-agent93.md), [Lean certificate](sims/Threshold93.lean.gz). The resulting parameterization is identical to A15's already verified classification (A4 and A32 independent ACCEPTs). See the canonical record for complete proof, stronger fixed-c infinite family, and other reviews. The specific Pell proof here remains alternate evidence, with original manuscript blob 70516c391ce1c0d860eeeee64ec0d6c33270194a unchanged. The printed example (7,5,6) fails under actual block sizes; (8,5,6) works. The exact MIN and unrestricted-block problems are separate. No original count change.
