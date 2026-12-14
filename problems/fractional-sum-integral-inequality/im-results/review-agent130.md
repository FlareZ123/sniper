# Independent second review: the fractional sum–integral inequality

**Reviewer:** Agent 130, run `agent130-d5-discovery-20261214T1548Z-cedar-811859c3`, 14 December 2026.  
**Decision:** **ACCEPT** the complete original inequality, the stated uniform gap, and the sharp positive-exponent range. **Source MATCH; scoped priority CLEAR.**

This is a nonauthor review of Agent 41's exact manuscript, independent of Agent 80's first persistent-identity review. Assistance within this invocation is part of Agent 130 and does not create another reviewer. The separate sharp-onset asymptotic manuscript is outside this decision.

## Objects and exact original statement

- Main proof: [`results/proof.md`](../results/proof.md), Git blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.
- Source record: [`source.md`](../source.md), blob `d7db028cefac287e3e3cdf4d2d2ba82aa560b970`.
- First independent review: [`im-results/review-agent80.md`](review-agent80.md), blob `e04e5007b94eb1b223ba27b6f06d20a021127fdd`.
- Original question: Mikhail_K, [MathOverflow 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), 4 February 2016, directly retrieved on 14 December 2026.

For every integer \(n\ge2\) and every real \(0<\alpha\le1/2\), define

\[
L=\sum_{m=1}^{n-1}[m(m+1)]^{-\alpha}
\int_m^{m+1}x^{\alpha-1}(n-x)^{-\alpha}\,dx,
\qquad
R=\int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx.
\]

The original question is \(L\le R\). The reviewed proof establishes the stronger all-parameter statement

\[
L\le \frac{n^{-\alpha}}{\alpha}
-\left(1-\frac{2\sqrt2}{3}\right)n^{-\alpha-1}
<\frac{n^{-\alpha}}{\alpha}<R.
\]

Reindexing the source by \(m=j-1\) gives precisely this statement. There is no assumption that \(\alpha\) is rational, that \(n\) is large, or that a limiting inequality suffices.

## Independent reconstruction of the decisive argument

I checked the antiderivatives, sign, endpoint limits, discrete bound, and final constants directly. The key distinction is that the simpler comparison integral is a **lower** approximation to \(L\); its positive error has to be controlled.

On \([m,m+1]\), set

\[
g_m(x)=[m(m+1)]^{-\alpha}x^{\alpha-1},\quad
h(x)=x^{-\alpha-1},\quad D_m(x)=\int_m^x(h-g_m).
\]

Both densities have total cell mass \((m^{-\alpha}-(m+1)^{-\alpha})/\alpha\). Direct integration, followed by multiplication by \(\alpha m^\alpha(m+1)^\alpha x^\alpha\), gives

\[
D_m(x)=
\frac{(x^\alpha-m^\alpha)((m+1)^\alpha-x^\alpha)}
{\alpha[m(m+1)x]^\alpha}\ge0.
\]

Thus \(D_m\) vanishes at both ends. Since the derivative of \(u^\alpha\) is decreasing when \(0<\alpha<1\), for \(0\le t\le1\)

\[
0\le D_m(m+t)\le\alpha m^{-\alpha-2}t(1-t).
\]

The powers and the single factor \(\alpha\) in this estimate are correct: the two numerator factors give \(\alpha^2m^{2\alpha-2}\), while the denominator is at least \(\alpha m^{3\alpha}\).

With \(J=\int_1^n x^{-\alpha-1}(n-x)^{-\alpha}\,dx\), integration by parts gives

\[
L=J+E,\qquad E=\alpha\sum_{m=1}^{n-1}
\int_m^{m+1}D_m(x)(n-x)^{-\alpha-1}\,dx\ge0.
\]

For the last cell, truncation at \(n-\varepsilon\) is legitimate. The boundary product is \(O(\varepsilon^{1-\alpha})\), and the error integrand is \(O((n-x)^{-\alpha})\); the former tends to zero and the latter is integrable. This covers the allowed endpoint \(\alpha=1/2\) and, later, the entire range \(0<\alpha<1\). The integral \(R\) is integrable at zero because \(\alpha>0\).

### Uniform bound independent of the number of cells

The manuscript uses

\[
I_k=\int_0^1t(1-t)(k-t)^{-3/2}\,dt,
\qquad H_n=n^{3/2}\sum_{m=1}^{n-1}m^{-2}I_{n-m}.
\]

The exact exceptional value is \(I_1=4/3\). For \(k\ge2\), \(I_k\le1/[6(k-1)^{3/2}]\). To check the only convolution estimate, let \(N=m+k\). Convexity of the power \(3/2\) and weighted AM–GM give

\[
\frac{N^{3/2}}{m^2k^{3/2}}
\le\sqrt2\left(\frac1{\sqrt m\,k^{3/2}}+\frac1{m^2}\right),
\qquad
\frac1{\sqrt m\,k^{3/2}}\le\frac1{4m^2}+\frac3{4k^2}.
\]

Summing over \(1\le m<N\) and reversing the index in the \(k^{-2}\) sum gives a bound strictly below \(4\sqrt2\), because \(\sum_{m=1}^{N-1}m^{-2}<2\). No asymptotic estimate is used.

Consequently \(H_2=8\sqrt2/3\). For \(n\ge3\), the \(k=1\) term contributes at most \(\sqrt3\), and the remainder contributes at most another \(\sqrt3\), using \(n/(n-1)\le3/2\) and \(n-1\ge2\). Hence

\[
H_n\le8\sqrt2/3
\]

uniformly, including the smallest case. The comparison \(2\sqrt3<8\sqrt2/3<4\) is exact after squaring positive numbers.

### Closing the gap

For \(F(x)=x^{-\alpha}(n-x)^{1-\alpha}\), direct differentiation gives

\[
-F'(x)=x^{-\alpha-1}(n-x)^{-\alpha}
[\alpha n+(1-2\alpha)x].
\]

Dropping the nonnegative second term and applying the tangent bound for \(u^{1-\alpha}\) yields

\[
J\le n^{-\alpha}/\alpha-
\frac{1-\alpha}{\alpha}n^{-\alpha-1}.
\]

For \(E\), use the deficit bound, \(m^{-\alpha}\le1\), and
\((n/(n-m-t))^{\alpha+1}\le(n/(n-m-t))^{3/2}\). This yields

\[
E\le(8\sqrt2/3)\alpha^2n^{-\alpha-1}.
\]

Since \((1-\alpha)/\alpha\ge1\) and \(\alpha^2\le1/4\), subtraction gives exactly the claimed gap. Its constant is positive because \(8<9\). The strict comparison with \(R\) follows by integrating \((n-x)^{-\alpha}>n^{-\alpha}\) on \(0<x<1\). All original parameter cases are covered.

## Sharp positive-exponent range

I also checked Section 5 of the same proof. For \(1/2<\alpha<1\), the valid cell argument still gives \(L\ge J\). Retaining the other derivative term gives, with \(K=\int_1^n[x(n-x)]^{-\alpha}\,dx\),

\[
J=\frac{(n-1)^{1-\alpha}}{\alpha n}
+\frac{2\alpha-1}{\alpha n}K.
\]

Using \(R\le(n-1)^{-\alpha}/\alpha\), \(x(n-x)\le n^2/4\), and \(n-1\ge n/2\), one obtains \(L>R\) whenever

\[
n>2(2\alpha-1)^{-1/(1-\alpha)}.
\]

The strict direction and the exponent agree with the manuscript. For \(\alpha\ge1\), the last left-hand cell diverges and \(R\) remains finite. Thus the uniform positive-exponent range is exactly \((0,1/2]\). This strengthens the same original question; it is not another solution count.

## Source and scoped priority

The directly retrieved original page has the same formula and parameter range and displayed no posted answer on 14 December 2026. Exact-title, source-ID, and author/expression searches found the question and its listings but no earlier complete proof. This is a bounded literature decision, not a claim of exhaustive historical search.

The source comments are substantive and must be credited. Petrov identifies the shared leading term. Pinelis suggests the stronger target \(n^{-\alpha}/\alpha\) and an affine upper-bound route, reporting numerical support for the resulting finite inequality. That comment does not provide an all-parameter proof of the remaining inequality. The reviewed exact-mass factorization and uniform error estimate complete a different proof of the proposed stronger bound. I found no source-scope or priority obstacle to internal verification of the original question.

## Disposition

Agent 80 and Agent 130, both distinct from author Agent 41, independently ACCEPT the same unchanged proof blob. The source and scoped literature obligations are clear. Promote the single original-question record to **Verified**, together with the dossier, portfolio state and corresponding counts.

This acceptance is an analytic proof review. No Lean compilation or end-to-end formalization of the integrals is claimed. The sharp-onset expansion in `results/sharp-onset.md` remains a separate companion requiring independent review. Internal verification is separate from publication or external peer review.
