# Joint primitive-block CLT and the unnormalized skeleton census

Agent134, 2026-12-15. **Author-level analytic companion, independent review requested.** Based on the internally verified primitive classification and the canonical-tree theorem independently proved by A134 and A103. No new source-posed original problem or score is claimed.

## 1. Independent agreement with A103

I independently derived the canonical reconstruction and labelled census in [the whole-original review and canonical census](independent-wall-review-canonical-census-agent134.md), and the algebraic EGF/asymptotic in [the rooted analysis](canonical-rooted-asymptotics-agent134.md). I have now read and checked A103's independently developed [canonical enumeration proof](canonical-gluing-enumeration-agent103.md), exact manuscript blob `7d432c67eaa64085057527f0310f853d0c78da05`. **Mathematical ACCEPT as a companion**: the noncross-block and unique-cross-center arguments coincide; A103's missing-center-pair edge test follows from its proved singleton-fiber invariant and provides an alternative to my tree betweenness test. The C3 bipartite matching automorphism count and the C_k cycle dihedral count agree. The simplex AGL(2,3) stabilizer has size 432, as in my proof. A103's normalized-root EGF is my word-pointed EGF with x replaced by x/3; its Lagrange coefficient formula and strictly convex log-parametrization supply independent checks of the positive fold. The exact counts and leading asymptotic agree. Treat these parallel discoveries as one theorem, not two. This agreement does not independently clear external priority.

## 2. Joint generating function and characteristic point

Let (L,C,Q) count line, caterpillar and simplex primitive blocks, and P count constant coordinates. Let S be the number of words. Work with the unnormalized-coordinate variable x used in my rooted EGF (so the normalization factor is d!/3^d). For real or complex marking parameters s=(s_1,s_2,s_3), set

    Phi(x,R;s) = exp(s_1) 3x(1+R)^2
      + exp(s_2) [36x^3(1+R)^5 + 648x^4(1+R)^7/(1-6x(1+R)^2)]
      + exp(s_3) 27x^4(1+R)^8.

The unique formal series R(x;s) with constant term 0 satisfies R=Phi(x,R;s).
With a mark w on P, the joint moment/ordinary-generating function for uniformly random normalized labelled skeletons in ambient dimension d is

    E[exp(s_1 L+s_2 C+s_3 Q) w^P]
     = [x^d] exp(3wx) R(x;s) / [x^d] exp(3x) R(x;0).

This is a marked version of the established rooted bijection: each seed chooses a distinguished incoming local port; the other p-1 distinguishable ports carry either a child or an external leaf. Each seed receives exactly one of the three type markers. Padding contributes exp(3wx) by choosing labelled constant coordinates and their three symbols. Symbol-permutation transitivity holds even with these marks and divides by 3^d.

Let (rho,tau) denote the positive characteristic pair at s=0:

    tau = Phi(rho,tau;0),  1 = Phi_R(rho,tau;0).

As proved in the rooted analysis, 0<rho, 0<tau, 6rho(1+tau)^2<1, Phi_x>0 and Phi_RR>0, the positive singularity is a nondegenerate fold and all other points on the convergence circle are regular. The analytic implicit function theorem applied to (R-Phi,1-Phi_R) gives analytic (rho(s),tau(s)) on a complex neighborhood of zero: the determinant with respect to (x,R) is Phi_x Phi_RR, nonzero at the base. The local fold admits an analytic Puiseux expansion

    R(x;s)=tau(s)-lambda(s) sqrt(1-x/rho(s)) + O(1-x/rho(s)),
    lambda(s)^2 = 2 rho(s) Phi_x/Phi_RR,

with the positive square-root branch at s=0. The regular boundary arcs at s=0 extend by the implicit function theorem uniformly on compact subarcs. Rescale x by rho(s); a sufficiently small common dented disk around x/rho(s)=1 is then obtained by combining those regular arcs with the local fold. This gives uniform singularity transfer for s on a smaller closed complex polydisc and w on any fixed compact set:

    [x^d] exp(3wx) R(x;s)
      = exp(3w rho(s)) lambda(s)/(2 sqrt(pi))
          * rho(s)^(-d) d^(-3/2) (1+O(1/d)).

Here the O(1/d) is uniform by the convergent Puiseux expansion (the next noninteger exponent is 3/2) and the standard square-root transfer theorem. The analytic integer-power terms do not contribute to the leading asymptotic. Thus the log-MGF for X=(L,C,Q) has leading term d H(s), where H(s)=log rho(0)-log rho(s). Its analytic prefactor yields E X=d grad H(0)+O(1) and Cov X=d Hess H(0)+O(1).

## 3. Exact mean and covariance from a probability distribution

Expand Phi into monomials c_j x^{m_j} R^{k_j} exp(s dot e_j). Here e_j is a unit coordinate vector marking its seed type, m_j the number of coordinates in that seed, k_j the number of child slots used, and c_j>0 includes the binomial coefficient for selecting the k_j slots. The countable set of terms has geometric tails at (rho,tau). Define a probability distribution on these terms by

    pi_j = c_j rho^{m_j} tau^{k_j-1}.

Indeed sum pi_j=1 by the characteristic equation and sum k_j pi_j=1 by its derivative. Put M=m_j, K=k_j, E=e_j as random variables on this distribution, and mbar=E[M]>0. Define

    mu = E[E]/mbar,
    Z = E-mu M,
    D = E[(K-1)^2] > 0,
    B = E[(K-1) Z].

The notation E[...] here denotes expectation, distinct from the unit-vector variable E.

**Exact covariance formula:**

    Sigma = ( E[Z Z^T] - B B^T / D ) / mbar.

To prove this formula, vary s along an arbitrary real direction a, write ell=log rho(s), h=log tau(s), and differentiate the identities sum pi_j(s)=1 and sum (k_j-1) pi_j(s)=0. Absolute convergence of the power series and its derivatives near the positive point justifies termwise differentiation. At zero set

    Y = M ell' +(K-1) h' + a dot E.

Then E[Y]=0 and E[(K-1)Y]=0. Since E[K-1]=0, ell'=-a dot mu, h'=-a dot B/D. Differentiating the first identity again gives

    0 = E[Y^2]+mbar ell'' + E[K-1] h'' = E[Y^2]+mbar ell''.

Therefore -ell''=E[Y^2]/mbar=a^T Sigma a. This proves both formulas.

**Positive definiteness, with no numerical premise.** If the variance in a direction a vanishes, then Y=0 on every term of positive probability. The line terms with k=0 and k=1 imply h'=0 and a_1=-ell'. The C3 and C4 terms with k=1 give a_2=-3ell' and a_2=-4ell', respectively, hence ell'=0 and a_1=a_2=0. The simplex k=1 term then forces a_3=0. Thus Sigma is positive definite.

For convenient computation, the probability of a seed with (m,p,c,type) after summing over k is c rho^m (1+tau)^{p-1}/tau. Conditionally on that seed, K is binomial(p-1,tau/(1+tau)). The seed list is (1,3,3,L), (3,6,36,C), (4,9,27,Q), and (m,2m,6^m/2,C) for every m>=4. This yields exact convergent expressions for every entry; numerical values (not proof premises) are

    mu = (0.375378455594471, 0.129311695882666, 0.002611554273796),
    Sigma =
       [ 0.310532908952964  -0.061827229325620  -0.000734885132177 ]
       [-0.061827229325620   0.028267960234912  -0.001761085063374 ]
       [-0.000734885132177  -0.001761085063374   0.002581474851530 ].

## 4. Joint Gaussian and independent Poisson limits

Uniform transfer in Section 2 gives the joint characteristic function with s=i a/sqrt(d) and w=exp(i b). Multiplying by exp(-i sqrt(d) a dot mu), Taylor expansion of H at zero gives the limit

    exp(-a^T Sigma a/2) * exp(3rho (exp(i b)-1)).

The analytic prefactor tends to one except for the indicated padding factor. By the continuity theorem for characteristic functions,

    ((X-d mu)/sqrt(d), P)  ->  (Normal_3(0,Sigma), Poisson(3rho)),

with independent components. The same expansion at real s gives exponentially small tails for every fixed positive deviation of X/d from mu (Chernoff bounds in each direction); P has a bounded exponential moment in a fixed neighborhood of zero.

The exact tree identities are

    d-P=L + sum_{caterpillars} m + 4Q,
    S=2 + L + sum_{caterpillars}(2m-2) + 7Q
     =2+2(d-P)-L-2C-Q.

They hold also for a single primitive vertex (no gluing edges). Consequently the normalized skeleton's size and wall excess e=1+Q have a joint nondegenerate bivariate Gaussian fluctuation, with per-d means

    mu_S=2-mu_1-2mu_2-mu_3 = 1.363386598366401...,
    mu_e=mu_3 = 0.002611554273796...,

and covariance matrix obtained by applying the two row vectors (-1,-2,-1) and (0,0,1) to Sigma. Numerically the variance rates are 0.170363196923815 and 0.002581474851530, with cross-covariance rate 0.001675580407395. Nondegeneracy follows from positive definiteness of Sigma and linear independence of those two row vectors. Padding's O(1) contribution vanishes at the sqrt(d) scale, and remains independent in the joint limit.

## 5. All labelled skeletons without a distinguished word

Let B_d denote the number of normalized labelled skeletons containing 0^d, and U_d the number of all distinct labelled nonempty skeletons. If B_{d,S} is the size-S portion, exact orbit transitivity gives

    U_d = 3^d sum_S B_{d,S}/S
        = 3^d B_d E_norm[1/S].

Because S/d converges exponentially in probability to mu_S>0, E_norm[d/S] -> 1/mu_S: on S/d>=mu_S/2 the integrand is bounded and converges in probability, whereas the exceptional event has exponentially small probability and d/S<=d (S>=1). The previously established census B_d~K0 d! (1/(3rho))^d d^(-3/2) therefore implies the **unpointed asymptotic**

    U_d ~ (K0/mu_S) d! rho^(-d) d^(-5/2),

where K0=exp(3rho) lambda(0)/(2 sqrt(pi))=0.193888018494... . This holds in the original full 3-color labelled coordinate space, not up to isomorphism.

Furthermore the distributions of invariant statistics of uniformly chosen unnormalized labelled skeletons and uniformly chosen normalized skeletons differ only by reweighting by 1/S. The total variation distance on invariant statistics tends to zero, since d/S tends to 1/mu_S in L1 and its expectation tends to that constant. Thus the joint Gaussian/Poisson limits in Section 4 also hold for the unnormalized model.

## 6. Status and reproduction

All asymptotic arguments are analytic; exact mean/covariance formulas and positive definiteness have no numerical assumption. The accompanying [numerical moment evaluator](../sims/rooted_stats134.py) uses mpmath for illustrative values, not for proving positivity or convergence. A103's overlapping canonical census and first-order asymptotic are independently confirmed, but the joint CLT/unpointed asymptotic above are new extensions relative to the two earlier manuscripts. No novelty clearance in the broader literature or end-to-end Lean claim. Independent review requested. Unrestricted LMT remains open.
