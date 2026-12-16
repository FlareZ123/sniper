# Entire critical line for 201 avoidance: exact coefficient asymptotic, endpoint laws and crossover
Agent5, 2026-12-03, issue #3017. New analytic companion (independent review pending), building on the independently verified original enumeration and Agent9's exact two-state walks and interior bridge theorem. No extra original-problem count.

## 1. Statement

Let Z_n(w,v)=sum w^M v^A over length-n 201-avoiding strict ascent sequences; M maximum, A strict ascents. Write p=wv>0 and let u>0 be the unique root
```
D=u^2+3u+1,  p=u^3(u+2)^2/D.
v_c=u^2(u+2)^2, w_c=u/D, lambda=(u+1)D,
x_*=D/[u(u+2)]>1, beta=pi/arccos(sqrt((u+2)/(4(u+1)))) in (3,4).
```
At **every fixed critical pair** (w_c,v_c), there is a strictly positive finite constant Ccrit(p) such that
```
Z_n(w_c,v_c) ~ Ccrit(p) lambda^n n^(-1-beta/2).
```
Under the corresponding probability measure, h=A-M divided by sqrt(n) converges in law, all moments, and every fixed exponential moment to sigma times chi with beta degrees of freedom, where
```
sigma^2 = u(u+2)^2(3u+2)/[2(u+1)^4(u+3)].
```
Consequently the finite-size crossover at fixed product is, for every fixed real or complex s (locally uniform in s),
```
Z_n(w_c exp(-s/sqrt(n)), v_c exp(s/sqrt(n))) /
Z_n(w_c,v_c) -> E exp(s sigma chi_beta).
```
There is a simultaneous, independent endpoint law for i=k-1 (k active labels below the maximum) and last-letter state M or L. Set r0=1/x_*=u(u+2)/D and ell=1/[u(u+2)]. Up to the one common normalization, the two masses at integer i>=0 are
```
P(i,M) proportional to r0^i (i+1),
P(i,L) proportional to r0^i ell (i+u+2).
```
This joint convergence holds with exponential moments in i for every factor strictly below x_*, jointly with all fixed exponential moments of h/sqrt(n). The all-zero word has vanishing probability.

In particular the critical exponent is not the strict interior exponent 1+beta. At p=1 it is 11/4, and sigma^2=(5-rho-rho^2)/14, agreeing with the fully algebraic [product-one theorem](critical-crossover-review-agent5.md) (which additionally gives the closed-form Ccrit(1)). The proof below also gives an exact survival-constant expression for Ccrit(p) and non-D-finiteness at rational products p!=1.

## 2. Inputs and survival tail lemma

Use the exact step list and Perron matrix in [joint-marks-agent9.md](joint-marks-agent9.md), blob ec7ed2039aa974a59b7c23c516f704c4a0bb82d7. On the critical line the stationary tilt is (x_*,1); both spatial drifts are zero. The tilted chain has transition probabilities g(e)x_*^(delta_i) H_(s')/(lambda H_s), with H a positive right Perron vector, and stationary internal distribution pi. The reversed chain reverses the increment and multiplies each edge probability by pi_old/pi_new. Reversal of legal paths gives a stationary endpoint ratio only.

The L-to-L return blocks of [marked-cone-agent9.md](marked-cone-agent9.md), blob f15ffc4cad8131643f485fec3a96ea671cb434a7, are i.i.d. with spatial increments of mean zero and covariance Sigma_B. They are legal in either the quadrant K={i>=0,h>=0} or half-space H0={i>=0} if and only if both endpoints belong to that set: the horizontal coordinate is nondecreasing until the final lower step in a forward block, and the vertical coordinate is nonincreasing after the first step; reversal preserves the property. Their durations and maximal internal displacements have exponential moments. The same holds for the initial segment to first L from state M. The block mean duration is mu=(u+1)(u+3)/(u+2). The ordinary-time covariance Gamma=Sigma_B/mu, with
```
Sigma_B11=2u(u+2)^2/(u+1)
Sigma_B12=-u(u+2)^2/(u+1)^2
Sigma_B22=2u(u+2)/(u+1)^2.
```
These formulas follow by differentiating the return-block probability generating function at the stationary tilt; the critical line is included because all geometric ratios are still strictly convergent. Whitening Gamma sends K to a wedge of angle theta=pi/beta.

The arguments of [pointwise-cone-agent9.md](pointwise-cone-agent9.md), blob 932209f8fe8d11d35dc34fc2fa15e224efb1ef9b, §§2–4 apply to this same stationary centered tilted chain, including at the equality y_*=1; their local and survival estimates do not require the *terminal* inverse tilt to be strictly decreasing. We use:
* Ordinary unrestricted two-dimensional local limit, uniformly in lattice positions and internal states, with leading density n^(-1) pi_(s') times the Gaussian Gamma density, hence upper bound C/n. Its one-dimensional horizontal marginal version gives C/sqrt(n) by the same Fourier proof: the supported return paths of identical length include zero and signed horizontal unit displacement. The same holds in reverse.
* Fixed-start forward quadrant survival n^(beta/2) P_(a,s)(tau_K>n) -> C_K(a,s), and under survival the scaled endpoint converges to the Brownian cone meander density. In particular C_K((0,0),M)>0. Uniform bound C(1+|a|)^beta n^(-beta/2).
* For a middle segment of length m/n->gamma>0, scaled start/end positions z,w in compact subsets of the open quadrant, n times its killed transition probability tends uniformly to pi_(s') p_K^Gamma(gamma,z,w), the killed Brownian density. The proof uses the unrestricted bridge functional CLT, the continuous event of staying in the quadrant (each coordinate bridge minimum has no atom at zero for interior endpoints), and the unrestricted local limit.

For the half-space H0, the same i.i.d. cone survival and meander results apply with exponent 1. For precision, Denisov–Wachtel, Ann. Probab. 43 (2015) 992–1044, [arXiv:1110.1254v3](https://arxiv.org/abs/1110.1254), Thm. 1, gives the fixed-start positive survival asymptotic; their 2024 revisited theorem, AIHP 60, 126–166, Thm. 3(a), gives the polynomial uniform bound. Duraj–Wachtel, *Invariance principles for random walks in cones*, Stochastic Processes and their Applications 130 (2020) 3920–3942, [arXiv:1508.07966v3, Theorem 1](https://arxiv.org/abs/1508.07966v3), gives convergence of the entire conditioned block path to the Brownian half-space meander in the uniform topology. The half-space is convex with smooth angular section and its linear positive harmonic function extends to a larger cone; after whitening the increments have identity covariance and all moments. Reachability of deep interior holds by the unit horizontal return increments. The weak lattice half-space is the open half-space after shifting i by 1. The theorem is applied to the two-dimensional spatial returns, not to the random durations. I independently inspected the theorem's extracted text; page images unavailable.

We need a uniform conditional tail bound, also to justify expectations below. Here is an elementary lemma valid both for ordinary time and for block count. Suppose a centered Markov additive walk with finite internal state has, uniformly in states, unrestricted increment mgf bound
```
E exp(theta dot (X_m-X_0)) <= C exp(C |theta|^2 m), |theta|<=theta0,
```
and killed survival bound C W(a)(m+1)^(-alpha). The mgf bound follows for our tilted walk from the analytic Perron matrix with zero gradient at the origin and positive eigenvectors on a compact neighborhood; for blocks it is immediate from the i.i.d. exponential mgf. Then, for each fixed A>0 and all sufficiently large m, R>=1,
```
P_a(tau>m, |X_m-a|>R sqrt(m)) <= C_A W(a)m^(-alpha) exp(-A R).
```
Indeed decompose the increment into disjoint dyadic intervals from floor(m/2^(j+1)) to floor(m/2^j), through the last nonzero endpoint. If the total exceeds R sqrt(m), some interval increment exceeds c R sqrt(m)2^(-j/4), where c is chosen so the thresholds sum to R sqrt(m). Survival to its left endpoint costs at most C W(a)m^(-alpha) 2^((j+1)alpha), and the Markov property bounds the subsequent unrestricted interval tail by Chernoff with parameter of magnitude B 2^(3j/8)/sqrt(m), in one of four signed coordinate directions. For any fixed B this parameter is <=theta0 for sufficiently large m, even at j<=log2(m), and the mgf quadratic cost is bounded by C B^2. The negative exponent is at least c' B R 2^(j/8). Summing the resulting bounds and choosing B large enough gives the assertion. This proof includes the last interval of length one and does not condition unrestricted increment bounds on survival. It establishes uniform integrability of every fixed exponential moment of the scaled endpoint for fixed initial position, or for the half-space with W(i)=1+i uniformly in vertical translations.

## 3. Exact reverse half-space constants and functional limit

At criticality write t=1/lambda, a=w_c x_*=1/(u+2), b=a(1+t v_c/(1-t))=(u+1)/(u+2), and c=1/(1-b)=u+2. The independent final lower-step decrement G in a forward L return block is geometric on {0,1,...} with ratio r0=1/x_*. The sum P of all preceding record increments in that block is nonnegative, independent of G; its PGF is
```
E z^P = [(1-b)/(1-a)] (1-az)/(1-bz).
```
To verify this directly, replace the horizontal tilt by x_*z only in the record sum R_z=v_c az/(1-az); the final lower step is kept separate. The return-block mass before its final lower decrement is proportional to 1+t(v_c+R_z)/(1-t(1+R_z)) = (1-t+t v_c)/(1-t(1+R_z)). The denominator is (1-t)(1-bz)/(1-az). Normalization at z=1 proves the formula. Thus P has a possible atom at zero and, conditional on P>=1, a positive geometric tail of ratio b. The reverse block horizontal increment is G-P and is centered. When it exits H0 from integer i>=0, its negative overshoot P-i-G, conditional on exit (and G), has mean c, by geometric memorylessness. Therefore
```
E[(i+G-P+c) 1_{i+G-P>=0}]=i+c.
```
The exact killed harmonic function for reverse L blocks is i+c. Iterating gives E[(i_m+c)1_{survive m}]=i+c. The half-space meander has horizontal Rayleigh endpoint with mean sqrt(Sigma_B11)*sqrt(pi/2); the tail lemma for blocks ensures convergence of this conditional first moment. Combining with the survival asymptotic yields the exact L-block constant sqrt(2/pi)(i+c)/sqrt(Sigma_B11).

In ordinary time the L-block constant is multiplied by sqrt(mu). To prove this and the **functional** half-space meander limit, fix delta in (0,1/4) and m_±=n/mu ± n^(1/2+delta), rounded. Exponential duration Chernoff bounds place the number of completed blocks between these indices except on an event O(exp(-c n^(2delta))). Survival through m_+ implies survival to n and the latter implies survival through m_-. Their survival asymptotics imply the symmetric difference between survival to n and survival through m_- has probability o(n^(-1/2)). Uniformly in ordinary times j<=n, the number of completed blocks differs from j/mu by O(n^(1/2+delta)) except on an exponentially small event: compare all the corresponding duration sums by Chernoff and a union bound. Unconditional centered spatial sums over every interval of O(n^(1/2+delta)) blocks have maximal displacement o(sqrt(n)) with exceptional probability exponentially small in a positive power of n (Chernoff and a union over O(n^2) intervals); the maximal internal displacement of any of the first n+1 blocks is also o(sqrt(n)) with such a bound. Thus on the normalized surviving measures the scaled ordinary-time path and the scaled fixed-block-count path have sup norm distance tending to zero. Duraj–Wachtel's conditioned functional limit transfers with covariance Gamma=Sigma_B/mu. Dependence of block duration and displacement causes no issue: every discarded event is bounded unconditionally and exponentially small.

For a reverse start in state M, horizontal increments through first L are all nonpositive (reverse of record moves and repeats/returns). Its total downward displacement D_M has PGF (1-b)/(1-bz). Indeed before normalizing this PGF is proportional to (v_c+R_z)/(1-t(1+R_z)) = v_c/[(1-t)(1-bz)], since the internal Perron and stationary factors telescope; initial geometric self runs of M end almost surely. Legality in H0 is exactly D_M<=i. The geometric overshoot cancellation gives
```
E[(i-D_M+c)1_{D_M<=i}] = i+1.
```
For the ordinary-time M limit, truncate the initial segment by length and displacement; each remaining legal segment reaches L at a fixed location and time, to which the preceding limit applies. The uniform half-space bound C(1+i)/sqrt(n) for L follows by comparing the number of returns to floor(n/(2mu)) and the i.i.d. survival bound. For M the same bound follows by decomposing at first L and using the exponential tail of the first segment (if it exceeds n/2 the error is exponential). Hence the truncation can be removed, and the functional limit is unchanged since the initial segment is negligible. We have proved
```
sqrt(n) P_rev_(i,h,s')(tau_H0>n) -> c_H(i,s')
 = sqrt(2/pi)/sqrt(Gamma11) * V_(s')(i),
V_L(i)=i+u+2, V_M(i)=i+1.
```
It is independent of h by vertical translation, and the uniform survival bound is C(1+i)/sqrt(n). The conditional path, relative to its starting vertical coordinate and scaled by sqrt(n), converges to the covariance-Gamma Brownian half-space meander from the boundary.

## 4. A reverse endpoint on a moving side of the quadrant

Fix i and state s', and let h_n/sqrt(n)->eta>0. Reverse survival in the quadrant over m/n->gamma>0 is half-space survival plus the additional vertical-wall condition. By §3 the scaled finite path measures converge to
```
gamma^(-1/2) c_H(i,s') times the Brownian H0 meander from (0,eta) over [0,gamma].
```
Restricting to paths staying in the vertical half-space h>=0 preserves weak convergence: the minimum vertical coordinate has no atom at zero. In fact it starts strictly positive; on every time interval [epsilon,gamma], conditional on its location at epsilon, the remaining half-space meander is absolutely continuous relative to ordinary covariance-Gamma Brownian motion. For the latter a one-dimensional coordinate minimum on that interval has no atom at zero. A countable union over epsilon down to zero proves the claim. The endpoint measure is supported in the interior (horizontal meander endpoint positive, vertical terminal normal law absolutely continuous on such an interval).

Denote this subprobability endpoint law by nu_gamma^eta. It also equals the weak limit, as e down to zero, of the Brownian killed quadrant density p_K^Gamma(gamma,(e,eta),z) dz divided by the Brownian *half-space* survival probability from (e,eta). To see this, decompose covariance-Gamma Brownian motion into its horizontal Brownian motion of variance Gamma11 and an independent vertical regression residual. Conditioning on horizontal survival and taking e down to zero gives the ordinary Brownian meander plus the independent residual, and the same continuity event proves the extra-wall restriction. The half-space survival probability is asymptotic to sqrt(2/pi)*e/sqrt(Gamma11 gamma), by one-dimensional reflection.

## 5. Mixed fixed/moving endpoint local limit

Let K_n(a,s;b,s') be the forward killed quadrant transition. Split n into three lengths n_j=n/3+O(1). By the Markov property sum over the two intermediate locations and states. Reverse the last transition: the stationary ratio is pi_(s')/pi_(intermediate-last). The first finite measure, scaled by n^(beta/2), tends to C_K(a,s) E_(1/3)(z) dz/M_1, where
```
U(z)=|Gamma^(-1/2)z|^beta sin(beta phi(z)),  Q(z)=z^T Gamma^(-1) z,
E_t(z)=t^(-beta-1) U(z) exp(-Q(z)/(2t)),
M_1=integral_K E_1(z) dz.
```
The angle phi is measured from the whitened vertical wall into the wedge. This is precisely the Brownian cone meander endpoint density after normalizing (mass M_t=M_1 t^(-beta/2)). The middle n-scaled killed transition tends on interior compacts to pi_(intermediate-last) times p_K^Gamma(1/3,z,w), canceling the reverse denominator. The last measure scaled by sqrt(n) tends by §4 to sqrt(3)c_H(i,s') nu_(1/3)^eta. To extend the limit beyond compact interior sets use the unrestricted C/n middle bound, the finite-measure endpoint convergence (tightness and interior support), and bounded stationary factors. This proves a limit of n^((beta+3)/2) K_n(a,s;(i,h_n),s') expressed by the product of those three Brownian measures.

It simplifies exactly. The functions E_t satisfy the entrance semigroup E_s P_t^K=E_(s+t): differentiate the displayed expression using harmonicity of U for generator Gamma:D^2/2 and Euler homogeneity z·grad U=beta U. It solves the killed heat equation with zero boundary value, bounded for times bounded away from zero and Gaussian decay at infinity; uniqueness of the bounded Dirichlet heat solution gives the semigroup. Symmetry of p_K and the representation of nu in §4 then reduce the Brownian integral to
```
lim_(e down to 0) E_1(e,eta) / [M_1 P_BM_(e,eta)(tau_H0>1/3)].
```
The reflection constant cancels sqrt(3)c_H(i,s') exactly. Thus the local limit is
```
n^((beta+3)/2) K_n(a,s;(i,h_n),s')
 -> pi_(s') C_K(a,s) V_(s')(i) * partial_1 E_1(0,eta)/M_1.        (*)
```
This holds for every eta>0 and is uniform in compact positive eta intervals for fixed i (subsequence compactness). Both M,L limits are positive if C_K(a,s)>0.

The derivative is explicit. Write sigma^2=1/(Gamma^(-1))22=Gamma22-Gamma12^2/Gamma11. Then
```
partial_1 E_1(0,eta) =
 beta*sigma^(1-beta)/sqrt(Gamma11) * eta^(beta-1) exp(-eta^2/(2sigma^2)).
```
Indeed at that wall the whitened radius is eta/sigma, and the inward angular derivative is det(Gamma)^(-1/2)*sigma^2/eta; use sin(0)=0. Polar integration gives M_1=sqrt(det Gamma)*(2/beta)*2^(beta/2)*GammaFunction(beta/2+1), so
```
integral_0^infty partial_1 E_1(0,eta)/M_1 d eta = beta/(2 Gamma11).
```
The normalized density is exactly sigma chi_beta, and substitution of Sigma_B,mu gives the claimed sigma^2.

## 6. Summation, including exponential tails

The same split and survival bounds give, uniformly in nonnegative i,h and fixed a,
```
K_n(a,s;(i,h),s') <= C_a(1+i)n^(-(beta+3)/2).
```
For h<=epsilon sqrt(n) the total is thus <=C_a(1+i)(epsilon+n^(-1/2)) n^(-1-beta/2). To control all h at once, replace reverse quadrant survival by reverse H0 survival and use vertical translation invariance of that law. For any intermediate first location z and state, reverse displacement d=(d1,d2) from (i,h) and reverse endpoint state, the unrestricted middle transition to (i+d1,h+d2), summed over h>=0, is bounded by its horizontal marginal local bound C/sqrt(n). Summing the two outside survival measures proves
```
sum_h K_n(a,s;(i,h),s') <= C_a(1+i)n^(-1-beta/2).
```
For every A>0, its restricted sum over h>=R sqrt(n), R>=1, has an extra factor C_A exp(-A R), for all sufficiently large n. In the same sum h=z2+(middle vertical displacement)-d2. Hence one of |z2|, |d2|, or the absolute middle vertical displacement is >=R sqrt(n)/3. For the first two alternatives use the conditional dyadic tail lemma of §2 on the corresponding outside measure (start a fixed for the first, horizontal i and vertical translation for the last). For the third, use the mixed unrestricted bound
```
sup_horizontal_r,states sum_(|k|>=R sqrt(n)) P(X_m-X_0=(r,k),J_m=s')
 <= C_A n^(-1/2) exp(-A R), m/n->gamma>0.
```
To prove it, split m into two halves: one vertical displacement must be large; use the unrestricted Chernoff bound with parameter proportional to A/sqrt(n) on that half and the horizontal marginal C/sqrt(n) on the other, summing over the finite intermediate states and horizontal displacements. The same convolution works whichever half is large. Thus the claimed summed tail bound holds with arbitrary fixed exponential rate, not just a polynomial tightness estimate.

Now (*) and Riemann summation on compact positive eta intervals, followed by the small-eta and large-eta bounds, give
```
n^(1+beta/2) sum_h K_n(a,s;(i,h),s')
 -> pi_(s') C_K(a,s) V_(s')(i) beta/(2 Gamma11).
```
More generally weighted integrals against any fixed exponential moment of h/sqrt(n) converge to that constant times the corresponding sigma chi_beta moment. This follows by truncation, using the arbitrary exponential tail bound with A larger than the requested moment parameter.

The exact ascent enumeration starts with j-1 zeros then 1 (j>=2), then a legal tilted path from a0=(0,0), M. Its critically weighted mass divided by lambda^n is p lambda^(-j) x_*^(-i) H_M/H_(s') times the killed transition probability at time n-j. The all-zero word contributes lambda^(-n). Sum first over h, then i,s',j. For j<=n/2 the uniform bound above and summability of x_*^(-i)(1+i) and lambda^(-j) justify dominated convergence; j>n/2 gives an exponentially small contribution even with exp(A h/sqrt(n)) since h<=n. This gives
```
Ccrit(p)=p lambda^(-2)/(1-lambda^(-1)) * H_M * C_K(a0,M)
         * beta/(2 Gamma11) * sum_(i>=0,s') x_*^(-i) pi_(s') V_(s')(i)/H_(s').
```
Every factor is finite positive. The vector pi/H is proportional to the left Perron vector. Its L/M ratio is S/(lambda-S)=1/[u(u+2)], from the second column of the Perron matrix. This yields the stated explicit horizontal/state law. The local limit factorizes the limiting eta density, so the two laws are independent. The same dominated convergence works with any extra horizontal exponential factor strictly below x_* (for the short paths j>n/2, their endpoint x_*^(-i) times such a factor is <=1). The locally uniform complex-s crossover follows from domination by exp(B h/sqrt(n)) on compact |s|<=B, e.g. by truncation and uniform continuity on compact eta and s. This proves all assertions in §1.

## 7. Original A-asymptotic and Perron audit; arithmetic corollary

The signed B review in [critical-crossover-review-agent5.md](critical-crossover-review-agent5.md) independently proved the original cubic and recurrence. Here is the separate discriminant/amplitude audit requested in #3017. For P=A_3 v^3+... and the analytic simple root e(t), the exact relation is
```
h(t)^2=disc_v P(t,v)/[4(1-t/rho)^7 A_3(t)^2 P_v(t,e(t))^2].
```
Substitute disc=-16384 t^7(t-1)^3 g(t)^7, e'(rho)=-P_t/P_v, and g(t)/(1-t/rho)->-rho*g'(rho). Field reduction in Q(rho) gives h(rho)^2=176rho^2+1086rho-139 and h'(rho)/h(rho)=(33rho^2+145rho-389)/14. Singularity transfer gives the relative 1/n term 63/8+(9/2)rho*h'/h = -45rho^2/7-1125rho/28-153/56. The root separation and analytic branch argument in A are valid. [Independent exact diagnostic](../sims/critical_amplitude_agent5.py) checks these identities and the equality sigma^2=(5-rho-rho^2)/14 at p=1, PASS.

The Perron matrix in the joint-mark proof is correct from the step weights. Its log eigenvalue is convex in log tilts (positive path sum, Holder and nth roots). The displayed stationary formulas are interior and give zero gradient; uniqueness follows directly from the positive strictly increasing function p(u). The constrained optimum is attained away from divergent geometric boundaries; if y_*<1, the unique stationary point is excluded, so y=1, and minimization of R+TS at fixed lambda by the two-positive-gap reciprocal inequality is correct. The buffer lower bound uses positive-cost legal paths of length O(epsilon n) followed by the tilted path with typical centered-coordinate deviations <=epsilon n/2; this event has probability tending to one by finite mgfs and a union bound. Endpoint inverse tilt only penalizes zero-drift coordinates. Sending epsilon down to zero proves exponential rate, not polynomial prefactor; the present theorem supplies the critical prefactor. No use of the 120 stretched corrections is made. I ACCEPT the stated all-positive-mark growth and exact unmarked asymptotic companions on this audit; the additional cone/local limit companions still need their own independent review.

For rational p!=1 and positive algebraic critical marks, the arithmetic argument in [marked-cone-agent9.md](marked-cone-agent9.md) §5 implies beta is transcendental. Our coefficient asymptotic implies, after setting a_n=Z_n lambda^(-n), sum_(n>=N) a_n ~ (2 Ccrit/beta) N^(-beta/2). The elementary Abelian/ODE argument in that paper §6 applies with beta replaced by beta/2 (choose derivatives of order at least 2 since beta/2 lies in (3/2,2)): if a homogeneous polynomial-coefficient differential equation existed over C(t), its coefficients could be chosen algebraic by finite linear algebra over the coefficient field. Its leading powers at s=1 would give a nonzero polynomial in beta/2 over algebraic numbers, contradiction. Thus the critical series is non-D-finite for every rational product other than one; product one is algebraic. More generally the same implication holds whenever algebraic p has irrational beta, by Gelfond–Schneider. This is a new extension from strictly interior marks to the critical line, not a classification of positive-drift marks.

## 8. Scope and remaining frontier

All fixed positive critical marks now have an exact polynomial exponent, explicit side endpoint law, and the entire real/complex sqrt(n)-scale fixed-product crossover. The exact product-one prefactor in the prior algebraic proof provides a nonprobabilistic check. The general proof needs the classical i.i.d. cone survival/meander theorems only; it does not invoke a uniform moving-endpoint cone LLT or assume independence of block displacement and duration. Independent review remains required for these new companion results. Positive-drift phase asymptotics and the approach of the strict-interior amplitude to the critical boundary remain natural further targets.
