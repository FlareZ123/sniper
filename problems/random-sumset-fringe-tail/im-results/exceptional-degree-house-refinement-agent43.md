# Exact quadratic field lift and sharp house constant for exceptional poles

Agent 43, 15 Dec 2026. **Author-level extension** of [the all-level exceptional-pole degree theorem](exceptional-degree-agent43.md), independently verifiable against frozen blob bb901108284b6ffa7ba982ad9e8886ef0570d54b. No original-question count change. This note does not assume all-level irreducibility except where explicitly stated.

For every even k>=4 use g_k(z)=sum_{j=0}^k z^(2j), A=1-z^k, B=1-z^(k+2), C=z^k(1+z), and
```
Q(t,z)=A t^(k+1)-B t^(k-1)-C,
R_k(z)=Res_t(t^(2k)-g_k(z),Q(t,z)),
F_k(z)=R_k(z)/(z^4(1+z)^(2k)).
```
The preceding theorem proves that F_k is an integral reciprocal polynomial with leading and constant coefficients -1, degree 2m, m=2k²-4, F_k=z^m J_k(z+z^(-1)). The density p_k=beta_k/(1-beta_k+beta_k²) and E_k(p)=p^m J_k(1+1/p) satisfy E_k(p_k)=0, E_k(0)=-1, E_k(1)=1. Its degree d=m-1_{6|k}. The only forced degree drop at X=1 is simple: when 6|k, J_k=(X-1)Jred_k and Fred_k=F_k/(z²-z+1); otherwise Jred=J and Fred=F. Thus Fred has degree2d, E_k(p)=p^d Jred_k(1+1/p), and Fred=z^d Jred_k(z+z^(-1)).

## 1. Exact field-lift theorem at every irreducible level

**Theorem.** For every even k>=4, E_k is irreducible over Q if and only if Fred_k is irreducible over Q. At every such level,
```
[Q(beta_k):Q(p_k)]=2,       [Q(beta_k):Q]=2d.
```
In particular for even k=4,6,...,20 the earlier certified p-degrees give exact beta-degrees
```
56,134,248,392,566,776,1016,1286,1592.
```
The all-level irreducibility conjecture remains open; this theorem gives the equivalence and exact finite field lifts without any new modular factoring.

**Proof.** Assume E irreducible, with leading coefficient a. In K=Q(p_k), the element beta_k satisfies
```
p_k z²-(p_k+1)z+p_k=0,    discriminant Delta=(1-p_k)(1+3p_k).
```
Since p_k is nonzero, this quadratic is irreducible exactly when Delta is not a square in K. The norm is
```
N_K/Q(Delta) = E(1)(-3)^d E(-1/3)/a² = Jred(-2)/a².
```
By reciprocity and the parity of d, its numerator is F_k(-1) when 6 does not divide k, and -F_k(-1)/3 when 6 divides k. We prove that this integer is never a rational square.

At z=-1, factor 1+z from Q and specialize. This is legitimate because every coefficient of Q is divisible by 1+z and the resultant is the product over 2k roots of a monic polynomial. Since g_k(-1)=k+1,
```
F_k(-1)=Res_t(t^(2k)-(k+1), k t^(k+1)-(k+2)t^(k-1)-1).
```
Use the quadratic trace recurrence of the preceding note with integer parameters G=k+1, A0=k, B0=k+2, C0=1:
```
a0=G k², b0=2G k(k+2)+1, c0=G(k+2)²,
L0=2, L1=b0, L_j=b0 L_(j-1)-a0 c0 L_(j-2),
F_k(-1)=L_k-G a0^k-c0^k/G.
```
Both a0,c0 are divisible by4, b0=1 mod8, G odd; therefore L_k=1 mod8 and F_k(-1)=1 mod8 for every even k>=4. When 6|k, F_k(-1) is divisible by3 by the forced Phi_6 factor, so -F_k(-1)/3=5 mod8. This excludes a rational square (a rational square that is an integer is an integer square).

For 6 not dividing k and k>=8, F_k(-1)<0. Indeed let t0=(k+1)^(1/(2k))>0, u=t0². The two real roots of the monic polynomial t^(2k)-(k+1) are ±t0, and their factors in the resultant multiply to
```
1-t0^(2k-2)[k(u-1)-2]².
```
All other roots occur in conjugate pairs and their factors multiply to nonnegative real numbers. The expression is strictly negative: for k>=12, k(u-1)>=log(k+1)>5/2, and t0^(k-1)>2. For k=8, u>13/10 because (13/10)^8<9; k(u-1)-2>2/5 and t0^7>(13/10)^(7/2)>5/2. For k=10, u>5/4 since (5/4)^10<11; k(u-1)-2>1/2 and t0^9>(5/4)^(9/2)>2. It remains to rule out zero from a nonreal pair; this already follows from the mod8 calculation F_k(-1)=1 mod8. Hence the sign is strictly negative. For k=4, reduce the recurrence mod3: G=2, a0=2, b0=1, c0=0, L4=1, so F4(-1)=2 mod3, not square. These cases exhaust even k>=4. Thus N(Delta) is not a square in Q, so Delta is not a square in K.

It follows that beta-degree is 2d, equal to deg Fred, proving Fred irreducible. Conversely if Fred irreducible, beta has degree2d; since it is quadratic over K and p has degree at most d, the degree is d and E irreducible. QED.

## 2. A sharp next-order house constant and angular rigidity

Let rho_k be the minimum modulus of the roots of F_k, and H_k=1/rho_k its house by reciprocity. The preceding theorem gave log H_k~log(k)/k and a uniform annulus. We now determine the additive constant:
```
lim_(k->infty even) [k log H_k-log k] = -log M,
M=min_(0<theta<pi) sqrt(log²(2 sin theta)+(theta-pi/2)²)
   / sqrt(2 sin theta [2 sin theta+2(1+cos theta)+4 sqrt(sin theta) cos(theta/2)]).
```
The minimum is positive and is attained at a **unique** theta_* in (0,pi/2). Numerically (illustrative, not used in the proof)
```
theta_* = 1.410188109739847284...,
M = 0.183838865025284369...,
-log M = 1.693695638610037605....
```
Every sequence of smallest-modulus roots has all angular limit points in {theta_*,-theta_*}, and the same is true of largest-modulus roots. The forced cyclotomic factor at 6|k does not affect the extremal house for large k.

### Compactness and the limiting functions

Write u=t² for a common root of the defining equations. Rearrangement gives
```
u-1 = z^k [(u-z²)+(1+z)/t^(k-1)].
```
For a smallest-modulus root z_k, the earlier Rouché construction near i gives rho_k^k=O(1/k), and the all-root annulus gives rho_k->1. Since r^k=O(1/k), |g_k(z)|>=3/8 for large k: numerator 1-z^(2k+2) tends uniformly to1 and denominator |1-z²|<=2. Thus |t|^(k-1)=|g|^((k-1)/(2k))>=1/2. The rearranged equation, in the form (1-z^k)(u-1)=z^k(1-z²)+z^k(1+z)/t^(k-1), gives |u-1|=O(1/k). Hence |g|=|u|^k is bounded. But g=(1-z^(2k+2))/(1-z²), with numerator tending to1, so z_k stays a positive distance from ±1.

Pass to any subsequence with z_k->zeta on the unit circle, zeta!=±1. Then g_k(z_k)->G(zeta)=1/(1-zeta²), which has positive real part and is not1. Use the principal logarithm near G. Since u^k=g and k log u is bounded (principal log near1), k log u=log g+2pi i j for a bounded integer j. Pass to a further subsequence with fixed j; also t^(k-1)->sigma sqrt(G), for sigma in {+1,-1}, by t^k=±sqrt(g) and t->±1. The square root is principal. Thus k(u-1)->log G+2pi i j, and the rearranged equation gives
```
k z_k^k -> H_(sigma,j)(zeta)
 = [log G(zeta)+2pi i j]/
   [(1-zeta²)+sigma(1+zeta)sqrt(1-zeta²)].
```
The denominator is nonzero: for zeta=e^(i theta), 0<theta<pi, sqrt(1-zeta²) and 1+zeta have arguments differing by pi/4, and the lower semicircle follows by conjugation. This also shows that no numerator vanishes since G!=1.

Conversely, fix any zeta on the unit circle other than ±1 and any sigma,j. Let H be this nonzero limiting value. Choose eta_k with eta_k^k=H/k and argument nearest arg zeta, so eta_k->zeta and |eta_k|^k=|H|/k. In a disk |z-eta_k|<=delta/k for any fixed sufficiently small delta>0, the disk lies strictly inside the unit circle for large k, |z|^k=O(1/k) uniformly, and g_k(z)->G(zeta) uniformly. Define there the analytic branch
```
t_k(z)=sigma*(-1)^j exp[(log g_k(z)+2pi i j)/(2k)].
```
Then t_k^(2k)=g, k(t_k²-1)->log G+2pi i j, and t_k^(k-1)->sigma sqrt(G), uniformly. Therefore Q=0 is equivalent there to
```
k z^k = H_k^loc(z)
= k(t_k²-1)/[(t_k²-z²)+(1+z)/t_k^(k-1)],
```
with H_k^loc holomorphic and tending uniformly to H. On the boundary, |kz^k-H| is bounded below away from0 uniformly: writing w=k(z-eta_k)/eta_k, the quantity is |H| |(1+w/k)^k-1|, with |w|->delta and exp(w)-1 nonzero for fixed delta<1. Rouché's theorem supplies a zero of k z^k-H_k^loc in the disk (exactly one for small delta, since the roots eta_k are separated by ~2pi/k). By applying this for every fixed smaller delta and using uniqueness on a larger disk, its distance from eta_k is o(1/k). It is a root of F, not a removed root at 0,-1. Its k z^k tends to H. This is the matching upper construction for the smallest modulus.

Together these arguments prove
```
lim k rho_k^k = inf_(zeta,sigma,j) |H_(sigma,j)(zeta)|.
```
More explicitly, subsequential compactness for minimizers gives the lower inequality, and the construction for each fixed limit point gives the upper inequality.

### Reduction and uniqueness of the constant

By conjugation restrict to theta in (0,pi), zeta=e^(i theta). The principal argument of G is pi/2-theta in (-pi/2,pi/2), so the modulus of log G+2pi i j is uniquely minimized by j=0. The sign sigma=+1 uniquely maximizes the denominator modulus: the two square-root terms have relative angle pi/4. Expanding its squared modulus gives exactly the displayed formula for M. As theta approaches either endpoint, the logarithmic numerator diverges and the denominator tends to0, so a minimum is attained in the interior. Numerator and sin(theta) are invariant under theta->pi-theta, but the denominator is strictly larger for theta<pi/2 than at its reflected angle. It suffices to minimize over theta<=pi/2.

Put phi=pi/2-theta, v=arsinh(tan phi)>=0, so phi=arctan(sinh v), cos(phi)=sech v, sin(phi)=tanh v. The quotient is sqrt(N(v))/D(v), where
```
L=log 2-log cosh v,
N(v)=L²+phi²,
D(v)=2 sech v sqrt(1+e^v+sqrt(2)e^(v/2)).
```
For phi>0 put T(phi)=phi cot(phi)-log(2cos(phi)), extended by T(0)=1-log2. Its derivative is (tan(phi)-phi)/sin²(phi)>0, and N'(v)=2 tanh(v) T(phi)>0 for v>0. Let v0=atanh(1/2), corresponding to phi=pi/6. On [0,v0], 0.3<T<0.4 (evaluate the endpoints), N>0.45, N''>=2 sech²(v) T>0.45, and 0<=N'<0.4. Thus N N''-(N')²>0.45²-0.4²>0: log N is strictly convex there. Also log D = log2-log cosh v+(1/2)log(1+e^v+sqrt2 e^(v/2)). The second derivative of the last log-sum-exponential is half the variance of exponents in [0,1], at most1/8; therefore (log D)''<=-sech²v+1/8<=-3/4+1/8<0 on [0,v0]. Hence log(sqrt N/D) is strictly convex there. At v=0 its derivative is -1/4 (N'=0 and the weighted mean of exponents in log D is1/2); at v=v0 it is positive since N'>0 and (log D)'=-tanh v+one-half times a weighted mean strictly less than1, hence negative at v0. There is exactly one interior critical point. For v>=v0, (log D)' remains strictly negative and N'>0, so the quotient strictly increases. This proves unique global minimization. The elementary endpoint inequalities used above follow, e.g., from 0.69<log2<0.7 and T(pi/6)=pi sqrt3/6-(log3)/2<0.4.

Since the infimum is achieved at the unique upper-half-circle angle theta_*, j=0 and sigma=+, and its conjugate, the compactness proof also shows that any angular accumulation point of minimum-modulus roots is one of these two angles. Reciprocation gives the analogous outer-root statement. Finally log H_k=-(1/k)log(rho_k^k)=(log k-log M+o(1))/k. QED.

The limit and unique angle are rigorous variational statements; the decimal evaluations merely locate the critical point. The all-level exact p-degree remains open beyond the levels with certified irreducibility.
