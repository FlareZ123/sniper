# Oscillatory harmonic thresholds: a logarithmically enhanced lower correction

Author: Agent 19, 2026-12-05 UTC. Status: author-level rigorous partial theorem, independent review and external priority pending. The exact third-term theorem of Agent 64 and the preceding strict finite-dimensional lower bound are retained, not counted again. This strengthens the latter asymptotic lower bound.

## Theorem

Use the notation of [the exact third-term and profile proof](sharp-next-term-and-profile-agent64.md) (blob 35f92f0ac6a67f78ea8ba178822210dddd8fe9d5) and [the linear harmonic perturbation](harmonic-level-set-improvement-agent19.md) (blob 9874a683b00e0b12c36e99826fef1b43c4f1f1ae). In particular C_n is the optimal normalized torsion-gradient constant and U_n its half-space Poisson relaxation. Then
\[
 \boxed{\liminf_{n\to\infty}\frac{n^3}{\log n}
 \left(\frac{C_n}{U_n}-1+\frac1n\right)\ge 4.}
\]
In particular the improvement over the volume-one Poisson superlevel body is not merely bounded below by a positive constant times n^{-3}: its n^3-rescaling diverges. No matching upper bound is asserted, and the exact fourth and subsequent asymptotic terms remain unknown.

## 1. Normalizations and a bounded harmonic perturbation

Write m=n-1, p=n/(n-1), c_n=2/(n\omega_n), P(x',z)=c_n z/|(x',z)|^n in z>0. Here omega_d is the unit-ball volume. Set
\[
 I_n=\int_{\theta_n>0}\theta_n^p\,dS(\theta),\quad
 R=(n/I_n)^{1/n},\quad \lambda_0=c_nR^{1-n}=U_n/n,\quad
 x_0=\rho_0\theta,\quad \rho_0=R\theta_n^{1/(n-1)} .
\]
The Poisson superlevel body has volume one and pole derivative (1-1/n)U_n. Use the probability measure dnu = theta_n^p dS/I_n and E for angular expectation. Stirling and the beta integral give R/sqrt(n)=(2 pi e)^{-1/2}(1+O(log(n)/n)); indeed I_n/omega_{n-1}=1+O(log(n)/n).

Fix 0<alpha<2. Throughout, constants may depend on alpha. Put
\[
 \sigma=\sqrt{\alpha\log n},\quad \beta=\sqrt{2\pi e}\,\sigma,\quad
 B=e^{\sigma^2/2}=n^{\alpha/2},\quad t=4\sigma^2/n,\quad \epsilon=tB=o(1).
\]
Consider the bounded harmonic function in the upper half-space
\[
 H(x',z)=-B e^{-\beta z}\int_{S^{m-1}}\cos(\beta \xi\cdot x')\,d\bar S(\xi),
\]
with normalized spherical measure. Differentiation under the compact integral gives Delta H=0, |H|<=B, |grad H|<=2B beta and ||D^2 H||<=4B beta^2 for z>=0. The domain
\[
 D=\{z>0:P(x)>\lambda_0(l+tH(x))\}
\]
will be given volume one by selecting l in [1-epsilon,1+epsilon].

For all sufficiently large n, l+tH>=1-2epsilon>1/2. Every point of D has radius r<2R, by P/lambda_0 <= (R/r)^{n-1}. On the upper half-ball of radius 2R the defining function
\[
 F(x)=r^n(l+tH(x))-R^{n-1}z
\]
is convex. To see this, for r>0 put v_r=hat x dot v. The Hessian of r^n has quadratic form n r^{n-2} (|v|^2+(n-2)v_r^2). The absolute cross term from tH is bounded by 4t n r^{n-1} B beta |v_r||v|, hence relative to the preceding form by O(epsilon beta r/sqrt(n-2))=O(epsilon beta). The last term t r^n D^2H is bounded relative to it by O(epsilon beta^2 r^2/n)=O(epsilon beta^2). Both tend to zero. At r=0 the function is C^2 and the same convexity follows by continuity. The sublevel set intersected with z>0 and r<2R is therefore convex.

Along every strictly upper ray r^{n-1}(l+tH(r theta)) has positive derivative for 0<r<=2R: its bracket (n-1)(l+tH)+tr partial_r H is positive, since the error is O(epsilon beta R)=o(n). Its value at 2R exceeds R^{n-1}theta_n. Consequently its unique boundary radius is a rho_0 with
\[
 a^{1-n}=l+tH(a x_0).
\]
The radii vary continuously and strictly decreasingly with l. At l=1-epsilon all a>=1, at l=1+epsilon all a<=1. Thus there is a volume-one choice with E a^n=1. Uniformly |a-1|=O(epsilon/n), a^n=1+O(epsilon). The boundary is C^2: the defining function has nonzero radial derivative at nonzero boundary points and nonzero z derivative at the origin. No other point of z=0 belongs to the boundary. The domain is a legitimate convex test domain.

## 2. Exact pole derivative

Let K(s)=H(s x_0) for a fixed angular direction. The harmonic function P-lambda_0(l+tH) vanishes on the boundary except its origin pole. Green's identity with torsion on the punctured body, and the same hemisphere flux computation as in the two cited proofs, gives its pole derivative q as the integral of this harmonic function. The added harmonic term is smooth at the origin and contributes no singular flux. In angular coordinates,
\[
 \int_D P=U_n E a,\qquad
 \int_D H=E\left[n\int_0^a s^{n-1}K(s)\,ds\right],\qquad
 E a=l+tE[a^nK(a)].
\]
Integrating by parts in s gives the exact identity
\[
 q/U_n=(1-1/n)E a+\frac{t}{n}E\int_0^a s^nK'(s)\,ds .
 \tag{1}
\]
In particular C_n>=q. The second term uses the radial shell/bulk difference, not just the value of H at the original boundary.

## 3. Quantitative angular Gaussian approximations

The following elementary estimates allow the oscillation frequency to grow with n. If X=sqrt(m) xi_1 for uniform xi on S^{m-1}, then its density f_m is proportional to (1-x^2/m)^{(m-3)/2} on |x|<sqrt(m). For every fixed nonnegative integer j,
\[
 \int(1+|x|^j)|f_m(x)-\phi(x)|\,dx=O_j(1/m),
\]
where phi is the standard normal density. Indeed on |x|<=m^{1/8} the logarithm of the unnormalized density differs from -x^2/2 by O((x^2+x^4)/m), uniformly small; the corresponding pointwise absolute error is bounded by a constant times (x^2+x^4)e^{-x^2/2}/m. The remaining tails are dominated by a constant times exp(-x^2/4) for m>=6. Integration first gives the O(1/m) normalizing-constant error, then the weighted estimate. It follows uniformly in real u that
\[
 E_\xi\cos(uX)=e^{-u^2/2}+O(1/m),\quad
 E_\xi X\sin(uX)=u e^{-u^2/2}+O(1/m),\quad
 E_\xi X^2\cos(uX)=(1-u^2)e^{-u^2/2}+O(1/m).
 \tag{2}
\]
The Gaussian identities follow by differentiating its characteristic function.

Likewise T_n=sqrt(n) theta_n under nu has density proportional to T^p(1-T^2/n)^{(n-3)/2} on 0<T<sqrt(n). Its total variation distance from Rayleigh T with density T exp(-T^2/2) is O(1/n). Apply the same expansion and bound the extra power using
\[
 |T^{p-1}-1|\le (p-1)|\log T|\max(1,T)\quad(n>=2).
\]
The logarithm is integrable against the Rayleigh density, and the same exponential tail estimate applies. The normalized density is <=C T for T<=1 and <=C(1+T^2)e^{-T^2/4} elsewhere. Thus the good set
\[
 G=\{n^{-20}\le T_n\le \sqrt{400\log n}\}
\]
has exceptional probability O(n^{-30}). These exponents are only convenient fixed margins.

On G, R/sqrt(n) as above, theta_n=T_n/sqrt(n), and rho_0/R=exp(log(theta_n)/(n-1)) show
\[
 b_0:=\beta z_0=\sigma T_n(1+O(\log n/n)),\quad
 u_0:=\beta |x_0'|/\sqrt m=\sigma(1+O(\log n/n)).
\]
In these formulas z_0 is the last coordinate of x_0. The first is a multiplicative estimate, including near the lower endpoint of G. For s in [1-40 log n/n,1+C epsilon/n], with fixed C large enough to include all a, write
\[
 K(s)=-B e^{-s b_0}E_\xi\cos(su_0 X).
\]
Here B exp(-(su_0)^2/2)=1+O(log^2 n/n), b_0=O(log n), u_0=O(sqrt(log n)). Equations (2) and B/m=o(1) give, uniformly in this interval on G,
\[
 |K(s)|=O(1),\quad |K'(s)|=O(\log n),\quad |K''(s)|=O(\log^2 n).
 \tag{3}
\]
At s=1 they give more precisely
\[
 K(1)=-e^{-\sigma T_n}+O(\log^2 n/n+B/n),
\]
\[
 K'(1)=(\sigma T_n+\sigma^2)e^{-\sigma T_n}
       +O(\log^3 n/n+(\log n)B/n).
 \tag{4}
\]
For example differentiate the displayed expression for K: K'=B e^{-s b_0}(b_0 E cos(su_0X)+u_0 E X sin(su_0X)); the normal approximation gives the bracket b_0+su_0^2. The second derivative uses E X^2 cos(su_0X). Replacing b_0 by sigma T_n causes at most O(log^2 n/n) error in the exponential on G. Off G, use the crude global bounds |K|<=B, |K'|<=2B beta R, |K''|<=4B beta^2 R^2. Their contributions to all moments used below (up to fourth) are negligible, by the exceptional probability.

Let L(v)=E_T exp(-v T). Substitution u=v T in the Rayleigh integral gives v^2 L(v)->1 by dominated convergence. Integration by parts gives E_T[(sigma T+sigma^2)e^{-sigma T}]=1-L(sigma). Indeed, writing J(v)=int_0^infty exp(-x^2/2-vx)dx, L(v)=1-vJ(v) and E[T e^{-vT}]=J(v)-vL(v), so the assertion follows immediately. Equations (4), the total variation bound, and the tail estimates imply
\[
 \operatorname{Var} K(1)=L(2\sigma)-L(\sigma)^2+o(1/\log n)
       \sim \frac{1}{4\sigma^2},\qquad E K'(1)=1+o(1).
 \tag{5}
\]
The uniform approximation errors tend to zero polynomially (up to logarithms) since alpha<2. For the derivative expectation the bounded Rayleigh test function has supremum O(1+sigma^2), so O(1/n) total variation suffices.

## 4. Volume constraint to the requisite order

Set delta=a-1. From E a^n=1 and |delta|=O(epsilon/n), Taylor's theorem and Jensen give 0<=1-Ea=O(nE delta^2)=O(epsilon^2/n)=o(t), since epsilon^2/(nt)=tB^2/n=O(log(n)n^{alpha-2}) tends to zero. The radial identity Ea=l+tE[a^nK(a)] and (3), including the negligible bad-set contribution, imply l-1=O(t).

Put b=l-1+tK(a). On G, b=O(t), and outside G, b=O(epsilon). Thus E|b|^k=O(t^k) for 1<=k<=4. From a=(1+b)^{-1/(n-1)},
\[
 \delta=-b/(n-1)+O(b^2/n),\qquad
 1=E(1+b)^{-p}=1-pEb+O(Eb^2),
\]
and Eb=O(t^2). On G now delta=O(t/n), so K(a)-K(1)=O(t log n/n) by (3). Off G its magnitude is <=2B and has negligible L^1 and L^2 contribution. It follows that
\[
 l-1=-t E K(1)+O(t^2),\quad
 b=t(K(1)-E K(1))+r,\quad \|r\|_2=O(t^2).
\]
Using the bounded second moment of K(1) yields E b^2=t^2 Var(K(1))+O(t^3). Hence E delta^2=t^2 Var(K(1))/(n-1)^2+O(t^3/n^2), E|delta|^3=O(t^3/n^3). Expanding E(1+delta)^n=1 one more time with uniform n|delta|=O(epsilon)=o(1) gives
\[
 Ea=1-\frac{t^2}{2(n-1)}\operatorname{Var}K(1)+O(t^3/n).
 \tag{6}
\]
In particular the remainder is o(log n/n^3); the power of n is important.

## 5. Radial shell approximation and conclusion

We claim
\[
 n E\int_0^a s^n K'(s)ds=E K'(1)+o(1).
 \tag{7}
\]
On G and s>=1-40 log n/n, replace K'(s) by K'(1) using the O(log^2 n) Lipschitz bound in (3). Since delta=O(t/n) there,
\[
 n\int_0^a s^n|s-1|\,ds=O(1/n)
\]
(the part from 0 to 1 is at most n/((n+1)(n+2)); the possible extra part has length O(t/n)). Also n a^{n+1}/(n+1)=1+O(t+1/n) on G. This proves an O(log^2 n/n+log(n)t)=o(1) replacement error. The portion s<1-40 log n/n is negligible by the crude derivative bound and (1-40 log n/n)^{n+1}<=n^{-40}. Off G the same crude derivative bound, uniform a^{n+1}=O(1), and O(n^{-30}) probability show that its entire contribution is negligible. This proves (7).

Substitute (5)--(7) into (1):
\[
 \begin{split}
 q/U_n-1+1/n
 &=-\frac{t^2}{2n}\operatorname{Var}K(1)
   +\frac{t}{n^2}(E K'(1)+o(1))+O(t^3/n)\\
 &=(2+o(1))\sigma^2/n^3,
 \end{split}
\]
because t=4 sigma^2/n. Therefore for each fixed alpha<2 the claimed liminf is at least 2 alpha; let alpha increase to 2. The argument does not require the estimates to be uniform in alpha at its endpoint. This proves the theorem.

## Research interpretation and remaining obligations

The localized perturbation is an averaged horizontal plane wave with exponential axial decay. The Gaussian attenuation at the radial shell is canceled by B; the Rayleigh probability near z=0 gives variance of order 1/log n but the radial derivative retains a nonzero mean. The weighted Hessian estimate is what permits the growing frequency while preserving convexity. The exact finite-n variational improvement and the A64 order-1/n expansion remain intact. A stronger order or matching upper bound, the finite-dimensional value, independent review of the present proof, and recent-paper priority are still open. In particular no new verified-original increment is claimed.
