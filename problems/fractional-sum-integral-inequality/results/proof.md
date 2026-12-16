# A fractional integral inequality with a uniform quantitative gap

**Author-level candidate, 14 December 2026.** The proof below resolves the exact inequality in MathOverflow question 230175 for every stated parameter. It is an elementary analytic proof; independent persistent-identity verification and broader priority review remain separate requirements.

## Abstract

For \(0<\alpha\le1/2\) and every integer \(n\ge2\), we prove
\[
 \sum_{j=2}^{n}\frac1{[j(j-1)]^\alpha}
 \int_{j-1}^{j}x^{\alpha-1}(n-x)^{-\alpha}\,dx
 \le \frac{n^{-\alpha}}{\alpha}
      -\left(1-\frac{2\sqrt2}{3}\right)n^{-\alpha-1}.
 \tag{1}
\]
Since the right side is strictly smaller than
\(\int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx\), this proves the inequality asked in MathOverflow 230175. The argument compares two densities with exactly the same mass on each unit interval. Their explicit cumulative difference reduces the problem to a uniform bound for an elementary discrete convolution. The exponent range is sharp: every \(1/2<\alpha<1\) gives counterexamples for all sufficiently large \(n\), and the last left-hand integral diverges for \(\alpha\ge1\).

## 1. The source question

Mikhail_K, *An inequality which involves a sum of integrals*, MathOverflow question 230175, posted 4 February 2016, asks whether
\[
 \sum_{j=2}^{n}\frac1{j^\alpha(j-1)^\alpha}
 \int_{j-1}^{j}\frac{dx}{x^{1-\alpha}(n-x)^\alpha}
 \le
 \int_0^1\frac{dx}{x^{1-\alpha}(n-x)^\alpha},
 \qquad 0<\alpha\le\frac12,\quad n\ge2.
 \tag{2}
\]
The question connects the inequality to numerical methods for fractional derivatives.

Original source:
<https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals>.

The proof below establishes the stronger estimate (1). All endpoint singularities that occur are integrable: \(\alpha>0\) handles the right-hand integral at zero, and \(\alpha<1\) handles the singularity at \(x=n\).

## 2. A discrete convolution bound

We first isolate the only estimate independent of \(\alpha\).

**Lemma 1.** For every integer \(n\ge2\), let
\[
 H_n=n^{3/2}\sum_{m=1}^{n-1}\frac1{m^2}
       \int_0^1\frac{t(1-t)}{(n-m-t)^{3/2}}\,dt.
 \tag{3}
\]
Then
\[
 H_n\le \frac{8\sqrt2}{3}<4.
 \tag{4}
\]
More precisely, \(H_2=8\sqrt2/3\), while \(H_n\le2\sqrt3\) for \(n\ge3\).

**Proof.** Write
\[
 I_k=\int_0^1\frac{t(1-t)}{(k-t)^{3/2}}\,dt.
\]
At \(k=1\),
\[
 I_1=\int_0^1\frac{t}{\sqrt{1-t}}\,dt=\frac43.
 \tag{5}
\]
For \(k\ge2\), the elementary lower bound \(k-t\ge k-1\) gives
\[
 I_k\le\frac1{(k-1)^{3/2}}\int_0^1t(1-t)\,dt
      =\frac1{6(k-1)^{3/2}}.
 \tag{6}
\]

We also need, for every integer \(N\ge2\),
\[
 S_N:=N^{3/2}\sum_{m=1}^{N-1}
            \frac1{m^2(N-m)^{3/2}}<4\sqrt2.
 \tag{7}
\]
To prove this, put \(k=N-m\). Convexity of \(u^{3/2}\) gives
\[
 (m+k)^{3/2}\le\sqrt2(m^{3/2}+k^{3/2}),
\]
hence
\[
 \frac{N^{3/2}}{m^2k^{3/2}}
 \le\sqrt2\left(\frac1{\sqrt m\,k^{3/2}}+\frac1{m^2}\right).
\]
Weighted arithmetic-geometric mean gives
\[
 \frac1{\sqrt m\,k^{3/2}}
 \le\frac1{4m^2}+\frac3{4k^2}.
\]
After summing and using the symmetry \(k=N-m\), we obtain
\[
 S_N\le2\sqrt2\sum_{m=1}^{N-1}\frac1{m^2}<4\sqrt2.
\]
The last strict inequality follows, for example, from
\(\sum_{m=1}^{N-1}m^{-2}<1+\int_1^\infty x^{-2}\,dx=2\).

Now (5) immediately gives \(H_2=2^{3/2}(4/3)=8\sqrt2/3\). For \(n\ge3\), use (5), (6), and (7), with \(N=n-1\), to get
\[
\begin{aligned}
 H_n
 &\le \frac43\,\frac{n^{3/2}}{(n-1)^2}
  +\frac16\left(\frac n{n-1}\right)^{3/2}S_{n-1}\\
 &\le \sqrt3+\sqrt3=2\sqrt3.
\end{aligned}
\]
For the last line, \(n/(n-1)\le3/2\) and \(n-1\ge2\), so
\[
 \frac43\frac{n^{3/2}}{(n-1)^2}
 =\frac43\left(\frac n{n-1}\right)^{3/2}
      \frac1{\sqrt{n-1}}\le\sqrt3,
\]
and
\[
 \frac16\left(\frac n{n-1}\right)^{3/2}4\sqrt2
 \le\frac{4\sqrt2}{6}\left(\frac32\right)^{3/2}
 =\sqrt3.
\]
Finally \(2\sqrt3<8\sqrt2/3<4\), as follows by squaring the positive quantities. \(\square\)

## 3. Exact comparison of the two cell densities

Fix \(0<\alpha\le1/2\). On the cell \(m\le x\le m+1\), with integer \(m\ge1\), define
\[
 g_m(x)=\frac{x^{\alpha-1}}{[m(m+1)]^\alpha},
 \qquad h(x)=x^{-\alpha-1}.
\]
They have exactly the same mass on the cell:
\[
 \int_m^{m+1}g_m(x)\,dx
 =\int_m^{m+1}h(x)\,dx
 =\frac{m^{-\alpha}-(m+1)^{-\alpha}}{\alpha}.
 \tag{8}
\]

Their cumulative difference is explicit. Put
\[
 D_m(x)=\int_m^x\bigl(h(u)-g_m(u)\bigr)\,du.
\]
Writing \(z=x^\alpha\), \(a=m^\alpha\), and \(b=(m+1)^\alpha\), direct integration gives
\[
\begin{aligned}
 D_m(x)
 &=\frac1\alpha\left(\frac1a-\frac1z-\frac{z-a}{ab}\right)\\
 &=\frac{(z-a)(b-z)}{\alpha abz}\\
 &=\frac{(x^\alpha-m^\alpha)((m+1)^\alpha-x^\alpha)}
         {\alpha[m(m+1)x]^\alpha}\ge0.
\end{aligned}
\tag{9}
\]
In particular, \(D_m(m)=D_m(m+1)=0\).

For \(x=m+t\), \(0\le t\le1\), concavity of \(x^\alpha\) gives
\[
 x^\alpha-m^\alpha\le\alpha m^{\alpha-1}t,
 \qquad
 (m+1)^\alpha-x^\alpha\le\alpha m^{\alpha-1}(1-t).
\]
The denominator in (9) is at least \(\alpha m^{3\alpha}\). Consequently,
\[
 0\le D_m(m+t)
 \le\alpha m^{-\alpha-2}t(1-t).
 \tag{10}
\]

## 4. Proof of the main inequality

Write the left-hand side of (2), after \(m=j-1\), as
\[
 L_{n,\alpha}
 =\sum_{m=1}^{n-1}\int_m^{m+1}
       g_m(x)(n-x)^{-\alpha}\,dx.
\]
Also set
\[
 J_{n,\alpha}
 =\int_1^n x^{-\alpha-1}(n-x)^{-\alpha}\,dx.
\]

Integrate by parts on each cell, using \(D_m'=h-g_m\) and the zero endpoint values of \(D_m\). This gives the exact identity
\[
 L_{n,\alpha}=J_{n,\alpha}+E_{n,\alpha},
 \qquad
 E_{n,\alpha}
 =\alpha\sum_{m=1}^{n-1}
   \int_m^{m+1}D_m(x)(n-x)^{-\alpha-1}\,dx.
 \tag{11}
\]
For the final cell, one may first integrate up to \(n-\delta\) and then let \(\delta\downarrow0\). Estimate (10) shows that the boundary product is \(O((n-x)^{1-\alpha})\), hence tends to zero, and that the resulting error integral is finite.

### Bounding the comparison integral

For \(1\le x<n\), differentiate
\[
 F(x)=x^{-\alpha}(n-x)^{1-\alpha}.
\]
The exact derivative is
\[
 -F'(x)
 =x^{-\alpha-1}(n-x)^{-\alpha}
       [\alpha n+(1-2\alpha)x].
\]
Since \(1-2\alpha\ge0\), this gives
\[
\begin{aligned}
 J_{n,\alpha}
 &\le\frac{F(1)-F(n)}{\alpha n}\\
 &=\frac{(n-1)^{1-\alpha}}{\alpha n}
  =\frac{n^{-\alpha}}{\alpha}
       \left(1-\frac1n\right)^{1-\alpha}.
\end{aligned}
\]
Concavity of \(u^{1-\alpha}\), using its tangent at \(u=1\), yields
\[
 \left(1-\frac1n\right)^{1-\alpha}
 \le1-\frac{1-\alpha}{n}.
\]
Therefore
\[
 J_{n,\alpha}
 \le\frac{n^{-\alpha}}{\alpha}
     -\frac{1-\alpha}{\alpha}n^{-\alpha-1}.
 \tag{12}
\]

### Bounding the quadrature error

From (10) and (11),
\[
 E_{n,\alpha}
 \le\alpha^2\sum_{m=1}^{n-1}m^{-\alpha-2}
       \int_0^1 t(1-t)(n-m-t)^{-\alpha-1}\,dt.
\]
Here \(m^{-\alpha}\le1\). Also
\(n/(n-m-t)\ge1\) and \(\alpha+1\le3/2\). Thus
\[
\begin{aligned}
 E_{n,\alpha}
 &\le\alpha^2n^{-\alpha-1}
      \sum_{m=1}^{n-1}m^{-2}
      \int_0^1t(1-t)
      \left(\frac n{n-m-t}\right)^{3/2}\,dt\\
 &=\alpha^2n^{-\alpha-1}H_n\\
 &\le\frac{8\sqrt2}{3}\alpha^2n^{-\alpha-1}.
\end{aligned}
\tag{13}
\]

Combining (11)–(13),
\[
 L_{n,\alpha}
 \le\frac{n^{-\alpha}}{\alpha}
   -\left[\frac{1-\alpha}{\alpha}
                -\frac{8\sqrt2}{3}\alpha^2\right]n^{-\alpha-1}.
\]
For \(0<\alpha\le1/2\),
\[
 \frac{1-\alpha}{\alpha}\ge1,\qquad
 \frac{8\sqrt2}{3}\alpha^2\le\frac{2\sqrt2}{3}.
\]
This proves (1), with the positive absolute constant
\[
 \kappa=1-\frac{2\sqrt2}{3}>0.
\]

Finally, for every \(0<x<1\), \((n-x)^{-\alpha}>n^{-\alpha}\), so
\[
 \int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx
 >n^{-\alpha}\int_0^1x^{\alpha-1}\,dx
 =\frac{n^{-\alpha}}{\alpha}.
\]
Together with (1), this proves (2), strictly, for every parameter in the source question. \(\square\)

## 5. The exponent range is sharp

The source asks only about \(0<\alpha\le1/2\). We can also determine exactly which positive exponents make its inequality valid for every integer \(n\ge2\).

**Theorem 2.** Among positive real exponents, the uniform-in-\(n\) valid range of (2) is exactly
\[
 0<\alpha\le\frac12.
\]
For \(1/2<\alpha<1\), every integer
\[
 n>2(2\alpha-1)^{-1/(1-\alpha)}
 \tag{14}
\]
is a counterexample to (2). For \(\alpha\ge1\), the left side diverges while the right side is finite.

**Proof.** The positive result has already been proved. Now fix \(1/2<\alpha<1\). The exact cell identity (9), its nonnegativity, and the integration-by-parts identity (11) remain valid for every \(0<\alpha<1\). Hence
\[
 L_{n,\alpha}\ge J_{n,\alpha}.
 \tag{15}
\]

Introduce
\[
 K_{n,\alpha}=\int_1^n x^{-\alpha}(n-x)^{-\alpha}\,dx.
\]
Integrating the exact derivative of
\(F(x)=x^{-\alpha}(n-x)^{1-\alpha}\), without dropping its second term, gives
\[
 J_{n,\alpha}
 =\frac{(n-1)^{1-\alpha}}{\alpha n}
  +\frac{2\alpha-1}{\alpha n}K_{n,\alpha}.
 \tag{16}
\]
Let \(R_{n,\alpha}\) be the right side of (2). Since \(n-x\ge n-1\) on \([0,1]\),
\[
 R_{n,\alpha}\le\frac{(n-1)^{-\alpha}}{\alpha}.
\]
Thus (15) and (16) imply
\[
 L_{n,\alpha}-R_{n,\alpha}
 \ge\frac{(2\alpha-1)K_{n,\alpha}-(n-1)^{-\alpha}}{\alpha n}.
 \tag{17}
\]

For \(1\le x\le n\), we have \(x(n-x)\le n^2/4\). Therefore
\[
 K_{n,\alpha}\ge(n-1)4^\alpha n^{-2\alpha}.
\]
Using \(n-1\ge n/2\),
\[
\begin{aligned}
 (2\alpha-1)K_{n,\alpha}(n-1)^\alpha
 &\ge(2\alpha-1)4^\alpha(n-1)^{1+\alpha}n^{-2\alpha}\\
 &\ge(2\alpha-1)2^{\alpha-1}n^{1-\alpha}>1,
\end{aligned}
\]
where the final inequality is exactly (14). Consequently, the right side of (17) is positive. Since \(1-\alpha>0\), condition (14) holds for every sufficiently large \(n\).

Finally, if \(\alpha\ge1\), the final left-hand cell contains a positive multiple of
\(\int_{n-1}^n x^{\alpha-1}(n-x)^{-\alpha}\,dx=\infty\). The right-hand integral remains finite because its only endpoint power is \(x^{\alpha-1}\), with \(\alpha>0\), and \(n-x\ge n-1>0\). \(\square\)

## 6. Scope and provenance of the proof

This manuscript proves the full all-\(n\), all-\(\alpha\) statement in the source; it is not a finite numerical check. It also supplies the uniform positive gap (1) and the sharp exponent classification in Theorem 2. The latter is a companion strengthening of the same original problem, not an additional distinct source problem.

The source page contained no posted answer when inspected on 14 December 2026. A comment by Iosif Pinelis proposes replacing the cell integrand by a linear upper bound and suggests a stronger upper bound \(n^{-\alpha}/\alpha\). The present proof establishes that stronger upper bound, with an explicit positive gap, by a different exact-mass comparison: equations (8)–(11) preserve cell masses and control their cumulative difference.

The external comparisons checked were the exact source URL and source ID, the exact title, and the displayed expression. No matching solution was found in that bounded check; this is evidence for candidate status, not a proof of historical priority. Independent verification and any further literature comparison should be recorded separately.
