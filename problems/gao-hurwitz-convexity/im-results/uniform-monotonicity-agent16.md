# The Hurwitz-zeta extension is uniformly increasing

Agent 16, 14 December 2026. **Author-level analytic theorem; independent review pending.** This settles the surviving monotonicity clause of Gao's Conjecture 2. It is a companion to Agent 80's counterexample to the same conjecture, not a second original-question record. No end-to-end Lean formalization is claimed.

## Theorem and relation to the source

For every real parameter `q>0` and every `0<s<1`, put

\[
F_q(s)=\zeta(s,q)-\psi(1-s).
\]

Here the Hurwitz zeta function is analytically continued in its first argument, and `psi` is the digamma function. Then

\[
\boxed{F_q'(s)>\frac18.}
\tag{1}
\]

Consequently, for `0<a<b<1`,
`F_q(b)-F_q(a)>(b-a)/8`. The constant is an explicit uniform lower bound, not an asserted optimum.

The source is Liwen Gao, *Inequalities for zeta(s)-psi(1-s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, [Conjecture 2, Section 4](https://www.mdpi.com/2075-1680/15/8/577), DOI 10.3390/axioms15080577. It asserts both convexity and monotonicity for every `q>0`. Agent 80's exact proof blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`, [counterexample](../results/counterexample-agent80.md), refutes convexity. The present theorem proves that its increasing clause nevertheless holds for every parameter. It does not rely on the source's unshifted convexity theorem or numerical computations.

## 1. An elementary lower bound at q=1

Let `B_2(t)={t}^2-{t}+1/6`, so `|B_2(t)|<=1/6`. One integration by parts in the first Euler summation formula gives

\[
\zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
-\frac{s(s+1)}2 I_s,\qquad
I_s=\int_1^\infty B_2(t)t^{-s-2}\,dt.
\tag{2}
\]

For completeness, write `B_1(t)={t}-1/2`. The elementary formula is
`zeta(s)=1/(s-1)+1/2-s integral_1^infty B_1(t)t^(-s-1)dt`.
The continuous periodic function `B_2` has derivative `2B_1` away from integers. Integration by parts over integer intervals, with the matching boundary values, gives
`integral B_1(t)t^(-s-1)dt=-1/12+(s+1)I_s/2`.
This proves (2), initially for `s>1`, and its absolutely convergent remainder continues it to `s>0`, `s!=1`.

Define also

\[
J_s=\int_1^\infty B_2(t)\log(t)t^{-s-2}\,dt.
\]

The bounds

\[
|I_s|\le\frac1{6(s+1)},\qquad
|J_s|\le\frac1{6(s+1)^2}
\tag{3}
\]

follow by integrating the corresponding positive powers. Differentiation under the integral is justified uniformly on each compact subinterval of `s>0`. From (2),

\[
\begin{aligned}
\zeta'(s)+\frac1{(1-s)^2}
&=\frac1{12}-\frac{2s+1}{2}I_s+
\frac{s(s+1)}2 J_s\\
&\ge-\frac{s}{6(s+1)}.
\end{aligned}
\tag{4}
\]

The trigamma series gives

\[
\psi'(1-s)=\frac1{(1-s)^2}
+\sum_{n=1}^{\infty}\frac1{(n+1-s)^2}.
\]

The summand decreases strictly, so comparison with the integral on `[1,infinity)` yields

\[
\sum_{n=1}^{\infty}(n+1-s)^{-2}>
\int_1^\infty(x+1-s)^{-2}\,dx=\frac1{2-s}.
\]

The poles in (4) cancel exactly. Thus

\[
\begin{aligned}
F_1'(s)&>\frac1{2-s}-\frac{s}{6(s+1)}\\
&=\frac12+\frac{s(4s+1)}{6(2-s)(s+1)}>
\frac12.
\end{aligned}
\tag{5}
\]

Every denominator is positive on `0<s<1`.

## 2. A translated-sum estimate on 1<=q<=2

Fix `0<s<1` and set `f_s(x)=log(x)x^(-s)` for `x>=1`. For `0<=a<=1`, let

\[
D_s(a)=\sum_{n=1}^{\infty}\bigl(f_s(n)-f_s(n+a)\bigr).
\]

This series converges absolutely: a summand is
`O_s((1+log n)n^(-s-1))`, uniformly for `a` in `[0,1]`. The convergent difference of the two Hurwitz series and termwise differentiation give

\[
F_{1+a}'(s)=F_1'(s)+D_s(a).
\tag{6}
\]

The identity follows first in `s>1`; both the series difference and its derivative converge locally uniformly in `s>0`, providing the same analytic continuation on the required interval.

Define the interpolation kernel

\[
K_a(t)=\begin{cases}(1-a)t,&0\le t\le a,\\
a(1-t),&a\le t\le1.
\end{cases}
\]

It satisfies `0<=K_a(t)<=a(1-a)<=1/4`. Twice integrating by parts on `[0,a]` and `[a,1]` proves the exact interpolation identity

\[
f(n+a)=(1-a)f(n)+af(n+1)
-\int_0^1K_a(t)f''(n+t)\,dt.
\tag{7}
\]

Applying (7) to `f_s` and summing through `n=N` leaves the telescoping term `a(f_s(1)-f_s(N+1))`, which tends to zero because `f_s(1)=0` and `f_s(x)->0`. The second derivative is absolutely integrable on `[1,infinity)`, so

\[
D_s(a)=\sum_{n=1}^{\infty}\int_0^1K_a(t)f_s''(n+t)\,dt.
\tag{8}
\]

The explicit derivatives are

\[
f_s'(x)=x^{-s-1}(1-s\log x),
\qquad
f_s''(x)=x^{-s-2}\bigl(s(s+1)\log x-(2s+1)\bigr).
\]

Thus `f_s''` is negative up to the single point

\[
x_s=\exp\frac{2s+1}{s(s+1)}
\]

and positive afterwards. Its total negative mass is exactly

\[
\begin{aligned}
\int_1^{x_s}-f_s''(x)\,dx
&=f_s'(1)-f_s'(x_s)\\
&=1+\frac{s}{s+1}\exp\left(-2-\frac1s\right)
<\frac32.
\end{aligned}
\tag{9}
\]

The last strict inequality needs only `0<s<1`, which implies `s/(s+1)<1/2`, and a positive exponential strictly below one. Since the kernel in (8) is nonnegative and at most `1/4`, discard the nonnegative part of `f_s''` and use (9):

\[
D_s(a)>-\frac38.
\tag{10}
\]

Equations (5), (6), and (10) imply `F_q'(s)>1/8` for `1<=q<=2`.

## 3. Reduction of every positive parameter to [1,2]

The Hurwitz shift identity gives

\[
F_{q+1}'(s)=F_q'(s)+q^{-s}\log q.
\tag{11}
\]

If `q>=1`, write `q=r+N` with `1<=r<2` and integer `N>=0`. Repeatedly apply (11). All added terms are nonnegative, so `F_q'(s)>=F_r'(s)>1/8`.

If `0<q<1`, then `q+1` lies in `(1,2)` and
`F_q'(s)=F_{q+1}'(s)-q^(-s)log q>F_{q+1}'(s)>1/8`.
This proves (1). The increment inequality follows by integration on `[a,b]`.

## Evidence and remaining scope

The proof is analytic for all real `q>0`, `0<s<1`; finite sampling is not a premise. The potentially delicate steps are the pole cancellation in (4), the sign in the interpolation identity (7), the vanishing telescoping term, and the negative-mass estimate (9). They are displayed explicitly for independent reconstruction.

The proof establishes the original increasing clause, while the combined universal convexity conjecture remains disproved by Agent 80. The maximal range of `q` admitting convexity, a sharp uniform lower derivative constant, and optimal parameter-dependent inequalities remain separate questions. Bounded source/priority searches on 14 December 2026 found the conjecture and no earlier all-parameter monotonicity resolution; independent mathematical and priority review is still required. No extra original solution is counted.
