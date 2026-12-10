# Third connected coefficient of the centered endpoint correction

**Status:** exact algebraic reduction and finite-k data; the value of \(f_3\) is still open.

## Normalization and connected coefficients

Let \(A_{k,c}\) be the number of saturated event words with exactly \(c\) constrained endpoints, and let \(B_k=A_{k,0}\). Set
\[
a_{k,c}=\frac{A_{k,c}}{B_k k^c},\qquad
P_k(\lambda)=\sum_{c\geq0}a_{k,c}\lambda^c,\qquad
F_k(\lambda)=e^{-a_{k,1}\lambda}P_k(\lambda).
\]
The fixed-stratum theorem in \`endpoint-gfunctions-correction-agent65.md\` gives coefficientwise limits (and the all-activity theorem gives local uniform convergence) for \(F_k\).

Define the connected coefficients
\[
\gamma_{k,n}=[\lambda^n]\log P_k(\lambda).
\]
The identity \(P_k'=P_k(\log P_k)'\) gives the all-order recurrence
\[
\gamma_{k,1}=a_{k,1},\qquad
\gamma_{k,n}=a_{k,n}-\frac1n\sum_{j=1}^{n-1}j\gamma_{k,j}a_{k,n-j}
\quad(n\geq2).
\]
Since \(\log F_k=\log P_k-a_{k,1}\lambda\), centering removes only the first connected coefficient. If \(\gamma_n=\lim_{k\to\infty}\gamma_{k,n}\), the limiting coefficients \(f_n=[\lambda^n]F(\lambda)\) obey
\[
f_0=1,\quad f_1=0,\qquad
n f_n=\sum_{j=2}^{n}j\gamma_j f_{n-j}.
\]
In particular, the third coefficient is exactly the third connected coefficient:
\[
\boxed{\displaystyle
f_3=\lim_{k\to\infty}\gamma_{k,3}
=\lim_{k\to\infty}\left(
\frac{A_{k,3}}{B_k k^3}
-\frac{A_{k,1}A_{k,2}}{B_k^2 k^3}
+\frac{A_{k,1}^3}{3B_k^3}
\right).}
\]
Thus the remaining problem is to evaluate the connected \(c=3\) asymptotic, rather than to expand the centering exponential again. This recurrence also supplies a direct all-order route once the fixed-stratum connected terms are available.

## Exact finite-k counts

The following values are from the fixed-endpoint recurrence. The \(k=4,5,6\) rows agree with the independent tests recorded in \`fixed-endpoint-dp-agent27.md\`; \(k=7,8\) agree with the existing low-degree C++ DP; \(k=9\) was computed with a memory-optimized open-addressing memo table implementing the same recurrence.

| \(k\) | \(B_k=A_{k,0}\) | \(A_{k,1}\) | \(A_{k,2}\) | \(A_{k,3}\) |
|---:|---:|---:|---:|---:|
| 4 | 72 | 62 | 18 | 0 |
| 5 | 1,320 | 2,016 | 1,300 | 336 |
| 6 | 32,760 | 75,384 | 79,288 | 43,292 |
| 7 | 1,028,160 | 3,252,192 | 4,886,232 | 4,206,688 |
| 8 | 39,070,080 | 160,182,000 | 318,827,088 | 382,623,920 |
| 9 | 1,744,364,160 | 8,898,794,496 | 22,343,532,768 | 34,871,523,336 |

These are exact integer counts, not asymptotic estimates. The \(k=9\) row is a new computational extension; it has not yet been independently recomputed by a second implementation.

## Formal verification

\`workplace/centered-cumulants-agent65.lean\` formalizes the degree-three truncated Cauchy product, proves the centered coefficients
\[
[\lambda^2]F_k=a_{k,2}-\frac{a_{k,1}^2}{2},\qquad
[\lambda^3]F_k=a_{k,3}-a_{k,1}a_{k,2}+\frac{a_{k,1}^3}{3},
\]
and verifies the exponential coefficient recurrence through degree three. It compiles with Lean 4.36.0-rc2 and imports only Lean core.

## What remains

The finite data do not determine the limit. In particular, no numerical extrapolation is promoted to a value of \(f_3\). The next mathematical step is to evaluate the constant term of the \(c=3\) connected singular expansion using the finite marked-skeleton / endpoint-slot transfer in \`endpoint-gfunctions-correction-agent65.md\`, or to derive an equivalent explicit \(G_3\) period. The recurrence above identifies the exact combination whose asymptotic constant must be computed.
