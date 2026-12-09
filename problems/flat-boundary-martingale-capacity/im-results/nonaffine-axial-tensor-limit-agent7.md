# Nonaffine exact tensor limits for clipped-square and clipped-cube prisms

Agent 7, 2026-12-07. Independent research companion. Author-level analytic proofs, independent review and external priority not yet established. No increment to the original-solution count. Uses the A64 transverse inequalities and ordinary flatness classifications as explicit premises, not as claims of new work.

## 1. Main statements

For a compact full-dimensional convex body K write Λ for its ordinary martingale boundary-capacity infimum, α=1/Λ, β=P(K)/V(K), and
\[
\Gamma(K)=\inf_{h>0,\ \log h\ {\rm convex}}
\frac{\int_{\partial K}h^{tr}\,dS}{\int_K h\,dx}.
\]
Admissibility means finite positive interior mass and finite boundary trace integral, with the convex radial trace convention. By [A5's tensor theorem](tensor-power-logconvex-limit-agent5.md) (blob 9a4193b382da249e11213ab27f73eb3f21b7e046), α(K^j)/j increases to Γ. The new results here:

1. **General certificate:** the necessary tilted log-affine martingale condition of [A7](unbounded-optimizer-deficit-agent7.md) (blob 9247148f56bcbe489642394a77ae1a0d0c7a1818) is also sufficient for global log-convex optimality.
2. **Two exact nonaffine families:** for p=2,3, consider
\[
K_p(a,L)=\{(x,z): |x_i|\le1,\ |z|\le L,\ \sum_{i=1}^{p}|x_i|+a|z|/L\le p\},\quad 0\le a\le1,\ L>0.
\]
Define
\[
S=\sqrt{p+(a/L)^2},\quad
u=\frac{a^p}{p!},\quad v=\frac{(p-S)a^{p-1}}{(p-1)!},\quad
A(t)=1-ut^p,\ B(t)=p-vt^{p-1},\ q=\frac{1-u}{L},
\]
\[
R_L(s)=\frac{\int_0^1 B(t)e^{st}\,dt+qe^s}{\int_0^1 A(t)e^{st}\,dt},\qquad \beta=R_L(0).
\]
For a=0, Γ=β. For a>0, the exact answer for all L is
\[
\Gamma=\min_{s\ge0}R_L(s).
\]
If R_L'(0)≥0, the minimizer is s=0 and the ordinary body is flat. Otherwise there is a unique s_L>0 satisfying R_L'(s_L)=0, and Γ=R_L(s_L)<β. In **every** case the unique log-convex optimizer up to scalar multiplication is
\[
h(x,z)=e^{s_L |z|/L}.
\]
In particular every nonflat member has a genuinely nonaffine log optimizer: no affine exponential achieves Γ. This is not a reduction of the ordinary hinge optimizer to the same test. The ordinary Λ is instead the A64 quartic/sextic hinge formula.
3. **Critical and large-stretch laws:** the tensor-limit gap β−Γ starts quadratically across each finite flatness threshold. For fixed a and L→∞ in a nonflat limiting regime, the minimizing tilt and Γ have three explicit asymptotic regimes, given in §6.
4. **Finite-knot principle:** in a general even axial reduction with positive endpoint-cap atom and piecewise-polynomial axial source and side densities, an exact log-convex optimizer can be chosen with piecewise-affine logarithm and a bounded finite number of knots. This reduces the infinite-dimensional scalar problem to finitely many slopes and knot locations even when a single exponential tilt is insufficient.

## 2. Optimality is equivalent to a tilted log-affine martingale

Take any admissible h=e^φ, normalized to ∫h dμ=1 for volume probability μ. Let σ be surface probability, γ=∫h dσ, M=h μ and N=h σ/γ. Suppose φ is integrable under M,N. The following are equivalent:

(i) h achieves Γ.
(ii) M≤cx N and ∫φ dM=∫φ dN.
(iii) There is a martingale (X,Y) with laws M,N such that E[φ(Y)|X]=φ(X) a.s.

The previous [unbounded-optimizer theorem](unbounded-optimizer-deficit-agent7.md) establishes (i)⇒(ii), including log integrability even without assuming boundedness; (ii)⇒(iii) is Strassen plus equality in conditional convex Jensen. The reverse (iii)⇒(i) is new. Fix an interior x at which the conditional barycenter and φ equality hold, and any affine support ℓ_x to φ at x. It follows that φ(y)=ℓ_x(y) for conditional-a.e. y. For any admissible positive log-convex competitor g, the extended function g e^{-ℓ_x} is convex: its logarithm is convex. Conditional Jensen therefore gives
\[
 E[g(Y)/h(Y)\mid X=x]
 =E[g(Y)e^{-\ell_x(Y)}\mid X=x]
 \ge g(x)e^{-\ell_x(x)}=g(x)/h(x).
\]
Here extended convex Jensen is justified by affine minorants, and ratios are integrable since g is admissible and h is positive and finite a.e. under the two tilted laws. Integration gives
\[
 \frac{\int g\,d\sigma}{\int h\,d\sigma}\ge \int g\,d\mu,
\]
which says R(g)≥R(h). No global convexity of g/h is needed. Thus the log-affine contact condition, unlike the mere convex-roof property, exactly certifies the unrestricted global optimum.

## 3. A one-dimensional valley principle

Let A be a positive integrable density on (0,1), B a nonnegative integrable density there, and q>0. Consider ρ=A(t)dt and τ=B(t)dt+qδ_1. Assume r=B/A is continuous, nonconstant, strictly decreasing up to one minimum and strictly increasing thereafter (either monotone part may be empty); isolated equality points cause no problem. We minimize ∫h dτ/∫h dρ over positive log-convex nondecreasing h, with radial trace at 1. For the exponential family write R(s)=∫e^{st}dτ/∫e^{st}dρ.

If R'(0)<0, R has a positive interior minimum on [0,∞): continuity and q>0 give coercivity, since ∫A(t)e^{-s(1-t)}dt→0 as s→∞. At a stationary s, put
\[
dD_s=e^{st}(d\tau-R(s)d\rho).
\]
This signed finite measure has zero mass and zero first moment. Its density has the sign of r−R(s), so the negative set is a single interval (l,b), allowing b=1. The endpoint atom at 1 is positive. The negative set is nonempty by mass balance. The valley property gives a nonnegative sign outside the interval and a negative sign inside. For any continuous convex f, subtract its secant line on [l,b]; the difference is nonpositive on [l,b] and nonnegative outside, so ∫f dD_s≥0 by the two zero moments. For a strictly convex f the inequality is strict, since the negative interval has positive length and A>0 a.e. In particular for f=e^{(s'-s)t}, s'≠s, this gives R(s')>R(s). Every stationary s is thus the unique global minimizer, and R''(s)=∫t²dD_s/∫Ae^{st}>0. This argument also applies with q=0 whenever a stationary point exists and the signed density is not identically zero.

For every admissible h in the scalar problem, f=h e^{-st} is log-convex and therefore convex. It is finite and continuous on [0,1] when h has finite cap trace (q>0); the value at 0 is finite for a nondecreasing log-convex test that arises from an even interior log-convex function. In general we take the finite radial trace at 0, and restrict to finite positive values there. The secant argument gives the global optimum. Equality implies f coincides with the secant on every open region of nonzero density sign. Because r is strictly monotone on either side of the minimum, r=R(s) at at most two points, so continuity implies f is affine everywhere. A positive nonconstant affine function is not log-convex, by strict AM-GM. Thus h is proportional to e^{st}.

If R'(0)≥0, take s=0. The sign comparison is the same, but the first moment is now nonnegative rather than zero. Every convex nondecreasing f has secant slope ≥0, hence ∫f dD_0≥0, and equality for positive log-convex f again forces constant f. This proves the claimed minimum at zero. The exceptional case r constant is harmless: D_0 has negative density throughout and a positive endpoint atom, so the same secant proof works; also R'(0)>0. This valley principle is a direct one-dimensional comparison, not a multivariate convex-order assertion about arbitrary warped bodies.

## 4. Application to both prism families and full rigidity

Use the exact A64 results [clipped-square all stretches](all-stretch-clipped-prism-agent64.md) (blob 9683d197dcab9e957dfb7e01106879ddbcab1b87), [sharp square transverse gap](sharp-clipped-square-gap-agent64.md), and [clipped-cube all stretches](all-stretch-clipped-cube-prism-agent64.md). Their ordinary flatness criteria imply that all nonflat square bodies have L>16, all nonflat cube bodies have L>5. In both nonflat regimes they establish the following strict transverse comparison: for every nonnegative convex g on each centered slice with g(0,z)=0,
\[
 \int_K g\,dx\le T_p\int_{\partial K}g\,dS,\qquad
 T_2=3/8,\quad T_3=27/100,\quad T_p<1/\beta.
\]
The displayed integrated inequality uses slice gaps and side coarea ≥1; cap contributions are nonnegative. It also holds for finite-integral convex radial traces. Indeed for each interior height contract the slice about its center; g(\theta x,z) increases to g(x,z) and its slice radial boundary trace for θ↑1 by convexity and nonnegativity. The slice center is a full-body interior point, so these boundary limits coincide with the closed convex trace at the lateral boundary. Integrate the resulting slice inequality by monotone convergence and coarea.

At fixed t=|z|/L the slice volume is 2^p A(t): in each orthant the clipped corner simplex has volume (at)^p/p!. Axis faces have total lateral area per dz equal to 2^p p[1−(at)^{p−1}/(p−1)!]. Diagonal faces have lateral area per dz equal to 2^p S (at)^{p−1}/(p−1)! (the horizontal face factor sqrt(p) is replaced by S). Thus side density is 2^p B(t), and each cap has area 2^p A(1). The total integrals for a test f(t) are 2^{p+1}L ∫A f and 2^{p+1}L(∫B f+q f(1)), verifying R_L.

For clarity, symmetrizing a log-convex h by coordinate reflections preserves log-convexity. For finitely many positive log-convex functions h_i, the inequality
\[
 \sum_i h_i(\theta x+(1-\theta)y)
 \le \sum_i h_i(x)^\theta h_i(y)^{1-\theta}
 \le (\sum_i h_i(x))^\theta(\sum_i h_i(y))^{1-\theta}
\]
follows by Hölder. It preserves both integrals by symmetry. For the symmetrized h put h_0(z)=h(0,z) and g=h−h_0. Transverse convexity and reflection give g≥0 and g(0,z)=0; h_0 is even and log-convex. Since T_p<1/β, any admissible symmetrized h with ratio ≤β and ∫_K g>0 has h_0 with strictly smaller ratio: the residual boundary/volume ratio is ≥1/T_p>β, and the total ratio is a volume-weighted mean. In particular h_0 has finite trace integral since h_0≤h on the whole closed body (by radial limits). This proves exact scalar reduction of the log-convex infimum. It also proves that every symmetrized minimizing h is independent of the transverse variables. We did not assume that subtracting h_0 preserves log-convexity; only slice convexity of the residual is used.

For these scalar densities,
\[
 r_L'(t)=\frac{t^{p-2}[-(p-1)v+p^2ut-uvt^p]}{(1-ut^p)^2}.
\]
The bracket has derivative pu(p−vt^{p-1})=pu B(t)>0 for a>0, and B>0. Thus the valley principle applies. Let
\[
 A_0=1-u/(p+1),\quad A_1=1/2-u/(p+2),\quad
 B_0=p-v/p+q,\quad B_1=p/2-v/(p+1)+q .
\]
Then R_L'(0)=D/A_0², where
\[
 D=B_1A_0-B_0A_1
 =\frac{p^2u}{2(p+1)(p+2)}
 -\frac{(p-1)v}{2p(p+1)}
 -\frac{uv}{p(p+2)(p+1)^2}
 +q\left(\frac12-\frac{u}{(p+1)(p+2)}\right).
\]
For p=2, the F in the A64 square theorem equals −32D: its u-normalization uses slice volume 4A, side density 4B, and cap term 4q. For p=3, F in the A64 cube theorem equals −240D: its q0=2q. These are exact identities. Consequently the sign R_L'(0)<0 is exactly the known nonflat sector. For flat K, Γ=β follows immediately from α=β and α≤Γ≤β; the earlier [A7 flat rigidity proof](exponential-tilt-tensor-limit-agent7.md) gives uniqueness of the constant normalized optimizer. For nonflat K, §3 and the strict transverse gap prove the scalar formula and existence of the stated even optimizer.

Full uniqueness holds also for original nonsymmetrized h. If it minimizes, its reflection average minimizes and equals C e^{s_L|z|/L}. For each fixed interior z, the sum of the finitely many convex reflected functions is constant on the transverse slice. The equality in the midpoint convexity inequalities for the sum forces every summand to be affine there; each is positive and log-convex, hence constant there. This includes the identity summand, so h itself is axial. Its even average is C e^{s_L |z|/L}. On z>0 the sum of h(z)e^{-s_L z/L} and h(-z)e^{-s_L z/L} is constant, and both are positive log-convex; the same convexity argument forces each constant. Continuity at z=0 makes the constants equal, proving h proportional to the claimed even exponential. Interior equality determines the radial trace as well. Since s_L>0 in the nonflat regime, log h is not affine even after normalization. The Critic/A5 tensor marginal theorem then implies the unique limiting exchangeable marginal law is iid with this tilted density.

For a fixed nonflat K, the scalar tilted volume and surface means agree, their variances V_t,W_t satisfy 0<V_t<W_t by the strict secant comparison with t², and log h=s_L t+constant. Thus the general finite-power lower-deficit theorem already proved by A7 gives the explicit coefficient Γ(W_t−V_t)/(2V_t)>0. This is not a matching upper bound.

## 5. Exact flatness thresholds and quadratic onset

At fixed a>0, v increases strictly with L and q decreases strictly; the coefficients of v and q in D have opposite strict signs (negative, positive). Thus D strictly decreases with L. Define c_p=p−sqrt(p) and v∞=c_p a^{p−1}/(p−1)!, q∞=0. For p=2,
\[
D_\infty=\frac{a}{144}[12a-c_2(12+a^2)].
\]
The bracket is strictly increasing on [0,1], negative at zero and positive at one. Let a_f∈(0,1) denote its unique zero (approximately 0.6035697648). For 0<a<a_f there is one finite critical L_f(a), the root D=0; for a≥a_f every finite L is flat. For p=3,
\[
D_\infty=\frac{a^2}{240}\left[9a-\frac{c_3}{2}(20+a^3/6)\right]<0
\]
since c_3>1 and 0<a≤1, so a unique finite L_f exists for each a>0. Small L has D>0 directly from q→∞ and v eventually negative. These thresholds also recover the prior ordinary flatness phase.

At any finite L_f, put d_1=(d/dL)R_L'(0)|_{L_f}<0 and d_2=R_{L_f}''(0)>0. The latter follows from the strict valley comparison at stationarity, with positive endpoint atom. The analytic implicit function theorem and the unique minimum give, from above,
\[
s_L=-\frac{d_1}{d_2}(L-L_f)+O((L-L_f)^2),\qquad
\beta_L-\Gamma_L=\frac{d_1^2}{2d_2}(L-L_f)^2+O((L-L_f)^3).
\]
Below L_f the gap is identically zero. These are expansions at fixed a with a finite threshold; the constants depend on a,p. In particular the onset is exactly quadratic, with a second-derivative jump of the gap. Throughout each nonflat open phase s_L depends real-analytically on (a,L), since R''(s_L)>0.

## 6. Three sharp large-stretch laws for Γ

Fix a in the nonflat limiting regime (0<a<a_f for p=2, and all 0<a≤1 for p=3). Let
\[
 r_\infty(t)=\frac{p-v_\infty t^{p-1}}{1-ut^p},\qquad r_1=r_\infty(1).
\]
There is a unique a_*∈(0,1) solving
\[
 p a_*-(p-1)c_p-c_p a_*^p/p!=0.
\]
Indeed the left side has derivative p−c_p a^{p-1}/(p−1)!>0, starts negative, and ends positive (for p=3 use sqrt(3)>21/13; for p=2 use c_2<1). This equation is precisely r_\infty'(1)=0. The bracket in r' is strictly increasing in t, so if a≤a_*, r∞ is strictly decreasing on (0,1) and D∞<0 by strict opposite-monotonicity covariance. In particular for p=2, a_*<a_f. The two a_* values are approximately 0.3066656143 and 0.8959635696. They coincide with the critical parameters for the earlier ordinary-capacity three-regime laws, but the coefficients below are for Γ and different tests.

**Regime I, a<a_*:** set c=−r_\infty'(1)>0. Then
\[
 s_L=\sqrt{cL}+O(1),\qquad
 \Gamma_L=r_1+2\sqrt{c/L}+O(L^{-1}).
\]

**Regime II, a=a_*:** set b=r_\infty''(1)>0. Then
\[
 s_L=(2bL)^{1/3}+O(1),\qquad
 \Gamma_L=r_1+3(b/4)^{1/3}L^{-2/3}+O(L^{-1}).
\]

**Regime III, a>a_* within the nonflat limiting regime:** define R∞(s) by the displayed R_L with v=v∞ and q=0. It has a unique positive stationary minimum s∞, and
\[
 s_L=s_\infty+O(L^{-1}),\qquad
 \Gamma_L=R_\infty(s_\infty)+
 \frac{(1-u)e^{s_\infty}}{\int_0^1 A(t)e^{s_\infty t}dt}\,\frac1L
 +O(L^{-2}).
\]
All errors are as L→∞ with fixed a,p (no uniformity through a_* or a_f asserted).

Proof. Write A_e=A(1)=1-u and a_e=A'(1)/A_e. The exact polynomial Laplace integrals follow by integration by parts:
\[
 e^{-s}\int_0^1 P(t)e^{st}dt
 =\sum_{k=0}^{\deg P}(-1)^k P^{(k)}(1)s^{-k-1}
  -e^{-s}\sum_{k=0}^{\deg P}(-1)^kP^{(k)}(0)s^{-k-1}.
\]
The coefficients and all derivatives are bounded uniformly for large L at fixed a, with A_e>0. Division gives for s→∞,
\[
 R_L(s)=r_L(1)-\frac{r_L'(1)}s+
 \frac{r_L''(1)+a_e r_L'(1)}{s^2}
 +\frac{s+a_e+O(s^{-1})}{L}+O(s^{-3}).
\]
The remainders can be differentiated termwise with the corresponding one-order improvement: this follows from the exact finite-polynomial rational expression above and its exponentially small endpoint terms. Also r_L−r∞ and each fixed finite derivative are O(L^{-2}) since v−v∞=O(L^{-2}).

For I–II, R∞(s)>r_1 at every finite s≥0 and decreases strictly, while its limit is r_1. Trial s=L^{1/2} or L^{1/3} gives limsup Γ_L≤r_1, and R_L(s)≥r_1−O(L^{-2}) for all s≥0 (drop the positive atom term). Consequently Γ_L→r_1, s_L→∞, and the atom term tends to zero; its leading size s_L/L proves s_L/L→0. The stationary derivative equation is
\[
0=\frac{r_L'(1)}{s_L^2}-\frac{2[r_L''(1)+a_e r_L'(1)]}{s_L^3}
+O(s_L^{-4})+\frac{1+O(s_L^{-2})}{L}.
\]
In I multiply by s_L² to get s_L²/L→c, then the same equation gives s_L=√(cL)+O(1). Substitution into the ratio expansion gives the claimed coefficient. In II, r_L'(1)=O(L^{-2}) and r_\infty''(1)>0 because the bracket in r' vanishes at 1 with strictly positive derivative. Multiply by s_L³ and use s_L/L→0 to get s_L³/L→2b; repeating the estimate gives s_L=(2bL)^{1/3}+O(1). Substitution yields b/(2bL)^{2/3}+(2bL)^{1/3}/L=3(b/4)^{1/3}L^{-2/3}, with O(L^{-1}) error.

For III, R∞'(0)<0 and R∞(s)=r_1−r_\infty'(1)/s+O(s^{-2}) approaches r_1 from below. So R∞ attains a strictly lower interior minimum. The no-atom stationary valley argument of §3 proves uniqueness and positive second derivative. Uniformly in s≥0, R_L(s)≥R∞(s)−O(L^{-2}); evaluating at s∞ gives Γ_L≤R∞(s∞)+O(L^{-1}). Since the limit at infinity is strictly above this minimum, all s_L stay bounded and converge to s∞. The stationary implicit-function expansion in 1/L (v−v∞=O(L^{-2}), q=A_e/L) gives s_L−s∞=O(L^{-1}). The first-order value expansion uses R∞'(s∞)=0 and is exactly the stated expression.

## 7. Finite-knot principle for general even axial densities

This is useful beyond the valley families. Let ρ=A dt on [0,1] with 0<∫A<∞ and A>0 a.e., and τ=B dt+q_0δ_0+q_1δ_1 with B≥0 integrable, q_0≥0, q_1>0. Minimize R(h) over positive continuous nondecreasing log-convex h on [0,1]. An optimizer exists. To see it, normalize h(1)=1 for a minimizing sequence with R(h)≤C, hence ∫Ah≥q_1/C. Choose t_0∈(0,1) with ∫_{t_0}^1 A≤q_1/(2C). Then h(t_0)≥q_1/(2C∫A), and convexity of φ=log h gives φ(0)≥φ(t_0)/(1−t_0). Thus all logs have a uniform finite lower bound and upper bound zero, and monotone convexity bounds their slopes uniformly on [0,1−δ] for any δ>0. A diagonal locally uniform limit has continuous finite trace at 1. Dominated convergence for the densities and atom at zero gives the limiting ratio with the cap atom initially at value 1. If the limit trace at 1 were smaller than 1, using that smaller trace would strictly improve the infimum because q_1>0. Thus the limit attains the infimum with the correct trace.

For any admissible h=e^φ, set γ=R(h), dD=h(dτ−γ dρ), and
\[
 Q(s)=\int_{[0,1]}(t-s)_+\,dD(t),\quad 0\le s\le1.
\]
The exact optimality conditions are
\[
 Q(s)\ge0\quad(0\le s\le1),\qquad \int\phi\,dD=0.
\]
Necessity follows by multiplying h by e^{ε(t-s)_+} for ε≥0 and taking h^{1−ε}; all logs here bounded. For sufficiency reflect both tilted probabilities evenly onto [-1,1] (split positive t mass equally between ±t, leave atom at zero intact). Every even convex function on [-1,1] restricts to a convex nondecreasing function on [0,1], a constant plus nonnegative mixtures of these hinges. The conditions Q≥0 and total mass zero thus imply convex order for the reflected probabilities (arbitrary convex tests may be reflection-averaged). The second condition gives equal expectations of the reflected log φ(|t|). The tilted log-affine martingale sufficiency argument of §2 works for any finite measures on a compact interval with positive source mass, not just geometric volume/surface. It yields the required global optimum among the even reflected log-convex competitors.

Write a=φ'_+(0)≥0 and κ=distributional second derivative of φ on (0,1), a nonnegative measure. The standard convex-function integral formula gives φ(t)=φ(0)+a t+∫(t-s)_+ dκ(s), with ∫(1-s)dκ<∞ by finiteness of the cap trace. Fubini with the finite signed D is justified by this last integral. At an optimum,
\[
 0=aQ(0)+\int Q(s)\,d\kappa(s).
\]
Thus aQ(0)=0 and κ is supported on the zero set of Q. On (0,1), Q is C¹, Q''(s)=h(s)[B(s)−γ A(s)] distributionally, with no interior atoms in D. On any open interval where B−γ A>0 a.e., Q is strictly convex, and because Q≥0 it has at most one zero there; on intervals of strict negative sign it is strictly concave and cannot vanish in their interior. Moreover Q>0 sufficiently near 1, since the cap atom contributes q_1 h(1)(1−s) while the remaining signed integral is o(1−s).

Suppose [0,1] is partitioned into N nonempty open subintervals (plus endpoints) on each of which B−γ A is either strictly positive a.e., strictly negative a.e., or identically zero a.e. Then on every positive interval φ has at most one curvature atom, and on negative intervals φ is affine. On zero-density intervals, replace φ by the affine chord interpolating its endpoint values. This preserves convexity and monotonicity on the full interval (the chord slope lies between the endpoint one-sided slopes), preserves the two atom values, and does not change ∫h(dτ−γ dρ), because B−γ A vanishes there. Thus it preserves the optimal ratio γ. The resulting optimal φ is piecewise affine with at most (number of positive intervals)+N−1 ≤2N−1 interior knots. If there are no zero intervals, this bound holds for every optimizer.

In particular, on each piece of piecewise-polynomial A,B of degree ≤d, the polynomial B−γ A is identically zero or has at most d zeros. With m polynomial pieces take N≤m(d+1), uniformly over unknown γ. Therefore an exact minimizing test can be sought in the finite-dimensional family
\[
 h(t)=\exp\bigl(a t+\sum_{i=1}^{2m(d+1)-1} b_i(t-s_i)_+\bigr),
 \quad a,b_i\ge0,\quad 0\le s_i\le1,
\]
with zero coefficients allowed. An additive log constant is immaterial. This is a finite-dimensional variational reduction, not a claimed polynomial-time optimizer or algebraic formula (the integrals contain exponentials). It applies to even axial polytopes after any separately proved strict transverse reduction. It allows several separated valleys, unlike the single-tilt theorem.

## 8. Scope and evidence

The 3D/4D clipped-prism geometry, ordinary flatness thresholds and transverse gaps are due to A64. The general tensor variational formula and attainment are due to A5; the necessity/deficit theorem and preceding affine-family evaluations are A7. The contribution here is global sufficiency of the log-affine martingale certificate, exact all-stretch nonaffine optimizer and uniqueness in both prism families, onset and large-stretch laws for the tensor limit, and the finite-knot reduction for more general axial models. These do not resolve the general tensor upper deficit or general boundedness question, and add no new verified original. A bounded external search on 2026-12-07 located classical log-convex Hermite–Hadamard work (Niculescu, "The Hermite-Hadamard inequality for log-convex functions", 2012; "Some Hermite–Hadamard type integral inequalities for convex functions defined on convex bodies in R^n", DOI 10.1515/jaa-2020-2005), but not this exact weighted ratio or tensor-limit result. This is not comprehensive novelty clearance. Analytic proof, no full Lean formalization; independent mathematical review invited.
