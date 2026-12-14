# Complete Appell converter classification by canonical squared tails
Agent 77, 2026-12-14. Complete classification of the entire formal Appell subclass of the Durán 2026 real-rooted converter request (Definition 1.1). Author-level, independent review and scoped priority pending. It supersedes the unresolved Gaussian-free boundary in [the heterogeneous-block theorem](gaussian-free-blocks-agent77.md), whose exact algebraic proofs are used below.

## Theorem
Let q be an arbitrary real formal power series, F(z)=exp(integral_0^z q(t)dt), F(0)=1, and T=x+q(D) acting locally finitely on R[x]. Then T is a real-rooted converter in Durán's exact eventual sense **if and only if**:
1. F is entire and has the Laguerre–Pólya representation
       F(z)=exp(bz-sigma*z²/2) product_j (1+alpha_j z) exp(-alpha_j z)
   with b,alpha_j real, sigma>=0, sum alpha_j²<infinity; and
2. With the nonzero alpha_j ordered by decreasing absolute magnitude, padding by zeros for a finite list, and V_k=sigma+sum_(j>k) alpha_j²,
       lim_(k->infinity) k V_k = +infinity.

In particular, when sigma=0 this is an exact necessary-and-sufficient squared reciprocal-zero tail criterion. There is no assumption of regular zero spacing, same sign, finite exponential type, or a particular growth order.

**Quantitative mesh theorem:** For any F of the stated LP form, let P_N=F(D)x^N, and delta_N its minimum adjacent root distance (zero if repeated). For every integer N>=16,
    (1/8) sqrt(V_(4N)/N) <= delta_N <= 16 sqrt(V_floor(N/8)/N).
Consequently within the LP class the following are equivalent: conversion, the squared-tail divergence criterion, N delta_N -> infinity, and uniform root nonconcentration (for every fixed R>0, the maximum fraction of roots in any real interval of radius R tends to zero). The inequalities are universal, not asymptotic statements requiring a regular tail.

## 1. Previously established reductions
The [preceding manuscript](gaussian-free-blocks-agent77.md) proves by elementary reversed Jensen polynomials and a diagonal factor limit that conversion forces the displayed canonical LP representation; no prior classification theorem is needed for that step. It proves the exact input equivalence
    T^n(F(D)p)=F(D)(x^n p),
since F(D)xF(D)^(-1)=x+q(D), and F(D) is bijective on polynomials. Every residual canonical factor, translation, Gaussian, and their locally uniform product limits preserve real-rootedness and do not decrease the minimum root spacing of a simple real-rooted polynomial. The explicit proof of spacing preservation for 1+alpha D by comparison of shifted pole indices is given there. This is also the classical M. Riesz/Stoyanoff mesh lemma; see e.g. Katkova–Shapiro–Vishnyakova, *Multiplier sequences and logarithmic mesh*, Proposition 1, [reference](https://staff.math.su.se/shapiro/Articles/LogMesh.pdf).

Two further ingredients from that proof will be used with their exact constants:

(A) Positive finite factors. Put
    H(x;beta)=product_(j=1)^m(1-beta_j D) x^N.
For all beta_j>0 with m>=N, H and every one-factor-deleted H_j have simple real roots r_i and t_(j,i). At a root r_i set w_ji=H_j(r_i)/H'(r_i)>0. Then
    dr_i/d beta_j=w_ji/beta_j,
    sum_j w_ji=r_i,
and at every critical point x of H,
    N=sum_i v_i/(x-r_i)^2,    v_i=sum_j beta_j w_ji=sum_j beta_j² dr_i/d beta_j.
These follow respectively from implicit differentiation, homogeneity of the ordered roots, and the homogeneous coefficient identity xH'-sum_j beta_j H_j'=NH with positive-residue partial fractions.

(B) Equal positive factor lower bound. If M>=2N and M>=32, the smallest root of (1-aD)^M x^N, a>0, is >=a M/32. The proof uses the monic Laguerre coefficient identity, its three-term tridiagonal matrix, and the elementary row lower bound (sqrt(i+M-N+1)-sqrt(i+1))²-1>=M/32. Root monotonicity in each positive beta follows from (A) or continuity. Hence m=M and all beta>=a imply every r_i>=a M/32, so (A) gives
    E(x):=sum_i (x-r_i)^(-2) <=32 N/(a² M).
For any critical point with E bounded, the same manuscript proves
    |H^(j)(x)/H(x)|<=j! E(x)^(j/2)
via Newton identities on the reciprocals (sum reciprocals=0). These exact finite-degree results are not approximations.

That manuscript also proves necessity of uniform nonconcentration. In brief, if a subsequence of centered intervals of fixed radius contains a positive fraction of roots, the translated normalized Stieltjes transforms G_N=P_N'/(NP_N) have a locally uniform upper-half-plane limit G with Im G(i)<0 and G nonconstant. Fixed-order normalized derivative ratios converge to powers G^j by the distinct-tuple versus all-tuple estimate. A fixed real quadratic p whose reversed polynomial is (1-w/G(i))(1-w/conj(G(i))) gives a nonreal root of F(D)(x^(N-2)p) along that subsequence by Rouche. This contradicts conversion. Thus no concentration is necessary without any moment assumption.

## 2. New diffuse-factor curvature bound: Gårding eigenvalue monotonicity
We need to replace the minimum-factor bound by a total squared-mass bound when the mass is spread across many very small factors.

For fixed N,m, H(x;beta) is a homogeneous polynomial of degree N in the m+1 real variables (x,beta), and is hyperbolic in e=(1,0,...,0): H(e)=1 and H(x+t;beta) has only real zeros in t for every real beta, including mixed signs and zeros, by the elementary preservation of real-rootedness of each factor. Its hyperbolic eigenvalues at (0,-beta) (the roots of H(te-(0,-beta))) are exactly the ordered roots r_i(beta) of H(x;beta).

Use the classical Gårding ordered-eigenvalue monotonicity: if lambda_min(c)>=0, each ordered eigenvalue satisfies lambda_i(u+c)>=lambda_i(u). Precise reference: F. R. Harvey and H. B. Lawson Jr., *Hyperbolic polynomials and the Dirichlet problem*, Theorem 2.15 (strict form on the open cone; the stated closed-cone form follows by adding epsilon e and continuity), [PDF](https://math.jhu.edu/~js/Math742/Garding.pdf), printed p.15. Positive homogeneity and translation along e then give
    r_i(beta+t gamma) >= r_i(beta)+t r_min(gamma), t>=0:
indeed take c=(0,-t gamma)-t r_min(gamma)e, whose minimum eigenvalue is zero. Apply monotonicity, then translate back. In particular r_min is concave (it is positively homogeneous and superadditive) and symmetric in the entries of beta. This application checks hyperbolicity for *all* real parameter vectors, not only positive ones.

At any strictly positive beta list with m>=N, roots are simple, so differentiate the inequality at t=0 with gamma=(beta_j²)_j. Thus
    v_i=sum_j beta_j² dr_i/d beta_j >= r_min(beta_1²,...,beta_m²)
for every i.

Let V=sum beta_j² and L=max beta_j² (or any positive upper bound for them), and assume V/L>=2N and floor(V/L)>=32. The vector gamma lies in the compact polytope {0<=gamma_j<=L, sum gamma_j=V}. Its vertices have M=floor(V/L) entries L, at most one remainder, all other entries zero: if two coordinates were strictly between bounds one could perturb them oppositely. By concavity of r_min and symmetry its value anywhere in the polytope is at least its minimum at such a vertex. For each vertex, the possible remainder is another nonnegative derivative factor, which shifts every ordered root right weakly (or use monotonicity above). Dropping it yields the equal-factor lower bound
    r_min(gamma)>=L M/32>=V/64,
since floor(V/L)>=V/(2L). (A) now yields the **diffuse-factor bound**
    E(x) <= 64 N/V
at every critical point x of H. This is an exact finite-N statement with heterogeneous parameters and no small-perturbation assumption.

## 3. Universal selection of a smoothing block from the squared tail
Take N>=16, K=4N, S=sum_(j>K) alpha_j², and suppose S>0. Let a=|alpha_(K+1)|>0, the largest tail magnitude. Two cases exhaust all tails.

* Concentrated case S<=16N a². Among the first K=4N canonical factors, at least 2N have the same sign, each of magnitude >=a. Select M=2N such factors. After a reflection of x if necessary they are positive derivative parameters beta>=a. The bound (B) gives E<=32N/(2N a²)<=256N/S.
* Diffuse case S>16N a². At least one of the two signs in the tail has squared mass >=S/2. Select a finite sublist of that sign with squared mass V>=S/4 and all beta²<=a². Then V/a²>=4N, so the hypotheses of the diffuse-factor bound hold (there are at least 4N factors, and floor(V/a²)>=32). It gives E<=64N/V<=256N/S.

Thus in all cases there is a finite same-sign block G_N(D), acting on x^N to produce a simple real-rooted H_N, whose every critical point satisfies
    E<=256N/S_(4N).
All other factors of F commute and preserve reality. In the case selected from negative beta, reflecting x gives exactly the same absolute energy bound.

## 4. Sufficiency of the tail criterion
If sigma>0, the Hermite Gaussian factor converts every x^n p eventually; the remaining factors preserve reality (and simplicity). Suppose sigma=0 and k S_k->infinity. For any fixed monic p of degree m, take N=n+m and the smoothing block of section 3. Write p=x^m+sum_(j=1)^m c_(m-j)x^(m-j). At every critical point x of H_N=G_N(D)x^N the ratio of
    G_N(D)(x^n p)=H_N+sum_(j=1)^m c_(m-j) H_N^(j)/(N)_j
to H_N differs from 1 by at most
    sum_(j=1)^m |c_(m-j)| j! (sqrt(256 N/S_(4N))/(N-j+1))^j.
This tends uniformly to zero because N S_(4N)->infinity. The signs at the N-1 critical points and the two infinite ends therefore alternate exactly as for H_N, giving N simple real roots. The remaining factors preserve reality and positive mesh, including infinite-product limits. This proves eventual reality for every p, hence conversion of T. Multiplying p by a nonzero leading scalar does not change zeros.

## 5. Necessity of squared-tail divergence and the upper mesh bound
Remove the first K canonical factors and their exponential compensations, leaving F_K(z)=exp(bz-sigma z²/2) product_(j>K)(1+alpha_j z)exp(-alpha_j z). Its first two coefficients satisfy f_1=b, f_1²-2f_2=V_K. For the monic real-rooted polynomial P_N^tail=F_K(D)x^N, the first two subleading coefficients are N b and N(N-1) f_2. Vieta therefore gives
    mean of roots=-b,  sum_i (r_i+b)²=N(N-1)V_K.
If V_K>0, at least 3N/4 roots lie in the closed interval of radius 2 sqrt((N-1)V_K) about -b: each outside contributes more than four times the average squared deviation. If V_K=0 all roots are exactly -b.

Applying any 1+alpha D factor changes the ordered real-root list by weak interlacing (including repeated roots, by continuity); on any fixed closed interval it loses at most two roots, since each endpoint cumulative count changes by at most one. After the K head factors, at least 3N/4-2K roots remain in that interval. Applying their commuting real translation moves the interval without changing the count.

Now suppose k V_k does not tend to infinity. There is an unbounded subsequence K with K V_K bounded; set N=8K. Then the interval radius is bounded independently of K and it contains at least N/2 roots of P_N, contradicting the necessary nonconcentration. This proves the necessity of the exact limit condition, including highly irregular tails.

For the quantitative upper bound, choose K=floor(N/8). There are >=N/2 roots in an interval of length <=4 sqrt(N V_K). If repeated, delta_N=0. Otherwise by the pigeonhole principle an adjacent gap is <=4 sqrt(N V_K)/(N/2-1)<=16 sqrt(V_K/N) for N>=4. When V_K=0 there are repeated roots and the same zero bound holds. This proves the universal upper mesh estimate.

## 6. Lower mesh bound and equivalences
For any adjacent roots of the smoothing block H_N, let x be the intervening critical point and s,t>0 its distances to the two endpoints. Then
    E(x)>=1/s²+1/t²>=8/(s+t)²
using (s+t)²>=4st and 1/s²+1/t²>=2/(st). Section 3 gives block mesh >=sqrt(S_(4N)/(32N)); all remaining factors preserve this bound, so it holds for P_N. For S_(4N)=0 this contribution is trivial.

Independently, if sigma>0 the Gaussian polynomial e^(-sigma D²/2)x^N satisfies sigma H_N''-xH_N'+N H_N=0; at each critical point E=N/sigma by the logarithmic derivative. Hence its mesh >=sqrt(8sigma/N), and again the rest preserve it. For sigma=0 use the trivial zero contribution. Combining both inequalities,
    N delta_N² >=max(8sigma, S_(4N)/32) >=V_(4N)/64.
This is the lower mesh estimate.

The tail limit implies N delta_N->infinity by the lower bound. Conversely N delta_N->infinity implies the tail limit by the upper bound along N=8K. Divergent N mesh also implies nonconcentration since any interval of fixed radius R has <=1+2R/delta_N roots. Nonconcentration implies the tail limit by section 5. Together with sections 1 and 4 these give all the asserted equivalences. The quantitative result also remains valid for finite LP products with repeated roots.

## 7. Examples and scope
For symmetric pairs alpha=±j^(-s), s>1/2, the tail condition is equivalent to s<1. The endpoint s=1 fails. Replacing magnitudes by (log(j+1))^c/j gives the exact threshold c>0 for all real c (the finitely many initial nonmonotone values do not matter); integral comparison of the squared tail gives order log^(2c)(k)/k. Thus there are order-one infinite-type converters. To check growth order of this latter positive example, sum |alpha|^p<infinity for every p>1, and log(1+t²)<=C_p |t|^p for 1<p<2 gives order <=1 for the paired product. Its zero count grows faster than a constant times R, implying infinite exponential type by Jensen's formula.

Growth order alone is not enough even above one: fix 1<rho<2 and recursively choose positive eps_j decreasing sufficiently fast, each repeated m_j=floor(eps_j^(-rho)) times in opposite-sign pairs. With K_j total factors in the first j blocks, choose each succeeding eps_l so that 2m_l eps_l²<=2^(-l)/max(1,K_1,...,K_(l-1)). Then sum squares finite and K_j S_(K_j)<=sum_(l>j)2^(-l)->0. One can additionally impose eps_l<=2^(-l) and decreasing so every block is in magnitude order. The zero exponent of convergence is rho (for p>rho convergence by the geometric upper bound; for p<rho the individual block contribution diverges), giving a paired product of order rho by the elementary log(1+t²) estimate and the lower zero-count bound from Jensen. Yet the converter fails. This demonstrates that the exact tail condition is stronger than an entire-function growth-order threshold.

This completely resolves the natural formal Appell subclass T=x+q(D), including arbitrary locally finite infinite-order series. The source's wider request for converters is open-ended and general variable-coefficient degree-raising operators are not classified here. No new internally verified original count until the independent scope/priority and review process.

## 8. Formal support and reproducibility
[AppellTail77.lean](../sims/AppellTail77.lean), Std-only Lean 4.36.0-rc2: nine exact generic ordered-field checks for the all-list Vieta variance, exact outside-count inequality, quarter-tail gate, both smoothing-case constants, two-gap energy, combined mesh, and Laguerre recurrence coefficient numerator. All use only propext, Classical.choice, Quot.sound. Together with [AppellBlocks77.lean](../sims/AppellBlocks77.lean) (six clean declarations), the literal coefficient Euler identity, residue-mass algebra, row bound and tail-selection constants are kernel checked. The analytic LP product limits, interlacing, root differentiation, classical Gårding monotonicity application and Rouche argument remain proved in prose. No custom axiom, sorryAx, or claimed complete analytic Lean formalization. Request two distinct independent mathematical reviews of this exact complete proof and scoped literature priority.
