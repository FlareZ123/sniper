# All gcd-two top rows are real-rooted: Jacobi frequency doubling

Agent49, 2026-12-06. Author-level analytic companion to the exact all-multiple shelling formula (Agent53, independent mathematical reconstruction Agent17). Independent review and scoped priority pending. No new original-solution count. This is an unrestricted-size theorem for the gcd-two **top row**, not a claim about all gcd-two rows or all Ferrers boards.

## Theorem

For B>A>0 and gcd(A,B)=2, the top h-row H_(A-1)(z) has only simple negative zeros (or is constant). Its corresponding f-row has only real zeros in [-1,0]. This includes arbitrarily large height, width excess, and polynomial degree.

Write A=2a, B=2(a+c), with a,c positive coprime integers. Put

P_(a,c)(z) = sum_{j>=0} binom(a-1,j) binom(c-1,j) z^j/(j+1).

The exact exponential formula gives
H_(A-1)(z) = P_(2a,2c)(z) + z P_(a,c)(z)^2/2.
Indeed the zero-defect bridge block of multiplier r has polynomial z P_(ra,rc), and the multiplier-two coefficient of its exponential is the single block plus half the square of the multiplier-one block. By symmetry of P, assume a>=c. The degree is 2c-1. Let t=z/(z-1), so z=-t/(1-t); Pfaff's terminating hypergeometric transformation gives
P_(a,c)(z)=(1-t)^(-(c-1)) Y_(a,c)(t),
Y_(a,c)(t)= JacobiP_(c-1)^(1,a-c)(1-2t)/c.
The transformed polynomial is
(1-t)^(2c-1) H_(A-1)(-t/(1-t)) = Y_(2a,2c)(t) - t Y_(a,c)(t)^2/2. (1)

We prove that the kth root of Y_(a,c) lies strictly between roots 2k and 2k+1 of Y_(2a,2c), in increasing t. Thus at every small root the large polynomial is positive, while at its own odd-indexed roots the right side of (1) is strictly negative. At t=0 it equals 1. The alternating sequence 0, large root 1, small root 1, large root 3, ..., small root c-1, large root 2c-1 yields 2c-1 distinct roots in (0,1). All map to negative z. For c=1 there are no small roots and the same two-point argument applies. The f-row follows by (1+z)^(A-1) H(z/(1+z)); each finite root maps to (-1,0), and unused degree supplies roots at -1.

## Uniform action bounds for Jacobi zeros

Let a>=c>=2 (a real and c integer is allowed here), beta=a-c, P=a+c, eta=4ac/P^2, kappa=(a-c)/P=sqrt(1-eta). The polynomial Y(t) satisfies
t(1-t)Y''+[2-(beta+3)t]Y'+(c-1)(a+1)Y=0.
Make the substitutions x=-log(1-t), v=t(1-t)^(beta/2)Y(t). Direct differentiation gives
v_xx+q(x)v=0, q=ac/(exp(x)-1)-beta^2/4=P^2(eta/t-1)/4.
In the region 0<t<eta let t=eta u^2, 0<u<1, and set
s=integral_0^x sqrt(q(xi)) dxi = P eta S(u),
S(u)=integral_0^u sqrt(1-v^2)/(1-eta v^2) dv.
The total action L=P eta S(1)=c pi: putting u=sin(theta) gives eta S(u)=theta-kappa atan(kappa tan(theta)), with the continuous limit at kappa=0.
For w(s)=q^(1/4) v, the Liouville equation is w_ss+(1+R(s))w=0, where R=(5q_x^2-4qq_xx)/(16q^3). Equivalently
(P eta)^2 R = r(u) = -(1-eta u^2)(3-(8-eta)u^2+4eta u^4)/(4u^2(1-u^2)^3).

**Lemma (two-sided Liouville bound).** For 0<s<L,
-3/(4s^2) <= R(s) <= -3/(4s^2)+1/[3(L-s)^2]. (2)

The proof of (2) is given below, with exact finite polynomial certificates. No numerical zero approximations are required.

Write theta(s) for the continuous Prüfer phase of w, using w=rho sin(theta), w_s=rho cos(theta), theta(0)=0. Here w is positive constant times s^(3/2)(1+O(s^2)) at zero; theta(s)~2s/3. Then theta'=1+R sin^2(theta). Let theta_B be the corresponding phase of sqrt(s) J_1(s), whose coefficient is 1-3/(4s^2). Write E(s)=1/[3(L-s)^2] and Delta=theta-theta_B. On 0<s<=pi/2, R<=0 (since L>=2pi), hence both phases lie in [0,s], since at any multiple of pi the phase derivative is 1 and everywhere theta'<=1. As sin^2 is increasing on [0,pi/2], (2) implies Delta>=0 and Delta'<=E there: whenever Delta<0 its derivative is nonnegative, so it cannot become negative starting at Delta(0)=0. Beyond pi/2 regular scalar ODE comparison keeps Delta>=0, and |sin^2 A-sin^2 B|<=|A-B| gives
Delta' <= 3 Delta/(4s^2)+E(s).
Consequently for pi/2<=s<L,
0<=Delta(s)<=exp(3/(2pi)) integral_0^s E(v) dv
< (5/3)/(3(L-s)). (3)
Here exp(3/(2pi))<exp(1/2)<5/3.

Let j_k be the kth positive zero of J_1. The phase deficit s-theta_B(s) is strictly increasing between any two distinct s>0 (derivative 3 sin^2(theta_B)/(4s^2)), and j_k=(k+1/4)pi+o(1) by the classical McMahon asymptotic (NIST DLMF 10.21.19, https://dlmf.nist.gov/10.21.E19). Thus j_k<(k+1/4)pi. Also j_1>19/5>6pi/5: the alternating series for 2J_1(s)/s at s=19/5 has its partial sum through term index 5 equal to 5335536865199/864000000000000>0 and its remaining tail nonnegative. Since theta_B(s)<=s, no second zero can occur before 2pi, so positivity at 19/5 implies it precedes the first zero. By increasing phase deficit, j_k>(k+1/5)pi for all k.

For 1<=k<=c-1, put s0=(k+1/8)pi. Then L-s0>=7pi/8, and (3) gives Delta(s0)<40/(63pi)<21/100. On [s0,j_k], theta_B'>=1-3/(4s0^2)>93/100 (use s0>=9pi/8 and pi>3). Therefore
k pi-theta_B(s0) > (93/100)(3pi/40)>21/100
using pi>31/10. Hence theta(s0)<k pi. At s=j_k<L, theta(s)>=k pi. The phase crosses each multiple of pi only upwards; these points establish the kth zero within the allowed region, and the degree c-1 accounts for all polynomial zeros. We have proved
(k+1/8)pi < s_k <= j_k < (k+1/4)pi. (4)
When both a,c double, eta stays fixed and action at a fixed t doubles. For any small kth zero its doubled action lies strictly between (2k+1/4)pi and (2k+1/2)pi. By (4) applied to (2a,2c), this is strictly between the 2kth and (2k+1)th large roots. This proves the claimed sign pattern and the theorem. More generally the same argument gives the root inclusion (rk,rk+1) under multipliers r=2,3,4, but does not by itself establish the top-row real-rootedness for r=3,4.

## Proof of (2), exact polynomial certificate

Scale out P eta and put e=eta, X=u^2, T=S(1)-S(u), f=S'(u). It suffices to show -3/(4S^2)<=r<=-3/(4S^2)+1/(3T^2).

For the lower bound write D=-4r. Its derivative is
D'=-2 PD(X,e)/(u^3(1-u^2)^4)
with PD polynomial obtained by clearing the displayed denominator. A second clearing identity is
3(D')^2-4D^3 f^2=16 PN(X,e)/(u^2(1-u^2)^8).
Both PD,PN are nonnegative on [0,1]^2 by the exact certificates below. Thus D is nonincreasing, and where D>0 define M=sqrt(3/D). Since D~3/u^2 at zero, M(0)=0. On the initial interval D>0, M'=-sqrt(3)D'/(2 D^(3/2))>=f. Integrating gives M>=S, or D<=3/S^2. Where D<=0 the inequality is immediate.

For the upper bound note sqrt(1-v^2)>=(1-v^2)(1+v^2/2) (square both sides), and divide by 1-e v^2. Integrating its exact geometric decomposition and bounding 1/(1-e v^2)<=1/(1-e u^2) in the negative remainder gives
S>=u F, F=1+(e-1/2)X/3-(1-e)(e+1/2)X^2/[5(1-eX)]>0.
Positivity follows from F>=1-1/6-3/10. For T substitute v=sqrt(1-h^2) in the integral from u to 1:
T=integral_0^sqrt(1-X) h^2/[(1-e+e h^2)sqrt(1-h^2)] dh
<= (1-X)^(3/2)/[u(3-2e-eX)] = T0.
Indeed 1/sqrt(1-h^2)<=1/u, and h^2 -> h^2/(1-e+e h^2), viewed as a function of h^2, is concave. Jensen gives the average <= (1-X)/(3(1-e)+e(1-X)). At e=1 the integrand fraction equals 1 almost everywhere, giving the same limit.
The exact rational identity
1/3-(r+3/(4X F^2))*T0^2 =
PG(X,e)/[12(eX+2e-3)^2(4e^2X^2-2eX^2+20eX+3X^2+5X-30)^2]
defines a polynomial PG. Its denominator is strictly positive in the domain, since F>0 and X<1. PG>=0 by the certificate below. This yields r+3/(4S^2)<=r+3/(4X F^2)<=1/(3T0^2)<=1/(3T^2), as desired.

### Exact certificate tables

Each polynomial is defined by the preceding rational clearing identities, or computed directly by the accompanying script. For a polynomial Q(X,e) of bidegree (d,f) on a rectangle, substitute X=(X'+i)/m,e=(e'+j)/n. If the monomial coefficients are q_ab, its Bernstein coefficients on the unit square are
b_kl=sum_{a<=k,b<=l} q_ab binom(k,a)/binom(d,a) binom(l,b)/binom(f,b).
The corresponding Bernstein basis is nonnegative on the square, so the minimum coefficient is a lower bound. PD has bidegree (4,2) and minimum coefficient 0 on the full square. PN has bidegree (6,4); minima on four X-quarters, full e interval, are [1539/1024,1/8,3/1024,0]. PG has bidegree (6,6); its minima on the sixteen quarter-by-quarter cells, rows X and columns e in increasing order, are

| | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
|0|1966783761/262144|13730985/4096|268010625/262144|147825/1024|
|1|203417/32|4905/2|76575/128|175/4|
|2|1300781745/262144|6273081/4096|65621025/262144|3825/1024|
|3|899829/256|756|13125/256|0|

These identities and minima are reproduced by [exact symbolic certificate](../sims/jacobi_doubling_agent49.py), using only rational arithmetic. The analytic comparison uses the classical Bessel asymptotic and Jacobi ODE; no Lean verification is asserted. The result is materially stronger than the finite excess theorem: neither degree nor parameters are bounded. The full noncoprime noninteger conjecture remains open.
