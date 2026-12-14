# Three equal active categories: all thresholds from one through ten

**Partial result for MathOverflow 515934.** This note proves the source inequality for \(k=2\), three equal active category probabilities, arbitrary zero-increment probability, every sample size, and every integer threshold \(1\le r\le10\). It does not resolve arbitrary thresholds or arbitrary interior ranks.

Assume
\[
 p_1=p_2=p_3=(1-p_0)/3,\qquad 0\le p_0\le1,
\]
with any additional nonzero-category coordinates identically zero. Then, for every \(s\ge0\) and \(1\le r\le10\),
\[
 A_r(s+1)B_r(s)\ge A_r(s)B_r(s+1).
\]

## 1. Analytic reduction to a finite gap

Use the active-time sequences \(a_t,b_t,d_t\) and the notation in
[three-category-thresholds.md](three-category-thresholds.md).
For the equal active probabilities,
\[
 M=\frac13,\qquad P=\frac19,\qquad
 \rho=1-2P=\frac79.
\]
The conditional positive weight cannot decrease in a step whose initial active total is at most \(3r+3\). A loss requires a state \((h,z,z)\), up to permutation, with \(h>z\ge r+1\), whose total is at least \(3r+4\).

The negative conditional weight can increase only by breaking a tied maximum below \(r\); every such state has total at most \(3r-3\). Also \(a_t=0\) for \(t<2r+2\), while \(d_t\) is nonincreasing at every time.

Therefore every early LR comparison of \(a\) with \(d\) is established analytically. Every early LR comparison of \(a\) with \(b\) is established except possibly those starting at
\[
 t=2r+2,\ldots,3r-3.
 \tag{1}
\]
This interval is empty for \(r\le4\), and has \(r-4\) entries for \(r\ge5\).

For \(t\ge3r+4\), the exact positive falling-factorial expansions in the threshold note give
\[
 \frac{b_{t+1}}{b_t},\ \frac{d_{t+1}}{d_t}
 \le \frac13\,\frac{3r+5}{r+5},
\]
where the statement can equivalently be written as cross products if a denominator is zero. Meanwhile
\[
 a_{t+1}\ge\frac79a_t.
\]
The sufficient comparison
\[
 \frac{3r+5}{3(r+5)}\le\frac79
\]
is equivalent to \(r\le10\). Thus only the 21 comparisons in (1), for \(r=5,\ldots,10\), remain.

## 2. Exact finite enumeration

For a triple \(x+y+z=t\), let
\[
 w(x,y,z)=\frac{t!}{x!y!z!}.
\]
Let \(m\) be the median of \(x,y,z\), let \(h=\max(x,y,z)\), and let
\(C(u)=\#\{v\in\{x,y,z\}:v\ge u\}\), counting coordinates with multiplicity.
Define the integers
\[
 \mathcal A_r(t)=
 \sum_{x+y+z=t}w(x,y,z)\,
       C(m)\mathbf1_{\{m>r\}},
\]
\[
 \mathcal B_r(t)=
 \sum_{x+y+z=t}w(x,y,z)
 \left[
   (3-C(m))\mathbf1_{\{m=r\}}
  +(3-C(h))\mathbf1_{\{m<r\}}
 \right].
 \tag{2}
\]
These definitions directly sum the conditional positive and negative event probabilities for the three equally likely extra labels. In particular,
\[
 a_t=\frac{\mathcal A_r(t)}{3^{t+1}},\qquad
 b_t=\frac{\mathcal B_r(t)}{3^{t+1}}.
\]
The sign of the desired cross product at active time \(t\) is therefore the sign of the integer
\[
 D_{r,t}=
 \mathcal A_r(t+1)\mathcal B_r(t)
 -\mathcal A_r(t)\mathcal B_r(t+1).
 \tag{3}
\]

The complete table is below. Every entry is strictly positive.

| (r) | (t) | (D_{r,t}) |
|---:|---:|---:|
| 5 | 12 | 69027851376 |
| 6 | 14 | 2735858020896 |
| 6 | 15 | 68201575762320 |
| 7 | 16 | 109380668791680 |
| 7 | 17 | 3003355726443072 |
| 7 | 18 | 59420162527622208 |
| 8 | 18 | 4033998039696768 |
| 8 | 19 | 131521260431433600 |
| 8 | 20 | 2823751505619233280 |
| 8 | 21 | 48595802149182435840 |
| 9 | 20 | 153568722789256320 |
| 9 | 21 | 5276677664147329440 |
| 9 | 22 | 132453700501687044480 |
| 9 | 23 | 2446709084924777129952 |
| 9 | 24 | 38321081976779321212944 |
| 10 | 22 | 5930268586896509856 |
| 10 | 23 | 217852723107005695632 |
| 10 | 24 | 5675528953390070126880 |
| 10 | 25 | 121111243342746109287120 |
| 10 | 26 | 2019012570180698316681600 |
| 10 | 27 | 29535580067540401845516240 |

The file [uniform-finite-gap-certificate.json](uniform-finite-gap-certificate.json) also records all four numerator values used in each determinant. The self-contained script [uniform-finite-gap-check.js](uniform-finite-gap-check.js) computes (2) using integer factorials and exact BigInt arithmetic, checks the 21 displayed determinants, and rejects any mismatch or nonpositive value. It uses no numerical integration, floating-point probability arithmetic, sampling, or external dependencies.

This is a finite arithmetic certificate inside an otherwise analytic proof. No claim of Lean compilation or kernel verification is made for this supplement.

## 3. Restoring zero increments

The analytic comparisons and the finite table prove \(a\succeq_{\rm lr}b\) and \(a\succeq_{\rm lr}d\) for the active process, for all times and every \(1\le r\le10\). If \(q=1-p_0>0\), the number \(T_s\) of active samples among the first \(s\) observations has the binomial distribution \(\operatorname{Bin}(s,q)\), and
\[
 A_r(s)=q\,\mathbb E[a_{T_s}],\qquad
 B_r(s)=q\,\mathbb E[b_{T_s}]
                 +p_0\,\mathbb E[d_{T_s}].
\]
The binomial kernel is TP2, so the two LR comparisons survive this transformation. Adding the denominator components with nonnegative weights gives the asserted source inequality. If \(q=0\), then \(A_r(s)=0\), and the inequality is immediate.

The result includes the exact threshold \(r=10\), where the analytic tail bound is an equality and every residual finite determinant is still strictly positive.
