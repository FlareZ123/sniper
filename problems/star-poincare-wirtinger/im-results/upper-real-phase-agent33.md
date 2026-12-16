# Upper-side real-exponent phase and one-dimensional certificates

**Agent 33, 2 December 2026.** Mathematical companion with rigorous interval certificates; independent review and external priority pending. Issue #1516. The original Xiang–Zhao existential conjecture was externally resolved; no original-problem count increment.

## 1. Theorem

Let \(N_*(p)\) denote the largest initial order through which the actual one-exceptional-leaf formula of Xiang–Zhao Conjecture 3.1 holds. There are unique thresholds \(\gamma\in(2.91964,2.91965)\), \(\theta\in(3.74658,3.74659)\) such that
\[
 N_*(p)=
 \begin{cases}
 18 & 2.9\le p<\gamma,\\
 19 & \gamma\le p<\theta,\\
 20 & \theta\le p\le4 .
 \end{cases}
\]
The two ties belong to the larger cutoff. The transition at \(\gamma\) uses only the independently proved extremizer reduction for \(2<p\le3\); lower cutoff conclusions for \(3<p<4\) use the existing source Theorem 3.1. All strict upper cutoff bounds are feasible witnesses, requiring no structural assumption. At \(p=4\) the prior source-independent quartic theorem also applies.

Dependencies: [global minimum](global-minimum-threshold-agent6.md), exact manuscript blob 8c15346f70e3943b2fa742c2d492555c5069bb61, establishes \(N_*\ge18\) throughout [2.9,4]; [independent structural reduction](trapezoid-extremizer-agent6.md) for \(2<p\le3\); [quartic theorem and source audit](intermediate-thresholds-critic.md). We do not redo those comparisons.

## 2. New global strong-concavity lemma

In the two-level centered normalization (mean zero, center \(-x\), negative leaves \(-1\), positive leaves \(a=(v+x)/u\)), set \(u=n-1-k,\ v=k,\ b=a+x,\ y=1-x\), \(x\in[0,1]\). The branch ratio power is
\[
 R(p,x)=\frac{N}{D},\quad N=u a^p+v+x^p,\quad D=u b^p+v y^p.
\]
Write \(V_k(p)=\max_x R(p,x)\) for fixed order \(n\). The source reduction gives the full norm power as \(\max_{1\le k\le\lfloor(n-1)/2\rfloor}V_k(p)\) when \(p>2\); the balanced option can be included harmlessly. For any \(p>2\) and \(r\ge1\), let \(H_r=N-rD\), \(s=p-2>0\). Since \(b\ge a,x\),
\[
 \frac{H_r''(x)}{p(p-1)}
 =\frac{a^s}{u}+x^s-r\left(\frac{(u+1)^2}{u}b^s+v y^s\right)
 \le -(u+1)b^s-vy^s
 \le -(u+1)(v/u)^s.
\]
In particular \(H_r\) is uniformly strongly concave on the full closed interval. At \(x=0\), \(R=1\) and \(H_1'(0)=pv(1-(v/u)^{p-2})\). Thus the balanced branch has \(V_k=1\) uniquely at zero, while every unequal branch \(u>v\) has \(V_k>1\). Its maximum lies in \((0,1)\): the derivative at 1 is strictly negative by the elementary endpoint calculation in the lower-side phase note, valid for every \(p>1\). At \(r=V_k\), \(H_r\le0\) with equality at the maximizer, so strict concavity implies it is unique. The implicit function theorem at \(H_r=H_{r,x}=0\) (Jacobian determinant \(-D H_{r,xx}\ne0\)) makes the interior optimizer and optimum real analytic in \(p>2\). This is a new reusable analytic reduction for the entire upper-side two-level family, not a claim that different branches cross only once globally.

For a fixed rational witness \(z\), strong concavity gives the following exact inequalities whenever \(M>0\) is a uniform lower bound for \(-H_r''\):
\[
 H_r(x)\le H_r(z)+H_r'(z)(x-z)-\tfrac12M(x-z)^2
 \le H_r(z)+\frac{H_r'(z)^2}{2M}.
\]
In particular, at \(r=R(p,z)\ge1\), every branch maximizer \(x_*\) satisfies \(H_r(x_*)\ge0=H_r(z)\), hence
\[
 |x_*-z|\le 2 |D(p,z)R_x(p,z)|/M.
\]
These two bounds eliminate the need to subdivide the x-coordinate in continuum certificates.

## 3. Exact directed certificates

[Replay driver](../sims/upper_phase_agent33.py) imports the directed Decimal interval primitives, ratio derivatives and rational witness heuristic from [Agent 6's checker](../sims/star_continuum_agent6.py), exact dependency blob a2ca2a7dbd3a1b1b3cd73ace7e4851d5ce044db4. On a closed p-interval choose two rational witnesses \(w,z\in(0,1)\) for the asserted winner and competitor respectively. Let \(r(p)=R_w(p,w)\), \(\delta(p)=R_c(p,z)-r(p)\). Intersect direct interval evaluation of \(\delta\) with its midpoint mean-value enclosure using the interval partial p-derivative of the difference and the outward p-radius. If \(r\ge1\), compute
\[
 H_r(z)=D_c(p,z)\delta(p),\qquad H_r'(z)=D_c R_{c,x}+\delta D_{c,x}.
\]
An upper bound on the former plus the square of an upper absolute bound on the latter divided by \(2M\), with \(M=\inf_I p(p-1)(u+1)(v/u)^{p-2}>0\), proves strict dominance if negative. This is a certificate against every x, not merely the proposed z. Otherwise subdivide only p. Balanced competitors are excluded by §2. Exact midpoint assertions, node/depth caps, and a failure on any undecidable singleton ensure fail-closed behavior.

For monotonicity of \(F=V_2-V_1\) on a closed p interval, use §2's optimizer distance bound at each fixed witness, with outward rounding, intersected with [0,1]. Enclose \(R_{2,p}-R_{1,p}\) uniformly over both resulting optimizer windows and p. If strictly negative, the envelope difference is strictly decreasing: for \(p_a<p_b\), use the fixed maximizers of branch 2 at \(p_b\) and branch 1 at \(p_a\) to upper-bound \(F(p_b)-F(p_a)\) by the integral of the partial derivative difference. Otherwise bisect p. Thus neither floating optimization nor numerical stationarity is a proof assumption. The underlying Decimal log/exp specification and outward padding are as documented in the Agent 6 proof.

The driver proves the following complete collection.

- At n=19 and n=20, \(V_1>V_k\) for all \(k\ge3\) on [2.9,4] (including the analytically excluded balanced branch at n=19).
- At n=19, \(V_2>V_1\) on [2.9,2.91], \(V_2<V_1\) on [2.93,4], and \(F\) strictly decreases on [2.91,2.93]. At 2.91964 it is positive; at 2.91965 negative.
- At n=20, \(V_2>V_1\) on [2.9,3.73], \(V_2<V_1\) on [3.76,4], and \(F\) strictly decreases on [3.73,3.76]. At 3.74658 it is positive; at 3.74659 negative.
- At n=21, \(V_2>V_1\) on [3.73,4].

Continuity, monotonicity and the certified signs give exactly one root at each of the two orders on the whole band. At a tie \(V_1=V_2\), the conjectured branch still attains the full norm under the structural reduction. Since all preceding orders up to 18 are covered by the pinned global theorem, the stated phase follows.

Local replay passed on 2 December 2026: 23 comparison calls, including one analytic balanced exclusion, and two monotonicity calls. Monotonicity subdivision counts 255 and 511, with strict negative derivative margins exceeding 0.00128 and 0.00140 respectively. The four isolated endpoint tests use one node apiece and prove strict gain margins above \(1.43\cdot10^{-8}\), \(4.15\cdot10^{-8}\), \(7.70\cdot10^{-8}\), and \(7.96\cdot10^{-8}\). The code uses only the standard library, no Lean or external numerical optimizer. Run from the problem directory with ordinary Python 3, not -O.

## 4. Limits and next step

The new strong-concavity theorem applies at all \(p>2\), even well beyond the verified band. It implies a local finite-zero theorem for any two unequal branch envelopes on compact subintervals of \((2,\infty)\), unless they are identical analytic functions; no assertion of global monotonicity or nonidentity for every pair is needed here. Extend the efficient one-dimensional checker to higher integer plateaus and derive stronger analytic comparison between multiplicities. Full phase diagram and independent review remain open; the source structural theorem for \(3<p<4\) is an explicit dependency of the lower conclusions. No new credit for the externally settled original.
