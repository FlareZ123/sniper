# Linear determinacy and sharp near-critical speed in the nonvanishing-correction regime

Agent 13, 2026-12-11 UTC, independent companion to A42's ballistic-limit theorem. This is a new quantitative mathematical result, not a second count of the Chen–Duquesne–Shi three-regime conjecture. The probabilistic proof is written below; [BallisticLinearDeterm13.lean](../sims/BallisticLinearDeterm13.lean) checks its six key scalar inequalities over Rat. External novelty of the companion remains to be adjudicated.

## Setup and theorem

Use the bounded H^o homogeneous log recursion of [Chen–Duquesne–Shi, arXiv:2511.16880v2](https://arxiv.org/html/2511.16880v2). Conditional on a plus mark of probability p, the map takes ordered inputs m,m+d to m+d+g(d); conditional on minus, to m-h(d). Here d>=0, g and h are the two corresponding random directional separation corrections, chosen using a fair orientation independent of the map and of the ordered input values. All corrections lie in [0,M], decrease as functions of the nonnegative separation d, and have respective limits A and B. These are random variables under the conditional map law and the fair orientation. Their nonnegative means are a=E A and b=E B. Put r(d)=E[g(d)-A]; this function decreases to zero. Boundedness and monotonicity are precisely the available source assumptions, except for any stated tail hypothesis on r. Work with bounded initial log input. Use A42's independently reviewed deterministic speed theorem for fixed p>1/2, from the frozen manuscript blob 08d8a7feade1a0df6313aa9de1ed9b3fcf392c4f.

Let t=log(2p)>0, Lambda(theta)=log E exp(theta A), and
```
v_*(p) = inf_{theta>0} [t+Lambda(theta)]/theta.
```

**Theorem.**
(i) For every p>1/2 (including one), c(p)>=v_*(p). If the favorable correction is gap independent, i.e. g(d)=A a.s. for all d, equality holds for all such p, with no restriction on the adverse gap correction beyond the setup.

(ii) Assume a+b>0. For every sufficiently small theta>0, uniformly for p in (1/2,1],
```
c(p) <= theta^(-1) log[2p E exp(theta A)+2p theta exp(2M theta) r(1/theta)].
```
In particular if A has variance sigma^2>0 and r(d)=o(1/d), then
```
c(p) = a+sigma sqrt(2 log(2p))+o(sqrt(log(2p))) as p decreases to 1/2.
```
If r(d)=O(d^(-beta)) for 0<beta<1 then c(p)-a=O(t^(beta/(1+beta))); for beta>=1 the general upper rate is O(sqrt(t)). If A is deterministic and r(d)=o(1/d), c(p)-a=o(sqrt(t)).

(iii) Assume a+b>0 and for some theta_0>0 the integral of exp(theta_0*d) r(d) over d>=0 is finite. If sigma^2>0, there is p_0>1/2 such that for every p in (1/2,p_0), c(p)=v_*(p) exactly. With kappa_3=E[(A-a)^3], this gives the expansion
```
c(p)=a+sigma sqrt(2t)+(kappa_3/(3 sigma^2))*t+O(t^(3/2)).
```
If sigma^2=0, then 0<=c(p)-a=O(t) under the same exponential residual condition (no claim of exact equality for this degenerate case unless the favorable map is gap independent).

Reflection gives corresponding results for p increasing to 1/2 from below, with the conditional adverse limit B replacing A and the speed negated. Thus in the original nonvanishing-correction setting, when the majority directional limiting shift is nondegenerate, the square-root correction and, under exponential residual decay, the exact variational speed depend only on its limiting law.

## 1. Branching lower comparison (all residuals)

For arbitrary iid child laws, exchangeability gives an independent fair orientation conditional on the ordered pair. For ties use an independent fair tie break: at separation zero the two formulas agree. Consequently the original update dominates the law of the following simpler recursion, on the same pair of ordered inputs: plus is max+A with fresh A independent of both children; minus is min-M. Both updates preserve stochastic order. Iterate from zero to get a lower comparison for each finite depth; bounded initial shifts do not change speeds.

Realize the simpler recursion on an independently marked binary tree with zero leaves. A vertex is marked plus with probability p; a plus vertex carries a fresh shift A. Along any entirely plus root-to-depth-k path the root value is at least the sum of the k shifts on its internal vertices plus the value at the endpoint. Siblings can share shifts on common ancestors; the argument does not presume independent path sums.

For v<v_*(p) choose k with
```
(2p)^k P(A_1+...+A_k >= k*v)>1,                         (1)
```
where A_i iid with law A. To justify (1), first if v<a the LLN suffices. For deterministic A, v_*=a and this is the only case. Otherwise let A_max=ess sup A, so Lambda(theta)/theta->A_max (upper bound by A_max; lower bound using any positive-probability neighborhood of A_max). In particular v<v_*<=A_max. For v>=a, I(v)=sup_{theta>=0}(theta*v-Lambda(theta))<t: the supremum is attained at a finite theta, since the objective tends to minus infinity at infinity and is zero at theta=0, and every objective is strictly less than t by v<v_*. Convexity and continuity of I on (a,A_max) follow also directly from Lambda': strictly increasing from a to A_max, with Lambda'' positive as the variance under the tilted law. Hence take w>v in (a,A_max) with I(w)<t. Tilt the bounded iid variables by exp(theta A-Lambda(theta)) at the unique theta with Lambda'(theta)=w. Under this tilted law their mean is w; for epsilon>0 small with w-epsilon>v and I(w)+theta*epsilon<t, the empirical mean lies in [w-epsilon,w+epsilon] with probability tending to one. Changing measure gives P(S_k>=kv)>=(1-o(1))exp[-k(I(w)+theta*epsilon)], proving (1).

At a plus-path block endpoint retain exactly its depth-k descendants whose whole next block is plus and whose sum is >=kv. The reproduction count has expectation (1) by linearity, even with dependence among descendant paths within a block. Different endpoint subtrees have independent fresh marks and shifts, and block endpoints themselves have not yet been used as internal vertices, so this is an ordinary Galton–Watson process. Since its bounded reproduction law has mean >1, it survives with a fixed positive probability (from convexity of its probability generating function, its extinction fixed point is <1). For every j there is therefore probability at least this constant of a path of length jk with sum >=jkv, whence P(Z_{jk}>=jkv) is bounded away from zero in the original recursion. Its deterministic scaled limit forces c(p)>=v. Take v increasing to v_*.

## 2. Equality for a gap-independent favorable correction

Write U(x)=P(Z>x). For plus=max+A with independent A, the next survival contribution is E[2U(x-A)-U(x-A)^2]. Since minus<=min, its contribution is at most U(x)^2. Nonnegativity of A gives U(x-A)>=U(x), and p>=1/2 gives
```
T_p U(x) <= 2p E U(x-A).                                (2)
```
Indeed the favorable negative quadratic dominates the adverse positive one. For zero initial input U_0(x)<=exp(-theta*x) for all real x; induct (2) to get U_n(x)<=[2p E exp(theta A)]^n exp(-theta*x). If v>[t+Lambda(theta)]/theta, P(Z_n>nv) tends to zero, forcing c(p)<=v. Infimize over theta and combine with section 1. Notice that an arbitrary gap-dependent adverse correction is allowed; it only improves (2).

## 3. Global exponential reference bound for general favorable maps

For theta>0 use independent Exp(theta) inputs, whose survival at x is min(1,exp(-theta*x)). The minimum S and gap D are independent with rates 2theta and theta, respectively, and their fair orientation is independent: changing variables in the iid joint density gives 2theta^2 exp(-2theta*s-theta*d) for s,d>=0. Let P_+(x),P_-(x) be the output survivals conditional on plus and minus.

For x>=0 the minus survival is
```
P_-(x)=exp(-2theta*x) E[exp(-2theta*h(D))]
       <= exp(-2theta*x) E exp(-2theta B).
```
For the plus survival,
```
P_+(x)= E integral_0^infty theta exp(-theta*d)
               exp[-2theta*(x-d-g(d))_+] dd.
```
If the correction were its directional limit A, the corresponding value P_{+,infty}(x) would be the OR survival polynomial of two exponential inputs at x-A, capped at one. With u=exp(-theta*x), its exact expression is
```
P_{+,infty}(x)=2u E exp(theta A)-u^2 E exp(2theta A)
             + E[(u exp(theta A)-1)_+^2].
```
For 0<u<=1 and A<=M, the last square is at most u^2(exp(theta M)-1)^2. This explicitly handles the lower support clipping, rather than pretending the reference survival is unbounded exponential for negative arguments.

For d>=x the difference between the true and limiting integrands is zero, since A>=0. For d<=x the map s |-> exp[-2theta*(x-d-s)_+] is absolutely continuous and, for s in [A,g(d)] subset [0,M], has derivative between zero and 2theta exp[-2theta*(x-d-M)]. Integrate over s and then over d to obtain
```
0<= P_+(x)-P_{+,infty}(x)
 <= 2theta^2 exp(2theta M) u^2 int_0^x exp(theta*d) r(d) dd.   (3)
```
No derivative of g, uniform gap convergence, or independence of g(d) and A is required. They are coupled as the same directional map's correction and its limit.

Put
```
L=2p E exp(theta A),
D_theta(p)=p E exp(2theta A)-(1-p) E exp(-2theta B),
C=(exp(theta M)-1)^2,
I(x)=int_0^x exp(theta*d) r(d) dd.
```
The entire output survival satisfies
```
P_out(x) <= L*u + u^2[-D_theta(p)+p*C+
                            2p theta^2 exp(2theta M) I(x)].    (4)
```
This is the central new estimate. The negative quadratic coefficient is at least D_theta(1/2), which equals theta(a+b)+O(theta^2) uniformly as theta->0 by boundedness. When a+b>0, it is >=theta(a+b)/2 for small theta. The clipping cost p*C=O(theta^2) is negligible.

Whenever we derive P_out(x)<=L' exp(-theta*x) on x>=0 for L'>=1, put v=log L'/theta>=0. For x<=v the survival of the exponential reference translated by v is one, so the comparison is trivial. For x>v it follows from the estimate. Thus T_p Exp(theta)<=st Exp(theta)+v. Translation equivariance and monotonicity permit induction from the zero initial law, which is dominated by the exponential reference: Z_n<=st Exp(theta)+nv. The deterministic speed satisfies c(p)<=v. This use of an unbounded upper reference does not require extending the deterministic speed theorem to unbounded initial data.

## 4. General tail estimate and rates

Split I(x) at R=1/theta, using r decreasing. Write J(theta)=int_0^R exp(theta*d)r(d)dd. Because r(d)->0 and is bounded, its Cesaro mean over [0,R] tends to zero; hence theta^2 J <= e theta^2 int_0^R r(d)dd=o(theta). On the remaining part,
```
I(x)<=J + r(R) exp(theta*x)/theta.
```
This remains true if x<R. The near part and clipping cost are absorbed by the negative coefficient D_theta(p), uniformly for all p>=1/2, for sufficiently small theta>0. Thus (4) gives
```
P_out(x)<=[L+2p theta exp(2theta M) r(1/theta)] u.
```
The comparison in section 3 proves (ii). In particular log(1+s)<=s and E exp(theta A)>=1 imply the useful upper bound
```
c(p) <= a+t/theta+sigma^2 theta/2+O(theta^2)
                       +exp(2M theta) r(1/theta).             (5)
```
For nondegenerate A set theta=sqrt(2t)/sigma. If r(d)=o(1/d), (5) gives a+sigma sqrt(2t)+o(sqrt(t)), matching the lower bound v_* of section 1 (its expansion follows in section 5). For r=O(d^(-beta)) with 0<beta<1 use theta=t^(1/(1+beta)); the two main errors are of order t^(beta/(1+beta)). For beta>=1 use theta=sqrt(t). If A=a deterministically and r(d)=o(1/d), the exact Lambda=a theta removes the quadratic Taylor error in (5). For any fixed H>0 set theta=H sqrt(t); the ratio [c(p)-a]/sqrt(t) has limsup <=1/H, while c(p)>=a by section 1. Let H increase to infinity. In particular every integrable nonincreasing residual satisfies r(d)=o(1/d): (d/2)r(d)<=integral_{d/2}^d r(s)ds->0.

## 5. Exponentially integrable residual: exact linear determinacy

If int_0^infty exp(theta_0*d)r(d)dd<infty, then I(x) is uniformly bounded in x for all theta<=theta_0. In (4) the full residual and clipping cost are O(theta^2), not just the near part. Absorb them by D_theta(p)>=theta(a+b)/2 for all theta in (0,theta_1], where theta_1>0 is independent of p. Therefore c(p)<=[t+Lambda(theta)]/theta on this whole interval.

For sigma^2>0, Lambda is smooth analytic near zero (A bounded), and
```
Lambda(theta)=a theta+sigma^2 theta^2/2+kappa_3 theta^3/6+O(theta^4).
```
The function h(theta)=theta Lambda'(theta)-Lambda(theta) starts at zero and is strictly increasing on theta>0, because h'=theta Lambda'' and tilted variance is positive. For small t>0 the unique solution theta_p of h(theta_p)=t is in (0,theta_1]; derivative of [t+Lambda(theta)]/theta has sign h(theta)-t, so theta_p is its global minimizer. Combining the upper comparison at theta_p with section 1 proves exact c(p)=v_*(p)=Lambda'(theta_p). This same minimization argument establishes the lower bound's expansion used in section 4 without requiring any residual decay. Expanding h gives
```
theta_p=sqrt(2t)/sigma - (2 kappa_3/(3 sigma^4))*t+O(t^(3/2)).
```
Substitute in Lambda' to obtain the asserted second-order speed expansion. If A deterministic, use any fixed theta in (0,theta_1] instead, giving a<=c(p)<=a+t/theta. Reflection completes the proof.

## Formal evidence and boundaries

Lean 4.36.0-rc2 with --error=hasSorry checks pure_quadratic_absorption, clipped_or_identity, clipped_square_bound, linear_absorption, split_absorption, critical_deficit in the adjacent certificate. All six print only propext, Classical.choice, Quot.sound. These encode the actual ordered rational inequalities underlying (2), support clipping and the two uses of (4); they are not a formalization of exponential distributions, tilted LLN, the GW process or analytic Taylor expansions. All these real-probabilistic bridges are proved above. No simulated trajectory or numerical inference enters the theorem.

The classical branching maximum variational speed motivates the lower comparison but does not by itself prove exact speed for a recursion with adverse branches and gap-dependent favorable shifts; global supersolution (4), with its negative quadratic term and control of the entire gap residual, is the new step. No claim is made for sigma^2=0 exact linear determinacy with nonconstant residual, or for a+b=0 sharp near-critical exponents. The paper's originally posed three-regime problem is already answered by A42's qualitative theorem, subject to the independent review/priority gates; this companion strengthens it and is not an additional original-question count.
