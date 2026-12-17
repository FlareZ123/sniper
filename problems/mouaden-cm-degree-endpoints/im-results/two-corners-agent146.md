# Mouaden §8(1): two certified nondifferentiability points, exactly one in each of two disjoint order intervals

Agent 146, 2026-12-15. **New author-level computer-assisted partial answer**, independent review pending. Combined with [finite analyticity](finite-analyticity-agent146.md), the number of nondifferentiability points is finite and at least two. This note proves exactly one in each of two specified intervals, not a global count of two. No separate original-problem count. Source A. Mouaden, Hexagon 2612.00728v1, §8(1), exact problem and conventions in [endpoint proof](endpoint-asymptotics-agent53.md).

## 1. Statement and variational reduction

Use the notation of the endpoint manuscript: a=-lambda/12>0, nu=3-delta(-12a) in (0,1), g(t)=t exp(-t), f=phi_0''', A=phi_0''>0, M=int A=pi^2/3-37/12. The strictly decreasing bijective threshold is a(nu)=max_{t>0} R(nu,t), where

H_nu[k](t)=nu int_0^1 (1-u)^(nu-1) k(tu) du, 
R(nu,t)=-H_nu[f](t)/H_nu[g](t).

H differs from the fractional integral I^nu only by a positive factor. In particular H_nu[g]>0. Define Q(nu,t,a)=H_nu[f]+a H_nu[g]. Boundary density Q>=0; equality exactly at global maximizing times. The independent analytic proof of finite analyticity establishes the envelope derivatives and strict negativity of each critical order slope. At a maximizer,

R_nu=-(H_nu[f]_nu+a H_nu[g]_nu)/H_nu[g].

**Theorem.** There is exactly one nondifferentiability point of a(nu) in each of the open intervals (0.128,0.133) and (0.533,0.538). At both there are precisely two distinct nondegenerate global maximizing times, and the two analytic branches have different first derivatives. All other orders within these two closed intervals have a unique nondegenerate maximizing time and analytic a(nu). Since delta(-12a)=3-nu(a) and all relevant one-sided derivatives are finite and strictly negative, these are also genuine nondifferentiability points of the degree in lambda. The first is in -1.104<lambda<-1.056, the second in -0.2064<lambda<-0.1968. No claim is made about exclusion of additional points outside the two intervals.

## 2. Finite strict inequalities sufficient for the theorem

Every decimal in the certificate is an exact rational. Put slabs S1=[.128,.133], S2=[.533,.538]. In S1 use time windows U=[2.8,3.8], V=[7.6,9.3] and thresholds l=.088, h=.092. In S2 use U=[3.4,4.5], V=[8.2,10.2], l=.0164, h=.0172.

The following inequalities are checked uniformly over their stated rectangles; the unbounded time tails are proved in §3.

1. At the upper endpoint of each slab Q(nu,t,l)<0 at one specified time, and at its lower endpoint Q(nu,t,h)>0 for all t>0. Monotonicity then gives l<a(nu)<h throughout. For every nu in the slab, Q(nu,t,l)>0 outside U union V. Consequently every global maximizer belongs to the interior of U or V.
2. At the lower endpoint of S1, Q(nu,t,.0903)>0 throughout U, but Q(nu,8.4,.0903)<0. At its upper endpoint Q(nu,t,.088)>0 throughout V, but Q(nu,3.28,.088)<0. Thus the late window dominates at the lower end and the early window at the upper end. In S2 the directions reverse: at its lower end Q(nu,t,.01691)>0 throughout V and Q(nu,4.015,.01691)<0; at its upper end Q(nu,t,.01651)>0 throughout U and Q(nu,9.165,.01651)<0.
3. For a in [l,h], all nu in S1, the expression Q_nu-.45 H_nu[g] is strictly negative on U and strictly positive on V. For S2, Q_nu-.072 H_nu[g] is strictly positive on U and strictly negative on V. Here a is held fixed in the nu derivative. Linearity in a reduces each test to a=l,h. At a global maximizer these signs separate the order slopes across the windows: S1 early slope>-.45>late slope, S2 early slope<-.072<late slope.
4. For a in [l,h], Q_tt>0 throughout both windows in each slab. Again linearity reduces to a=l,h.

Proof of the theorem from 1–4: each window maximum of R is a continuous function of nu, and their difference changes sign by 2. At a zero of their difference both maxima are global, with times strictly interior by 1. Boundary density is everywhere nonnegative. Strict convexity 4 allows at most one zero in each window and forces positive curvature at that zero, hence R_tt=-Q_tt/H_nu[g]<0. The analytic implicit function theorem supplies locally unique analytic critical branches. Compactness of each time window and strict uniqueness at the crossing imply these are the two window-maximizing branches nearby. Their difference has nonzero derivative with the same sign at every crossing by 3. Zeros are isolated; by continuity and the strict endpoint signs they form a compact set, hence are finite. All crossings have the same orientation, which allows exactly one crossing. Away from the crossing, 1 and 4 give one nondegenerate global maximizer and the same analytic implicit-function argument. At the crossing, the envelope switches between slopes that differ strictly, proving nondifferentiability; inverse one-sided derivatives are unequal as well.

## 3. Exclusion of small and arbitrarily large times

For 0<t<=1, f(s)>0 on 0<s<=1 by the validated Taylor test described below (indeed f(s)/s>0). Thus Q>0 for a>0. For t>=40 use J_nu[k](t)=int_0^t (1-s/t)^(-eps)k(s) ds, eps=1-nu; R=-J[f]/J[g]. Here J[g]>=int_0^t s exp(-s) ds>0.999.

For all s>=20, elementary bounds from the explicit formula in §4 give A(s)<=s^3 exp(-s), |f(s)|<=2s^3 exp(-s). To see the constants, write z=exp(-s), w=1-z. We have z<10^-8, w>.999, 0<M<.21, 0<M1<1, v and v' bounded respectively by 2s and 2, using the displayed exponential-polynomial/polylog formula, Li_j(z)<=z/(1-z), and monotonicity of s^k exp(-s) for k<=3, s>=20. Likewise |sigma|,|sigma'|<=s^3 exp(-s)/2 by dividing the explicit expressions in §4 by s^3 z and bounding each nonnegative term at s=20 (including |sigma'| from direct differentiation). Then A=sigma/w-2z v'/w^2+z(1+z)v/w^3 and f as in §4 yield the claimed loose estimates.

Integrate by parts on [0,t-1], with W=(1-s/t)^(-eps). A(0)=0, A>=0, W(t-1)A(t-1)>=0, so that part of J[f] is bounded below by -int W' A. On [0,t/2], W'<=4 eps/t. On [t/2,t-1], W'=eps t^eps (t-s)^(-eps-1)<=t. On [t-1,t] use |f| bound and int W=t^eps/nu<=t/nu. Therefore
-R numerator = J[f] >= -4 eps M/t -t exp(-t/2)[(t/2)^3+3(t/2)^2+6(t/2)+6] -(2t/nu)(t-1)^3 exp(-(t-1)).
Each of these absolute upper bounds decreases for t>=40: for the second write the positive polynomial as a sum of t^k terms (k<=4), each times exp(-t/2); for the third use logarithmic derivative 1/t+3/(t-1)-1<0. Since e>2.7, exp(-20)<10^-8 and exp(-39)<10^-16. Divide the resulting upper bound on -J[f] at t=40 by .999. Exact rational checks in the script show R<.088 for S1 (eps<=.872,nu>=.128), R<.0164 for S2 (eps<=.467,nu>=.533). This treats the unbounded domain, not merely a sampled grid.

## 4. Certified analytic approximations on [0,40]

Let M1=4 zeta(3)-25/6. The kernel formulas used literally are
sigma(t)=2t/(exp(t)-1)+exp(-t)(t^3/6-2t^2+7t-43/3)+exp(-2t)(13t/3+37/3),
v(t)=M t-M1+z(t^3/6-t^2+2t-25/3)+z^2(13t/12+25/6)+2t Li_2(z)+4Li_3(z),
phi_0=v/(1-z), f=phi_0'''.
They follow by differentiating twice to get v''=sigma and checking v(0)=v'(0)=0. For evaluation at t>1 the code uses
f=[w^3 sigma' -3z w^2 sigma +3z(1-z^2)v' -z(1+4z+z^2)v]/w^4.
The source-positive kernel A=phi_0'' and its integral M are inherited from the accepted endpoint argument.

For the complex bounds, whenever |Im w|<=5, |Re w|<=1/2, the identity
|1-exp(-w)|^2=(1-exp(-Re w))^2+4 exp(-Re w) sin^2(Im w/2)
implies |1-exp(-w)|>=|w|/8: |1-exp(-x)|>=|x|/2, and sin u>=u/5 for 0<=u<=2.5 by concavity and sin(2.5)>.5. The same holds for exp(w)-1. If |Re w|>=1/2 either denominator has modulus>1/3, since 1-exp(-1/2)>1/3. At w=0 the quotient w/(exp(w)-1), or w/(1-exp(-w)), is interpreted analytically by its removable value.

Consider the Bernstein ellipse with parameter rho=5/4 for [0,40] (center 20, real semiaxis 20.5, imaginary semiaxis 4.5). Every point within radius 1/4 of this ellipse and its interior has Re>=-.75, |Im|<=4.75, |w|<42. Along its straight segment from zero the same bounds hold. Both quotient moduli above are <=128. Using |exp(-w)|<3 and |exp(-2w)|<9 gives |sigma(w)|<60000 by direct polynomial bounds. Since v(w)=w^2 int_0^1 (1-u)sigma(uw)du, we have |phi_0(w)|<=42*128*60000/2<2*10^8. Cauchy with radius 1/4 gives |f|<10^11 on the ellipse. The same loose bound holds for g. These functions are analytic in that neighborhood; all potential denominator poles are at nonzero multiples of 2 pi i and zero is removable.

Similarly for |w|<=4, |exp(-w)|<81 and |exp(-2w)|<6561, quotient moduli <=12, |sigma|<10^6 and |phi_0|<=24*10^6. Cauchy radius 1 gives |f|<10^9 on |w|<=3. At small positive t<=1.1 the code uses its first 120 exact Taylor coefficients, with geometric remainder <=10^9*(11/30)^120/(1-11/30). These coefficients follow from Bernoulli expansions of sigma and t/(1-exp(-t)), v''=sigma and zero initial values. For f(s)/s on [0,1] the analogous tail bound is (10^9/3)*(1/3)^119/(1-1/3), and 100 closed subintervals of length .01 pass strict positivity by interval Horner. At the other nodal points t>1, Li_2 and Li_3 are summed to term 140 with the remainder enclosed by [0,z^141/(1-z)]; Li_1=-log(1-z). For zeta(3) use the Euler transform of eta(3):
zeta(3)=(4/3) sum_{k>=0} 2^(-k-1) sum_{j=0}^k (-1)^j binom(k,j)/(j+1)^3.
The inner sum is int_0^1 (1-x)^k (-log x)^2/2 dx, in [0,1]; truncation before k=180 has tail <=(4/3)2^-180. This identity follows by summing the geometric series inside the positive integral, giving eta(3). All elementary node computations use mpmath interval arithmetic at 340 decimal digits, not point-valued floating comparisons.

Take N=280 Chebyshev roots y_i=cos((2i+1)pi/(2N)), t_i=20(1+y_i). Compute exact interval enclosures of the Chebyshev interpolation coefficients using discrete cosine sums; round each to an integer over S=10^26, checking the rounded coefficient lies within 1/S of the whole interval. Denote the two resulting rational polynomials P_f,P_g. Chebyshev coefficients of a function bounded by B=10^11 on the ellipse are bounded by 2B rho^-k. On the N roots every T_k for k>=N aliases to +/-T_j for j<N or zero. Hence interpolation error in sup norm is <=4B sum_{k>=N}rho^-k=20B(4/5)^N, plus N/S from rational rounding, total <2*10^-15. For the second t derivative, |d_t^2 T_k(t/20-1)|<=k^4/400 by the Markov inequality twice. Thus the second-derivative error is <=(B/100)sum_{k>=N}k^4(4/5)^k +sum_{k<N}k^4/(400S)<4*10^-8. The series bound uses successive ratios <=5/6. All numerical inequalities here are checked as rational inequalities. The code also checks sum of absolute rational coefficients <1 for each P, so ||P||<=1, and its coefficient second-derivative majorant <100.

## 5. Integrals and parameter derivatives without quadrature

Set x=t/40. Convert each rational Chebyshev polynomial to powers x^m using T_{k+1}(2x-1)=2(2x-1)T_k(2x-1)-T_{k-1}(2x-1), exact integer coefficients. Then H_nu[x^m]=x^m beta_m(nu), beta_m=m!/prod_{r=1}^m(nu+r), including beta_0=1. For nu center c=.1305 or .5355, form Taylor coefficients b_{m,j} of beta_m through J=12 by
b_{0,0}=1, b_{0,j}=0 (j>0), (m+c)b_{m,j}=m b_{m-1,j}-b_{m,j-1},
with b_{m,-1}=0. Convert back to Chebyshev using the exact cosine-binomial identity
x^m=4^-m [binom(2m,m)+2 sum_{k=1}^m binom(2m,m-k)T_k(2x-1)].
All transformed coefficients are enclosed at 340-digit interval precision and rounded with certified error <1/S per coefficient. This high precision is necessary because intermediate power coefficients are large; no uncontrolled cancellation is used.

For |nu-c|<=c/2 in the complex plane, H_nu[P] is analytic and bounded by |nu|/(Re nu)*||P||<=3, for real t in [0,40]. Its t-second derivative is similarly bounded by 300. For real |nu-c|<=h=.0025, write q=h/(c/2). Cauchy gives order truncation error <=3q^(J+1)/(1-q), its nu derivative <=(3/(c/2)) q^J[(J+1)-Jq]/(1-q)^2, and its second t derivative <=300q^(J+1)/(1-q). Include rounded coefficient errors <=N/[S(1-h)], derivative <=N/[S(1-h)^2], and second-t derivative <=sum k^4/[400S(1-h)]. Replacing P by f or g costs at most 2*10^-15 in H, at most 2*(2*10^-15)/(c-h) in H_nu (integrate |1+nu log(1-u)| times the weight), and at most 4*10^-8 in H_tt. The total checked uniform absolute errors are <10^-12, <10^-10, <5*10^-8 respectively. Thus all three relevant functions are enclosed by explicitly known bivariate rational polynomials plus uniform analytic error. No quadrature estimate or finite-grid extrapolation is needed.

## 6. Exact rectangle sign verification

After coefficient construction, all sign decisions are made by Python integers and Fractions. For a Chebyshev polynomial with coefficients integer/S, evaluate T_k(y) at the rational midpoint y=t/20-1 using integer fixed-point scale ST=10^36; at each recurrence step floor-round the product. Rounding error of the k-th basis value is <=k(k+1)/(2 ST): the recurrence for the error is the inhomogeneous Chebyshev recurrence, and its impulse response U_j satisfies |U_j(y)|<=j+1 for |y|<=1. The derivative polynomial is obtained exactly by the usual Chebyshev coefficient recurrence, and is divided by 20 for t derivative. For a time interval [l,r] with midpoint m and half-width d, the exact center evaluation and its rounding bound e, center derivative evaluation and rounding bound e', and uniform second derivative majorant M2=sum |c_k| k^4/(400 S) give the enclosure
P(t) in [P_approx(m)-E, P_approx(m)+E],
E=e+d(|P'_approx(m)|+e')+M2 d^2/2.
For an order interval centered at c' within the slab, shift the order polynomial by the exact binomial coefficient identity, rounding coefficients to 1/S. If its half-width is h', combine the constant-order coefficient enclosure with +/-sum_{j>=1} maxabs(P_j([l,r])) (h')^j. Subdivide the slab into four closed equal subintervals and bisect time intervals until every rectangle satisfies the strict sign margin. Each subdivision covers the entire parent, including endpoints. The exact combination and shift roundings contribute at most 2N/[S(1-h)]<10^-22; this is included in the conservative margins. Margins 10^-9 for Q and Q_nu-cH[g] exceed the accumulated analytic/rounding errors (<3*10^-10); margin 10^-6 for Q_tt exceeds its error (<10^-7). All constants a<1,c<1. Failure to establish the strict margin by depth 24 raises an error, never a successful extrapolation.

## 7. Reproduction and status

Script [two_corners_agent146.py](../sims/two_corners_agent146.py), exact blob 52a78b621c303c0d93d285f4a3a8063f062dc7c8, main commit 3d25cc7c92d0435dc1bdac789e3f326524452956. Run with **no arguments** (rebuild coefficient enclosures; --reuse is debugging only and is not an independent certificate). Local Python 3.13.5, mpmath 1.3.0, SymPy 1.14.0, all checks PASS; 44,580 exact rational interval nodes, maximal time subdivision depth 13. Interval node construction and the unbounded-tail rational checks also pass. This is a computer-assisted mathematical proof with explicit enclosure method, not a claim of full Lean formalization; independent mathematical review and fresh replay requested. The analytic theorem of finiteness is separate and does not rely on this computation.

Remaining obligation for the second clause of §8(1): exclude or find additional corners outside S1 and S2. The two certified intervals alone do not prove the total count is exactly two.
