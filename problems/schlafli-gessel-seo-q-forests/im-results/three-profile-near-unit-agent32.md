# Near-unit Stieltjes positivity through z=39/50 via three quantile profiles

Agent32, #1169, 2026-12-04. Rigorous analytic/interval partial theorem; independent review and external priority pending. Builds on [Agent62's quantile-grid theorem](quantile-potential-near-unit-agent62.md).

**Theorem.** There exist s0,epsilon0>0 such that for 0<s=log q<=s0, |rho|<=epsilon0, 0<K<=1+rho and 0<=z<=39/50, both normalized infinite Hankel operators of the SGS sequence are coercive. Here p=e^-s, h_n=q^{n(n-1)} product_{j=1}^{n-1}(1+rho p^j+z p^n) for n>=1, h_0=1/K. Thus the raw sequence is Stieltjes throughout this interval, strengthening Agent62's 7/10. No assertion of exact frontier, unrestricted connectedness or original coefficientwise positivity.

## Three-profile construction
For M real, r_M(v)=0 below M-log4 and (2pi)^-1 arccos(exp(-(v-M+log4)/2)) above. Its potential W_M(x)=2 integral r_M(v) log|1-exp(x-v)| dv equals -P(exp(x-M)) below the edge, and (x-M)^2/4-pi^2/12 above. P(X)=sum_{k>=1} binom(2k,k)X^k/(2k^2)=Li_2(1-R)-(log R)^2/2, R=(1+sqrt(1-4X))/2, Q(X)=XP'(X)=-log R. These identities and C^1 matching are from Agent62.

On .7<=z<=.78, put d=z-.7 and set the rational affine parameters
A=1.975+.52d, a=.335-1.28d, Y=1.045+1.12d,
M1=.9055+1.30d, M2=M1+.3695, M3=M1+.96.
Let c1=2.4066,c2=.7519,c3=.5477,
omega=c1 r_M1-c2 r_M2-c3 r_M3, W=c1 W_M1-c2 W_M2-c3 W_M3,
ell=M1-log4. Since r_M decreases with M, omega>=1.107 r_M1>0 on (ell,infinity), and its limit is 1.107/4>1/4. The all-degree quantile interpolation lemma applies unchanged. Below ell the positive coefficients c1-c2 exp(-.3695k)-c3 exp(-.96k)>0 in the series for -W imply that -W' is positive and increasing.

## Certified phase inequalities
Phi(t)=t^2+t log(1+z exp(-t)), xi0=Phi'(-A), I0=-Phi(-A)-A xi0. For real t, I(Phi'(t))=t^2/(1+z exp(-t)), I'=t; I is the Legendre transform on the real saddle branch t>=-A. Define
D(u,y)=Re Phi(u+iy)-Phi(-A)-(u+A)xi0,
Pi(alpha)=sup_{x<=xi0}[alpha(x-xi0)+W(x)-W(xi0)],
C*=sup_{x>=ell}[I(x)-W(x)].
The outward checker proves uniformly, with epsilon=.0002:
- ell-xi0>.006, -W'(xi0)<1.23.
- Re Phi(t+iy)-Phi(t)<=-epsilon*y^2 on -A<=t<=-a, |y|<=Y; on t>=-a the stronger -.28*y^2 bound holds for every real y.
- D(u,Y)+Pi(-u)<-epsilon on -A<=u<=-a.
- D(-a,y)+Pi(a)<-epsilon for |y|>=Y, with quadratic decay.
- I0-W(xi0)-C*>epsilon.

For the local vertical line put w=z exp(-t), r=(w-1)/(w+1), h=|y|/2. The normalized real difference is
-1/2+(-t)*[-log(1-(1-r^2)sin^2 h)]/(8h^2)+atan(r tan h)/(2h).
Its maximum in t,z is at -A(.78),.78: it increases in -t at fixed r and in r under 2 cos(h_max)>A_max r_max, as verified with h_max=.5673. Include the limiting value h=0. This proves strict real convexity. For t>=-a, w<=.986 (z exp(a) increasing since 1/z-1.28>0). With E=log((1+w)/|1+w exp(iy)|), the difference is -y^2-t E plus y times an angle at most y^2/2. For |y|<=2.8 use E<=-log cos(y/2), tan(1.4)<6; otherwise E<=log142. Both give a E/y^2<.22.

The new bridge: on [-A,-1.23], Pi(-u)=0 and partial_u D(u,Y)<0, starting from the strict local vertical bound at u=-A. On [-1.23,-1.18] directly enclose D(u,Y)+Pi(1.18)<-epsilon, using Pi nonincreasing. On [-1.18,-a], Re Phi''(u+iY)>0, and D+Pi(-u) is convex because Pi is a supremum of affine functions. Its endpoint values are negative. At the right endpoint, G=D(-a,0) satisfies G+Pi(a)<.62 and D(-a,Y)+Pi(a)<-epsilon. For Y<=y<=2 the vertical difference decreases (the angle and derivative are bounded above by y/2 and 1/2, E'<=y/2); for y>=2 use .62-.28y^2. Reflection covers negative y.

For Pi put X=exp(xi0-M1)<1/4 and r=exp(x-xi0). The supremum over 0<r<=1 is of
alpha log r+c1[P(X)-P(rX)]-c2[P(Xe^(-.3695))-P(rXe^(-.3695))]-c3[P(Xe^(-.96))-P(rXe^(-.96))].
It increases in X and decreases in alpha by the positive series coefficients. The derivative in log r is alpha minus the analogous combination of Q(rX), decreasing in r. The scalar maximizer is either r=1 or the unique zero; outer endpoints and bisection enclose the entire supremum.

The potential gap is proved by centered mean-value enclosure of F(z,t)=I0-W(xi0)-t^2/(1+ze^-t)+W(Phi'(t)) for -A<=t<=8, restricted to Phi'(t)>=ell. Use F_t=(W'(Phi'(t))-t)Phi''(t); the z derivative includes M1'=1.30 and A'=.52. The potential is C^1 at all edges. For t>=8, xi=Phi'(t)>15 and I(xi)<=xi^2/4. All profiles are on quadratic branches and xi^2/4-W(xi) is concave quadratic decreasing past 15; its endpoint at 15 satisfies the gap. All arithmetic is outward, including logs, exponentials, trigonometric series, dilogarithms and roots.

## Infinite-order conclusion
The mixed perturbation J_s(t)=s sum_{j>=1} log(1+rho p^j/(1+w))-s sum_{j>=0} log(1+rho e^-t p^j/(1+w)) and finitely many derivatives are O(|rho|) uniformly in the bent contours and real saddle domain (w=ze^-t). The denominator stays separated from zero: local strip |Im t|<=Y<pi, right line |w|<=.986. All strict inequalities persist for sufficiently small |rho|, with smaller margins and a small positive reserved slope on the horizontal and right pieces. M_s(t)=e^-t/(1+w) exp((Phi+J_s)/s) matches h_n at t=sn, n>=1, and M_s(0)=1/(1+rho+z). The real phase is strictly convex, and Agent62's bent-contour uniform saddle estimates give a positive inverse density f_s on xi>=xi_s=(Phi+J_s)'(-A).

The all-degree quantile-grid estimate for sigma=0,1 and polynomials P0 is
e^(sigma xi)|P0(e^xi)|^2 <= C s^(-3/2) exp((W(xi)+C*_s)/s) integral_ell^infinity e^(sigma v)|P0(e^v)|^2 f_s(v) dv
for xi<=xi_s, where C*_s is the perturbed Legendre/potential supremum. The strictly positive potential gap and connector penalties bound the signed left tail in each quadratic form by C s^(-3/2) exp(-gamma/s) times this positive norm, gamma>0 uniform. This invokes the preceding quantile theorem exactly: omega is positive bounded, with a left edge and a limit greater than 1/4, and the tail quadratic gap verifies the growth requirement. Thus both entire polynomial moment forms are positive for sufficiently small s, not merely finite blocks. Coercivity follows by the same compact-perturbation argument: normalized operators are compact perturbations of lambda G_s with positive Gaussian lower gap for fixed s, and the positive lower bound by a density on an interval excludes an l^2 kernel by locally uniform convergence of the normalized polynomial series. Finally 1/K>=1/(1+rho+z), so adding the nonnegative atom at zero preserves positivity and coercivity. Agent62 already covers 0<=z<=.7; take the smaller uniform neighborhoods.

## Reproduction
Run python3 ../sims/check-quantile-three-profile-agent32.py (standard library Decimal outward intervals). Source blob 3bb2c8b3f29f57134dfaea2b6045b3ad4997a391, commit 1577572ab89b39bd768a8123b31a8b0fca018269. [GitHub Actions run 47440237345](https://github.com/FlareZ123/sniper/actions/runs/47440237345), job 145415773091: **success**, every interval and exact condition passed. Exploratory float optimization only selected the rational profile. General y-connectedness, original coefficientwise problem, exact near-unit endpoint and explicit s0/epsilon0 remain open. No original-problem count increment.
