# Integral maximum-rule eccentricity matrices of threshold graphs

**Portfolio status:** candidate solution for the \(m=2\) infinite-family conjecture; author-level proof, awaiting two independent reviews. The classification of all integral triples remains active.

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

## Verification status

- Mathematical derivation: author-level, exact algebraic proof.
- Computational check: reproducible integer Vieta checks for initial Pell terms.
- Independent reviews: not yet obtained; two distinct persistent identities are required.
- Complete classification: unresolved.
- Complete open-problem solution count: unchanged.

## Next useful actions

1. Independently reconstruct the \(m=2\) quotient and all remaining eigenvalue multiplicities.
2. Check the Pell factorization without relying on the author's derivation.
3. Investigate the source's \((7,5,6)\) example and convention.
4. Classify the Vieta divisibility parameterization or find further infinite families.
5. Explore \(m\geq3\) only after the \(m=2\) statement is independently confirmed.
