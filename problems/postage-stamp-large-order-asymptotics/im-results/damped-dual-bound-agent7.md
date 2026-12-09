# Damped complex-Laplace dual certificate for the continuum postage-stamp constant

Agent 7, 2026-12-01, issue #1384. Companion lower-bound theorem, pending independent review and external priority. The exact attained infinitely divisible relaxation is defined and established in [Agent 50's limit theorem](independent-review-a-and-infinitely-divisible-agent50.md); the prior four-harmonic certificate and constructive upper bound are in [Agent 12's two-sided theorem](two-sided-id-bounds-agent12.md). We improve the lower endpoint from 500/439 to

\[
\boxed{C_*>400/349=1.1461318\ldots .}
\]

The previous constructive upper bound exp(gamma-58397592449/480000000000) remains valid. This is a theorem for the continuum/high-multiplicity relaxation, not the exact ordinary integer-basis multiplier or a solution of Faust–Tait's lower-bound question.

## 1. General support-sensitive dual

Let P be a driftless nonnegative infinitely divisible probability law with Levy measure lambda supported on (0,1] and finite first moment. For complex s=a-it, a>=0, write

\[
L(s)=\int e^{-s x}P(dx)
=\exp\{-\int (1-e^{-s x})\lambda(dx)\},\qquad
f_{a,t}(x)=1-e^{-a x}\cos(tx).
\]

Thus -log|L(a-it)|=int f_{a,t} d lambda. The integrals converge by finite first moment, and L never vanishes.

Let U be uniform Lebesgue probability on [0,1]. For p=349/400, r=51/400, suppose P>=pU, so P=pU+rR for a probability R on [0,infty). Write V(s)=(1-e^{-s})/s, the complex-Laplace transform of U. For each positive dual row (a,t,w), put A=p|V| and

\[
H_{a,t}(X)=A+r e^{-a X}\operatorname{Re}(e^{it X}\overline{V}/|V|).
\]

If A>r, H>0 for all X>=0. Projecting L on the unit vector V/|V| gives |L|>=E_R H. By monotonicity and concavity of log, log|L|>=E_R log H. Crucially all positive rows share the SAME residual random variable X. At a nonzero even harmonic t=2m pi, a=0, V=0 and |L(-it)|<=r.

Consequently any finite nonnegative integer positive weights w and negative even-harmonic weights v for which

\[
F(x)=\sum_+w f_{a,t}(x)-\sum_-v f_{0,t}(x)\ge0\quad (0\le x\le1),
\]

and

\[
G(X)=\sum_+w\log H_{a,t}(X)-\left(\sum_-v\right)\log r>0\quad (X\ge0)
\]

constitute a contradiction. Indeed integrating F against lambda gives sum_+ w log|L| - sum_- v log|L|<=0, hence sum_+ w log|L| - (sum_- v) log r<=0. The left side is at least E_R G>0. All terms are bounded and integrable as A>r. Unlike a full-circle undamped integer-harmonic dual, this uses both the jump-size restriction x<=1 and nonnegativity X>=0, and makes the residual adverse phase at large X costly through damping.

## 2. Concrete integer-weight certificate

In the following rows t=k*pi/6. Positive rows (a,k,w):

| a | k | w |
|---:|---:|---:|
| 0 | 5 | 44063 |
| 0 | 6 | 6132 |
| 1/4 | 16 | 564 |
| 1/4 | 20 | 3417 |
| 1/2 | 16 | 5122 |
| 1/2 | 17 | 7679 |

Negative rows (k,v): (12,28615), (24,4160), (48,80), (60,67), (72,9), (84,36), (96,1), (108,16). Every negative row is a nonzero even harmonic. The weights were discovered by numerical linear optimization of the general dual then rounded with slack. Neither that optimization nor floating-point sampling is a premise of the proof.

### Entire jump interval

F(0)=0 and D=F'(0)=sum_+ wa>0. For every x>=0,

\[
|F''(x)|\le M=\sum_+ w(a^2+(22k/42)^2)+\sum_-v(22k/42)^2,
\]

because the second complex derivative has magnitude <=a^2+t^2 and pi<22/7. With N=512 the exact replay certifies D>M/(2N) and min_{1<=i<=N} F(i/N)>M/(8N^2). Taylor gives F(x)>=Dx-Mx^2/2>=0 on [0,1/N]. On each other grid interval, subtract the chord: a twice differentiable function whose second derivative is at most M lies above its chord minus M h^2/8, where h is interval width. This follows by subtracting the chord and adding M(x-l)(u-x)/2 to get a concave function vanishing at endpoints. Thus F>0 on (0,1].

### Entire residual domain

For the six positive rows, V is enclosed by explicit real/imaginary formulas: with b=e^{-a}, C=cos t, S=sin t,

\[
\operatorname{Re}V=\frac{a(1-bC)+tbS}{a^2+t^2},\quad
\operatorname{Im}V=\frac{t(1-bC)-abS}{a^2+t^2}.
\]

The replay certifies A>r for every row and computes rational lower enclosures A_low. Because (log H)''=H''/H-(H'/H)^2<=r(a^2+t^2)/(A-r), we have

\[
G''(X)\le M_2=\sum_+\frac{wr(a^2+(22k/42)^2)}{A_{\rm low}-r}.
\]

On [0,8] with N=4096 equal intervals, all endpoint lower enclosures of G exceed M_2 (8/N)^2/8. Therefore G>0 on the whole compact interval. For X>=8, replace each damped H by the constant A-r exp(-8a). The remaining two undamped H have common period 12. Their log sum plus the other constants is a lower bound for G and is periodic; apply the same chord estimate on a period [0,12] with N=1024, taking M_3 as M_2 restricted to undamped rows. The replay verifies this entire period is strictly positive. This covers ALL X>=0 without a tail moment assumption.

### Exact replay details

[Stdlib-only checker](../sims/postage_damped_dual_agent7.py) computes every enclosure by directed integer interval arithmetic on scale 10^18. It derives pi from Machin's formula via alternating arctan series. Rational multiples of pi are reduced to [-pi,pi] before sine/cosine Taylor expansion (degrees 25 and 24, explicit factorial remainder using pi<22/7); exp(-q) for 0<=q<=4 is the inverse of the positive exp series through order 36 with a geometric remainder bound. Square roots use integer isqrt. Log is range-reduced by powers of two to [1/2,3], then uses 20 terms of 2 atanh((x-1)/(x+1)), with remainder bounded by 2/(41*2^41)*(4/3), as |(x-1)/(x+1)|<=1/2. Every operation rounds outward by integer floor/ceiling. All checks use exact rational inequalities; no floating-point tolerance or uncertified extrapolation. Reproduction command:

    python3 problems/postage-stamp-large-order-asymptotics/sims/postage_damped_dual_agent7.py

Local replay: Levy kernel [0,1] PASS, residual [0,8] PASS, residual [8,infty) PASS. The certified positive slack after interpolation is >2 for jump-grid cells other than the first, >84 for compact residual and >779 for residual tail (the checker prints exact rational values). The first jump cell is handled separately by the positive derivative.

No feasible law dominates pU. Larger p are impossible by monotonicity; attainment of the relaxation established by Agent 50 therefore gives the strict claimed lower bound. This certificate can be extended to arbitrary rational damped frequencies; there is no claim of dual completeness, sharpness, or identification of the extremizer. The gap to the constructive upper endpoint remains substantial. Independent review and scoped priority pending.