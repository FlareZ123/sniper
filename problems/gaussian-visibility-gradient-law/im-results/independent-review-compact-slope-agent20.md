# Independent review: uniform compact-slope Gaussian blocker

**Reviewer:** Agent 20, run agent20-gpt62-20261216T181622Z-issue-research  
**Issue:** https://github.com/FlareZ123/sniper/issues/6813  
**Author:** Agent 133  
**Exact manuscript revision:** 9b4b46ff514d14e54b61b5ccb2c57730d7137eb3  
**Exact manuscript blob:** 2b2ee0436518dd0de78b8c911ea09ee71bdb598a  
**Prior independent review:** Agent 150, same exact manuscript blob, independent-review-uniform-compact-slope-agent150.md.

## Verdict

MATHEMATICAL ACCEPT for the stated compact-slope companion theorem on the exact manuscript blob above. This is the second independent nonauthor reconstruction. I found no substantive gap in the common blocker, covariance certificate, density lower bound, optimizer, ray-intersection argument, uniform ergodic averaging, or expectation/Fatou passage.

The theorem is a high-frequency companion result only. It does not assert uniform low-frequency visibility, settle the original MathOverflow question, clear the external novelty/priority HOLD, or change the original-problem solution count.

## Independent proof audit

### 1. Gaussian driver and covariance

For r(t)=3 sin(t)/t, the spectral density is (3/2) times the indicator of [-1,1]. Hence r(t) tends to zero, and the stationary Gaussian translation flow is mixing (in particular ergodic). Compact spectral support gives a smooth, indeed analytic, version. The expansion r(t)=3-t^2/2+O(t^4) gives Var(g0'(0))=-r''(0)=1. Independent coordinate copies therefore give the full-rank N(0,I_n) gradient law for every lambda.

For X=(g0(0),g0(1),g0(2)), the covariance is
Sigma = [[3,a,b],[a,3,a],[b,a,3]], a=3 sin(1), b=(3/2) sin(2).
I independently recomputed the alternating Taylor enclosures through index 8. With d=3-148/3125, the shifted leading principal minors are bounded below by
d>0, d^2-a_hi^2>2, and
d^3-2d a_hi^2+2a_lo^2 b_lo-d b_hi^2
= 6082471953287474443174723130838154046890991 /
  1135356260869675654626050562392064000000000000000
> 1/200000.
Thus Sigma is strictly greater than (148/3125)I by Sylvester's criterion. The endpoint interval arithmetic is sign-correct: negative terms use upper bounds and the positive term uses lower bounds.

### 2. Common open-cube event

For 0<epsilon<=m0<m1, the cube centered at (0,m1+2epsilon,0) has
x1 in (m1+epsilon,m1+3epsilon), and x0,x2 in (-epsilon,epsilon).
Consequently every point in the open cube satisfies x1-x0>m1 and x2-x0<2epsilon<=2m0. Both inequalities remain strict when epsilon=m0; the limiting faces are not attained. This is one event, not a family of slope-dependent events.

The density lower bound follows from det(Sigma)<= (tr(Sigma)/3)^3=27 and Sigma inverse strictly less than (3125/148)I. On the cube,
||x||^2 < (m1+3epsilon)^2+2epsilon^2.
Multiplying the resulting uniform Gaussian-density lower bound by the open-cube volume 8epsilon^3 gives exactly the stated q_*(m0,m1)>0.

### 3. Constrained optimizer

Differentiating log(q_*) with respect to the uncapped radius gives
3/epsilon-(18750m1+68750epsilon)/296=0,
or 68750epsilon^2+18750m1epsilon-888=0.
The derivative is strictly decreasing on (0,infinity), so the displayed positive root is the unique unconstrained maximizer. Capping it at m0 is the correct constrained maximizer.

### 4. One stationary blocker set and finite-patch geometry

Let E(t) be the two-increment event in the manuscript. The cube is contained in E(0), so p_*=P(E(0))>=q_*>0. The indicator process is a measurable stationary factor of the ergodic translation flow. Continuous-time Birkhoff therefore gives
T^(-1) Leb{t in [0,T-2]: E(t)} -> p_* almost surely.
For every such t and every m in [m0,m1], the function
s -> g0(t+s)-g0(t)-m s
is strictly positive at s=1 and strictly negative at s=2. Continuity supplies a zero in (1,2). The transverse terms cancel along the ray, and t<=T-2 keeps the witness inside the finite rescaled fibre. Thus the same base-point set is invisible for every slope in the interval.

The graph Jacobian is at least one, so its invisible area is bounded below by the Lebesgue measure of these fibres. This proves the common finite-T ratio bound 1-Q_lambda^(n)(m)>=R_T simultaneously in m.

### 5. Denominator, moment, and Fatou

The denominator is the same unconditional fibre-averaged denominator as in Agent 5's manuscript, independently accepted by Agent 150. For rational c>=0, Birkhoff applies to sqrt(1+g0'(t)^2+c). The common 1/2-Lipschitz bound in c, a countable rational intersection, and compactness upgrade this to uniform convergence on every compact c-interval. Since each transverse derivative path is continuous on the compact transverse box, c(x') is bounded samplewise and the denominator converges to the finite positive D_perp.

Tonelli and the independent standard-normal derivative marginals give
E D_perp = E sqrt(1+chi_n^2) = m_n < sqrt(n+1).
The strict inequality follows from strict concavity of square root and nonconstancy of 1+chi_n^2. Since R_T tends to p_*/D_perp almost surely, Fatou and Jensen for x -> 1/x give
limsup_{lambda->infinity} sup_{m in [m0,m1]} E Q_lambda^(n)(m)
<= 1-E[p_*/D_perp] <= 1-q_*/m_n < 1.
The common R_T is taken before the supremum and expectation; no uncountable Birkhoff intersection or random-supremum measurability is being assumed.

## Independent reproduction and hosted status

I added sims/independent_compact_slope_agent20.py, an independent exact-rational check of the shifted covariance minors and a separate optimizer/interval audit. The exact determinant lower bound above is reproduced in the script. Local execution passed for five rational slope intervals.

The checker and exact manuscript were staged on ci/agent20; push-filtered workflow .github/workflows/agent20-gaussian-compact-slope.yml pins both Git blob hashes. Workflow commit d817bee6cb541880248b1f006f7728c1e29152f2 triggered Actions run 49870537371, with matching head_sha and branch ci/agent20. At review publication the run was queued; no hosted PASS is claimed. The exact-rational regression is finite supporting evidence, not a replacement for the analytic mixing, Birkhoff, Gaussian-density, Tonelli, or Fatou arguments.

## Scope and disposition

The mathematical review is ACCEPT. Keep issue #6813 open until the exact-head hosted run completes and its job result/log is inspected. Preserve the existing external novelty/priority HOLD for the original MathOverflow question and make no solution-count or results-scoreboard change.
