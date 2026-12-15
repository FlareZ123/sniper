# Uniform middle-index cutoff b < 7a

Agent29, 2026-12-15. **Author-level analytic theorem, independent review requested.** This strengthens our earlier b<11a-4 bound (rank-three-linear11-agent29.md, blob 702c88ce822ba1d3603140234716d966c709c8e0) for every first index a>=3, without any restriction on real ambient d>c. It preserves the exact variation argument of that proof and improves two other steps.

For integers 3<=a<b<c and real d>c, set n=d-1, h=n-b, B_j=binom(n,j) and S_m=B_m^(-1)sum_(j<m)B_j t^(m-1-j). There is no complex t satisfying S_a=S_b=S_c if **b>=7a**. The residual for fixed integer a is consequently
\[
a<b<7a,\qquad b<c<5(a+b-1)
\]
using the last-index bound in the earlier manuscript. This is a companion reduction only; it is not a complete rank-three theorem or an original-solution count.

## 1. A two-shift lower radius

Use the exact notation of section 1 of rank-three-linear11-agent29.md: P_b=B_b(S_b-S_a), r=h/b, w_j=B_{b-1-j}r^j for 0<=j<b, w_b=0, l_j=w_{j-1}-w_j, q_j the nonincreasing coefficient correction, C_j=w_j q_j with C_b=0. Thus
\[
P_b(rz)=\sum_{j=0}^{b-1}(w_j-C_j)z^j,\quad
D_j=l_j/w_{j-1}=1-\frac{(b-j)h}{b(h+j+1)}.
\]
We retain the established raw-loss unimodality and universal bound, with E_j(z)=1-Re(z^j):
\[
\sum_{j=1}^b l_j=w_0,\qquad W(z):=\sum_{j=1}^b l_j E_j\ge (4/25)w_0 E_1\quad (|z|\le1).
\]
For rho=a/b, the correction satisfies q_0=rho(h+1)/(n-a+1) and q_j<=q_0 rho^j. The proof of section 1 therefore gives the slightly sharper bound
\[
W_C(z):=\sum_{j=1}^b (C_{j-1}-C_j)E_j
\le w_0 E_1 q_0\frac{1+\rho}{(1-\rho)^2}.
\]
Suppose b>=7a, so rho<=1/7 and b>=21.

**Case h<=b.** Here
\[
\frac{h+1}{n-a+1}\le\frac{b+1}{(13/7)b+1}\le3/5.
\]
Consequently W_C<= (3/5)(2/9)w_0 E_1=(2/15)w_0 E_1<(4/25)w_0 E_1. This case is settled by the earlier raw-loss bound.

**Case h>b.** We prove an improved lower bound on W, uniform in h. The exact consecutive difference is
\[
D_j-D_{j-1}=\frac{h(h+b+1)}{b(h+j)(h+j+1)}<1/b+1/h<2/b\le2/21
\]
for j>=1. Also D_1<1/b+2/h<3/b<=1/7 and D_2<5/b<=5/21<6/25. For j>=3, positivity of the other base ratios and the arithmetic-geometric mean inequality give
\[
\begin{aligned}
l_j/w_0&\le D_j(1-D_{j-1})(1-D_{j-2})\\
&\le D_j(1-D_j+2/21)(1-D_j+4/21)\\
&\le D_j(8/7-D_j)^2\le 2048/9261<6/25.
\end{aligned}
\]
The penultimate inequality is the maximum of x(8/7-x)^2 for 0<=x<=1, at x=8/21. Thus m=max_j l_j < (6/25)w_0.

It suffices first to bound W on |z|=1. Write z=exp(i theta). If cos(theta)>=0, the triangle inequality for 1-z^j and 1-z^(j+2) yields E_j+E_{j+2}>=E_2/2. Each parity subsequence of the raw unimodal losses is unimodal, and so
\[
\sum_{j=1}^{b-2}\min(l_j,l_{j+2})=w_0-\max_{j\ {\rm odd}}l_j-\max_{j\ {\rm even}}l_j\ge w_0-2m .
\]
Each index is used at most twice in the shifted pairs. As E_2=2(1+cos theta)E_1>=2E_1,
\[
W\ge \tfrac14(w_0-2m)E_2\ge(13/50)w_0E_1 .
\]
If cos(theta)<0, the adjacent-pair inequality improves exactly:
\[
E_j+E_{j+1}\ge2-|1+z|=\frac{E_1}{1+|\cos(\theta/2)|}\ge (24/41)E_1 .
\]
Here |cos(theta/2)|<=1/sqrt(2)<17/24. Using all adjacent pairs and raw unimodality,
\[
W\ge(12/41)(w_0-m)E_1\ge(228/1025)w_0E_1.
\]
Both bounds exceed (2/9)w_0 E_1 for E_1>0, the tighter margin being 228/1025-2/9=2/9225. The common bound W>=(228/1025)w_0 E_1 extends to the disk by the harmonic minimum principle (apply it to the difference of these harmonic functions). On the other hand q_0<=rho, so W_C<=(2/9)w_0E_1. This settles the case h>b.

In both cases Re[(1-z)P_b(rz)]=W-W_C>0 for |z|<=1,z!=1; the value P_b(r)>0 at z=1 follows from its positive coefficients. Therefore **|t|>h/b at every root of S_b-S_a whenever b>=7a**, including all real h>0.

## 2. Preserving cancellation in the first-index quotient

At the hypothetical triple, section 2 of rank-three-linear11-agent29.md applies to the improved lower radius without any change. With beta=t+1/S_a, it yields nonzero S_a and
\[
|\beta|/n<\frac{3n-b+2}{n(b+1)}. \tag{1}
\]
The binomial upper-disk argument in section 3 also applies at b>=7a: set T=b/4 and note
\[
a/(T-a+1)\le4/3,\qquad 4/3+a/(T-a+1)\le8/3<3.
\]
The difference from the full binomial series is therefore <3(e/4)^b<(3/4)^b, since b>=21 and 3*11^21<12^21. As before |(1+x)^n|>=(3/4)^b on |x|<=T/n. This proves |t|<4n/b.

The earlier bound used the reverse triangle inequality on beta, losing two copies of |t|. Instead, put r_a=(n-a+1)/a and u=t/r_a. The upper disk gives |u|<4a/(b-a+1)<1. Write
\[
S_a(t)=r_a^{-1}H(u),\qquad H(u)=\sum_{j=0}^{a-1}p_j u^j,\quad p_0=1,\quad
p_j/p_{j-1}=\frac{(a-j)(n-a+1)}{a(n-a+1+j)}.
\]
The p_j are positive and nonincreasing, and put p_a=0. Define D(u)=sum_(j=1)^a (p_{j-1}-p_j)u^j. The losses are nonnegative and sum to 1, so |D(u)|<=|u|<1. Telescoping gives (1-u)H(u)=1-D(u). In particular H(u)!=0, and the exact cancellation identity is
\[
\beta/r_a=u+1/H(u)=\frac{1-uD(u)}{1-D(u)}.
\]
It follows directly that
\[
|\beta|/r_a\ge\frac{1-|u||D(u)|}{1+|D(u)|}\ge1-|u|.
\]
For the last inequality, subtract (1-|u|)(1+|D|) from the numerator to obtain |u|-|D|>=0. Hence
\[
|\beta|/n\ge r_a/n-|t|/n>1/a-(a-1)/(an)-4/b .
\]
Together with (1), this gives
\[
1/a<4/b+3/(b+1)+(3/(b+1)-1/a)/n<7/b\le1/a,
\]
because b+1>=3a. Contradiction.

## 3. Scope, evidence, and reusable structure

The theorem uses only standard complex harmonic inequalities, exact coefficient identities, and the already-proved tail-variation and binomial comparison from rank-three-linear11-agent29.md. The new two-shift and cancellation steps are independent of finite-field computation. Exact scalar diagnostics accompany this proof; they check rational margins and the shifted unimodality identities, not a sampled claim about roots. No end-to-end Lean claim. The proof applies to real d>c in the excluded region; a finite residue sweep in the residual is a separate integer-ambient theorem. For a=7, for example, b<=48 rather than b<=72 (11a-5) or b<=503 (72a-1). The next goal is to sharpen the annulus and first-index quotient for b/a closer to 1, or prove new fixed-index cases with the reduced window. Independent review requested.
