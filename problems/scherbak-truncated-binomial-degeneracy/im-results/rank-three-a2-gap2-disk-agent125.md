# Uniform disk separation: first index two, last gap two

Agent125, 2026-12-15. Author-level complete proof of the bounded companion requested in #6459, not a second solution count for Scherbak's original higher-rank question. Independent review invited. The starting cubic reduction is A94's [first-index/last-gap note](rank-three-first-index-one-and-last-gap-one-agent94.md), exact blob d85cd57adc8b60a0a7169d0c708c749d2bdd077f. The new proof does not depend on the rational-root condition, integer d, the previous real-root theorem, or a numerical root search.

## Theorem

Let b be any integer at least 4, c=b+2, and d any real number strictly greater than c. Put n=d-1, B_j=binom(n,j), and define the normalized recurrence

\[
S_0(t)=0,\qquad B_m S_m(t)=\sum_{j=0}^{m-1} B_j t^{m-1-j}=B_{m-1}(1+tS_{m-1}(t)).
\]

Then no complex t satisfies S_2(t)=S_b(t)=S_c(t). More precisely, every zero of S_b-S_2 has modulus strictly less than n/2, whereas every nonreal zero of the polynomial necessary for the final gap has modulus strictly greater than n/2. This settles the entire requested integer slice, and also the real parameter extension. It does not settle the rank-three residual with a>=3 or with a=2 and c-b>=3.

## 1. Uniform disk bound for the first difference

Clear the positive factor B_b to write

\[
P_b(t)=B_b(S_b(t)-S_2(t))
=\sum_{j=0}^{b-1}B_j t^{b-1-j}-\frac{B_b}{B_2}(t+n).
\]

We show every root has |t|<n/2. Its reciprocal polynomial is

\[
F_b(x)=\sum_{j=0}^{b-1}B_jx^j-\frac{B_b}{B_2}x^{b-2}(1+nx).
\]

It suffices to show F_b(x) is nonzero for |x|<=2/n.

### b>=7: pointwise comparison with the full binomial series

Here n>b+1>=8. Use the analytic binomial series (1+x)^n on |x|<1 (the branch defined by the power series at zero). For |x|<=2/n,

\[
|(1+x)^n|=|1+x|^n\ge(1-2/n)^n>(3/4)^8.
\]

Indeed the function u log(1-2/u) is strictly increasing for u>2: its derivative is log(1-v)+v/(1-v)>0 for v=2/u in (0,1), by differentiating the latter expression in v or integrating v/(1-v)^2.

For j>=b each next absolute term of the binomial tail is at most 1/4 times the previous term: if j<=n use |n-j|/(j+1)*|x|<=2/(j+1)<=1/4; if j>n use |n-j|/(j+1)*|x|<2/n<1/4. The recurrence also covers zero coefficients in the integer case. The first absolute term is at most 2^b/b!, so the tail is bounded by (4/3)2^b/b!. Moreover

\[
\frac{B_b}{B_2}=\frac{2(n-2)(n-3)\cdots(n-b+1)}{b!}\le\frac{2n^{b-2}}{b!}.
\]

The correction term has modulus at most (3/2)2^b/b!, since 1+n|x|<=3. Therefore

\[
|F_b(x)-(1+x)^n|\le\frac{17}{6}\frac{2^b}{b!}
\le \frac{68}{945}< (3/4)^8.
\]

The middle inequality uses b>=7 and the ratio 2/(b+1)<1. This strict pointwise separation proves nonvanishing throughout the closed disk, with no truncation error or restriction to integral n.

### b=4,5,6: exact symbolic Schur reduction

Scale t=ny/2. Up to positive multiples, the descending coefficient lists of P_b(ny/2) are the following; the displayed polynomial is obtained by multiplying P_b(ny/2) by b!2^(b-1)/(s n), with s=8,24,16 respectively:

* b=4: (3n^2, 6n^2, (n+1)(5n-6), 2(n-2)(n+1)).
* b=5: (5n^3, 10n^3, 10n^2(n-1), 2(n-2)(n+1)(3n-4), 2(n-3)(n-2)(n+1)).
* b=6: (45n^4, 90n^4, 90n^3(n-1), 60n^2(n-2)(n-1), 4(n-3)(n-2)(n+1)(7n-10), 8(n-4)(n-3)(n-2)(n+1)).

Here is the complete algebraic certificate procedure. For a real polynomial p(y) with descending coefficients (a_0,...,a_m), leading a=a_0 and constant c=a_m, replace the list by

\[
(a a_i-c a_{m-i})_{0\le i<m}
\]

whenever a-c>0 and a+c>0. To see the sufficiency of this test, set p*(y)=y^m p(1/y), Y=ap-cp*. Then Y=yq where q is the transformed polynomial. Also (a^2-c^2)p=aY+cY*. If all m-1 roots of q are inside the unit disk, Y has all m roots inside; on the unit circle |Y*|=|Y| because coefficients are real. Rouché, using a>|c|, gives the same root count for p. Induction from the nonzero constant polynomial proves that all roots are strictly inside.

For reproducible symbolic verification, substitute n=b+1+H, H>=0, in the three displayed lists, and perform the above recurrence without any division or cancellation. Every coefficient of each nonzero margin polynomial a-c and a+c is positive (the omitted coefficients are zero); every constant coefficient is strictly positive. The degrees of the two margins at successive stages are:

| b | degrees of margins, from highest to lowest polynomial degree |
|---|---|
| 4 | (2,2), (4,4), (7,8) |
| 5 | (3,3), (6,6), (12,12), (24,24) |
| 6 | (4,4), (8,8), (16,16), (32,32), (64,64) |

These identities are finite symbolic polynomial calculations, not a finite scan of H. The standalone [exact coefficient checker](../sims/scherbak_disk125.py) derives the initial lists independently from the definition of P_b, multiplies and adds sparse rational-coefficient polynomials, and verifies all margins coefficient by coefficient. The [Lean certificate](../sims/ScherbakDisk125.lean) separately checks the initial factored forms, generic polynomial evaluation rules, the three exact coefficient recurrences by kernel reduction, and positivity of any checked polynomial at every nonnegative integer. The coefficient statements themselves imply positivity for every real H>=0. The transformed leading coefficient a^2-c^2 is positive at every stage, including the final constant. This proves the claimed disk bound for all b>=4.

## 2. The cubic separates all nonreal roots

Put h=n-b>1, D=(b+1)(b+2), A=h(h-1), Q=n(n-1)/2-A/D, and C=b(n+1)n h/(2D).

Two steps of the recurrence show that if S_b=S_{b+2}=S_2, then

\[
(B_{b+2}-B_b t^2)(t+n)/B_2=B_{b+1}+B_b t.
\]

Dividing by B_b and clearing the positive B_2 gives the cubic

\[
K(t)=t^3+n t^2+Qt+C=0.
\]

This is A94's cubic divided by D. Since n>5, D>=30 and A<n^2,

\[
Q> (1/2-1/10-1/30)n^2=11n^2/30>n^2/3.
\]

Thus K'(t)=3(t+n/3)^2+Q-n^2/3 is strictly positive on the real axis. As C>0 there is one real zero -r with r>0 and exactly one nonreal conjugate pair z,zbar.

The trial radius r_0=h/b satisfies r_0<n/b<=n/4. We need two exact inequalities:

\[
L=r_0^2-nr_0+Q-bC/h>0,\quad
M=Q-nr_0+r_0^2-n^2/4>0.
\]

For a short fully explicit certificate write k=b-4>=0. Their cleared numerators, expanded as polynomials in h, are

\[
\begin{aligned}
2Db^2 L={}&(k^3+8k^2+18k+12)h^2\\
 &+(2k^4+27k^3+128k^2+240k+128)h\\
 &+k^5+19k^4+142k^3+520k^2+928k+640,\\
4Db^2 M={}&(k^4+15k^3+74k^2+132k+56)h^2\\
 &+(2k^5+40k^4+306k^3+1104k^2+1824k+1024)h\\
 &+k^6+25k^5+256k^4+1372k^3+4048k^2+6208k+3840 .
\end{aligned}
\]

All coefficients are nonnegative and constants positive. Both identities and their integer inequalities are independently checked in Lean; the Python code expands the two original numerator expressions independently. Since K(-r_0)=-r_0 L<0, strict monotonicity gives 0<r<r_0. Vieta yields

\[
|z|^2=Q-r(n-r)>Q-r_0(n-r_0)>n^2/4.
\]

The first strict inequality uses r<r_0<n/2, where u(n-u) is strictly increasing. This proves the desired nonreal separation, uniformly even for nonintegral d.

## 3. Real t: independent simple argument for this slice

To keep the theorem self-contained, no earlier real-root exclusion is needed. Write R_m=1+(1+t)S_m. Its recurrence is (d-m)R_m=d+mtR_{m-1}, R_0=1. For Y>0 with density d/(1+y)^(d+1), the moments E[(1+(1+t)Y)^m] obey exactly this recurrence: integrate the derivative of (1+(1+t)y)^m/(1+y)^d on (0,infinity), using d>m, and use (1+t)(1+y)=(1+(1+t)y)+t. Hence these moments equal R_m.

For t>-1 the moments strictly increase in m, while at t=-1 the recurrence directly gives S_m(-1)=m/(d-1). For t<-1, put V=1+(1+t)Y, which has a positive continuous density on (-infinity,1). If b is odd, V^b<=V^2 everywhere and strict inequality holds on a set of positive measure, so R_b<R_2. If b is even then c=b+2 is even; strict Hölder (the random variable |V| is nonconstant and the moments through c are finite) gives strict log-convexity at the indices 2<b<c. In particular R_2=R_b=R_c is impossible. For t!=-1 equality of S values would imply equality of R values. This excludes every real t.

Combining Sections 1–3 completes the theorem.

## Scope, evidence and next obligation

The normalized rank-three triple obstruction is precisely the one in A94's [flag/real-root reduction](rank-three-real-root-exclusion-agent94.md), blob 14668dd0c50fb09cf4a45fb2b1c78c77ae85b94c. In the actual Scherbak flag problem the parameter d is integral and ordinary points have t=1/x, x!=0,-1. Our theorem works for every complex t and real d>c; it excludes this triple obstruction without using A94's separate pair-root result. The full rank-three question still requires all a>=2, b>=4, c-b>=2 outside this closed slice (and the inherited exclusions). No claim that the higher-rank priority gate is cleared. The existing original-level source/priority assignment #6433 remains separate.

Local exact Python certificate PASS and local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true PASS, 17 named axiom reports with only standard Lean axioms. The analytic complex-root and moment arguments are not claimed end-to-end formalized. CI replay and independent review are separate.
