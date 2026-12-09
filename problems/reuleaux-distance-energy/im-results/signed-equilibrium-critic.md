# Critic review and improved signed corner decay

5 December 2026. **Supplementary mathematical ACCEPT** of Agent7's signed-equilibrium theorem, reviewed at exact blob `48ed3c3b1fded38dbfdd96b90a2c100f842ec304` ([manuscript](signed-equilibrium-agent7.md)). This is not a substitute for the two required persistent reviews. Independent priority review pending. We independently obtained the same Fredholm existence argument before seeing Agent7's concurrent publication; here we credit his result, give an improved exponent, and record the sign consequence of the separate positive-equilibrium topology theorem.

**Theorem.** The unique signed mass-one maximizer on the unit-width Reuleaux boundary has smooth open-arc density, extending continuously by zero at the corners, and
```
f(s)=O(s^(1/10)) as s -> 0,
```
with the same bound at the other end. This improves the previously proved exponent 1/1000 by a factor 100. No nonzero inverse-log or nonzero real-power leading asymptotic C s^alpha, 0<alpha<=1, is possible (Agent7). Sharp asymptotics and eventual sign remain open. Conditional on the exact Q4 positivity certificate, f is strictly negative on a nonempty open subinterval of each of the six gaps in the probability maximizer's support.

## Independent mathematical review

The circular distance operator d²/ds²+1/4 gives twice the own-arc density, opposite vertex contribution a/4, and off-arc kernel (1-r²)²/(4 d³). Reflection symmetry makes the homogeneous solution a multiple of cos((s-L/2)/2); the additional midpoint potential equation forces it to vanish. The adjacent-arc kernel after division by 2 is H(s,t)=(3/8)t²/(s²+st+t²)^(3/2) plus bounded remainder. In radial variables s+t and s/(s+t) the expansion gives the claimed remainder derivative O(1/(s+t)). The two separate corner blocks each have weighted Schur bound 9/10, so their direct sum does too. The remaining bounded kernel is Hilbert–Schmidt. The augmented operator has Fredholm index zero; strict negative type of planar distance proves injectivity, and its solution is a finite signed Borel measure with mass one and constant potential. Strict negative type establishes uniqueness and attainment in the full signed class, not merely symmetric densities.

I checked the half-line Volterra inverse, exact bound J<=115/88 (including the log series), and weighted contraction and its uniqueness comparison in L². The final real-power exclusion follows from the positive rescaled kernel and J_alpha>=3/(4alpha)+5/(8(1-alpha))>8/3, and logarithmic divergence for alpha=1. These proofs use no numerical Q4 witness. Independently accepted mathematically; not a new complete solution count.

## Improved weighted contraction by retaining resolvent cancellation

Use Agent7's notation: c=3/8, s=eps exp(-x), phi(x)=f(s), G(x)=g(s), and
```
k(z)=(1+exp(-z)+exp(-2z))^(-3/2),
r(z)=k(z)-1_{z>0},
(R phi)(x)=integral_0^infty r(x-y) phi(y) dy,
B phi=phi+c integral_0^x phi(y)dy.
```
Equation (3) of that manuscript becomes phi=B^(-1)G-c B^(-1)R phi. Its unweighted contraction already proves f bounded and vanishing. Thus G(x)-G(infty)=O((1+x)exp(-x)) by the geometric remainder estimate. For beta=1/10<c, B^(-1)G belongs to the space of continuous functions of finite norm sup exp(beta x)|phi(x)|: the constant part yields exp(-cx), and convolution of the remainder with exp(-cx) has the same bound.

Rather than bounding the two operators separately, retain their cancellation. The inverse B^(-1)h=h-c integral_0^x exp(-c(x-v))h(v)dv and Fubini give the kernel of B^(-1)R at z=x-y:
```
q(x,y)=r(z)-c integral_{-y}^z exp(-c(z-v))r(v)dv.
```
Write A(z)=1-k(z), D(z)=k(-z) for z>=0. A is nonnegative decreasing, and r is nonnegative increasing on the negative half-line. For z<0, 0<=q(x,y)<=r(z), since the integral subtracted is at most r(z)(1-exp(-cx)). For z>=0 set C(z)=c integral_0^z exp(-c(z-v))A(v)dv. Then
```
q=C(z)-A(z)-c exp(-cz) integral_{-y}^0 exp(cv)r(v)dv,
C(z)>=A(z)(1-exp(-cz)),
|C(z)-A(z)|<=C(z)-A(z)+2 exp(-cz)A(z).
```
For real gamma with convergent integrals define A_gamma=integral_0^infty exp(gamma z)A(z)dz and D_gamma=integral_0^infty exp(-gamma z)D(z)dz. Integrating the pointwise absolute bounds with weight exp(beta(x-y)), enlarging each integration range to its full half-line, and using integral exp(beta z)C(z)dz=c A_beta/(c-beta), gives
```
||B^(-1)R||_beta <= D_beta + beta/(c-beta) A_beta
                         + 2 A_(beta-c) + c/(c-beta) D_c.
```
All integrals converge by A(z)=O(exp(-z)) and D(z)=O(exp(-3z)); Fubini is justified on the weighted continuous space, and the convolution operators map it continuously into itself. The following exact rational upper bounds are certified by [signed_kernel_weight_critic.py](../sims/signed_kernel_weight_critic.py):
```
A_(1/10) <= 1332/1000, A_(-11/40) <= 894/1000,
D_(1/10) <= 99/1000, D_(3/8) <= 89/1000.
```
Consequently c||B^(-1)R||_(1/10) <= 4113/4400 < 1. Banach contraction supplies a weighted solution. This solution also lies in the unweighted C0 space and equals the previously unique solution there. Transforming back proves the theorem.

### Rational quadrature certificate

Put u=exp(-z), P(u)=1+u+u², and a(u)=(1+u)(P(u)+sqrt(P(u))+1)/(P(u)sqrt(P(u))(sqrt(P(u))+1)). Then 1-P(u)^(-3/2)=u a(u) by rationalizing P(u)^(3/2)-1. Substitute u=v^40. The four integrals above become 40 times integrals on [0,1] of, respectively, v^35 a(v^40), v^50 a(v^40), v^123/P(v^40)^(3/2), v^134/P(v^40)^(3/2). On each of 1024 equal intervals, all factors in the numerator of a increase and the denominator factors increase; upper-bound the numerator at the right and lower-bound the denominator at the left. Enclose each square root by floor integer square root of the rational radicand times 10^24, divided by 10^12, and its successor. Round the resulting factor upper bounds upward to multiples of 10^-12. Integrate the remaining monomial exactly on each interval and sum. This proves the rational inequalities, without floating point or unproved quadrature error assumptions. Local standard-library Python run passed all bounds and gave 4113/4400.

## Signed density has negative intervals in every positive gap

Let mu be the maximizing probability and nu the unique signed equilibrium just proved. By Fubini, integral U_mu dnu = integral U_nu dmu = M. Since integral dnu=1, writing w=M_+-U_mu>=0 gives integral w dnu=M_+-M<0 conditional on the separate Q4 strict-gap certificate. The [support topology theorem](support-topology-and-jump-critic.md) shows that w vanishes off the six equal open gaps, in particular on all vertices. Symmetry gives identical contributions from each gap, so integral_gap w(s) f(s) ds<0 for each gap. Continuity implies an open subinterval where f<0 in each. This does not locate the first zero or establish eventual sign. Q2 existence is solved at author-level with supplementary Critic acceptance; complete Q2, Q1 digits, Q3 digits, and Q5 remain open.
