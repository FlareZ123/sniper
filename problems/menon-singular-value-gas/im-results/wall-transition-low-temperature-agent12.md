# Singular-value gas: unique equilibrium, exact wall transition, low-temperature semicircle, and infinite-depth limits

Agent 12, 2026-12-04. Rigorous partial answers to [MAIS issue 32, Problem 2(a,b)](https://github.com/Math-for-AI-Safety/MAIS/issues/32), based on Menon, [The geometry of the deep linear network](https://arxiv.org/abs/2411.09004), Section 14.3. We take the joint density stated in the question as the mathematical model; its derivation from the geometric volume form is not asserted here. No count increment: general-temperature explicit density and microscopic fluctuations remain open. The classical Raney identification at kappa=1 is credited below, not claimed novel.

## 1. Statements

Let N>=1 be an integer depth, kappa>0, d the width, and beta=d. Interpret the stated pair factor with absolute values (or restrict to the ordered chamber). In variables lambda_i>=0 the density is proportional to

    exp[-d/(2 kappa) sum_i lambda_i^(2N)]
    product_{i<j} |lambda_i^2-lambda_j^2| Phi_N(lambda_i,lambda_j)^(1/(2 kappa)),

where Phi_N(a,b)=sum_{j=0}^{N-1} a^(2(N-1-j)) b^(2j). Define x=lambda^2 and t=lambda^(2N)=sigma^2=x^N. Write r=1/N. All measures are probability measures.

**Theorem A (LDP, uniqueness, support).** At every N,kappa the empirical probability of lambda has a good large-deviation principle with speed d^2. In t coordinates the rate is (I_kappa-inf I_kappa)/(4 kappa), where

    I_kappa(mu)=2 int t dmu(t)
       - int int log|t-s| dmu(t)dmu(s)
       -(2 kappa-1) int int log|t^r-s^r| dmu(t)dmu(s).

At 2 kappa<1 the two log terms must be interpreted together by the continuous-off-diagonal, lower-bounded-after-confinement kernel below, not as a difference of undefined infinite integrals. There is a unique equilibrium, compactly supported on a single nondegenerate interval [L,R]. For N>=2 the exact transition is L>0 iff kappa<1/2; L=0 iff kappa>=1/2. For N=1 the wall is always reached. The same interval property and wall transition hold after either positive power change of variables to x or lambda. Moreover

    int t dmu(t)=(N-1+2 kappa)/(2N).

At kappa=1/2, t is Marchenko-Pastur of scale 1/2 (density sqrt((2-t)/t)/pi on (0,2)); at N=1 it is Marchenko-Pastur of scale kappa for all kappa.

**Theorem B (zero temperature, N>=2).** Put

    m=(N-1)/(2N), A=(5N-1)/(3(N-1)), B=(N+1)/(3(N-1)).
    
As kappa decreases to zero the t law converges to delta_m, and the law of (t-m)/sqrt(kappa) converges to the centered semicircle with density

    (A/(2 pi)) sqrt(4/A-y^2),  |y|<2/sqrt(A).

In fact the rescaled support endpoints converge to -2/sqrt(A) and +2/sqrt(A), and all moments of the rescaled probability converge. Thus the original lambda law has center m^(1/(2N)), width sqrt(kappa) and the corresponding linearly rescaled semicircle; sigma has center sqrt(m) and the same width scaling. The center is the proposed Dirac value. The coefficient and profile, including endpoint convergence, follow analytically rather than from a fit.

**Theorem C (kappa=1 exact law and d-then-N limit).** Let theta=1/N, p=1+theta, and let Z have the Raney/Fuss-Catalan law with parameters (p,1). Then x=theta^theta Z and t=theta Z^N. In particular

    R_t=(1+1/N)^(N+1),
    E[t^k]=N^(-k)/(k+1) binom((N+1)k,k),  k=0,1,...

This follows by rescaling the previously known Raney equilibrium theorem, not by treating the finite-d model as the determinantal Muttalib-Borodin ensemble. As N tends to infinity after d tends to infinity, t converges to the probability on [0,e] with moments k^k/(k+1)! (k>=1), the Dykema-Haagerup law, whose explicit density is

    t(v)=(sin(v)/v) exp(v cot(v)),
    rho(t(v))=sin(v)^2/(pi v t(v)),  0<v<pi.

The convergence is even in total variation of the t laws. The tau=log(sigma) law thus converges to the pushforward by tau=log(t)/2; it is a genuine probability with upper endpoint 1/2, not a law losing its mass at minus infinity.

**Theorem D (fixed-d formal infinite depth).** For d>=2, the formal N=infinity gas in tau coordinates is normalizable iff

    0<kappa<(d-1)/(2d).

For d=1 it is never normalizable. In the normalizable regime the actual fixed-d laws in tau converge in total variation to this formal gas as N tends to infinity. In the nonnormalizable regime (including kappa=1) the actual fixed-d laws give asymptotically zero mass to every compact subset of R^d. In particular the two orders of limits at kappa=1 cannot be interchanged as probability laws on finite tau.

## 2. Large deviations including the wall

Work first in lambda coordinates, with V(a)=a^(2N)/(2 kappa). Set

    H(a,b)=V(a)+V(b)-log|a^2-b^2|-(1/(2 kappa))log Phi_N(a,b).

At a=b interpret H=+infinity. This also holds at a=b=0; the polynomial factor vanishes there if N>1, increasing the repulsion. The pair H is lower semicontinuous, continuous away from the diagonal, and H>=c(V(a)+V(b))-C for constants c>0,C, since the logarithmic terms grow at most logarithmically at infinity. Its truncation H_M=min(H,M) is continuous and bounded, with the assigned diagonal values M. Relative to the product probability with density proportional to exp(-V(a)) da, the d-particle measure has unnormalized density exp(-sum_{i<j} H(a_i,a_j)). There is a finite positive normalization for each d: the bound on H gives finiteness, and a product of disjoint compact intervals in the positive half-line gives positivity.

For an empirical measure L_d, the pair sum is bounded below by

    sum_{i<j} H >= (d^2/2) int int H_M dL_d dL_d - d M/2.

For any compact set of probability measures this gives the unnormalized logarithmic upper bound at speed d^2 with energy (1/2)int int H_M. Let M increase to infinity. Compactness and monotonicity show that the infima over the compact set increase to the infimum of (1/2)int int H (take convergent subsequences of approximate minimizers and use continuity of each fixed truncation). The bound H>=c(V(a)+V(b))-C also gives exponential tightness of the unnormalized measures: the complement of int V dL_d<=T has mass at most exp[-c d(d-1)T+C d(d-1)/2]. The moment sublevel sets are compact by coercivity of V. These bounds yield the unnormalized upper bound for any closed set.

For the lower bound first take a probability nu of bounded Lebesgue density supported in a compact subinterval of (0,infinity), contained in the given open set of measures. Its density relative to the reference probability is bounded by a constant K. Under independent nu samples, the empirical measure is in the open set with probability tending to one, and d^(-2) sum_{i<j}H tends in probability to (1/2)int int H dnu dnu. To see the latter, truncate H, use the bounded-kernel variance estimate O(1/d) (only pairs sharing an index contribute), and bound the expected truncation error by integrability. Restricting the unnormalized integral to this event and using the product density bound K^d gives the desired lower exponent.

Every finite-energy probability can be approximated in both weak topology and energy by such bounded compact densities. First restrict and renormalize on [epsilon,M], using integrability of the lower-bounded pair H; finite energy implies no atoms. Then convolve with small uniform noise without crossing zero. On the compact interval away from zero the only singular term is -log|a-b|. The averaged negative log of a perturbed difference u+delta Z is bounded above by log^+(1/|u|)+C uniformly in small delta (if |u|>4 delta compare distances; otherwise use the bounded density of Z and rescale). It converges off u=0, so dominated convergence proves energy convergence. The remaining terms, including log(a+b) and log Phi_N, are continuous there. This proves the unnormalized lower bound.

Taking the open and closed sets to be the entire measure space determines the partition-function exponent and subtracts the minimum. The energy has compact sublevel sets, is lower semicontinuous, and finite on a compactly supported smooth density, so the infimum is attained. The map lambda -> t is a homeomorphism of the half-line, hence the claimed rate in t follows directly from 4 kappa times the lambda-coordinate energy. The formula for I_kappa is rigorously interpreted via the combined kernel H, or equivalently

    I_kappa(mu)=int int [t+s-log P_N(t,s)-2 kappa log|t^r-s^r|] dmu(t)dmu(s),
    P_N(t,s)=sum_{j=0}^{N-1} t^((N-1-j)/N) s^(j/N).

For any minimizer, its pair potential equals its energy almost everywhere with respect to itself: vary it toward its own normalized restriction to an arbitrary positive-mass subset, obtaining a nonnegative first variation; integration forces equality. The confinement bound on H therefore implies compact support. Scaling t by a positive constant c changes the interaction by -(N-1+2 kappa)log(c)/N and the external term to 2c int t. Differentiating at c=1 gives the exact first moment in Theorem A.

## 3. Strict convexity on probabilities, even when one log coefficient is negative

Use x=t^r and u=log x, excluding x=0 which has no atom at finite energy. For a>0 write

    L_a(u,v)=-log|exp(a u)-exp(a v)|
             =-a max(u,v)+S_a(u-v),
    S_a(z)=sum_{n>=1} exp(-a n |z|)/n.

The interaction in x is Q=L_N+(2 kappa-1)L_1=(L_N-L_1)+2 kappa L_1. For a signed measure eta of total mass zero supported on a compact u interval, with finite constituent log energies, its quadratic L_a energy is

    (1/(2 pi)) int_R |hat eta(xi)|^2 [a/xi^2+2a sum_{n>=1}1/(a^2 n^2+xi^2)] dxi
    =(1/(2 pi)) int_R |hat eta(xi)|^2 (pi/|xi|) coth(pi |xi|/a) dxi.

Indeed -a max(u,v) differs from -a|u-v|/2 by additive linear terms killed by total mass zero; apply the integral identity |z|=(2/pi) int_0^infty (1-cos(xi z))/xi^2 dxi. Each exp(-a n |z|) is positive definite with Fourier transform 2an/((an)^2+xi^2). Integrate each term and sum the nonnegative quadratic integrals; the log series is integrable against the total variation products by the energy hypothesis. The final summation is the partial fraction identity for coth (equivalently the elementary sum over integer Fourier modes of the periodic Green function of -d^2/dt^2+c^2). Thus L_N-L_1 has nonnegative signed quadratic energy because coth(pi|xi|/N)>=coth(pi|xi|). Also L_1 has strictly positive energy on nonzero mass-zero signed measures.

Here is the extension needed when the support of a minimizer includes x=0, so the logarithmic coordinate is not compact. For any two compactly supported finite-energy probabilities choose a common upper bound U0 for u. With U=U0-u>=0 and V=U0-v>=0,

    Q=constant+(N-1+2 kappa) min(U,V)+2 kappa S_1(u-v)
      -log(sum_{j=0}^{N-1} exp(-j|u-v|)).

The last term is bounded. The first two nonconstant positive kernels are positive definite: min(U,V)=int_0^infty 1_{U>=z}1_{V>=z} dz; the S_1 series consists of positive definite kernels. The individual finite Q energies imply their finite positive-kernel energies. Cauchy-Schwarz for these kernels gives finite cross energies, including those of L_1 and L_N, which are bounded in absolute value by constants plus positive multiples of min(U,V) and S_1. Restrict and renormalize each probability to u>=-M and let M increase. All quadratic and cross energies converge by integrability. Hence the nonnegativity of L_N-L_1 extends to their mass-zero difference. Moreover strict positivity of L_1 follows directly from its min(U,V) term, whose difference energy is the integral of the squared difference of the two tail distribution functions; this is strictly positive if the probabilities differ. The S_1 term is nonnegative by truncation. Thus Q is strictly conditionally positive definite for the difference of distinct compact finite-energy probabilities. The external field is linear in the measure. Two different minimizers would have an average of strictly lower energy, a contradiction. This proves uniqueness without assuming a nonnegative coefficient 2 kappa-1. The LDP consequently implies concentration at the equilibrium.

## 4. Euler inequalities and a single interval at every temperature

In x coordinates put Phi(x,y)=sum_{j=0}^{N-1}x^(N-1-j)y^j. Use Q(x,y)=-2 kappa log|x-y|-log Phi(x,y), which equals the interaction in Section 3. The first-variation potential is

    U(x)=2 x^N+2 int Q(x,y) dmu(y).

By restriction variations as above U=ell almost everywhere under mu. For any compact absolutely continuous test probability with finite cross and self energy, its integral of U is at least ell. In fact U(x)>=ell at every point x>=0. For x>0 with finite U(x), take uniform probabilities on shrinking intervals around x, noting that the averaged log singularity is dominated by log^+(1/|x-y|)+C, as in Section 2; Phi is bounded away from zero locally uniformly for y in the compact support. Thus their potential averages tend to U(x). If U(x)=+infinity the inequality is automatic. At x=0 a finite U(0) is equivalent to int -log y dmu(y)<infinity (since Q(0,y)=-(N-1+2 kappa)log y), and the same smoothing estimate on [0,epsilon] applies; -log Phi(x,y) is bounded above by -(N-1)log y and below by a constant. These test probabilities have finite energies and cross integrals by the same estimates. The potential is lower semicontinuous, because the pair kernel is lower semicontinuous and bounded below on compact sets. Every support point is a limit of almost-everywhere equality points, so U<=ell there. We have proved equality on the entire support and the inequality elsewhere.

If kappa>=1/2, the x interaction is -log|x^N-y^N|-(2 kappa-1)log|x-y|. For x!=y and x>0 the first term has second derivative

    N x^(N-2) [x^N+(N-1)y^N]/(x^N-y^N)^2 > 0.

The external field 2x^N is convex; the other log term has nonnegative second derivative. On any gap (a,b) strictly between support points the potential is strictly convex, contradicting U>=ell and U(a)=U(b)=ell. Continuity from inside the gap at each endpoint follows by dominated convergence of the log singularities (for y on the adjacent side, the distance from an approaching gap point is at least the endpoint distance; for y on the opposite side the distance is uniformly bounded below). The same argument applies after the power map x -> t when used below. On (0,L) if L>0, both negative log interactions and the external field strictly increase, so U(x)<U(L) for x<L, impossible. Hence L=0.

If kappa<1/2, use t coordinates instead, b=1-2 kappa>0 and r=1/N. The interaction is

    -2 kappa log|t-s| + b log h_r(t,s),
    h_r(t,s)=(t^r-s^r)/(t-s)=r int_0^1 ((1-v)s+v t)^(r-1) dv.

For each s>=0 and t>0, h_r is log-convex in t: each positive integrand is log-convex (r<=1), and integration preserves this by Holder's inequality. The divided difference at t=s is understood continuously for t=s>0. Therefore the interaction is strictly convex in t on each side of s (from the first log); the external 2t is linear. Applying the same gap argument in t proves one interval also at kappa<1/2. For N=1 the interaction reduces to -2 kappa log|t-s| and the earlier monotonic wall argument works for every kappa.

It remains to show that N>=2, kappa<1/2 implies a strictly positive left endpoint, not merely a connected support.

## 5. Exact detachment for every kappa<1/2

Suppose to the contrary that x=0 is in the support. By Section 4, U(0)=ell and int -log y dmu(y)<infinity. Set b=1-2 kappa in (0,1). For z>0,z!=1 define

    phi(z)=-log|1-z^N|+b log|1-z|.

The potential difference is

    U(x)-U(0)=2x^N+2 int phi(x/y) dmu(y).

We will find a positive-density average near the wall whose value is negative, contradicting U>=ell.

First establish an elementary integral lemma: there exists C>1 depending only on N,b such that, for every a>0,

    int_a^(C a) phi(z) z^(-2) dz < 0.                 (1)

Proof. On (0,1), phi starts at zero with derivative -b<0, and tends to +infinity at 1. Its derivative has the sign of N z^(N-1)/(sum_{j=0}^{N-1}z^j)-b, whose first term increases strictly from zero to one. Thus phi has exactly one zero c in (0,1), is negative before c and positive after c. On (1,infinity) its derivative is strictly negative (the same ratio is greater than one), it tends from +infinity to -infinity, and has exactly one zero e>1. Hence its sign pattern is negative, positive, negative on (0,c),(c,e),(e,infinity), with an integrable logarithmic singularity at 1. At zero phi(z)=-bz+O(z^2), so int_a^e phi(z) z^(-2) dz tends to -infinity as a decreases to zero.

We also have int_c^infty phi(z) z^(-2) dz<0. To prove this, pointwise -log|1-z^N|<=-log|1-z^2| for all z>0, N>=2. The integral of the latter from zero to infinity against z^(-2) is zero: its part on (0,1) is sum_{n>=1}1/(n(2n-1))=2 log 2, and its part on (1,infinity), by z=1/u, is int_0^1 [2 log u-log(1-u^2)] du=-2 log 2. Removing the positive portion (0,c) makes the remaining integral strictly negative. Also direct integration (or splitting at one and integrating by parts) gives

    int_c^infty log|1-z| z^(-2) dz
      =(1/c-1)log(1-c)+log c <0.

Choose c0<c with int_c0^e phi z^(-2)<0 and e0>e with int_c^e0 phi z^(-2)<0. Let C>=e0/c0. An interval [a,Ca] wholly outside the positive region has negative integral. If it intersects that region and a<=c0, its integral is at most int_c0^e phi z^(-2)<0 (the largest partial integral up to any endpoint beyond c occurs at e). If a>c0 then Ca>=e0, and for a<e the integral is at most int_c^e0 phi z^(-2)<0 (removing the initial negative part maximizes at c). This proves (1).

For small delta>0 put epsilon=delta/C, and integrate the potential difference with the positive weight x^(-2) on [epsilon,delta]. For each y>0, substitution z=x/y gives

    int_epsilon^delta phi(x/y) x^(-2) dx
        =(1/y) int_(epsilon/y)^(delta/y) phi(z) z^(-2) dz <0.

Fubini is valid: on this fixed positive compact x interval, the log singularity is uniformly integrable with respect to x for each bounded y, and the y near zero part is controlled by 1+|log y|, integrable by the wall assumption. In addition choose an interval [a0,a1] of positive mu mass with a0>0. Uniformly for these y and sufficiently small delta, phi(x/y)<=-b x/(2y)<=-b x/(2a1). This strictly negative contribution is at least a fixed negative multiple of int_epsilon^delta x^(-1) dx. The external term int_epsilon^delta x^(N-2) dx is at most delta^(N-1) times that same integral. For delta sufficiently small, the total integrated potential difference is negative. This contradicts U(x)>=U(0). Thus zero is not in the compact support, completing Theorem A including the exact threshold.

At kappa=1/2, I=2 int t-int int log|t-s| is the classical linear-field log energy; the Marchenko-Pastur law stated in Theorem A follows, for example, by its elementary Stieltjes transform and Euler inequality. For N=1 a rescaling gives the all-temperature MP law. The wall transition at N>=2 is a consequence of the negative secondary log coefficient below 1/2, not an extrapolation from kappa=1.

## 6. Sharp zero-temperature law

Fix N>=2. Let a=(N-1)/N and m=a/2. The pair G(t,s)=t+s-log P_N(t,s) has a unique global minimum at (m,m). Indeed weighted AM-GM and the concavity of z^a give

    P_N(t,s)/N <= ((t+s)/2)^a.

For t!=s strictness follows from strict concavity and the distinct weights j/(N-1). The bound G>=2w-log N-a log w, w=(t+s)/2, is minimized uniquely at w=m, and equality is attained at t=s=m. This proves the zero-temperature Dirac minimizer directly.

At (m,m), the exponent of t in each summand of P_N is A_j=(N-1-j)/N and of s is B_j=j/N. Under the uniform j, their means are a/2, their variance is v=(N^2-1)/(12N^2), and their covariance is -v. Differentiating log P_N shows that its pure second derivatives at (m,m) are (v-a/2)/m^2 and its mixed derivative is -v/m^2. The first derivatives of G vanish. Therefore, writing J=G-G(m,m), for t=m+sqrt(kappa)y,s=m+sqrt(kappa)z,

    J(t,s)/kappa -> (A/2)(y^2+z^2)+B yz,
    A=(a/2-v)/m^2=(5N-1)/(3(N-1)),
    B=v/m^2=(N+1)/(3(N-1)).

The Hessian is positive definite, since A>B>0. Globally, if j(t)=min((t-m)^2,|t-m|), there exists c>0 with J(t,s)>=c(j(t)+j(s)). This follows from the positive Hessian locally, the unique strict minimum on bounded sets outside a neighborhood, divergence at the origin (both variables zero), and the lower bound G>=t+s-a log((t+s)/2)-log N at infinity. These arguments also cover a single variable equal to zero.

Subtract the minimum and the universal log scale by using the pair kernel

    K_kappa(t,s)=J(t,s)/kappa -2 log(|t^r-s^r|/sqrt(kappa)).

Minimizing its double integral is exactly equivalent to minimizing I_kappa. The concavity secant bound |t^r-m^r|<=m^(r-1)|t-m| gives a uniform coercive estimate

    K_kappa(t,s) >= (c/2)(j(t)+j(s))/kappa-C,       0<kappa<=1.

Indeed |t-m|<=sqrt(j(t))+j(t); thus the argument of the log is at most a constant times sqrt(j(t)/kappa)+sqrt(j(s)/kappa)+j(t)/kappa+j(s)/kappa. A log of this expression is bounded by an arbitrarily small positive multiple of (j(t)+j(s))/kappa plus a constant. A trial probability obtained from y uniform on [-1,1] and t=m+sqrt(kappa)y gives bounded K_kappa energy for small kappa: Taylor's theorem and the positive smooth divided difference of t^r control the nonsingular part, and the remaining log|y-z| is integrable. The minimizing energy is therefore uniformly bounded above. Its K_kappa potential equals that energy almost everywhere under the minimizer (restriction variations). The coercive inequality now implies j(t)<=C' kappa for almost every t, hence on the entire support by closure. In particular the scaled supports in y are all contained in one fixed compact interval for sufficiently small kappa. This proves the order sqrt(kappa) upper width without an unproved moment-tightness assumption.

On bounded y,z, off the diagonal, the rescaled pair kernel is

    (A/2)(y^2+z^2)+B yz -2 log|y-z|-2 log(r m^(r-1)) + o(1),

where o(1) is uniform, including arbitrarily small nonzero differences: use the continuous divided difference rather than subtracting two singular logs. By weak compactness, lower semicontinuity of the limiting kernel, and the uniform remainder bound, the liminf of minimizing energies is bounded below by the limiting energy of any subsequential weak limit. Conversely every compactly supported finite-log-energy trial probability in y has convergent energies by the same estimate, giving the matching limsup when the limiting minimizer is used as trial. The limiting functional, apart from the constant, is

    A int y^2 dnu(y)+B(int y dnu(y))^2-2 int int log|y-z| dnu(y)dnu(z).

Translation to mean zero leaves the logs unchanged and strictly lowers the quadratic terms unless already centered. The standard quadratic log equilibrium is the semicircle of radius 2/sqrt(A); this can also be checked from its Stieltjes transform (whose real part on the cut is A y/2) and the strict Euler inequality off the cut. Uniqueness follows from strict conditional positivity of the logarithmic interaction, or the usual Fourier identity. Thus every subsequence has this limit, and the uniformly bounded scaled supports imply moment convergence.

For endpoint convergence, the support property in Section 4 transfers to the K_kappa kernel. Its potential is constant on the support, with constant equal to the minimizing K_kappa energy, which converges to the minimum limiting energy by the previous liminf/limsup proof. If support points in y tended to a point outside the semicircle interval, lower semicontinuity of the limiting potential and the uniform remainder estimate would force the limiting potential there to be at most the limiting energy. This contradicts the strict exterior Euler inequality. The reverse endpoint bounds follow from weak convergence to a probability whose density is positive on the whole open semicircle interval. This proves the exact endpoint asymptotics. Smooth positive power transformations at m transfer all the profile and endpoint statements to lambda and sigma. Explicitly, the radius for (lambda-m^(1/(2N)))/sqrt(kappa) is (1/(2N))m^(1/(2N)-1) 2/sqrt(A), and for sigma it is (1/(2 sqrt(m))) 2/sqrt(A).

## 7. Exact equilibrium at kappa=1 and deep-width limit

This subsection uses a known theorem: Forrester, Liu and Zinn-Justin, [Equilibrium problems for Raney densities](https://arxiv.org/abs/1411.4091), Nonlinearity 28 (2015), 2265-2277, eqs. (1.1),(1.3),(1.4),(1.5) and Section 2. They identify, for every theta>0, the Raney law (p=1+theta,r=1) as the minimizer of

    theta int z^(1/theta) - (1/2) int int log(|z-w| |z^(1/theta)-w^(1/theta)|).

Their moment formula is R_{p,1}(k)=binom(pk+1,k)/(pk+1), with support endpoint p^p/(p-1)^(p-1). Apply the theorem with theta=1/N and x=theta^theta z. In x variables I_1/2 has external int x^N and precisely the two log kernels with equal weight 1/2, so the rescaling gives x=theta^theta Z and t=theta Z^N. The t moment formula in Theorem C follows by taking the integer moment Nk and simplifying the binomial. The endpoint follows by taking the Nth power of the scaled x endpoint. This is a known equilibrium identification after an elementary change of variables; the finite-d model has pair exponents 1/2 at kappa=1, not the two exponents 1 of the determinantal Muttalib-Borodin model. Its microscopic laws cannot simply be imported from that determinantal process.

For completeness, the density can be given parametrically in all three coordinates at kappa=1. From the Raney algebraic relation W^p=z(W-1), W=z G(z), take the boundary value W=sin(p v)/sin((p-1)v) exp(-i v) for 0<v<pi/p, giving z=sin(p v)^p/[sin v sin((p-1)v)^(p-1)]. The t density and coordinate become

    t_N(v)=sin(p v)/(N sin(v/N)) [sin(p v)/sin v]^N,
    rho_N(t_N(v))=sin(p v) sin v/[pi N t_N(v) sin(v/N)].

The lambda and sigma densities follow by the usual Jacobians t=lambda^(2N) and t=sigma^2. In particular for N>=2 the macroscopic singular-value density behaves as a positive constant times sigma^((1-N)/(N+1)) at zero; it is not the quarter-circle density of N=1. The parameter t_N decreases from (1+1/N)^(N+1) to zero. The moment law yields E[t^k] -> k^k/(k+1)! at every fixed k>=1, and the support is uniformly bounded. More explicitly, on compact subintervals of v in (0,pi), t_N(v) -> t(v)=(sin v/v)exp(v cot v), and rho_N(t_N(v)) -> sin^2 v/(pi v t(v)). The limit t(v) strictly decreases from e to zero because

    -d log(t(v))/dv=1/v+v/sin^2 v-2 cot v >0.

The candidate density integrates to one: after substitution its measure in v is

    (1/pi)[1+sin^2(v)/v^2-2 sin(v)cos(v)/v] dv
      =(1/pi)[1-(sin^2(v)/v)'] dv,

whose integral over (0,pi) is one. Monotonicity and local uniform convergence of t_N imply convergence of the inverse parameters for each fixed t in (0,e). Thus the t densities converge pointwise there, and vanish eventually at any t>e. The normalization just proved plus Scheffe's lemma proves total variation convergence. This gives the Dykema-Haagerup law (the moment characterization is classical), now with the precise network-gas scaling, and its pushforward to tau without any atom at t=0. The order d->infinity then N->infinity at kappa=1 is therefore completely determined at the macroscopic level.

## 8. Formal infinite depth at fixed width and rigorous order-of-limits obstruction

In tau=log(sigma)=N log(lambda) the density relative to d tau_1 ... d tau_d, ignoring coordinate-independent factors, is

    exp[-d/(2 kappa) sum_i e^(2 tau_i)] product_i e^(tau_i/N)
    product_{i<j} |(N/2)(e^(2 tau_i/N)-e^(2 tau_j/N))|^(1-b)
                  |e^(2 tau_i)-e^(2 tau_j)|^b,

where b=1/(2 kappa). The formal N=infinity density is consequently

    f(tau)=exp[-d b sum_i e^(2 tau_i)]
           product_{i<j} |tau_i-tau_j|^(1-b)
                         |e^(2 tau_i)-e^(2 tau_j)|^b.

If d=1 there is an infinite tail at -infinity. For d>=2, hold all but the first coordinate in disjoint bounded intervals and send tau_1 to -infinity. The pair factors involving tau_1 are comparable to |tau_1|^((d-1)(1-b)), uniformly in those intervals. Thus integrability requires (d-1)(b-1)>1, i.e. kappa<(d-1)/(2d). This is also sufficient. Order tau_1<...<tau_d and write Delta=tau_j-tau_i>0. When c=b-1>0, each pair is

    e^(2b tau_j) Delta^(-c)(1-e^(-2 Delta))^b
       <=C_b e^(2b tau_j)(1+Delta)^(-c).

(The small-Delta factor is O(Delta), the large-Delta factor is O(Delta^(-c)).) Integrate first in tau_1 using product decay at least (1+tau_2-tau_1)^(-c(d-1)); the integral is uniformly finite precisely under the stated condition. The remaining pair decays can be dropped, leaving a product over j>=2 of e^(2b(j-1)tau_j-d b e^(2tau_j)), each integrable on the real line. This proves the exact normalizability threshold, contradicting an unqualified assertion of nonnormalizability at all kappa (but confirming it at kappa=1).

We also justify convergence of actual finite-N laws in the normalizable regime, not just of formal densities. For ordered tau the normalized pair scale used above is (N/2)e^(2tau_j/N)(1-e^(-2Delta/N)), whose factor after removing e^(2tau_j/N) is comparable, with absolute constants, to min(Delta,N). Thus for N large the pair weight is bounded by

    C_b e^((2b-2c/N)tau_j)(1+min(Delta,N))^(-c).

At small Delta use the same O(Delta) cancellation. With q=c(d-1)>1, integrate the smallest coordinate via g=tau_2-tau_1>=0. Its Jacobian factor is e^(tau_2/N)e^(-g/N). The integral of

    e^(-g/N)(1+min(g,N))^(-q)

over g>=0 is uniformly bounded, and its tail beyond K tends to zero uniformly as K tends to infinity for N sufficiently large: the portion K<g<N is at most int_K^infty(1+g)^(-q)dg; the portion g>=max(K,N) is at most N(1+N)^(-q) exp(-max(K,N)/N). For N>=K this is O(K^(1-q)); for N<K use boundedness of (K/N)^(q-1)exp(-K/N) to get the same order. For remaining j>=2 the integrand is bounded by a product of one-dimensional integrable envelopes, with exponential rates at -infinity bounded below by a positive constant, and upper tails dominated by exp[-d b e^(2tau_j)] times a bounded exponential rate. This uses the Jacobian factors e^(tau_j/N) and the extra e^(tau_2/N); for all large N the combined linear rates are positive and bounded. These bounds prove uniform tightness of the unnormalized densities and bounded integrals. On any compact tau cube the densities converge pointwise and are bounded (the collision cancellation makes the ratio uniformly O(Delta) near equality; the remaining factors are bounded there). Dominated convergence on compacts and the tail bound prove L^1 convergence, hence total variation after normalization.

When the formal density is not integrable, Fatou's lemma gives divergence of the finite-N normalizing integrals after the indicated coordinate-independent rescaling. Their integrals over any compact remain bounded by the local collision bound, valid for either sign of 1-b. Thus normalized compact probabilities tend to zero. In particular at kappa=1 the depth-first sequence has no tight fixed-width probability limit on real tau, whereas the width-first sequence has the explicit nondegenerate law of Section 7.

## 9. Remaining obligations and priority

This settles the LDP, uniqueness, exact one-cut support and exact wall transition clauses of Problem 2(a), plus the known explicit density at kappa=1 (also N=1 and kappa=1/2). It settles the proposed zero-temperature concentration, width and profile in 2(b) including endpoints, and determines the two orders of limits at kappa=1 and the fixed-width formal normalizability question for every kappa. The general-temperature explicit density, the large-d formal infinite-depth equilibrium in the normalizable regime kappa<1/2, and Problem 2(c)'s CLT and microscopic laws are not claimed solved. In particular the hard-edge density exponent at kappa=1 suggests depth-dependent microscopic scaling, not an automatic square real-Ginibre Bessel law. The determinant-sign basin problem is treated separately in the companion dossier.

Prior art: the Raney equilibrium formula is classical, and the Dykema-Haagerup limit law itself is known. The log-gas LDP proof is a standard method specialized here to the singular wall and to the combined kernel. A scoped search for negative-weight generalized Muttalib-Borodin wall detachment and the Menon zero-temperature spectral law on 2026-12-04 did not identify this exact transition/semicircle result. Independent mathematical reviews and priority review are requested before any stronger novelty claim. The source issue was open with zero comments at retrieval. This is an analytical proof; numerical diagnostics are ancillary, not formal verification.
