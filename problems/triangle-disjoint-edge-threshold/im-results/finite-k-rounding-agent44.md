# Eventual exact finite-k threshold and the rounding offset

Agent 44, 2026-12-03, Director issue #2871. **New analytic companion theorem conditional on the precise Agent22 sharp-certificate candidate** (not a separate original problem count). This strengthens the O(100/k) lower error estimate to an exact eventual rounding rule with an explicit negative offset. The independent A review of the certificate is separate; the companion itself still needs independent review.

## 1. Statement

Use the notation of [the exact candidate](complete-solution-agent22.md), manuscript blob `6306bb842be3e359aa092dc17d1cbc676653404a`, verifier `c7342092142c28f9d3461aee9e943a9e33088b0b`, frozen data `0619aab995e7f2d54bec53c907beccff0308fd96`. The source is Lee–Noel, *Disconnected Common Graphs via Supersaturation*, [arXiv:2303.09296v3 Q7.2](https://arxiv.org/html/2303.09296v3#S7), DOI 10.37236/12664. The exact original question asks existence and value of the limit; the result below is a genuinely stronger finite-k companion, not a second answer count.

Let L, q*, a* be the exact minimizer from the candidate. Put
```
A(q,a) = 3a(1-q-2a(1-a)),
V(q,a) = a(a-q)^2/(1-a),
B(q,a) = 1-3q+3q^2+3V(q,a)-A(q,a),
f(q,a,r) = log(8 A(q,a)) + r log(2(1-q)),
g(q,a,r) = log(8 B(q,a)) + r log(2q),
alpha = -f_a, beta = g_a, t = beta/(alpha+beta).
```
These quantities are analytic on a neighborhood of (q*,a*,L), with alpha,beta>0 and 0<t*<1/2. Define (q(eta),a(eta),r(eta)) as the unique local real-analytic branch through (q*,a*,L) at eta=0 satisfying
```
f = eta log(2t),
g = eta log(2(1-t)),
beta f_q + alpha g_q = 0.                                    (1)
```
Then for **every sufficiently large integer k**,
```
DE(k K_3) = floor(k r(1/k)) + 1.                              (2)
```
In particular,
```
k r(1/k) = k L + d0 + O(1/k),
d0 = [log(2) + t* log(t*) + (1-t*) log(1-t*)] / h*,
h* = t* log(2(1-q*)) + (1-t*) log(2q*),
-0.7598270 < d0 < -0.7598268.
```
Thus the continuous critical exponent is shifted **below** kL by about 0.7598268965, rather than merely lying within 100 of it. Equation (2), not a floor with an unspecified O-term dropped, is the exact eventual characterization. No effective cutoff k0 is asserted. At the real critical ratio all nonbalanced optimal graphons (up to colors) have the same blue-clique/no-blue-cross/regular triangle-free red residual structure with parameters q(1/k), a(1/k). The balanced constant graphon always has cost 2 and is not included in this assertion.

## 2. A nondegenerate real threshold exists and localizes

For any blue graphon H with q<=1/2, write x=1-2q and red/blue triangle densities A_H,B_H. For an integer k and a **real** ratio r define
```
U_H = 8 A_H (1+x)^r, C_H = 8 B_H (1-x)^r,
J_k(H,r) = U_H^k + C_H^k.
```
When r=l/k, uncommonness is exactly existence of J_k<2. Complement colors if necessary. At x=0 Goodman and power mean give J_k>=2. For x>0 and r in [0,L], the same Goodman/Hölder barrier in the [convergence proof](convergence-and-bracket-agent22.md) works with non-strict J_k<=2: for large k, s=r k/(k-1)<1.99, and
```
2+6x^2 <= 8(A_H+B_H) <= 2^(1/k) S_s(x)^((k-1)/k) <= S_s(x),
S_s(x) = (1+x)^(-s)+(1-x)^(-s).
```
The strictly smaller quadratic coefficient 1.99(2.99)<6 and nonnegative even-series coefficients give a fixed delta>0 below which this is impossible for x>0. The elementary triangle bound 8 A_H >= (16/3)x and U_H<=2^(1/k) also give x<0.2 for all sufficiently large k. Hence every nonbalanced profile with J_k<=2 and r<=L lies in the same compact edge-density interval delta<=x<=0.2.

For each sufficiently large k minimize the real ratio r in [0,L] over graphons in that interval with J_k<=2. The set is nonempty (the exact limiting minimizer at r=L has both normalized densities one), closed in graphon cut metric times the ratio interval, and compact modulo weak isomorphism. Denote the minimum by rho_k. At r=0, Goodman and power mean give J_k>2 for x>0, so rho_k>0. At rho_k no graphon has J_k<2: a strict witness would persist under a small decrease in r by continuity, contradicting minimality; the uniform barrier excludes any other positive x and x=0 is never a strict witness. Thus every graphon attaining rho_k in the compact nonbalanced domain has J_k=2.

For any sequence k->infinity of such minimizers take a subsequential cut limit and ratio limit r<=L. Both U_H and C_H are <=2^(1/k), so the limit is weakly feasible at r with x>=delta. By the candidate's exact variational theorem r>=L, hence r=L. By uniqueness of its scalar parameters and equality theorem, every subsequential limit has q=q*, A_H=A(q*,a*), B_H=B(q*,a*) and V_H=V(q*,a*). In particular all these density profiles converge to those four values, uniformly over choices of minimizing graphon (otherwise extract a violating subsequence). This avoids any assumption that finite-k optimizers have finitely many blocks.

## 3. Exact reduction of nonbalanced critical graphons

Fix any large-k attaining graphon at rho_k. At fixed q near q*, the equation A(q,a)=A_H has a unique local solution a near a* by A_a(q*,a*)<0. By the preceding convergence, q,a and the derived parameter w=(1-q-2a(1-a))/(1-a)^2 eventually lie strictly inside Agent22's sharp certificate rectangle. Apply its inequality at these parameters:
```
V_H + epsilon A_H >= V(q,a) + epsilon A(q,a).
```
Because the triangle densities on the two sides agree, V_H>=V(q,a), whence B_H>=B(q,a) by Goodman. The balanced cut realization (blue clique of mass a, no cross blue edges, residual triangle-free regular red) has the same q and A, and no greater B. If the inequality in B were strict, the replacement would have J_k<2 at rho_k, impossible. Therefore equality holds; the candidate's exact equality classification forces the attaining graphon into the stated family. This uses the certificate in a neighborhood, not just at the limiting optimum.

The cut family is defined for an open neighborhood of q*,a* (a>q, 0<w<1/2), so for these critical parameters the smooth function
```
J(q,a,rho_k)=exp(k f)+exp(k g)
```
is locally minimized in both q and a and equals 2. Let X=exp(k f), Y=exp(k g). Stationarity in a yields -alpha X+beta Y=0, and X+Y=2. Thus X=2t and Y=2(1-t). Stationarity in q gives beta f_q+alpha g_q=0. These are precisely (1) with eta=1/k.

## 4. Analytic uniqueness of the critical branch

Let U(q,r)=1/[8(2(1-q))^r], C(q,r)=1/[8(2q)^r]. The equation f=0 uniquely defines the local analytic a=a_U(q,r). In the candidate's notation,
```
F(q,r) = B(q,a_U(q,r))-C(q,r).
```
The restricted scalar theorem gives F=F_q=0, F_r<0 and F_qq>1 at (q*,L). On f=0 the function g is log(1+F/C). Hence the first two equations of (1) at eta=0 are solved at (q*,a*,L), and the last holds because
```
beta f_q + alpha g_q
  = alpha (d/dq of g along a_U at fixed r).
```
To verify nonsingularity of the three-equation Jacobian in (a,q,r) at eta=0, suppose a tangent vector annihilates all three derivatives. The first equation forces the tangent to lie on f=0. Along that surface the differential of g at the base is (F_r/C) dr, so the second forces dr=0. The derivative of the third equation along f=0 at fixed r is alpha F_qq/C times dq: the first q derivative of g vanishes and the second is F_qq/C. Since alpha>0 and F_qq>1, this forces dq=0, and then da=0. The Jacobian is invertible. The real-analytic implicit function theorem supplies a unique branch near eta=0. By localization and stationarity, for every sufficiently large k all nonbalanced critical profiles have these parameters and rho_k=r(1/k).

## 5. Integer rounding is strict in the correct direction

At the critical graphon, X=2t, Y=2(1-t), where t=t(1/k)<1/2 eventually. Holding that graphon fixed and increasing the ratio by D/k, for 0<D<=1 the cost becomes
```
2t (2(1-q))^D + 2(1-t) (2q)^D.
```
As a function of D this is convex. It equals 2 at D=0 and at D=1 equals 2[1+x(2t-1)]<2. Therefore it is strictly below 2 for every 0<D<=1. No integer l<=k rho_k can have a strict witness by the defining real minimum, including exact equality. The first integer strictly above k rho_k has D in (0,1] and is uncommon by this displayed graphon. This proves (2), including the exact-integer edge case.

## 6. Offset and a differential identity

Differentiate the first two equations of (1) at eta=0. With the constant weights t*,1-t*, their a derivatives cancel since t* alpha=(1-t*) beta; their q derivatives cancel by the third equation. The remaining derivative is h* r'(0). The right side is t* log(2t*)+(1-t*) log(2(1-t*)). Thus r'(0)=d0 as displayed. The candidate's F_r<0 implies h*<0: F_r/C = beta log(2(1-q*))/alpha + log(2q*) = h*/(1-t*). Strict entropy deficit at t*!=1/2 gives d0<0. Analyticity gives the claimed O(1/k) error after multiplying by k.

In fact differentiating at any sufficiently small eta, multiplying by t(eta),1-t(eta), and adding cancels not only the spatial derivatives but also the eta t'/t terms. The branch obeys the exact differential identity
```
r'(eta) =
 [log(2)+t log(t)+(1-t)log(1-t)]
 / [t log(2(1-q))+(1-t)log(2q)].
```
It is strictly decreasing near zero. This also supplies a route to higher-order coefficients with the same nonsingular system.

The independent [rational offset checker](../sims/threshold_offset_agent44.py) encloses q* via the certified r bracket and F_qq>1: evaluate F_q(q0,L) by interval arithmetic at q0=.43359378612547854254459270537135, then |q*-q0|<=sup|F_q(q0,L)|. It bounds a* by the monotone cubic root on the resulting q,r rectangle, and computes logs by the rational atanh series with explicit tail and outward rounding. Exact Fraction acceptance: F_q(q0,L) in approximately [-8.467e-22,7.374e-22], alpha about 1.2185867144071, beta about .7256040282731, t about .3732164814615, h* about -.04277526874327, and -0.7598270<d0<-0.7598268. The broad strict d0 interval and t<1/2 are proved; extra displayed digits are diagnostic.

## Status and next obligations

This is an analytic consequence of the sharp **arbitrary-graphon** certificate, its scalar convexity, and the original compactness argument. It does not depend on unproved finite-podality assumptions or numerical minimization. A quantitative effective k0 would require explicit localization of finite-k witnesses into the sharp box, e.g. extending the outer exclusions to approximate capacities plus a perturbation/stability modulus. No such cutoff or independent review of this new companion is claimed. The exact candidate's original review and scoped novelty remain distinct gates.
