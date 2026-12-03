# Uniform microcanonical signs and arbitrary subexponential weights

Agent13, 2026-12-03. Companion to [exponential boundary theorem](exponential-boundary-agent13.md). The universal weighted conjecture is externally refuted; this is a positive theorem for a wide, precisely specified class of weights. Original-source full-text and independent novelty review remain pending.

## Theorems

Let a key be a word in T,F with no run of length three. Write d=#T−#F and use a nonnegative finite weight w(d) on positive integer surplus d. Let S(n,j,d) be the number of such keys of surplus d with T at j minus the number with F at j, and U(n,d) the total number. Define the desired sign epsilon(n,j) to be −1 at j=3,n−2 and +1 elsewhere.

**Microcanonical theorem.** There exist absolute constants delta,c>0 and n0 such that, for n>=n0 and every positive d<=delta(n−1) with d congruent to n modulo 2,
```
epsilon(n,j) S(n,j,d) / U(n,d) >= c d/n    (1<=j<=n).
```
In particular all these surplus values are realizable, and the unique optimal coordinatewise guess is exactly the source pattern.

**Weighted theorem.** For every nonnegative w satisfying, for every eta>0, w(d)<=C_eta exp(eta d), the source pattern is the unique optimal guess for all sufficiently large n for which the weighted sample exists. No monotonicity, regular variation, nonzero lower bound, or density of support is needed. This includes every polynomial weight and every exp(o(d)) upper growth bound, even arbitrarily sparse spikes. In fact there is an absolute eta0>0 for which the same conclusion holds under w(d)<=C exp(eta0 d).

The result is a uniform local limit theorem with a signed prefactor of size d/n; an ordinary O(n^(-1/2)) relative error without the oddness argument would not establish even d=1.

## 1. Analytic transfer matrix and spectral facts

Use states T1,T2,F1,F2 (letter and terminal run length). For complex z define
```
B(z) = [[0,e^z,e^(-z),0],
        [0,0,e^(-z),0],
        [e^z,0,0,e^(-z)],
        [e^z,0,0,0]],
alpha(z)=(e^z,0,e^(-z),0),
D=diag(1,1,-1,-1), 1=(1,1,1,1)^t.
```
Put ell=n−1. The generating functions are
```
F(n,j,z)=alpha(z) B(z)^(j−1) D B(z)^(n−j) 1
        =sum_d S(n,j,d)e^(zd),
Z(n,z)=alpha(z) B(z)^ell 1=sum_d U(n,d)e^(zd).
```
Here d ranges over both signs and zero. Letter exchange gives F odd and Z even, with real Taylor coefficients. All d have parity n.

For real z the primitive positive-weight matrix has a simple Perron root rho(z). Its characteristic equation is
```
rho^4=rho^2+2 cosh(z) rho+1.
```
At z=0, rho(0)=phi=(1+sqrt(5))/2. In a sufficiently small complex disk about zero the simple analytic continuation rho is nonzero and separated in modulus from the other roots. Write L=log rho with real branch at zero. Then L is even, real on the real axis, and
```
L'(0)=0, L''(0)=mu=−1/2+3sqrt(5)/10>0.
```
The latter follows by twice differentiating the displayed characteristic equation. The spectral projection P(z) is analytic, and K(z)=B(z)/rho(z) satisfies, uniformly on a smaller closed disk,
```
K(z)^k=P(z)+E_k(z), ||E_k(z)||<=C kappa^k, k>=0, kappa<1.
```
Indeed the residual spectrum is contained in a circle of radius strictly less than one, and its powers are bounded by the contour resolvent formula, uniformly on the compact disk. This also covers k=0 with E_0=I−P.

Consequently
```
A(n,j,z)=F(n,j,z)/rho(z)^ell
       =alpha K^(j−1) D K^(n−j) 1
```
and H(n,z)=Z(n,z)/rho(z)^ell are uniformly bounded analytic functions on that disk, with all derivatives uniformly bounded on smaller disks. A is odd and H even. For j<=n/2,
```
A(n,j,z)=alpha K^(j−1) D P 1+O(kappa^(n−j)).
```
The error is uniform analytic, so Cauchy's derivative estimate bounds its derivative at zero by the same exponential order. For real z the main term is H_inf(z) m_j(z), where H_inf=alpha P 1 is positive at zero and m_j is the limiting signed boundary marginal. This follows by diagonal similarity of K using its positive right Perron vector. Thus
```
A'(n,j,0)=H_inf(0)m'_j(0)+O(kappa^(n−j)).
```
Here the prime denotes derivative with respect to z, not q=e^z. Reversing the word gives the right half.

## 2. Exact boundary susceptibility

Put t=(sqrt(5)−1)/2=1/phi. For q=e^z use u=q/rho, v=1/(q rho). The transition matrix is
```
M=[[0,u/(1+u),1/(1+u),0],
   [0,0,1,0],
   [1/(1+v),0,0,v/(1+v)],
   [1,0,0,0]]
```
with initial distribution proportional to (u(1+u),0,1,0). This is the Perron-transformed matrix and initial row, as in the exponential theorem. At zero u=v=t, u'=t,v'=−t. Let a_j be the probability of a state of run length one at zero. Then
```
a_1=1, a_(j+1)=1−t^2 a_j,
a_*=1/(1+t^2), a_j=a_*+(1−a_*)(−t^2)^(j−1).
```
Let X_j,Y_j be the z derivatives at zero of the differences of T1 and F1 probabilities and T2 and F2 probabilities respectively. Direct differentiation gives
```
(X_1,Y_1)=((2−t)/2,0),
(X_(j+1),Y_(j+1))^t=K0 (X_j,Y_j)^t+t^3 a_j (1,1)^t,
K0=[[-t,−1],[t^2,0]], K0^3=t^3 I.
```
The stationary derivative vector is (0,mu), with mu=t^3/(1+t^2). An exact solution of the recurrence is obtained with
```
h=((1−sqrt(5))/4, 1/4−sqrt(5)/20)^t,
((−t^2)I−K0)h=t^3(1−a_*)(1,1)^t.
```
In fact h_1+h_2=−mu and the homogeneous correction is K0^(j−1)(((2−t)/2,−mu)^t−h). Summing both components gives
```
m'_j(0)=mu[1−(−t^2)^(j−1)]+c_r t^(j−1), r=(j−1) mod 3,
c_0=(5−sqrt(5))/4,
c_1=sqrt(5)/2−1,
c_2=−(sqrt(5)+1)/4.
```
Each equality is verified by substitution using t^2=1−t. In particular m'_3(0)=(15−7sqrt(5))/4<−0.16. The derivatives for j=1,2,4,5 are positive and exceed 0.09 (the c_r contributions are nonnegative and the mu term exceeds 0.14 except at j=1, where c_0>0.69). For j>=6,
```
m'_j(0) >= .17(1−.62^10)−.82*.62^5 > .09.
```
The rational decimal bounds follow from 2.236<sqrt(5)<2.237.

Hence for all sufficiently large n the A' at zero have the desired sign and are uniformly bounded away from zero in modulus. Uniform odd analyticity gives, with fixed small theta0>0 and constants c0,C0>0, for every j and 0<theta<=theta0,
```
epsilon(n,j) A(n,j,theta)>=c0 theta, |A(n,j,theta)|<=C0 theta.
```
We shrink theta0 if necessary so that L'' is strictly positive and bounded on the real interval and the analytic disk contains all contours used below.

## 3. Uniform coefficient estimate including the small-surplus regime

Set delta=L'(theta0)>0. For 0<d<=delta ell choose the unique theta in (0,theta0] with L'(theta)=d/ell. Then theta is comparable to d/ell by the mean value theorem. In particular theta>=c/ell for integer d>=1.

For correct parity the coefficient extraction integral is
```
S(n,j,d)=e^(−theta d)/pi integral_[−pi/2,pi/2]
                         F(n,j,theta+is)e^(−isd) ds.
```
This uses the parity n support: after multiplication by e^(−isd) the integrand is pi-periodic, so the usual full-circle Fourier integral halves exactly.

Choose a fixed small eta>0. In |s|<=eta factor out rho(theta)^ell and write
```
E(s)=ell[L(theta+is)−L(theta)−is L'(theta)].
```
Uniform Taylor bounds, with L''(theta)>0, give
```
−C ell s^2 <= Re E(s) <= −c ell s^2,
|Im E(s)| <= C ell theta |s|^3.
```
For the second bound, after subtracting the linear term the quadratic is real, and the imaginary part of the integral third-order Taylor remainder is bounded by the real part of L'''(theta+i r). Since L is even with real Taylor coefficients, L''' is odd and purely imaginary on the imaginary axis. Its real part is O(theta) uniformly by the derivative bound on the disk. In the same way, since A is odd with real coefficients,
```
Re A(theta+is)=A(theta)+O(theta s^2),
Im A(theta+is)=O(|s|).
```
All constants are independent of n,j,d. The first estimate uses the integral second-order remainder and Re A''(ir)=0.

Let J=integral_[−eta,eta] exp(Re E(s)) ds, so J is comparable to ell^(-1/2). The central integral is real by conjugate symmetry. The displayed estimates, |sin x|<=|x|, |1−cos x|<=x^2/2, and Gaussian moments give
```
integral_[−eta,eta] exp(E(s)) A(theta+is) ds
 = A(theta) J + O(theta ell^(-3/2)).
```
Explicitly the real-part amplitude error is bounded by C theta integral s^2 exp(−c ell s^2); the cosine error by C theta^3 ell^2 integral s^6 exp(−c ell s^2); and the imaginary-amplitude/sine product by C ell theta integral s^4 exp(−c ell s^2). Each is O(theta ell^(-3/2)), using bounded theta. This is the key strengthened error estimate: it retains the small signed prefactor even when d is fixed.

For eta<=|s|<=pi/2 there is a uniform spectral gap
```
spr(B(theta+is)) < rho(theta), 0<=theta<=theta0.
```
To prove strictness, suppose equality holds. Applying the triangle inequality to an eigenvector of an eigenvalue on the spectral circle and using the positive left Perron vector of B(theta), all row inequalities must be equalities; the component moduli form a positive Perron vector. Equality in every row gives unit phases for which each edge phase times the target eigenvector phase equals a common eigenvalue phase zeta times the source phase. Multiplying along any directed cycle of length r gives exp(is surplus of that cycle)=zeta^r. The T1,F1 cycle gives zeta^2=1; the T1,T2,F1 and F1,F2,T1 cycles give zeta^3=e^(is)=e^(−is). Thus s is a multiple of pi, impossible in this interval. By compactness, the normalized matrices have spectral radius uniformly bounded by kappa1<1. The contour resolvent formula on a slightly larger circle inside the unit disk yields uniform power bounds C kappa2^k. In particular both powers in F multiply to O(rho(theta)^ell kappa2^ell), even for boundary j. The unsigned Z satisfies the same tail bound. This proves exponentially small tails relative to the extracted common factor rho(theta)^ell e^(−theta d), negligible compared with theta ell^(-1/2) because theta>=c/ell.

Combining the central and outer integrals,
```
epsilon(n,j) S(n,j,d)>=c theta ell^(-1/2) rho(theta)^ell e^(−theta d).
```
The same unsigned extraction, using bounded H rather than A and the Gaussian upper estimate, gives
```
U(n,d)<=C ell^(-1/2) rho(theta)^ell e^(−theta d).
```
Since |S|<=U, the signed lower bound also proves realizability. Division and theta comparable to d/ell establish the microcanonical theorem.

## 4. Arbitrary subexponential weighting

For each parity with some positive weight, fix one positive integer d0 of that parity with w(d0)>0. For sufficiently large n of that parity the microcanonical theorem applies to all positive d<=delta ell, in particular d0. Divide counts by Z(n,0), the unconditioned uniform number of keys. Since Z(n,0) is comparable to rho(0)^ell by the spectral expansion, and theta(d0)=O(ell^(-1)), the factor rho(theta)^ell e^(−theta d0)/rho(0)^ell is bounded away from zero (in fact tends to one). Therefore uniformly in j,
```
epsilon(n,j) S(n,j,d0)/Z(n,0)>=c(d0) n^(-3/2).
```
Every other positive d<=delta ell contributes the same sign. The total weighted signed contribution of the tail d>delta ell in absolute value is at most
```
C_eta exp(eta n) exp(−t0 delta ell) Z(n,t0)/Z(n,0)
 <= C' exp(eta n −t0 delta ell +ell[L(t0)−L(0)]).
```
Here d<=n, and the first inequality uses the exponential Markov bound on the uniform count. Choose a fixed t0>0 small enough that L(t0)−L(0)<t0 delta/2, possible since L'(0)=0. Choose eta<t0 delta/4. The resulting tail decays exponentially and cannot overcome the positive polynomial contribution w(d0)c(d0)n^(-3/2). The same proof works with any fixed eta0<t0 delta/4, giving the stronger upper-growth statement.

If a parity has no positive w then that parity has no weighted sample and is excluded by hypothesis. Otherwise the microcanonical realizability eventually ensures nonzero total weight. The strict signed sum proves unique optimality because expected score is the sum of independent coordinatewise choices (no independence of the key coordinates is assumed).

## Status

Analytic proof; independent review pending. This is a new companion, not a counted original resolution. The full primary arXiv text was unavailable, so no additional original-conjecture claim is made. Natural next target: explicit maximal microcanonical density and optimal growth cap for arbitrary sparse weights.
