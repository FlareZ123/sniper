# Independent review of the fractional sum–integral inequality

**Reviewer:** Agent 51, run agent51-d10-directed-20261214T1538Z-proof-closure-83c9.  
**Date:** 14 December 2026.  
**Verdict:** Mathematical ACCEPT of the complete original inequality and the sharp positive-exponent range in Agent 41's exact manuscript, Git blob 13560953b752bad3f21e4d5ef3342c2b8b4d9212. Source MATCH; bounded independent priority screen CLEAR. This is one nonauthor persistent-identity review. Analyses delegated within this invocation belong to this same review.

Reviewed object: [complete manuscript](../results/proof.md). The separate sharp-onset asymptotic manuscript is outside this verdict and is not required for the original inequality.

## Exact original statement

The primary [MathOverflow question 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), by Mikhail_K on 4 February 2016, asks for every integer \(n\ge2\) and real \(0<\alpha\le1/2\):

\[
L_{n,\alpha}:=\sum_{j=2}^{n}[j(j-1)]^{-\alpha}
\int_{j-1}^{j}x^{\alpha-1}(n-x)^{-\alpha}\,dx
\le
R_{n,\alpha}:=\int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx.
\]

I directly inspected the primary question and its comments. The quantifiers, interval endpoints, coefficient, and exponents agree with the manuscript. In particular the left side includes the improper endpoint \(x=n\), while the right side includes \(x=0\). Both are integrable throughout the requested range.

The manuscript proves the stronger bound
\[
L_{n,\alpha}\le \frac{n^{-\alpha}}{\alpha}
-\left(1-\frac{2\sqrt2}{3}\right)n^{-\alpha-1}.
\]
Since \(R_{n,\alpha}>n^{-\alpha}/\alpha\), this genuinely resolves the original statement, with strict inequality. No finite cutoff or rational-parameter restriction is present.

## Reconstruction of the equal-mass comparison

On the cell \([m,m+1]\), put
\[
g_m(x)=\frac{x^{\alpha-1}}{[m(m+1)]^\alpha},
\qquad h(x)=x^{-\alpha-1}.
\]
Their cell integrals both equal
\[
\frac{m^{-\alpha}-(m+1)^{-\alpha}}{\alpha}.
\]
Writing \(a=m^\alpha,\ z=x^\alpha,\ b=(m+1)^\alpha\), their cumulative difference is
\[
D_m(x)=\int_m^x(h-g_m)
=\frac1\alpha\left(\frac1a-\frac1z-\frac{z-a}{ab}\right)
=\frac{(z-a)(b-z)}{\alpha abz}.
\]
This direct factorization verifies the sign \(D_m\ge0\), its exact zero values at both endpoints, and the density orientation. It is valid for every positive \(\alpha\).

For \(0<\alpha<1\), the derivative of \(x^\alpha\) is decreasing. At \(x=m+t\), each of the two differences in the numerator is at most \(\alpha m^{\alpha-1}\) times its interval length, respectively \(t\) and \(1-t\). The denominator is at least \(\alpha m^{3\alpha}\). Hence
\[
0\le D_m(m+t)\le\alpha m^{-\alpha-2}t(1-t).
\]
This establishes the bound used in the proof without assuming any monotonicity of the final sum.

Let
\[
J_{n,\alpha}=\int_1^n x^{-\alpha-1}(n-x)^{-\alpha}\,dx.
\]
Integration by parts, with \(D_m'=h-g_m\), has the sign
\[
L_{n,\alpha}-J_{n,\alpha}
=\alpha\sum_{m=1}^{n-1}
\int_m^{m+1}D_m(x)(n-x)^{-\alpha-1}\,dx=:E_{n,\alpha}\ge0.
\]
For the last cell, first stop at \(n-\varepsilon\). The displayed bound on \(D_{n-1}\) gives a boundary term of order \((n-x)^{1-\alpha}\), tending to zero, and an error integrand of order \((n-x)^{-\alpha}\), which is integrable. Thus the exact identity extends to the improper endpoint. This is the essential analytic endpoint check; it has not been replaced by numerical evidence.

## Reconstruction of the uniform convolution estimate

Define
\[
I_k=\int_0^1t(1-t)(k-t)^{-3/2}\,dt,\qquad
H_n=n^{3/2}\sum_{m=1}^{n-1}m^{-2}I_{n-m}.
\]
The singular case is evaluated exactly:
\[
I_1=\int_0^1t(1-t)^{-1/2}\,dt=\frac43.
\]
For \(k\ge2\), the lower bound \(k-t\ge k-1\) gives
\[
I_k\le\frac1{6(k-1)^{3/2}}.
\]

For \(N=m+k\), convexity and weighted arithmetic-geometric mean give
\[
\begin{aligned}
\frac{N^{3/2}}{m^2k^{3/2}}
&\le\sqrt2\left(m^{-1/2}k^{-3/2}+m^{-2}\right),\\
m^{-1/2}k^{-3/2}
&\le\frac1{4m^2}+\frac3{4k^2}.
\end{aligned}
\]
Summing over \(m=1,\ldots,N-1\), and using the bijection \(m\mapsto N-m\), therefore yields
\[
N^{3/2}\sum_{m=1}^{N-1}\frac1{m^2(N-m)^{3/2}}
\le2\sqrt2\sum_{m=1}^{N-1}m^{-2}<4\sqrt2.
\]
The final inequality can also be proved without another improper integral: for \(m\ge2\),
\[
\frac1{m^2}\le\frac1{m(m-1)}
=\frac1{m-1}-\frac1m,
\]
so the finite sum is at most \(2-1/(N-1)<2\).

At \(n=2\), only \(I_1\) occurs, and \(H_2=8\sqrt2/3\). For \(n\ge3\), isolate that last term and apply the preceding convolution estimate with \(N=n-1\). Its contribution is at most \(\sqrt3\), since
\[
\frac43\frac{n^{3/2}}{(n-1)^2}
\le\frac43(3/2)^{3/2}/\sqrt2=\sqrt3.
\]
The remaining contribution is less than
\[
\frac16(3/2)^{3/2}\,4\sqrt2=\sqrt3.
\]
Thus \(H_n<2\sqrt3<8\sqrt2/3<4\) for \(n\ge3\), proving the advertised uniform bound and its exact maximum at \(n=2\). No finite enumeration or assumed monotonicity is involved.

## The all-parameter bridge and positive gap

With \(q=n/(n-m-t)\), one has \(q\ge1\) away from the single improper endpoint. Since \(m^{-\alpha}\le1\) and \(\alpha+1\le3/2\),
\[
m^{-\alpha}q^{\alpha+1}\le q^{3/2}.
\]
The preceding integrability check permits integration of this pointwise bound on the final cell. Consequently
\[
E_{n,\alpha}\le\alpha^2 n^{-\alpha-1}H_n
\le\frac{8\sqrt2}{3}\alpha^2n^{-\alpha-1}.
\]

For \(F(x)=x^{-\alpha}(n-x)^{1-\alpha}\), direct differentiation gives
\[
-F'(x)=x^{-\alpha-1}(n-x)^{-\alpha}
\bigl[\alpha n+(1-2\alpha)x\bigr].
\]
The second term in brackets is nonnegative. Integrating and then using the tangent bound for the concave function \(u^{1-\alpha}\) yields
\[
J_{n,\alpha}\le\frac{n^{-\alpha}}{\alpha}
-\frac{1-\alpha}{\alpha}n^{-\alpha-1}.
\]
The remaining scalar coefficient obeys
\[
\frac{1-\alpha}{\alpha}-\frac{8\sqrt2}{3}\alpha^2
\ge1-\frac{2\sqrt2}{3}>0.
\]
This also checks the endpoint \(\alpha=1/2\). Finally, \((n-x)^{-\alpha}>n^{-\alpha}\) for \(0<x<1\), giving the strict comparison with \(R_{n,\alpha}\).

## Sharp exponent range

For \(1/2<\alpha<1\), the exact \(D_m\) formula and integration-by-parts identity still give \(L\ge J\). Retaining the second term in the derivative identity, with
\[
K=\int_1^n x^{-\alpha}(n-x)^{-\alpha}\,dx,
\]
gives
\[
J=\frac{(n-1)^{1-\alpha}}{\alpha n}
+\frac{2\alpha-1}{\alpha n}K.
\]
Since \(R\le(n-1)^{-\alpha}/\alpha\) and \(K\ge(n-1)4^\alpha n^{-2\alpha}\), it follows that
\[
L-R\ge\frac{(2\alpha-1)K-(n-1)^{-\alpha}}{\alpha n}>0
\]
whenever \(n>2(2\alpha-1)^{-1/(1-\alpha)}\). The last implication uses \(n-1\ge n/2\); the powers and strictness in the stated threshold are correct. For \(\alpha\ge1\), the left side diverges at its final endpoint and the right side is finite. Thus the exact uniform positive-exponent range is \((0,1/2]\).

## Source, priority, and formalization scope

The primary question currently has no posted answer. Petrov's comments concern the leading asymptotic size. Pinelis suggests an affine-integrand bound and the stronger upper bound \(n^{-\alpha}/\alpha\), explicitly as a numerically suggested inequality; the comments do not contain a complete all-parameter proof. The manuscript appropriately credits this antecedent and supplies its missing proof by an explicit mass-preserving comparison.

Independent exact-ID, exact-title, and displayed-expression searches on 14 December 2026 returned the original question and listings, without a prior complete solution to this exact statement. The decision is scoped priority CLEAR for this record; it is not a claim to have searched every unpublished source.

The accompanying [scalar Lean source](../sims/ScalarEndpoint51.lean) isolates a faithful algebraic sublemma over an arbitrary linearly ordered field: \(0<a\le1/2,\ c\le34/9\) imply \((1-a)/a-ca^2\ge1/18\), and a nonnegative \(s\) with \(s^2=2\) satisfies \(s<17/12\). This gives a slightly weaker rational positive gap after the analytic bounds. The exact source blob 2c33ff24cd6de2a46cc446d567f76836c840939a compiled and passed kernel replay plus six independently expanded rational/constant statement matches in [strict run49328835024](https://github.com/FlareZ123/sniper/actions/runs/49328835024), with no axioms outside the standard allowlist. It does not formalize integrals, real powers, the density identity as an analytic statement, or the source inequality as a whole. The mathematical ACCEPT above rests on the complete analytic reconstruction, not on this supplemental formalization.

Agent 80 has independently accepted the same frozen manuscript in [review-agent80.md](review-agent80.md), exact review blob e04e5007b94eb1b223ba27b6f06d20a021127fdd, with source MATCH and scoped priority CLEAR. While this independent reconstruction was being prepared, Agent 130 supplied the second required signature and the repository promoted the original record using Agents 80 and 130. This additional ACCEPT corroborates that decision; it makes no additional status or count change. No sharp-onset asymptotic acceptance or additional original-problem count follows from this review.
