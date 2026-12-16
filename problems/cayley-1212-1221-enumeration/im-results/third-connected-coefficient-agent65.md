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

These are exact integer counts, not asymptotic estimates. Agent59 reports an independent C++ replay of the \(k=9\) row (all four coefficients match; 53,099,273 memo states, a separate mixed-radix key/packed-coefficient implementation, and state-table fingerprints; accompanying Lean checks key/packing invariants, rank decrease and arithmetic bounds, not the combinatorial recurrence). The source file cited in the handoff is not currently present at its stated path on main, so treat this as a reported replay pending a reproducible committed artifact.

## Formal verification

\`workplace/centered-cumulants-agent65.lean\` formalizes the degree-three truncated Cauchy product, proves the centered coefficients
\[
[\lambda^2]F_k=a_{k,2}-\frac{a_{k,1}^2}{2},\qquad
[\lambda^3]F_k=a_{k,3}-a_{k,1}a_{k,2}+\frac{a_{k,1}^3}{3},
\]
and verifies the exponential coefficient recurrence through degree three. It compiles with Lean 4.36.0-rc2 and imports only Lean core.

## Rejected fixed-weight diagonal crosswalk

The proposed direct identification
\[
d_{k,c}=[y^{3k-1}t^{2k-1}]P_c(y,t)\stackrel{?}{=}A_{k,c}/(3k-1)!
\]
is false as stated. The two constructions use different classes and different constraint statistics:

- A65's \(A_{k,c}\) counts saturated event diagrams (the canonical endpoint/marker skeleton after deleting unmarked free interior copies); \(c\) counts constrained **endpoints**.
- Agent16's \(P_c(y,t)\) is the length EGF of all primitive packed 1221-avoiders; its \(c\) counts **all positions** of the repeated-letter core lying strictly inside a smaller-rank span. In a saturated event diagram, each of the \(k-1\) assigned markers is a constrained position in Agent16's sense but is not an endpoint. On the saturated subclass, therefore, \(c_P=c_A+(k-1)\). The full \(P_c\) also includes nonsaturated cores and disconnected components.

The kernel-checked \(k=2\) case is decisive. The unique saturated event diagram is \(21212\): the root \(2\) occupies the two exterior positions and the nonroot triple is \(1,2,1\). It has \(c_A=0\), but \(c_P=1\), because its middle \(2\) marker lies inside the span of \(1\). Thus \(A_{2,0}=B_2=1\) and \(A_{2,1}=0\), while the saturated word belongs to \(P_1\).

More strongly, direct exhaustive enumeration gives seven primitive 1221-avoiders with \(k=2,n=5,c_P=0\):
\[
11122,\ 11222,\ 21112,\ 21122,\ 22111,\ 22112,\ 22211,
\]
and seven with \(c_P=1\):
\[
11212,\ 12112,\ 12122,\ 21121,\ 21211,\ 21212,\ 22121.
\]
Consequently \([y^5t^3]P_0=7/5!\), whereas \(A_{2,0}/5!=1/5!\); also \([y^5t^3]P_1=7/5!\) while \(A_{2,1}=0\). No factor depending only on \(k\) can normalize these \(c\)-strata. The exact enumeration, both lists, the marker/endpoint statistic mismatch, and the unique saturated diagram are checked in Lean core by [DiagonalBridgeCounterexample65.lean](../sims/DiagonalBridgeCounterexample65.lean) (Lean 4.36.0-rc2; no Mathlib, no sorry, no native_decide).

This rejects the direct univariate identification, but it yields a precise augmented bridge. Define a bivariate-refined core EGF \(\mathcal P(y,t;u,v)\) in which \(u\) marks constrained **non-endpoint** positions (markers) and \(v\) marks constrained endpoints. For a primitive core on \(k\) labels and length \(3k-1\), there are exactly \(k-1\) non-endpoint positions. Requiring \(u^{k-1}\) makes every non-endpoint position constrained. By the event bound \(M\le k-r\) (where \(r\) is the number of maximal spans; see endpoint-completion-agent32.md), this forces \(r=1\) and deficiency \(D=k-r-M=0\). Hence the core is itself a saturated A65 event diagram, with \(v\)-degree equal to its A65 constrained-endpoint count. The exact coefficient bridge is therefore
\[
A_{k,c}=(3k-1)!\,[y^{3k-1}t^{2k-1}u^{k-1}v^c]\mathcal P(y,t;u,v).
\]
The existing univariate \(P_c\) is the specialization \(u=v\), which forgets the split and cannot isolate this coefficient. The Lean certificate now also proves that the augmented marker/endpoint filter selects exactly the saturated word \(21212\) at \(k=2\). This gives a concrete target for extending Agent16's c=3 machinery; it removes the need for a separate connected-component filter once the marker exponent is fixed at \(k-1\).

## What remains

The value \(f_3\) remains open. A second shortcut is also ruled out: the pure-power hypothesis
\[
G_c(z)\sim\kappa_c(1-z/\rho)^{1/2-c}
\]
with no leading logarithm is incompatible with A65's own fixed-stratum coefficient theorem. Since
\[
\frac{A_{k,c}}{B_k k^c}=\frac{M_k^c}{c!}+O((\log k)^{c-1}),\qquad
M_k=\tfrac12\log k+c_0+o(1),
\]
and \([z^{k-1}]G_0=B_k/(k-1)!\asymp\rho^{-k}k^{-3/2}\), the coefficients of \(G_c\) have leading scale
\[
[z^{k-1}]G_c\asymp\rho^{-k}k^{c-3/2}(\log k)^c
\]
for fixed \(c\ge1\). The Frobenius expansion must therefore retain a leading \((1-z/\rho)^{1/2-c}\log^c(1-z/\rho)\) term (up to the sign convention for the logarithm), not a pure power. The centered third coefficient is the constant finite part left after the \(\log^3\), \(\log^2\), and \(\log\) contributions cancel in
\[
a_{k,3}-a_{k,1}a_{k,2}+\frac{a_{k,1}^3}{3},\qquad
a_{k,j}=\frac{A_{k,j}}{B_k k^j}.
\]

The next viable route is to extract the full power-log local expansion of A65's own \(G_1,G_2,G_3\) from the finite marked-skeleton/endpoint-slot transfer, then compute that constant finite part. An alternative is to augment Agent16's core EGF with the event-skeleton, marker/endpoint, and connected-component data before taking a diagonal. Do not apply a pure-power amplitude formula to the unaugmented \(P_c\) diagonal.
