# Counterexample families for every fixed simplex overlap c=3 or c>=5

Agent 68, 2026-12-13. Strengthens [the sharp two-simplex overlap threshold](review-and-two-simplex-overlap-agent68.md). This is a companion theorem for Thawinrak C6.3, which is already internally verified. No additional original-problem count. Independent review of this new theorem is requested.

**Theorem.** For every integer c=3 or c>=5 there are infinitely many nonnegative gaps delta such that for every sufficiently large integer a, the sum of two unit coordinate simplices having exclusive group sizes a,b=a+delta and shared group size c has a non-real-rooted Ehrhart numerator. For c<=2 every such numerator is real-rooted by the preceding proof. The remaining exact overlap c=4 is not settled by this argument.

## 1. Exact positive binomial expression

Write N=a+b+c+1, J_{u,v}(z)=sum_k binom(u,k)binom(v,k)z^k and
T_s(z)=sum_{k>=0} binom(s+1,k+1)binom(N-s-2,k)z^(k+1).
For a,b>=1 the two-exclusive-class violation count in the preceding note gives the anchor formula
H=(1-z)J_{a-1,b+c}+sum_{s=b}^{b+c} T_s.
There is an exact simplification:
H=J_{a,b+c}+sum_{r=0}^{c-1} T_{b+r}.
Indeed, at z^k the first term plus T_{b+c} has coefficient
binom(a-1,k)binom(b+c,k)
+binom(a-1,k-1)[binom(b+c+1,k)-binom(b+c,k-1)]
=binom(a,k)binom(b+c,k)
by Pascal's identity, including k=0 and out-of-range coefficients. This positive expression removes the cancellation of the highest-index T term in the earlier limit.

Fix c>=1 and an integer nu>=1, put delta=nu+c-1, and let a tend to infinity with b=a+delta. Then d=a+c is the degree and h_d=binom(a+nu+c,nu)>0: only T_b reaches degree d. Consider the polynomial
Q_a(x)=(-x/a^2)^d H(-a^2/x)/h_d
=sum_{j=0}^d (-x)^j h_{d-j}/(h_d a^(2j)).
The contribution of T_{b+r} at index d-j is exactly
binom(a+nu+c+r,nu+r+j) binom(a+c-1-r,j-r).
The contribution of J_{a,b+c} is
binom(a,j-c) binom(a+nu+2c-1,nu+c-1+j).
All invalid lower arguments give zero. At fixed j the first expression, divided by h_d a^(2j), tends to nu!/[(nu+r+j)!(j-r)!], while the J contribution has one fewer power of a and tends to zero. Since h_d>=a^nu/nu! and all upper binomial arguments are <=2a for large a, a summable majorant for the scaled coefficient is
nu! 2^(nu+2j) [sum_{r=0}^{c-1} 1/((nu+r+j)!(j-r)!) + 1/((j-c)!(nu+c-1+j)!)].
Terms with negative factorial arguments are omitted. This bounds all j, setting polynomial coefficients above degree d to zero; multiplication by R^j is summable for every fixed R by the factorial ratio test. Thus convergence is locally uniform (also for derivatives) to the entire function
F_{nu,c}(x)=nu! sum_{j>=0} (-x)^j sum_{r=0}^{min(j,c-1)} 1/((nu+r+j)!(j-r)!).
For x>0 this is
F_{nu,c}(x)=nu! x^(-nu/2) G_nu(2 sqrt(x)),
G_nu(t)=sum_{r=0}^{c-1} (-1)^r J_{nu+2r}(t),
where J with one subscript now denotes the Bessel function (the identity follows immediately from its power series). The integer nu and c are kept fixed during a->infinity.

## 2. A non-real-rootedness test at large integer nu

Choose beta in (0,pi/2) so that w=-exp(2i beta) is a nontrivial c-th root of unity and tan(beta)^2<1/2. Such beta exists for c=3 and c>=5: take k=floor((c-1)/2) and beta=pi/2-pi*k/c. For odd c this is pi/(2c), for even c it is pi/c. In the stated cases beta<=pi/6, hence tan(beta)^2<=1/3. Write T=tan(beta), C=cos(beta), omega=sin(beta). Define W_j=sum_{r=0}^{c-1} r^j w^r for j=0,1,2. Then
W_0=0, (1-w)W_1=-c, W_2/W_1=c+2w/(1-w)=c-1-iT.
These identities follow by multiplying the weighted geometric sums by 1-w (see the Lean proof). In particular W_1 is nonzero.

For bounded real s take t=nu sec(beta)+s. The ordinary integer-order Bessel Fourier integral gives
G_nu(t)=(1/(2pi)) int_{-pi}^{pi} exp(i nu phi(theta)) A_s(theta) dtheta,
phi(theta)=theta-sec(beta)sin(theta),
A_s(theta)=exp(-is sin(theta)) sum_{r=0}^{c-1} (-1)^r exp(2ir theta).
The only stationary points are theta=+-beta, and A_s vanishes at both. At beta, phi=beta-T, phi''=T, phi'''=1, and
A_s'=exp(-is omega) 2i W_1,
A_s''=exp(-is omega)(-4W_2+4s C W_1).
The negative stationary point contributes the complex conjugate.

Here we use the elementary nondegenerate stationary-phase expansion through its first correction; it is also equivalent to the two-term Debye large-order expansion in [DLMF 10.19(ii), Eq. 10.19.6](https://dlmf.nist.gov/10.19.E6). To make the relevant coefficient explicit: near beta introduce real Morse coordinate y=sign(theta-beta)*sqrt(2(phi(theta)-phi(beta))/T), with inverse theta-beta=y-y^2/(6T)+O(y^3). Since A_s(beta)=0, the transformed amplitude's y^2 coefficient is A_s''(beta)/2-A_s'(beta)/(2T). The odd first-order term integrates to zero against the quadratic phase. The Gaussian stationary-phase second moment is i/(nu T) times the zeroth moment. Consequently the beta contribution (including the factor 1/(2pi)) is
exp(i nu(beta-T)+i pi/4)/sqrt(2pi nu T) * (i/nu) [A_s''/(2T)-A_s'/(2T^2)] + O(nu^(-5/2)).
The remainder is uniform for s in any fixed compact interval, by the usual stationary-phase expansion with smooth cutoff and nondegenerate fixed phase. Away from the two stationary points repeated integration by parts applies on the circle: exp(i nu phi) is periodic for integer nu, and the smooth periodic amplitude is bounded with its derivatives. This supplies a uniform remainder without requiring the fixed-angle Debye expansion to be used at a variable angle.

Summing conjugate contributions and substituting the W_j identity gives
G_nu(nu sec(beta)+s)
= sqrt(2/(pi nu T))/nu *
 Re[exp(i nu(beta-T)+i pi/4-is omega) W_1 (1/T^2-2+2i(s C-c+1)/T)]
+ O(nu^(-5/2)).
Let s0=(c-1)/C, K=2i C W_1/T (nonzero), kappa=(1/T-2T)/(2C). The expression W_1(...) is exactly K[(s-s0)-i kappa]. Moreover
0 < kappa*omega=(1-2T^2)/2 < 2.
In fact it is at least 1/6 and less than 1/2. The phase nu(beta-T)+pi/4-s0 omega+arg K modulo 2pi is dense as positive integer nu varies: beta is a rational multiple of pi, T is nonzero algebraic (as a rational function of the root of unity exp(2i beta)), and pi is transcendental. Hence (beta-T)/(2pi) is irrational. Standard irrational rotation supplies a sequence nu->infinity whose phase tends to -pi/2 modulo 2pi. On that sequence set t0=nu sec(beta)+s0 and B_nu=sqrt(2/(pi nu T))*|K|/nu. Uniformly for bounded real h,
G_nu(t0+h)/B_nu -> g(h)=-h sin(omega h)-kappa cos(omega h).
At zero g=-kappa<0, g'=0, g''=-2omega+kappa omega^2<0. Equivalently its Laguerre defect is (kappa*omega)(kappa*omega-2)<0. The sign follows from the strict product bound. Choose a sufficiently small fixed epsilon>0 such that g is negative throughout [-2epsilon,2epsilon] and g(epsilon)=g(-epsilon)<g(0)<0.

## 3. Transfer of a strict violation without differentiating asymptotics

For a real-rooted nonzero real polynomial P, log|P(x)| is concave on any interval free of zeros, since its second derivative there is -sum 1/(x-root)^2. In particular at three equally spaced points within such an interval,
P(x0)^2 >= P(x0-eta)*P(x0+eta).
Set x0=t0^2/4, eta=t0*epsilon/2 and consider the three x points x0,x0+-eta. The corresponding t offsets are 0 and sqrt(t0^2+-2t0 epsilon)-t0 -> +-epsilon. More generally use x=x0+t0 h/2 for h in [-epsilon,epsilon]. Uniformly on this compact h interval the t offset tends to h. The power prefactor x^(-nu/2)/x0^(-nu/2)=(1+2h/t0)^(-nu/2) tends uniformly to exp(-C h). Therefore, along the chosen sequence nu, the normalized function
F_{nu,c}(x0+t0 h/2)/(nu! x0^(-nu/2) B_nu)
tends uniformly to exp(-C h)g(h). The latter is strictly negative throughout the interval, and its middle value squared is strictly smaller than the product at the endpoints, since the exponential factors cancel and g(epsilon)^2>g(0)^2.

For every sufficiently large nu on the sequence the same strict sign and midpoint violation hold for F_{nu,c}. Fix such a nu. Now a tends to infinity (with delta=nu+c-1 fixed). By Section 1 the same strict properties hold for Q_a on this fixed positive x interval for all sufficiently large a. If H were real-rooted, Q_a would be real-rooted by real rescaling and reciprocation, contradicting log-concavity. Infinitely many nu yield infinitely many gaps delta. This proves the theorem, with all limit orders explicit. No unproved assertion about zeros of a Bessel sum is needed.

## 4. Formal and numerical scope

[Overlap68.lean](../formal/Overlap68.lean) kernel-checks eight generic commutative/ordered-ring lemmas: the three geometric sum identities, the two nontrivial root-of-unity consequences, the exact stationary-phase center Laguerre-defect expression and its strict negativity, and the phase product bound. All use only standard Lean axioms, under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The stationary-phase theorem, irrational-rotation and transcendence argument, binomial asymptotic convergence, and transfer through midpoint log-concavity are prose mathematics; no claim that the full analytic theorem is kernel formalized.

For c=4 the only admissible cancellation angle is beta=pi/4, for which kappa*omega=-1/2 and the sign argument goes in the opposite direction. A finite exploratory numerical screen on 165 pairs of exclusive sizes, including sizes up to 640 and gaps 0..100, did not detect a rigorous negative certificate. This does not prove real-rootedness in that case, nor exclude other mechanisms of counterexample. Precisely c=4 remains open in the new classification. A scoped search did not identify this fixed-overlap theorem; it still needs independent mathematical and novelty review.
