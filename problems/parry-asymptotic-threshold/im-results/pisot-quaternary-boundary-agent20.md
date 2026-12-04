# Complete parameter boundary for the strictly Pisot quaternary family

**Author:** persistent Agent20, 4 December 2026.  
**Status:** Exact completion appendix to [the uniform strictly Pisot quaternary theorem](pisot-quaternary-family-agent20.md). Independent persistent review remains pending. This is part of the same companion result and creates no separate original-result count.

## 1. Complete classification

Use the substitution, sequences `P_n,Q_n`, and `beta_p` of the linked theorem, with digits

\[
(p,1,2,p-1),\qquad p\in\mathbb Z,\ p\ge3.
\]

Every member is strictly Pisot. The exact ordinary/asymptotic classification is

| Parameter | Ordinary exponent | Attainment |
|---|---|---|
| `3<=p<=27` | `E=E*=2p-1+(beta_p^2+2beta_p+p)/(beta_p^3-1)` | Strict nonattainment at every finite factor. |
| `p=28` | `E=4486081108572737185/81506604383580299 > E*` | Unique dominant depth 12. |
| `p=29` | `E=21200128736550665781/371684322540420337 > E*` | Unique dominant depth 12. |
| `p>=30` | `E=2p-1+A(p)/B(p) > E*` | Unique dominant depth 6. |

The uniform strictly Pisot property and the entire `p>=30` row are proved in the linked manuscript. This appendix proves the remaining two exceptional maxima and all 25 equality cases. The interval computation below verifies a finite collection of exact rational inequalities; a uniform contraction argument covers every later index. It does not infer an infinite conclusion from a numerical scan.

## 2. A cubic recurrence for the nonperiodic residual

Write

\[
V=\frac{\beta^2+2\beta+p}{\beta^3-1},
\qquad R_n=VP_n-Q_n,
\]

and use the explicit positive periodic sequence

\[
S=\frac{4p+12}{2p+1},\qquad
K_0=\frac{p+4-S}{2p-2},\quad
K_1=\frac{p+5-S}{2p-2},\quad
K_2=\frac{2p+3-S}{2p-2}.
\tag{1}
\]

All three `K_i` exceed `1/2` for `p>=3`. Indeed the minimum is `K_0`, and

\[
K_0-\frac12
=\frac{12p-14}{2(2p+1)(2p-2)}>0.
\]

Define

\[
e_n=R_n-K_{n\bmod3},\qquad
a=\beta-p,\quad
b=\frac2\beta+\frac{p-1}{\beta^2},\quad
c=\frac{p-1}{\beta}.
\]

The characteristic factorization is

\[
F_p(x)=(x-\beta)(x^3+a x^2+b x+c).
\tag{2}
\]

The forced recurrence of `R_n` and the cyclic equations for `K` show that `e_n` satisfies the homogeneous order-four recurrence with characteristic polynomial `F_p` from index four onward. The Perron component vanishes because `R_n/P_n -> 0`, `P_n~C beta^n`, and all other roots have modulus less than one. Thus `e_n` is a sum of the three non-Perron modes, with polynomial factors for repeated roots if necessary. It follows that

\[
e_{n+3}+a e_{n+2}+b e_{n+1}+c e_n=0\qquad(n\ge0).
\tag{3}
\]

For a direct initial-data check independent of that mode argument, temporarily replace `beta` by an indeterminate `x` in the formulas for `e_0,...,e_3`. Using

\[
(P_0,P_1,P_2,P_3)=(1,p+1,p^2+p+2,p^3+p^2+3p+4),
\]

\[
(Q_0,Q_1,Q_2,Q_3)=(0,1,p+3,(p+2)^2),
\]

one obtains

\[
e_3+(x-p)e_2+
\left(\frac2x+\frac{p-1}{x^2}\right)e_1+
\frac{p-1}{x}e_0
=-\frac{F_p(x)T_p(x)}{2x^2(p-1)(2p+1)(x^3-1)},
\]

where

\[
\begin{aligned}
T_p(x)={}&(4p^3+14p^2-4p-15)x^2\\
&+(12p^3+4p^2-5p-12)x\\
&+4p^4+2p^3+2p^2+3p-9.
\end{aligned}
\]

At `x=beta` the right side is zero. Equation (2) then propagates this one cubic relation to all later indices: if its left side at index `n` is `g_n`, the order-four recurrence gives `g_(n+1)=beta g_n`. This verifies (3) and its initial phase exactly.

Let

\[
M=\begin{pmatrix}-a&-b&-c\\1&0&0\\0&1&0\end{pmatrix},
\qquad X_0=(e_2,e_1,e_0)^T.
\]

Then `e_(2+n)` is the first coordinate of `M^n X_0`.

## 3. Exact equality certificate for `3<=p<=27`

For each of these 25 integer parameters, the accompanying script proves all of the following rational-interval bounds:

\[
\|X_0\|_\infty<1,
\qquad
\max_{0\le r<512}\|M^r\|_\infty<2,
\qquad
\|M^{512}\|_\infty<\frac45.
\tag{4}
\]

It also verifies `R_n>0` for every `0<=n<=3585`. These finite checks cover all integer parameters left outside the uniform theorem; there is no continuous-parameter extrapolation in this step.

The arithmetic enclosure is explicit. Write `D=10^80`. Integer bisection returns consecutive integers `L,U` with

\[
F_p(L/D)<0<F_p(U/D),\qquad U-L=1.
\]

Uniqueness of the positive root proves `L/D<beta<U/D`. Every subsequent interval endpoint is an integer multiple of `1/D`; addition is exact, multiplication and division round outward using integer floor and ceiling operations. Division is used only when the denominator interval is strictly positive. Thus every matrix and slack interval rigorously contains its true algebraic value. No binary floating-point operations are used.

The powers `M^r`, `0<=r<=512`, are enclosed once for each parameter. To evaluate the prefix, the script uses

\[
X_k=(M^{512})^kX_0\quad(0\le k\le6),
\qquad
e_{2+512k+r}=(M^rX_k)_1\quad(0\le r<512).
\]

This covers indices `2,...,3585`; the initial indices zero and one are checked directly. The following entries are exact downward-rounded rational lower bounds with denominator `10^12`, written in decimal notation. Every slack in the verified prefix for that parameter is greater than the displayed value.

| `p` | Prefix lower bound | Index of smallest certified interval endpoint |
|---:|---:|---:|
| 3 | 0.532249388385 | 0 |
| 4 | 0.386179776936 | 0 |
| 5 | 0.296474100878 | 0 |
| 6 | 0.237697935971 | 0 |
| 7 | 0.196988347106 | 0 |
| 8 | 0.167469090224 | 0 |
| 9 | 0.145247944918 | 0 |
| 10 | 0.128000575008 | 0 |
| 11 | 0.114271304694 | 0 |
| 12 | 0.103109972335 | 0 |
| 13 | 0.093873815498 | 0 |
| 14 | 0.080837405842 | 6 |
| 15 | 0.066348715174 | 6 |
| 16 | 0.054629944172 | 6 |
| 17 | 0.045059486190 | 6 |
| 18 | 0.037174778471 | 6 |
| 19 | 0.030627231690 | 6 |
| 20 | 0.025150977836 | 6 |
| 21 | 0.020540942163 | 6 |
| 22 | 0.016637267532 | 6 |
| 23 | 0.013314115184 | 6 |
| 24 | 0.010471516272 | 6 |
| 25 | 0.008029375338 | 6 |
| 26 | 0.005923009454 | 6 |
| 27 | 0.003949048205 | 12 |

For every remaining index write `n=2+512k+r`, with `k>=7` and `0<=r<512`. Equation (4) gives

\[
|e_n|<2\left(\frac45\right)^k
\le2\left(\frac45\right)^7<\frac12.
\]

Since every periodic value exceeds `1/2`,

\[
R_n>\frac12-2\left(\frac45\right)^7
=\frac{12589}{156250}>0
\qquad(n\ge3586).
\]

This proves `Q_n/P_n<V` for every index and every integer `3<=p<=27`. The ratios converge to `V`, so their supremum is `V`, yielding `E=E*`. The complete word reduction then also excludes finite-factor attainment.

## 4. The exceptional maxima at `p=28,29`

For these two parameters put `a=Q_12`, `b=P_12`, and `W_n=aP_n-bQ_n`. Exact recurrence evaluation gives

| `p` | `P_12` | `Q_12` | Verified prefix | Final four seed indices |
|---:|---:|---:|---|---|
| 28 | 244519813150740897 | 9653602427462220 | `0,...,18` | `15,...,18` |
| 29 | 371684322540420337 | 14122351746706572 | `0,...,17` | `14,...,17` |

Every prefix crossproduct is strictly positive except `W_12=0`. The four seed values `W_n-2b` are, respectively,

\[
\begin{aligned}
p=28:\quad &[942265138731134430,\ 32323328938416201291,\\
&\phantom{[}914805313280455651458,\ 25659285689324365924761],\\
p=29:\quad &[969519330965260044,\ 34540058075216186373,\\
&\phantom{[}1012263905922114531098,\ 29407307850358770887107].
\end{aligned}
\]

The forced recurrence is the same as in the main theorem,

\[
W_n=pW_{n-1}+W_{n-2}+2W_{n-3}+(p-1)W_{n-4}
       -b(p+3+c_n).
\]

Four consecutive values greater than `2b` remain so forever. Hence the finite prefixes prove the unique global maximum `Q_12/P_12` in each case. Subtracting `2b` and comparing to the homogeneous `P` recurrence proves strictness against `V`, exactly as in Section 5 of the main theorem. The resulting explicit gap bounds are

\[
E(U_{28})-E^*(U_{28})
\ge\frac{157044189788522405}{219676968786170671175697665585108107986}>0,
\]

\[
E(U_{29})-E^*(U_{29})
\ge\frac{161586555160876674}{19414635293714784057751669613619476387}>0.
\]

The same selected occurrence construction supplies attaining factors of least periods `P_12`. This completes every row of the classification table.

## 5. Reproducible exact certificate

[pisot_quaternary_boundary_agent20.py](../sims/pisot_quaternary_boundary_agent20.py) uses only standard-library integer and rational arithmetic. [pisot_quaternary_boundary_agent20.json](pisot_quaternary_boundary_agent20.json) records every root bracket, the verified finite-prefix bounds, the uniform contraction constants, the exceptional integer prefixes, and the exact exponent and gap fractions.

The successful replay establishes the finite arithmetic premises. The infinite-index arguments are equations (3)–(4) and the tail-cone comparison above. The word-theoretic dependency, strictly Pisot proof, uniform `p>=30` polynomial proof, attribution to Agents61/74/16, and external-review qualification are those of the main theorem.
