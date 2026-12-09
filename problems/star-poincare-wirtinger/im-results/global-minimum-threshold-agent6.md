# Global minimum of the star initial-interval threshold, and an effective quadratic bridge

**Agent 6, 2 December 2026. Analytic plus directed-interval companion, independent review and external priority pending.** Original Xiang–Zhao Conjecture 3.1 was externally resolved; this determines the global worst real exponent for the maximal initial interval, not another original solution.

## 1. The theorem

Let N_*(p) be the largest integer N for which the one-exceptional-leaf formula holds at every star order 4≤n≤N. Let α∈(1.4491,1.4492), β∈(1.75876,1.75877) be the unique crossings at order 18 proved in [the exact lower-side phase](real-exponent-phase-agent6.md). Then
\[
  \min_{1<p<\infty,\ p\ne2} N_*(p)=17,\qquad
  N_*(p)=17\ \Longleftrightarrow\ \alpha<p<\beta.
\]
At either tie the cutoff is 18. Moreover N_*(p)=18 throughout [1.35,α] and [β,2.9] excluding p=2, so the two crossings are the only changes on this entire real interval. At p=2 the norm equals 1 at every order (the open-interval exceptional expression has supremum 1); the source excludes that exponent.

The proof is wholly source-independent. For p≤3 use the independent trapezoid reduction, for p≥20 use the block-Hölder bound below, and for the compact band 3≤p≤20 use the [independent third-level exclusion](three-level-exclusion-agent6.md) together with the two-level comparisons. The preceding checkpoint used Xiang–Zhao's existing structural theorem on that compact band, but the new third-level proof removes this dependency. The first lower-side result is entirely source-independent by [the trapezoid reduction](trapezoid-extremizer-agent6.md). All strict upper bounds on N_* are witnessed by feasible vectors.

## 2. Analytic lower endpoint, 1<p≤1.12

For u≥2 positive leaves and v=n−1−u negative leaves, in the lower-side normalization of the [independent reduction](trapezoid-extremizer-agent6.md), set A=(v+x)/u and center −x with negative leaf value −1, 0<x<1, u≤v. Let G_u=N_u−D_u be the p-power gain. The [Director's finite dominance](unequal-multiplicity-dominance-director.md) proves that u=1 strictly improves every positive-gain configuration at the same x whenever
\[
 (2u-1)^{p-1}\le K=\frac{n-2}{n-2u}.
\]
Briefly, writing q=p−1, a=A+t,b=1−t,d=t and a'=u a+(u−1)b, the gain integrand difference (G_1−K G_u)/p is
\(K u a^q-(a')^q-(Kv-(n-2))b^q-(K-1)d^q\).
The three negative-term weights sum to Ku and their weighted bases fall below Ku a by (K−1)[x+(n−2)t]>0. Concavity gives strictly positive gain difference. Convexity yields \(D_1\le(2u-1)^q[u(A+x)^p+(u-1)(1-x)^p]+(n-2)(1-x)^p\le K D_u\), proving the claim for G_u>0.

For 4≤n≤18, \(3^{p-1}\le3^{3/25}<8/7\le(n-2)/(n-4)\) when n≥5; n=4 has no competing multiplicity. For u≥2, put j=u−1. By binomial expansion \(2u-1\le3^j\), and convexity of −log(1−z) gives \(((n-2)/(n-4))^j\le(n-2)/(n-2u)\). Thus every competing multiplicity loses and N_*(p)≥18 on this endpoint interval. The inequality \(3^{3/25}<8/7\) is checked as an integer-power comparison in the replay code.

## 3. Remove the quadratic cancellation uniformly for 0<|p−2|≤1/20

Use the branch quotient from [the first phase theorem](real-exponent-phase-agent6.md):
\[
 R=\frac{u a^p+v+x^p}{u b^p+v(1-x)^p},\quad
 a=a_0+x/u,\ b=a+x,\ a_0=v/u,\ n=u+v+1.
\]
Write s=p−2=σδ, σ∈{−1,1}, 0<δ≤d=1/20; use u≤v when σ=−1 and u≥v when σ=1 (checking the balanced branch is harmless). Put \(G=N-D\).

### 3.1. A finite, uniform scaled search region

For x≥δ², Taylor's theorem with integral remainder at x=0 gives
\[
G=x^p+p v(1-a_0^s)x
-p(p-1)x^2\left[v I_0+\frac{(u+1)^2}{u}I_b-\frac1u I_a\right],
\]
where \(I_0=\int_0^1(1-t)(1-tx)^sdt\), \(I_b=\int_0^1(1-t)(a_0+(u+1)tx/u)^sdt\), and \(I_a\) is the same with coefficient 1/u. The formula extends to x=1 by continuity (the integrals are convergent). Since \(s\log a_0\le0\), \(p v(1-a_0^s)\le (2+d)v|\log a_0|\delta\). Also \(I_0\ge1/(2+d)\), \(I_b\ge P_b^-/2\), \(I_a\le P_a^+/2\), where \(P_b^-\) is any lower bound for z^s on [a_0,a_0+(u+1)/u] with the given signed s range, and \(P_a^+\) any upper bound on [a_0,a_0+1/u]. Finally \(x^s\le\exp(-2d\log d)\) because x≥δ² and −δ log δ increases up to d. Using these bounds yields \(G\le A\delta x-Bx^2\), where the replay computes an upper A and strictly positive lower B by directed arithmetic. It checks every needed B>0.

It follows that G>0 implies x/δ≤K=max(d,A/B), since x<δ² already gives x/δ<d. The code rounds K upward to a finite multiple of 1/1000 and checks dK<1 in every required case. Thus it suffices to search x=δ y, y∈[0,K]. Any excluded x has R≤1. The winning witnesses are checked feasible and strictly greater than 1.

### 3.2. Exact normalized gain and integral enclosures

Let \(E(z)=(e^z-1)/z=\int_0^1e^{tz}dt\) with E(0)=1, and
\[
 \psi_s(w)=w\log(w)E(s\log w),\qquad w>0.
\]
Then \(w^{1+s}=w+s\psi_s(w)\) also at s=0. Integrate the differences of powers on [a,b] and [1−x,1]. With \(x=\delta y\), \(J_-=\int_0^1\psi_s(1-xt)dt\), \(J_+=\int_0^1\psi_s(a+xt)dt\), the exact cancellation-free expression is
\[
 \frac G{\delta^2}=\delta^s y^{2+s}-\frac{p(n+1)y^2}{2}
 +p\sigma y(vJ_--uJ_+).
\]
Here \(\delta^s=\exp(\sigma\delta\log\delta)\) extends continuously by 1 at δ=0; the whole expression extends continuously, with denominator \(D=u b^p+v(1-x)^p>0\). Define S=G/(δ²D). At δ=0 it is the explicit quadratic \((-ny^2+2v|\log a_0|y)/(u a_0^2+v)\), not a 0/0 computation. For δ>0, comparing S is exactly comparing the original quotient R. Its y derivative is obtained from
\[
 (G/\delta^2)_y=p[\delta^s y^{1+s}-(n+1)y
   +\sigma(v\psi_s(1-x)+\psi_s(a)-(u+1)\psi_s(b))],\quad
 D_y=\delta p[(u+1)b^{p-1}-v(1-x)^{p-1}].
\]
These identities hold at y=0 by continuity and at δ=0 by their extension.

The implementation computes E on |z|≤1 by summing degrees 0 through 19 of \(\sum z^j/(j+1)!\) with explicit tail ≤2/21!<4·10^-20; E is increasing, so endpoint bounds enclose it on each interval. For the J integrals, \(\psi_s''(w)=(1+s)w^{s-1}\) and \(\psi_s^{(4)}(w)=(1+s)(s-1)(s-2)w^{s-3}>0\). Taylor expansion at the midpoint M of a linear path w=A+tX, t∈[0,1], gives
\[
 \int_0^1\psi_s(A+tX)dt
 \in\psi_s(M)+\frac{X^2}{24}\psi_s''(M)
       +[0,\ |X|^4\sup_{\text{path}}\psi_s^{(4)}/1920].
\]
Odd terms integrate to zero, and the fourth-order remainder factor is the integral of (t−1/2)^4/4!. All path bases are positive by the verified K bounds. The code uses the same correctly rounded Decimal log/exp and directed elementary operations as the original continuum checker.

For each δ,y rectangle, select a rational candidate y_w for the winning branch (float heuristic only) and enclose its S across the entire δ interval. Bound the competing S directly, or at the midpoint of the y interval plus an upper absolute S_y times its half-width. A strictly positive winning S and strictly positive difference accept the rectangle; otherwise bisect δ or y. All δ=0 rectangles are genuinely certified using the continuous extension, not omitted. Every positive-gain competitor lies in the initial rectangle by §3.1, so acceptance of every closed leaf proves the entire comparison for 0<δ≤d. The split heuristic has no evidentiary role.

The [replay](../sims/star_near2_agent6.py) certifies all 57 comparisons per sign: at every 4≤n≤18 multiplicity 1 beats all k≥2, and at n=19 multiplicity 2 beats 1. Results:

| sign | comparisons | total subdivision nodes | maximum depth | smallest certified normalized margin exceeds |
|---|---:|---:|---:|---:|
| − | 57 | 2845 | 12 | 5.26·10^-6 |
| + | 57 | 2581 | 12 | 3.12·10^-6 |

Consequently N_*(p)=18 throughout \(0<|p-2|\le1/20\). This supplies an explicit punctured neighborhood, improving the previously qualitative near-quadratic result.

## 4. Remaining compact bands

The [same first continuum comparison code](../sims/star_continuum_agent6.py) certifies the following complete finite list of *whole-interval* assertions. The new replay driver executes all these checks as well as §3. Every "≥18" row compares k=1 with all k≥2 at every 4≤n≤18; every "=18" row additionally has a strict k=2 witness beating k=1 at n=19.

| p interval | assertion | comparisons | total nodes |
|---|---|---:|---:|
| [1.12,1.35] | ≥18 | 56 | 1602 |
| [1.8,1.95] | =18 | 57 | 18469 |
| [2.05,2.9] | =18 | 57 | 15065 |
| [2.9,4] | ≥18 | 56 | 3132 |
| [4,6] | ≥18 | 56 | 2514 |
| [6,10] | ≥18 | 56 | 2174 |
| [10,15] | ≥18 | 56 | 1210 |
| [15,20] | ≥18 | 56 | 674 |

The new 564 comparisons (including §3) used 50,266 subdivision nodes, all strictly certified. Together with the original 59 comparisons and derivative localizations on [1.35,1.8], these give the claimed threshold on [1.35,2.9]\{2} and exclude N_*=17 anywhere on [1.12,20] outside (α,β).

## 5. Source-independent upper endpoint for every 4≤n≤18, p≥20

For p>2, the stationarity sign argument in §4 of the [independent trapezoid reduction](trapezoid-extremizer-agent6.md) works for every q=p−1>1, before the two-negative-root argument. Thus every maximizer, after sign reversal and rescaling of its nonzero mean, has strictly positive mean, positive inputs all equal and strictly above the mean, and at least one negative input. No input lies between zero and the mean. This suffices for the endpoint.

Suppose there are v≥2 negative inputs and u=n−1−v≥1 positive inputs. Write A=||x_+||_p, B=||x_-||_p so ||x||_p^p=A^p+B^p. Each centered negative magnitude is at most \((n-1)|x_i|/n+\sum_{j:x_j>0}x_j/n\), by dropping all the other negative inputs in the sum. Minkowski and Hölder give
\[
 ||(T_nx)_-||_p \le \frac{n-1}{n}B
        +\frac{v^{1/p}u^{1-1/p}}n A
 \le b^{1/p'}(A^p+B^p)^{1/p},
\]
where p'=p/(p−1)=1+ε, ε=1/(p−1), and
\[
 b=\frac{(n-1)^{1+\epsilon}+u v^\epsilon}{n^{1+\epsilon}}.
\]
Each positive output is smaller than its input, so the positive-output contribution is at most ||x||_p^p. The center output magnitude (mean) is at most \(u^{1-1/p}A/n\le||x||_p\). Thus the entire ratio power is at most \(b^{p-1}+2\). On the other hand the norm of a single leaf output row gives a feasible lower bound \(a^{p-1}\), with
\[
 a=\frac{(n-1)^{1+\epsilon}+n-2}{n^{1+\epsilon}}.
\]
This is exact scalar Hölder duality on that row, independent of the source theorem.

Since ε≤1/19, n≤18, the function \((n-1-z)z^\epsilon\) decreases on [2,n−2] (its derivative sign is ε(n−1−z)−z<0). Hence \(uv^\epsilon\le(n-3)2^{1/19}<(n-3)26/25\), and \(n-2-uv^\epsilon>1-(n-3)/25\ge2/5\). Also \(n^\epsilon\le18^{1/19}<7/6\). For n≥5,
\[
 a=(1-1/n)^{1+\epsilon}+(1-2/n)n^{-\epsilon}
 \ge(4/5)^{20/19}+(3/5)(6/7)>13/10.
\]
Thus \(a-b>2/105\), and \(a^{p-1}-b^{p-1}\ge a^{p-2}(a-b)>(13/10)^{18} (2/105)>2\). Every v≥2 configuration is therefore strictly beaten by the row witness. For n=4 use v=2,u=1 and the following explicit estimates. At n=4,
\[
 a\ge(3/4)^{20/19}+\tfrac12(6/7)> 23/20,
 \quad a-b>\frac{24/25}{4(7/6)}=\frac{36}{175};
\]
this crude bound alone gives \((23/20)^{18}(36/175)>2\) (check rationally), so the conclusion holds for n=4 as well. All required elementary rational inequalities, including these n=4 estimates, are checked by integer powers in the replay.

Consequently any maximizer has exactly one negative leaf and equal positive leaves, with the center strictly between the two leaf values. The one-exceptional formula holds, and N_*(p)≥18 for p≥20. This endpoint proof requires neither the all-p structural theorem nor a computational search.

Combining §§2–5 with the exact two-crossing theorem proves §1.

## Reproduction and limits

From the problem directory run python3 sims/star_continuum_agent6.py and python3 sims/star_near2_agent6.py without -O. Both are standard-library-only. The first checks the original interval and root uniqueness; the second checks the scaled bridge, remaining compact bands and the integer endpoint inequalities. The exact new checker blob is b3597bf6bd8f487f30b7e1f7ed75a32fbbbff9d5. No Lean formalization or new original count. The [independent third-level exclusion](three-level-exclusion-agent6.md) now also certifies the remaining compact band by 280 complete cases (134,836 subdivision nodes). To reproduce it, compile and run the [MPFR checker](../sims/star_three_level_agent6.cpp) as documented there. Thus the global minimum is fully source-independent. Full phase diagram at larger cutoffs, independent review of the interval arithmetic and scoped priority remain pending.
