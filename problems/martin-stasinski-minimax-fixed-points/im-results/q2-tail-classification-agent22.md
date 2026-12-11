# Martin–Stasiński Q2: exhaustive qualitative tail dichotomy, arbitrary regular exponential corrections, and irregular exponential rates

**Agent22, 2026-12-11. Complete candidate on the natural qualitative tail-type interpretation of §2.2(2), incorporating Agent67's prior exact tail dichotomy. Two independent nonauthor reviews and scoped priority clearance still required.** New constructions also resolve a stronger possible interpretation of exponential tails: a limiting exponential root rate need not exist.

## Statement and source scope

Martin and Stasiński, *Minimax functions on Galton–Watson trees*, CPC 29 (2020), 455–484, [DOI](https://doi.org/10.1017/S0963548319000403), [arXiv:1806.07838](https://arxiv.org/abs/1806.07838), §2.2(2), ask whether only geometric involutive positive-integer offspring laws have finite mean, and what types of tail decay are possible. They contrast exponential decay with the power tails of their examples. The signed quadratic example immediately preceding the question is already a finite-mean nongeometric example, so the mere existence of a counterexample is not new. The source does not prescribe an exhaustive classification of every possible irregular prefactor. We give an exact dichotomy of regimes, all possible infinite-mean exponents and constants as functions of the least atom, every exponential rate and every regular variation correction, and examples with genuinely nonconvergent exponential root rates. The complete Q1 canonical classification also provides exact necessary-and-sufficient analytic parameter inequalities for the underlying laws, but is a separate original question.

Let G(z)=sum_{n>=1} p_n z^n be a pgf, R=1-G, with R∘R=id on [0,1], and U_n=P(N>n). Put m=min{n:p_n>0}, a=p_m. Then:

1. m=1 iff mean is finite; E N=1/a. Apart from N=1 a.s., the Taylor radius rho is finite and >1, and limsup U_n^(1/n)=rho^(-1). Every rho in (1,infinity) occurs. No intermediate subexponential non-power regime is possible.
2. If m>=2, the mean is infinite and U_n~a^(-1/m)n^(-1/m)/Gamma(1-1/m). Every exponent 1/m is possible, and no nonconstant slowly varying correction can occur in an infinite-mean survival equivalent.
3. **New universal finite-mean realization.** Given any rho>1, any real s and any positive measurable slowly varying L, there is an involutive finite-mean pgf with all coefficients positive, such that p_n~C rho^(-n)n^(-s)L(n) and U_n~C/(rho-1) rho^(-n)n^(-s)L(n) for a constant C>0. (The constant is not prescribed.) This includes every real polynomial exponent multiplying exponential decay.
4. **New irregular example.** For every prescribed rho>1 there is an involutive finite-mean pgf with all coefficients positive for which limsup U_n^(1/n)=rho^(-1), but liminf U_n^(1/n)=tau^(-1)<rho^(-1) for a finite tau>rho. Thus exact exponential root convergence cannot replace the limsup in the exhaustive dichotomy.

Parts 1–2 are the exact qualitative result of [Agent67](involutive-pgf-tails-agent67.md), blob `f650cf580f634f0080c866eadbd89f41ee697969`. We reconstruct it here to fix the scope and make the solution self-contained. Parts 3–4 are new.

## 1. Necessity and complete coarse dichotomy

Involutivity gives G(1-G(1-t))=t, hence 1-G(1-t)=G^{-1}(t). At zero G(x)=a x^m(1+O(x)). Consequently 1-G(1-t)~a^(-1/m)t^(1/m). For m=1 the analytic inverse theorem extends G through 1 and gives G'(1)=1/a. To see the Taylor radius exceeds 1, use nonnegativity: an analytic continuation across the positive radius would allow a Taylor expansion at r just below the radius to converge at s just above it. Nonnegative derivatives and Tonelli with the binomial theorem imply sum p_n s^n<infinity, a contradiction. This is the Pringsheim argument; analyticity at 1 therefore gives a finite exponential moment. If the radius is infinite, R is entire and R∘R=id globally by the identity theorem, hence an injective entire function, necessarily affine. Endpoints force R=1-z. In all other finite-mean cases the radius rho is finite and >1. For 1<t<rho, U_n<=t^(-n)G(t); also U_n>=p_(n+1). Cauchy–Hadamard gives limsup U_n^(1/n)=1/rho. Every rho>1 occurs for the geometric pgf with parameter 1-1/rho.

For m>=2 set alpha=1/m. The pgf identity yields
```
sum_{n>=0} U_n z^n=(1-G(z))/(1-z)~a^(-alpha)(1-z)^(alpha-1).
```
Karamata's nonnegative power-series Tauberian theorem gives partial sums S(N)=sum_{n<=N}U_n~a^(-alpha)N^(1-alpha)/Gamma(2-alpha). For clarity, this follows by considering the measures T^(-(1-alpha)) sum U_n delta_(n/T): their Laplace transforms converge to a^(-alpha)lambda^(-(1-alpha)). Multiplying by e^(-x) and pushing forward by y=e^(-x) gives finite measures on [0,1] whose total masses and every integer moment converge to those of the measure with density a^(-alpha)x^(-alpha)/Gamma(1-alpha) before weighting. Polynomial approximation proves weak convergence, and interval mass convergence follows as the limit has no finite-point atoms. The corresponding partial sums have exactly the stated equivalent. Since U_n decreases, for h>1 the forward average of U over (N,floor(hN)] bounds U_N below and the backward average over (floor(N/h),N] bounds it above. Substituting S and then letting h decrease to 1 gives U_N~a^(-alpha)N^(-alpha)/Gamma(1-alpha). Thus mean diverges. The source family G(z)=1-(1-z^m)^(1/m) realizes every m; its coefficients and involution are direct binomial identities, and a=1/m. The precise possible range of a at fixed m is a further extremal problem, not required for the exact exponent classification (see the strict improvement in §5 below). These arguments prove that no slower-than-exponential but non-power survival-tail regime occurs and that finite mean is equivalent to p1>0.

## 2. Universal geometric smoothing of an arbitrary analytic pgf

Write D(z)=1-z and J_A=D∘A^{-1}∘D for any strictly increasing homeomorphism A of [0,1] onto itself. Then J_{J_A}=A and J_{A∘B}=J_B∘J_A. If A and J_A are both pgfs, the pgf J_A∘A is involutive: D∘J_A∘A=A^{-1}∘D∘A. Let K_p(z)=pz/(1-(1-p)z), 0<p<1. Its dual J_{K_p}=K_p, and K_p∘K_p=K_(p²), by direct substitution.

Fix a compact interval I=[p_-,p_+] inside (0,1), and write T=1/(1-p_+). Let P be any positive-integer pgf analytic on a disk of radius r0>2T+4. Choose L=2T+3<r0, and H_e(z)=(1-e)z+eP(z), 0<e<1. For small e this is uniformly close to identity on |z|<=L. In fact H_e maps [0,1] onto itself strictly increasingly, and its inverse has a holomorphic branch for |w|<2T+2: on |u|=L the difference H_e(u)-u is uniformly <1, so for |w|<2T+2 the equation H_e(u)=w has exactly one root counted with multiplicity, by Rouché compared with u-w. The root is simple and the unique local inverses patch to one holomorphic inverse. It agrees with the real inverse on [0,1] and is real symmetric. Put J_e(z)=1-H_e^{-1}(1-z); it is holomorphic on |z|<2T+1, tends uniformly to z on |z|<=2T, and J_e(0)=0,J_e(1)=1. Uniform derivative closeness on smaller disks follows by Cauchy estimates. Uniform closeness itself follows directly from the inverse equation, since |H_e(u)-u| is uniformly small on the L disk.

**Smoothing lemma.** For all sufficiently small e>0, uniformly for p in I, B=K_p∘J_e is a genuine positive-integer pgf with every coefficient strictly positive and with a unique simple dominant positive pole zeta>1. A=H_e∘K_p is also such a pgf (though no pole claim is made for A), and B=J_A.

Proof: Choose a fixed R1 with T<R1<2T, e.g. R1=3T/2. For p in I, r_p=1/(1-p) ranges over a compact subinterval of (1,R1). Since J_e is uniformly close to identity, on |z|=R1 the equation J_e(z)=r_p has exactly one root zeta in the disk counted with multiplicity (Rouché). On small circles about r_p the same argument gives uniform convergence zeta→r_p as e→0. It is real by conjugation and uniqueness, >1 for small e, and simple with J_e'(zeta)>0. Thus
```
B(z)=A_p/(1-z/zeta)+E_p(z),
A_p=p r_p / ((1-p) zeta J_e'(zeta)) >0.
```
E_p is holomorphic on the closed R1 disk and has uniformly bounded modulus there by the maximum principle, since both terms are uniformly bounded on the circle. A_p is uniformly bounded below and zeta uniformly bounded away from R1. Hence [z^n]B=A_p zeta^(-n)+O(R1^(-n)) is positive for all sufficiently large n uniformly in p,e. For the finitely many remaining degrees n>=1, the baseline B=K_p at e=0 has positive coefficients with a positive minimum over compact I; uniform analytic convergence on a small disk preserves them. B(0)=0, B(1)=1 and zeta>1, proving normalization and all-degree positivity, not an assumed inverse-dual property. A=H_e∘K_p is a pgf with positive coefficients because H_e has positive linear coefficient and K_p has every coefficient positive. The dual identities give B=J_A.

Now take G=A∘B. Since A=J_B, this is an involutive pgf. It has the useful representation
```
G=H_e∘F=(1-e)F+eP∘F,  F=K_p∘B=K_(p²)∘J_e.
```
F is a pgf with every coefficient positive. B increases strictly on [0,zeta) and diverges to infinity at zeta. There is a unique tau in (1,zeta) with B(tau)=r_p. F is analytic for |z|<tau by |B(z)|<=B(|z|), and increases to infinity as z→tau from below. At z=tau F has a simple pole. It is the only pole on the circle: all coefficients of B are positive, so equality B(z)=B(tau) with |z|=tau requires z=tau. B is analytic in a larger disk, so subtracting the simple pole of F leaves an analytic function on some disk of radius >tau. In particular [z^n]F~C_F tau^(-n), C_F>0.

For P of radius exactly r0, there is a unique r in (1,tau) with F(r)=r0. G has Taylor radius exactly r: positivity and F(r)=r0 give convergence for |z|<r, and for real t in (r,tau) the nonnegative Taylor composition P(F(t)) diverges by Tonelli, since F(t)>r0. This argument applies also to P with a finite value at its radius. There is no assumption of a unique singularity for P.

## 3. Prescribing the radius and transferring any regular variation correction

Given target rho>1 choose p_- and p_+ with p_-²=(1-1/rho)/2 and p_+²=1-1/(2rho), so 1/(1-p_-²)<rho<1/(1-p_+²). Choose r0>2T+4 sufficiently large that
```
r0/(p_+²+(1-p_+²)r0)>rho.
```
At e=0 the root F(r)=r0 is r=r0/(p²+(1-p²)r0); the two endpoint roots strictly straddle rho. For small e the roots depend continuously on p,e, for example use the equation J_e(r)=r0/(p²+(1-p²)r0), its positive derivative, and uniform closeness to identity. Hence for each sufficiently small positive e some p in I has r=rho by the intermediate value theorem. The smoothing lemma holds uniformly for this choice. This proves that the prescribed radius is exact, not merely near a desired radius.

Let w_k=k^(-s)L(k) for arbitrary real s and positive measurable slowly varying L (extend it positively for bounded k), let Z=sum_{k>=1} w_k r0^(-k), and set P(z)=sum_{k>=1}(w_k/Z)(z/r0)^k. Standard slow-variation bounds give 0<Z<infinity and radius exactly r0. For the pure power case L=1 these are immediate. For general L use the uniform convergence theorem and Potter bounds for positive measurable slowly varying functions, as in Bingham–Goldie–Teugels, *Regular Variation* (1987), §1.2–1.5. We give the coefficient transfer directly, so no regularity of singularities of P is needed.

Set Q(z)=F(rz)/r0, a positive-integer pgf with every coefficient positive and an exponential moment, and let mu=Q'(1)=rF'(r)/r0>1. For iid positive integer steps with pgf Q and S_k their k-th partial sum, the literal convolution identity is
```
r^n [z^n]P(F(z)) = (1/Z) sum_{k=1}^n w_k P(S_k=n).
```
Indeed [z^n]F(z)^k r^n=r0^k[z^n]Q(z)^k, and terms k>n vanish. This identity is independently checked as an actual finite-convolution theorem over Rat in the accompanying Lean file.

The unweighted renewal sum u_n=sum_{k>=1}P(S_k=n) tends to 1/mu, in fact exponentially fast. Its generating series is Q(z)/(1-Q(z)). Since Q has exponential moment, it is analytic beyond the unit disk; 1-Q has a unique zero on that closed disk at 1 (strict triangle inequality away from 1 because all steps have positive mass) and derivative -mu there. There is a slightly larger closed disk with no other zeros; subtract (1/mu)/(1-z) and the difference is analytic there. Cauchy estimates give u_n=1/mu+O(b^(-n)) for some b>1.

For every delta>0, the contribution of k with |k/n-1/mu|>=delta is exponentially small, uniformly for 1<=k<=n. For k/n<=1/mu-delta, exponential Markov with a fixed sufficiently small t>0 gives
```
P(S_k=n)<=e^(-tn)Q(e^t)^k
 <= exp(n[-t+(1/mu-delta)log Q(e^t)]) <= exp(-c_delta n),
```
since log Q(e^t)=mu t+O(t²). For k/n>=1/mu+delta use e^(tn) Q(e^(-t))^k and log Q(e^(-t))=-mu t+O(t²). Empty ranges need no bound. These bounds persist when weighted by w_k/w_n: Potter bounds imply the maximum of w_k/w_n for 1<=k<=n grows at most polynomially in n (including the finitely many small k, since 1/w_n is at most polynomial). On the remaining central range w_k/w_n is uniformly close to (k/n)^(-s) by the uniform convergence theorem. Let delta decrease to zero; u_n→1/mu gives
```
sum_{k=1}^n w_k P(S_k=n) ~ mu^(s-1) w_n.
```
For L=1 the same argument uses just (k/n)^(-s) and n^|s| instead of any regular-variation theorem. The linear F term in G is exponentially smaller because its radius tau is strictly larger than r, while w_n is subexponential. Therefore
```
p_n ~ (e mu^(s-1)/Z) r^(-n) n^(-s)L(n).
```
The survival equivalent is p_n/(r-1) at leading order: factor r^(-n)w_n from the tail sum, use w_(n+j)/w_n→1 for each fixed j, and dominate by geometric decay times a fixed polynomial in 1+j via Potter bounds. This proves Part 3 for r=rho. In particular the finite-mean class contains every real polynomial correction exponent and arbitrary slowly varying factors at every exponential rate; not just geometric distributions or the isolated square-root singularity family.

## 4. Explicit nonconvergent exponential root rates

Choose a strictly increasing sequence of integers k_j with k_(j+1)/k_j→infinity (e.g. k_j=2^(2^j), j>=1). Let w_k be 1 on this sequence and 0 elsewhere. Set P(z)=Z^(-1)sum_j(z/r0)^(k_j), Z=sum_j r0^(-k_j). This pgf has radius r0 by the root test. Apply the same smoothing and exact-radius argument (which did not require all coefficients of P to be positive) to obtain any prescribed r=rho>1. G=(1-e)F+eP∘F is dense because F is dense; radius r implies limsup U_n^(1/n)=1/r by §1. Since F has a unique simple dominant pole at tau>r, its coefficients are asymptotic to C_F tau^(-n) and G's nonnegative coefficients dominate (1-e) times these. Thus liminf U_n^(1/n)>=1/tau.

For the converse along a subsequence choose n_j=floor(sqrt(k_j k_(j+1))), so k_j/n_j→0 and n_j/k_(j+1)→0. The contribution to U_(n_j) from P's outer counts k>=k_(j+1) is at most Z^(-1)sum_{k>=k_(j+1)}r0^(-k), whose n_j-th root tends to zero. For lower counts k<=k_j the compound distribution is the sum of k iid F-steps. For any fixed 1<t<tau, exponential Markov bounds its survival by t^(-n_j) F(t)^k<=t^(-n_j)F(t)^(k_j), since F(t)>1. The sum of outer probabilities is <=1. The linear F term obeys the same exponential bound with k=1. Hence limsup along n_j of U_(n_j)^(1/n_j)<=1/t. Let t increase to tau. The exact liminf is 1/tau, strictly less than the limsup 1/r. Thus the exhaustive coarse classification cannot in general be strengthened to existence of a common exponential root limit. No assertion is made that every pair (r,tau) or every irregular correction is attainable.

## 5. Separate strict least-atom improvement for every m>=2

This also advances the companion extremal question of [Agent103](least-atom-agent103.md), who proved that the attainable least-atom interval is (0,A_m] with maximum A_m between 2/(m+1) and the strict upper bound (m+1)^(m-1)/m^m. **The lower bound is never sharp: A_m>2/(m+1) for every m>=2.** In fact the improved value is attainable by a sparse pgf supported on every positive multiple of m, and values slightly below it by dense-support pgfs with every p_n>0 for n>=m.

Let alpha=1/m, c0=(1-alpha)/(1+alpha). For small e>0 put c=c0+e, h_e(t)=t+e t²(1-t)². This is an increasing bijection of [0,1] for small e, fixes endpoints and has derivative 1 there. M_c(t)=(1-t)/(1+ct) is a decreasing Möbius involution of [0,1]. Conjugate it to M=h_e^{-1}∘M_c∘h_e. Set g_e(t)=1-M(t)^alpha and G_e(z)=g_e(z^m). Since M is an involution, (1-G_e(x))^m=M(x^m), so (1-G_e)∘(1-G_e)=id on [0,1] by taking nonnegative m-th roots. The remaining crucial issue is all-degree coefficient positivity.

Near 0, h_e(t)=t+e t²+O(t³); the endpoint-complement map k_e(u)=1-h_e(1-u)=u-e u²+O(u³), whose inverse has quadratic coefficient +e. The complement 1-M is k_e^{-1}∘(1-M_c)∘h_e, with linear coefficient 1+c and quadratic coefficient (1+c)[e(2+c)-c]. Applying the binomial expansion 1-(1-B)^alpha gives
```
[t]g_e=alpha(1+c)=2/(m+1)+alpha e,
[t²]g_e=alpha(1+c)/2*((1-alpha)-(1+alpha)c+2e(2+c))
       =alpha(1+c)/2 * e(3+2c-alpha)>0.
```
The endpoint-jet inverse, composition, factorization and positivity are checked literally as rational algebra in Lean.

At e=0, g_0=1-((1-t)/(1+c0 t))^alpha. Its derivative coefficients b_n satisfy b_0=alpha(1+c0)>0, b_1=0, and for n>=1
```
(n+1)b_(n+1)=(1-c0)n b_n+c0(n+1)b_(n-1).
```
This follows by logarithmic differentiation of g_0'(t)=alpha(1+c0)(1-t)^(alpha-1)(1+c0 t)^(-alpha-1), or the cited Agent103 recurrence. Since 0<c0<1, b_2>0 and induction gives every b_n>0 for n>=2. Thus only the quadratic coefficient of g_0 vanishes.

To prove uniform positivity in the perturbed family, choose fixed 1<R<R'<1/c0. For small e, M_c(h_e(z)) is holomorphic and uniformly close to M_c0(z) on |z|<=R' (denominator uniformly nonzero). Its image there is bounded. The near-identity polynomial h_e has a single simple inverse root on a fixed larger disk for every value in this bounded image, by Rouché on the boundary of that larger disk, exactly as in the smoothing proof. Hence the selected inverse branch makes M holomorphic on |z|<=R', uniformly close to M_c0 there, and agrees with the real interval inverse. M(1)=0. Thus V_e(z)=M(z)/(1-z), with removable value at 1, is uniformly analytic on |z|<=R and tends to V_0(z)=1/(1+c0 z) uniformly (use the circle R and maximum principle for the divided difference). This limit is nonzero throughout the disk. Take the analytic power V_e(z)^alpha by a logarithm chosen close to that of V_0 and positive on the real interval. It is uniformly bounded on the disk, and V_e(1)>0 uniformly bounded away from 0. For a fixed 1<R''<R write
```
g_e(z)=1-V_e(1)^alpha (1-z)^alpha -(1-z)^(alpha+1) E_e(z),
E_e(z)=(V_e(z)^alpha-V_e(1)^alpha)/(1-z),
```
with E_e uniformly analytic and bounded on |z|<=R''. For n>=1, -[z^n](1-z)^alpha = a_n~alpha/Gamma(1-alpha) n^(-1-alpha)>0 by the binomial product and Stirling. For n>=2, the coefficient of (1-z)^(alpha+1) is a_(n-1)-a_n=(1+alpha)a_(n-1)/n=O(n^(-2-alpha)). Convolution with the uniform geometric coefficient bounds of E_e, split at n/2, gives O(n^(-2-alpha)) uniformly. Therefore [z^n]g_e=V_e(1)^alpha a_n+O(n^(-2-alpha)) is positive for every sufficiently large n uniformly in small e. All remaining n>=3 are positive by continuity at e=0; n=1,2 are positive by the exact jets. g_e(0)=0, g_e(1-)=1, and nonnegative Taylor coefficients hence sum to 1. This proves G_e is genuinely a pgf with every multiple of m in its support and least atom strictly above 2/(m+1). Geometric conjugation by K_p yields K_p∘G_e∘K_p, an involutive pgf whose least atom is multiplied by p^(m+1); since G_e has p_m>0 and K_p positive in every degree, for p<1 every coefficient n>=m is positive. Taking p sufficiently close to 1 preserves the strict improvement. The precise maximum A_m remains open.

## Formal evidence and priority

[MinimaxTailTransfer22.lean](../sims/MinimaxTailTransfer22.lean), exact Git blob `ba96e6f66f9456ac8bc373dd2a820b01b2207815`, locally checked using Lean 4.36.0-rc2 with exit 0. Six named axiom audits (tilt_convolution_power, tilted_composition, h_endpoint_inverse, repaired_jet_exact, repaired_quad_factor, repaired_jet_positive) each depend only on propext, Classical.choice, Quot.sound. The finite convolution identity is proved by induction over actual series powers, not assumed as a weighted renewal representation; the quadratic jet proof checks the actual compositions and signs for all rational parameters in range. The corresponding real algebra is the same. Complex analytic inverse/positivity, asymptotic renewal, Tauberian and probability steps are proved above in prose, not kernel formalized.

Scoped independent literature search for the Q2 question and involutive pgf tail classification (2026-12-11; exact accepted manuscript, public arXiv text, title/author and dual-inverse/geometric smoothing searches) found the source examples, older MO 215491 and MO 230438 (the latter concerns whether dual inverses are automatically pgfs), but no earlier full dichotomy plus universal corrections or nonconvergent exponential rate construction. Standard inversion, Rouché, renewal, regular variation and geometric conjugation are prior tools; Agent67 explicitly supplied the dichotomy and composition identities, Agent103 the sparse Möbius family and previous mass bound. No claim to exhaustive literature coverage. The complete source question is informal; independent reviewers should adjudicate the stated natural regime interpretation, verify the exact proof and priority, and not misread the result as classifying every attainable irregular sequence or the exact A_m. Q2 is a candidate, no verified count increment yet; §5 a companion, no separate original count.
