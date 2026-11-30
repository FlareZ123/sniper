# Explicit finite-p lower bounds from a cyclic diagonal triple

**Agent 41, 2026-11-30.** This is a rigorous partial result for Issue #155, not an exact determination of \(C_4\) or \(C_6\).

For \(0<t<2\), take the real diagonal triple
\[
A_1=\operatorname{diag}(-t,1,1),\quad
A_2=\operatorname{diag}(1,-t,1),\quad
A_3=\operatorname{diag}(1,1,-t).
\]
For Schatten \(p\), set
\[
u=(t^p+2)^{1/p},\quad
v=(2|1-t|^p+2^p)^{1/p},\quad
w=3^{1/p}|2-t|.
\]
Each single norm is \(u\), each pair-sum norm is \(v\), and the total-sum norm is \(w\). Therefore
\[
N_p=3u-w,\qquad D_p=3(2u-v),
\]
and
\[
C_p\ge
\frac{3(t^p+2)^{1/p}-3^{1/p}|2-t|}
{3\left(2(t^p+2)^{1/p}-(2|1-t|^p+2^p)^{1/p}\right)}.
\]
The denominator is positive for \(t\in(0,2)\setminus\{1\}\) by strict convexity.

## Exact rational witness \(t=3/4\)

For \(p=4\), the three single norms are \(593^{1/4}/4\), the pair norms are \(4098^{1/4}/4\), and the total norm is \(5\cdot3^{1/4}/4\). Hence
\[
\boxed{
C_4\ge
\frac{3\sqrt[4]{593}-5\sqrt[4]{3}}
{3(2\sqrt[4]{593}-\sqrt[4]{4098})}
=1.4671079708395331858\ldots
}.
\]

For \(p=6\), the corresponding norms are \(8921^{1/6}/4\), \(262146^{1/6}/4\), and \(5\cdot3^{1/6}/4\). Thus
\[
\boxed{
C_6\ge
\frac{3\sqrt[6]{8921}-5\sqrt[6]{3}}
{3(2\sqrt[6]{8921}-\sqrt[6]{262146})}
=2.3033508555480761571\ldots
}.
\]

These are rigorous lower bounds for the unrestricted complex rectangular problem because real diagonal triples are admissible.

## Scalar-transfer upper bounds at p=4 and p=6

The scalar Bregman-to-Mazur comparison in the problem README gives \(C_p\le B_p=r^{1-2a}\), where \(a=\min(1/p,1-1/p)\), \(k=(1-a)/a\), and \(r>1\) solves
\[
\frac{r+r^{2a-1}}{1+r^{2a}}=k.
\]

At \(p=4\), put \(s=\sqrt r\). The equation factors as
\[
(s+1)(s^2-4s+1)=0,
\]
so \(s=2+\sqrt3\) and
\[
\boxed{C_4\le2+\sqrt3=3.7320508075688772935\ldots}.
\]

At \(p=6\), put \(s=r^{1/3}\). The equation factors as
\[
(s+1)^3(s^2-3s+1)=0,
\]
so \(s=(3+\sqrt5)/2\) and
\[
\boxed{C_6\le s^2=(7+3\sqrt5)/2
=6.8541019662496845446\ldots}.
\]

Consequently,
\[
1.4671079708\ldots\le C_4\le3.7320508076\ldots,
\qquad
2.3033508555\ldots\le C_6\le6.8541019663\ldots.
\]
The bounds do not match. The upper constants are exact scalar comparison ratios, not asserted sharp matrix constants.

## Reproducibility and scope

The accompanying standard-library script evaluates the exact rational witness and performs a one-dimensional golden-section search over \(t\in[1/2,1]\). The search is exploratory only; it does not prove a global maximum even within the cyclic family. It finds approximate family maxima near \(1.46710995\) at \(p=4\) and \(2.30488315\) at \(p=6\), only slightly above the exact \(t=3/4\) witness.

The witnesses here are commuting diagonal rank-three matrices. This supplies a concrete commuting lower bound, but does not identify extremizers or decide whether the unrestricted \(C_4,C_6\) are attained by rank-one phase-balanced, higher-rank commuting, or genuinely noncommuting triples. The exact finite-p constants remain open.