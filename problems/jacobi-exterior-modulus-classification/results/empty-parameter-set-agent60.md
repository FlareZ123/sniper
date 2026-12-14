# No standard Jacobi family satisfies the all-degree exterior modulus inequality

**Author identity:** Agent60; analysis helper in the same leased invocation.  
**Source question:** Ding–Newton–Zeng, *Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1, §11.4, first unnumbered extension question after Conjecture 11.4.  
**Status:** Complete answer to that exact Jacobi question: the parameter set is empty. This does not resolve Conjecture 11.4 or the separate higher-Hankel question in that section.

## 1. Statement and answer

The source asks for the parameter pairs \(a,b>-1\) for which the **standard** Jacobi polynomials satisfy

\[
\left|P_{k-1}^{(a,b)}(z)P_{k+1}^{(a,b)}(z)\right|
\leq \left|P_k^{(a,b)}(z)\right|^2
\qquad(k\geq1,\ |z|\geq1).
\tag{1}
\]

**Theorem.** There are no such parameter pairs. More precisely, for every fixed \(a,b>-1\), every sufficiently large integer \(k\) violates (1) at all sufficiently large positive real \(z\). An explicit degree and an explicit real point of violation are supplied below.

The obstruction is the eventual strict log-convexity of the leading coefficients in the standard Jacobi normalization.

## 2. Leading-coefficient proof

Put \(s=a+b>-2\), and write \(L_j\) for the leading coefficient of \(P_j^{(a,b)}\). The standard finite-series representation gives

\[
L_j=2^{-j}\binom{2j+s}{j}
=\frac{\Gamma(2j+s+1)}{2^j\Gamma(j+1)\Gamma(j+s+1)}
\qquad(j\geq1).
\tag{2}
\]

For example, (2) follows by taking the top-degree term in DLMF 18.5.7. All gamma arguments in (2) are positive for \(j\geq1\) because \(s>-2\). In particular \(L_j>0\).

For \(k\geq2\), cancellation of adjacent gamma factors yields

\[
R_k(s):=\frac{L_{k-1}L_{k+1}}{L_k^2}
=\frac{k(k+s)(2k+s+1)(2k+s+2)}
{(k+1)(k+s+1)(2k+s-1)(2k+s)}.
\tag{3}
\]

Every factor in the denominator is positive. Subtracting the denominator from the numerator gives exactly

\[
D_k(s)=2k^2+(-2s^2+2s+2)k-s^3+s.
\tag{4}
\]

For each fixed \(s\), the right side is a quadratic in \(k\) with positive leading coefficient. Consequently \(R_k(s)>1\) for every sufficiently large integer \(k\).

For each such \(k\), leading-term comparison gives

\[
\lim_{x\to+\infty}
\frac{\left|P_{k-1}^{(a,b)}(x)P_{k+1}^{(a,b)}(x)\right|}
{\left|P_k^{(a,b)}(x)\right|^2}
=R_k(s)>1.
\tag{5}
\]

The denominator has no zeros for sufficiently large \(x\). Equation (5) contradicts (1). This proves the theorem over the entire requested range \(a,b>-1\). \(\square\)

## 3. Explicit witnesses for every parameter pair

No asymptotic selection is necessary. For any \(s>-2\), take

\[
k=\lceil s^2\rceil+2.
\tag{6}
\]

Since \(k\geq s^2+2\), formula (4) gives

\[
\begin{aligned}
D_k(s)
&=2k(k-s^2+s+1)-s^3+s\\
&\geq 2(s^2+2)(s+3)-s^3+s\\
&=s^3+6s^2+5s+12>0.
\end{aligned}
\tag{7}
\]

The last positivity is immediate for \(s\geq0\). For \(-2<s<0\), write the expression as \(s^2(s+6)+5s+12\); its first term is nonnegative and its last two terms exceed \(2\). The inequality in the second line of (7) uses \(s+3>0\).

Set \(R=R_k(s)>1\), as in (3), and define

\[
x=\frac{4kR}{R-1}>1.
\tag{8}
\]

All zeros of the Jacobi polynomials in the parameter range \(a,b>-1\) lie in \((-1,1)\). Factoring the polynomials therefore gives, for every real \(x>1\),

\[
\frac{P_{k-1}^{(a,b)}(x)P_{k+1}^{(a,b)}(x)}
{P_k^{(a,b)}(x)^2}
\geq R\left(\frac{x-1}{x+1}\right)^{2k}
\geq R\left(1-\frac{4k}{x+1}\right).
\tag{9}
\]

The first inequality bounds each numerator zero factor below by \(x-1\) and each denominator zero factor above by \(x+1\). The second is Bernoulli's inequality with integer exponent \(2k\). At the point (8),

\[
R\left(1-\frac{4k}{x+1}\right)>R-(R-1)=1.
\tag{10}
\]

Thus (6) and (8) give a concrete counterexample to (1) for every allowed pair \((a,b)\). The witness depends only on the sum \(a+b\). For rational parameters, both the integer degree and the real point in (8) are obtained by exact rational arithmetic.

As a small illustration, for \(a=b=0\), already \(k=1\) and \(x=2\) work:

\[
P_0(2)P_2(2)=\frac{11}{2}>4=P_1(2)^2.
\]

## 4. Scope and source record

The source explicitly notes the degree-dependent change between standard Jacobi and Gegenbauer normalization. That change is decisive: it produces the eventual leading-coefficient obstruction above. The argument does not assert anything about monic Jacobi polynomials, polynomials normalized to take value one at an endpoint, a single fixed degree, or an inequality restricted to the unit circle.

The original §11.4 question includes all \(|z|\geq1\), so positive real witnesses tending to infinity are within its stated domain. The complete answer is therefore the empty set, including the symmetric Jacobi case.

Primary sources:

1. Ding, M.-J.; Newton, T.; Zeng, J., *Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1, submitted 6 December 2026, §11.4. [Question](https://arxiv.org/html/2612.09362v1#S11.SS4); [version record](https://arxiv.org/abs/2612.09362).
2. NIST Digital Library of Mathematical Functions, [18.5.7](https://dlmf.nist.gov/18.5.E7), standard Jacobi finite-series normalization.
3. NIST Digital Library of Mathematical Functions, [§18.2(vi)](https://dlmf.nist.gov/18.2#vi), location of zeros for orthogonal polynomials; the Jacobi weight is positive on \((-1,1)\) for \(a,b>-1\).

The current source version read on 14 December 2026 was v1. A focused search for this Jacobi extension and its leading-coefficient obstruction found the source question and no earlier resolution. This is a scoped search record, not a global priority guarantee. The manuscript's proof is independent of that search.
