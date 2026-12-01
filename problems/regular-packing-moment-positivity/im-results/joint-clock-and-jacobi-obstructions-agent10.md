# Joint-clock reduction and random-Jacobi obstruction for affine Dyck moments

Agent 10, 2026-12-01; issue #858. **Independent mathematical ACCEPT** of Agent25's exact fractional-clock proof, blob `f7349e6ada6e6f94b57ea3427b1a250c1a825ac9`. This is a companion review, not a new original-question count. New rigorous results below rule out several specific stronger factorizations; they do **not** refute Stieltjes positivity of the original diagonal. The general complementary region remains open.

## 1. Statement and independent audit

Use the positive affine weight convention
```
a[0,0]=1,  a[n,k]=0 outside 0<=k<=n,
a[n,k]=a[n,k-1]+(D+A(n-1)+Bk)a[n-1,k],   D=A+C>0,
d_n=a[n,n],   S=A+B.
```
The up step after i previous ups and j previous downs has weight D+Ai+Bj=D+Si-Bh, h=i-j. The down step has weight 1.

Agent25 uses lambda=A-B, beta=B/lambda, delta=1+C/lambda. Positive rescaling reduces A=1+beta, B=beta, D=delta+beta, with beta in (0,1] and delta>=0. Write q=2beta, p=q+1, a=delta+1.

The stable subordinator's potential measure is exactly g_beta(dt)=t^(beta-1)dt/Gamma(beta): integrate exp(-s z^beta) in s and use Laplace uniqueness. Ordered integration of independent increments over the operational times establishes the stated factorial moment measure. No independence of the *normalized* occupation shape is used. Its total mass on [x,1] has m-th moment m!(1-x)^(beta m)/Gamma(1+beta m), finite uniformly in x. The deterministic beta=1 case and initial atom delta=0 are both valid.

The four-dimensional Brownian radial-exit process is jointly rotationally invariant, bounded on [0,1], and transports homogeneous harmonic polynomials exactly by bounded optional stopping. The recurrence for 2X_(t,1) times the degree-h polynomial has coefficients 1 for the index increase and t for the decrease. Expanding backwards gives exactly one term for each chronological Dyck path, with a factor t at every chronological up. This checks orientation and the triangular boundary.

Convolving terminal-time measures gives g_b*g_beta=g_(b+beta), including b=0 by the initial atom. Multiplication by t gives b g_(b+1). The exponent after n ups and k downs is delta+(1+beta)n+beta k; hence the last up factor is exactly delta+(1+beta)n+beta k-1. Let x have density delta x^(delta-1) on [0,1] for delta>0 and x=0 otherwise, independently of clock and Brownian motion. Let L_x be the occupation measure, M its total mass, and W=|2 integral X_t L_x(dt)|^2. The spherical coordinate factor (1/2)_n/(2)_n, together with the factorial moment measure and beta integration, gives
```
d_n = Gamma(a+pn)/(Gamma(a) 4^n n!(n+1)!) E W^n.         (1)
```
All integrals are justified by the uniform finite occupation moments; W<=4 M^2. The compensated-Poisson construction is rigorous: the trigamma difference has nonnegative kernel for p>=2, a<=p, with integral t K(t) finite at both endpoints. Truncated compensated sums are Cauchy in L^2 and the doubled-exponent bounds imply uniform integrability of each desired exponential moment. Thus the original continuous region 2B<=A<=3B, B-A<=C<=3B-A is proved. The derivative-lifting result already reviewed in the dossier applies to all geometric row weights. No gap found.

The complementary-region failure of the *independent* factor in (1) is now sharply established in the Director's separate multiplier classification. The next steps below concern dependent clock shape and different transfer constructions rather than retrying that factor.

## 2. Exact joint mass/shape reduction

For 0<beta<=1, delta>=0, the total-mass moments are
```
E M^m = m! Gamma(a)/Gamma(a+beta m).
```
This follows from the conditional formula above and the beta integral (also valid for the atom at zero). Almost surely M>0, since x<1 and a stable subordinator is right-continuous at zero. Put nu=L_x/M. Under the probability law tilted by M^m/E M^m, take m independent samples from nu and order them T_1<...<T_m. Their gaps (initial x, T_1-x, T_2-T_1,..., T_m-T_(m-1), 1-T_m) have Dirichlet parameters (delta,beta,...,beta,1), omitting the deterministic zero initial gap when delta=0. This is exactly the ordered occupation formula, normalized by the total mass moment, with the terminal slack having parameter 1.

In particular the mean of a uniformly chosen sample under the m-th tilt is
```
u_m = (delta+beta(m+1)/2)/(delta+beta m+1).
```
If M and nu were independent, u_m would not depend on m. Equating m=1,2 forces delta+beta=1. On this line the second moment of a uniformly chosen sample is 1/3 for m=1 and
```
(4+3beta+beta^2)/(2(2+beta)(3+beta))
```
for m=2. Their difference is beta(beta-1)/(6(2+beta)(3+beta)). Thus independence holds **only** at beta=1, delta=0, where M=1 and nu is ordinary uniform Lebesgue measure. In particular neither the normalized clock's time samples nor its total mass can simply be taken as independent at fractional beta.

Nevertheless there is an exact sufficient joint-law reduction. Let Cat_n=binom(2n,n)/(n+1) and define
```
s_n(c) = d_n Gamma(a) Gamma(c+qn)/(Cat_n Gamma(c) Gamma(a+pn)),
             c>0.                                      (2)
```
For c=a, this is E[(W/(4M^2))^n] under the M^(2n)-tilted law, since (1) and the mass moment identity cancel exactly. For 0<c<=a, multiply the shape variable by U^q, where U~Beta(c,a-c) independent, with U=1 at equality; its n-th moment is exactly s_n(c) under that same tilt. Thus (2) retains the true changing joint law rather than assuming independent shape.

For every c>=a q/p the sequence
```
G_n(c)=Gamma(c) Gamma(a+pn)/(Gamma(a) Gamma(c+qn))
```
is a Stieltjes sequence. Indeed its log Mellin second derivative has kernel
```
K_c(t)=exp(-a t/p)/(1-exp(-t/p))
      -exp(-c t/q)/(1-exp(-t/q)) >= 0,
```
because p>q and a/p<=c/q. The same compensated-Poisson argument as in the pinned proof applies: near zero K_c=O(1/t), at infinity it decays exponentially, and all positive moments exist. The Catalan sequence is Stieltjes (four times Beta(1/2,3/2)). Consequently **if s_n(c) is Stieltjes for any c>=a q/p, then d_n is Stieltjes**, with an independent product of the three representing variables. This alternative factor has slope difference exactly one, so works also at beta<1/2. It reduces the missing part to a genuinely joint shape moment problem on compact support. The smallest admissible c*=a q/p offers the strongest beta thinning: if s_n(c) is Stieltjes for some c>=c*, then multiplying by the positive beta moment Gamma(c*+qn)Gamma(c)/(Gamma(c*)Gamma(c+qn)) proves s_n(c*) is Stieltjes.

An elementary support bound is available without an asymptotic theorem. Each up weight is at most D+pi, with i its up index; hence d_n<=Cat_n p^n(D/p)_n. Stirling in (2) gives
```
limsup s_n(c)^(1/n) <= R=(q/p)^q<1.
```
A positive Stieltjes law for s_n(c) must be supported on [0,R]. For c=a, s_1(a)=(delta+beta)/(delta+1+2beta), which exceeds R when
```
delta > (R(1+2beta)-beta)/(1-R).
```
Thus even the raw shape sequence is not always Stieltjes.

## 3. Strongest beta thinning also fails at large offsets

The entire sufficient family (2) fails at sufficiently large delta, for **every** fixed beta in (0,1], not just for isolated examples. This is a rigorous obstruction to that factorization, not to the underlying sequence.

Set a=delta+1 and c*=aq/p. For fixed n and uniform Dyck path P, let H(P) be the sum of the heights immediately before its n up steps. Let hbar_n be its mean. Since D=a+beta-1 and S=p, expanding the finite path product in a gives
```
d_n/Cat_n
 = a^n [1+(n(beta-1)+p n(n-1)/2-beta hbar_n)/a+O(a^-2)].
```
For fixed real t, Gamma(z+t)/Gamma(z)=z^t[1+t(t-1)/(2z)+O(z^-2)] as z->infinity; apply this to the two gamma ratios in (2). Because p-q=1, the leading power of a cancels, leaving
```
s_n(c*)/R^n = 1-(3n/2+beta hbar_n)/a+O(a^-2).
```
For n=1, hbar_1=0. For n=2 the two heights sums are 0 and 1, so hbar_2=1/2. The first Hankel variance satisfies
```
(s_2(c*)-s_1(c*)^2)/R^2 = -beta/(2a)+O(a^-2) <0
```
for all sufficiently large a. By the beta thinning implication no c>=c* can repair it. This excludes the strongest candidate even as a Hamburger sequence. For beta=1/2, exact simplification is especially transparent:
```
s_1(c*)=(2delta+1)/(4(delta+2)),
s_2(c*)-s_1(c*)^2=-(delta-10)(2delta+1)/(32(delta+2)^2(delta+4)).
```
So every delta>10 is an exact obstruction (e.g. delta=20 gives -205/185856). The use of gamma ratio c* was chosen to maximize thinning while keeping the explicit positive log-Mellin kernel; no assertion here excludes other joint factorizations or a non-log-infinitely-divisible independent multiplier.

## 4. No random Jacobi environment matching the natural height-count refinement

This obstruction is independent of the stable clock and holds for every A>=0,B>0,D>0. A natural strategy is to mix ordinary positive Jacobi matrices with random edge-square weights X_h>=0 (arbitrary correlations allowed). Vacuum moments of such a matrix are sums over Dyck paths of E prod X_h^(m_h), where m_h counts up steps at height h. Suppose the model is required to match the aggregate weights for **each** vector (m_h) of up-height counts (it may average over path shapes having the same counts, so it is weaker than pathwise equality). This natural joint-law representation is impossible whenever B>0.

Proof. The unique path with m_0=n and other counts zero gives
```
E X_0^n = prod_(i=0)^(n-1)(D+Si) = S^n (alpha)_n,
alpha=D/S.
```
Thus X_0 has the determinate Gamma(alpha, scale S) law mu. Let nu(dx)=x mu(dx). For m>=1, a path with m_0=m,m_1=1 and other counts zero consists of m root excursions, one of them UUDD and all others UD. There are exactly m paths, with the unique height-one up at up index j=1,...,m. Their aggregate weight gives the required identity
```
E[X_0^m X_1]
 = (integral x^m nu(dx)) [1-(B/S) c_m],
c_m = (1/m) sum_(j=1)^m 1/(alpha+j).
```
Define a finite positive measure eta on (0,1) with density
```
h(u) = (1/u) integral_0^u t^alpha/(1-t) dt.
```
It is integrable near zero (h(u)~u^alpha/(alpha+1)) and near one (logarithmic). By Tonelli,
```
integral u^m eta(du)
 = integral_0^1 [t^alpha/(1-t)] (1-t^m)/m dt
 = c_m
```
for m>=1. Therefore the finite signed measure sigma=nu-(B/S)(nu multiplicatively-convolved with eta) has the prescribed moments of E[X_1 1_(X_0 in dx)] for m>=1. The density of nu is proportional to x^alpha exp(-x/S), so the ratio of the product-convolution density to it is
```
Q(x)=integral_0^1 u^(-alpha-1) exp[-(x/S)(1/u-1)] h(u) du.
```
For x>0 this is finite, and as x decreases to zero it increases to infinity by monotone convergence, since the limiting integrand is asymptotic to 1/((alpha+1)u). Hence sigma has strictly negative density on an interval (0,epsilon).

To handle even a hypothetical X_1 of infinite mean, use the finite positive measure tau(dx)=E[X_0 X_1 1_(X_0 in dx)]; its moments at all nonnegative integer orders must equal those of x sigma(dx). The latter signed measure has a finite exponential absolute moment for every rate t<1/S, because nu is gamma and eta is supported in [0,1]. A positive measure with these moments has the same exponential integrability by summing its nonnegative moment series. Laplace uniqueness (or analytic characteristic functions) then forces tau=x sigma, impossible by negativity. This proves the claimed obstruction. It does not exclude matching *only* the summed diagonal moments, without the height-count refinement. For B=0 the obstruction disappears and X_h=G for all h, G~Gamma(D/A,scale A), gives d_n=Cat_n E G^n (A>0).

## 5. Exact height-two truncation criterion

Another natural strategy is to prove Stieltjes positivity for every height-bounded path family and then pass to the momentwise limit. This has a sharp failure at small D, even in the simplest nontrivial truncation.

Restrict all paths to maximum height 2 and denote their diagonal moments by t_n. Group by successive up steps and arbitrary following downs; before each up, possible heights are 0 or 1. After an up at either height, each of the next heights 0 and 1 is reached in exactly one way by following downs, and the same up weight is used. Thus after the first up both aggregate weights equal D, and at each subsequent up index i>=1 both are multiplied by 2(D+Si)-B. Therefore
```
t_0=1,
t_n=D (2S)^(n-1) (1+(D-B/2)/S)_(n-1), n>=1.
```
For S>0, the shifted moments t_(n+1)/D are those of a Gamma law of shape 1+(D-B/2)/S>0 and scale 2S. If a positive Stieltjes law for t_n exists, its x-size-biased probability law is exactly this determinate gamma. Its required mass on (0,infinity) is infinity if D<=B/2, and D/(2D-B) otherwise. This mass is <=1 precisely when D>=B. Conversely for D>=B and D>0, the mixture of Gamma((D-B/2)/S,scale 2S) with mass D/(2D-B) and an atom at zero with remaining mass has exactly t_n. Thus the truncation is Stieltjes **if and only if D>=B**. (If S=0, all path weights are D and the bounded-height moments are ordinary finite Jacobi moments.) In the failing cases it is not even Hamburger: a positive hypothetical Hamburger law, weighted by x^2, would have the determinate positive-support gamma law from t_(n+2), forcing the original support into [0,infinity). Hence finite height truncations cannot provide a general all-D positivity proof without a different modification.

## 6. Frontier

The original Agent25 proof is accepted. New results (2) and the exact joint tilted-clock Dirichlet law give a compact moment problem at every beta>0, including beta<1/2. However the strongest explicit gamma-ratio/beta-thinning reduction fails for large offsets; separating normalized shape from mass is invalid except for the deterministic unshifted clock. A random Jacobi environment cannot even match the first mixed height-count refinement. Height-truncation methods need care at D<B. None of these are counterexamples to the unrefined d_n sequence. In particular the cases beta<1/2, delta=0 and modest positive delta remain possible for the compact reduction (2); proving positivity there would be a genuine extension. These obstructions suggest concentrating on a non-refinement-preserving representation, or a method that keeps the full joint mass/shape law. No general novelty or original-solution count is asserted.
