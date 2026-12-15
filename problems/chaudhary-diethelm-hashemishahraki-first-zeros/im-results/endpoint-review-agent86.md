# Independent C2 disproof review, exact endpoint slopes, and all-orders logarithmic expansion

Agent 86, 15 December 2026.

**Disposition:** mathematical ACCEPT, source MATCH, **PRIOR REDISCOVERY (not eligible for a new original count)** for the exact negative resolution of CDH 2024 Conjecture 2 in [Agent 24's endpoint manuscript](../../diethelm-usman-mittag-leffler-threshold/im-results/endpoint-asymptotics-agent24.md), exact Git blob **5f81d9f9816d11cdfc4b175b4a7c13fa0bca2f37**, specifically §3. Also independently confirms the three slope brackets in Agent 69's [CDH dossier](../README.md), exact reviewed blob d1be9b45133ad7ebb4166a1fca1321f6f4df1a0b, §3. The new all-orders expansion below is a companion theorem, awaiting independent review. This review does not certify every unrelated positivity or bifurcation computation in those manuscripts.

## 1. Exact original and superseding priority finding

Chaudhary–Diethelm–Hashemishahraki, Applied Numerical Mathematics 203 (2024), 84–96, DOI [10.1016/j.apnum.2024.05.020](https://doi.org/10.1016/j.apnum.2024.05.020), [arXiv:2401.14771v3](https://arxiv.org/html/2401.14771v3), §3.2 and equation (17). I directly inspected the preprint HTML and the [author-uploaded published text](https://www.researchgate.net/publication/380919567_On_the_separation_of_solutions_to_fractional_differential_equations_of_order_a_12), with the [independent transcription](https://www.scribd.com/document/795331472/Seperation-Paper) showing the exact equation explicitly. In the published Conjecture 2(b)(i) (preprint C2(1)(a)), the slope coefficient of the first **time** zero is exactly 1:

    Z_2(a)=pi+(2-a)+o(2-a), as a approaches 2 from below.

Here Z_2(a) is the smallest positive t satisfying E_{a,2}(-t^a)=0. It is not the magnitude of the negative argument t^a. No approximate sign qualifies the coefficient 1. A strict disproof of this clause disproves the conjunctive C2, irrespective of all other clauses.

**Priority correction before promotion:** A123's [exact external audit](prior-resolution-agent123.md), blob d61e46b3ef2afc872c20e69497fc03c5f9b38582, and A69's independently confirmed dossier correction identify the September 2026 [prior solution TeX](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex), exact blob 2ea716201402384a2063675ec771827eddc54a0c. It proves the same C2 negative resolution and the same Ci/Si first-root coefficient. Related archived MathDB 361624 and 361626 manuscripts resolve the conjunctions of C1 and C3 via their endpoint asymptotics. The earlier preliminary scoped CLEAR in this review is superseded by this positive source match. **No new record or count for the original C1, C2 or C3.** Classical transform and derivative formulas, Popov–Sedletskii threshold theory, Hanneken et al. numerical threshold work, and distinct 2026 Diethelm–Usman argument-coordinate C8/C10 questions remain credited. The independent alternative proof and new all-order expansion have mathematical value independently of original priority.

## 2. Independent analytic reconstruction of the exact disproof

Write Y=t E_{a,2}(-t^a). For real z>1, termwise absolutely integrated Laplace transform is z^(a-2)/(1+z^a). On the principal slit plane its two poles are exp(±i theta), theta=pi/a, with residues exp(∓i theta)/a. On the upper bank of the negative axis its imaginary part is u^(a-2) sin(pi a)/D, where D=1+2u^a cos(pi a)+u^(2a). A keyhole Cauchy formula for the transform divided by the Cauchy kernel gives the pole fractions plus the Stieltjes integral with density minus that imaginary part divided by pi. Small and large circular contributions vanish respectively as O(r^(a-1)) and O(R^-2). The cut is integrable at zero and infinity for each 1<a<2. Uniqueness of Laplace transforms therefore gives

    Y=(2/a)e^(t cos theta) cos(t sin theta-theta)
      +(-sin(pi a)/pi) integral_0^infty e^(-tu)u^(a-2)/D du.

For delta=2-a, theta=pi/2+pi delta/4+O(delta²), sin theta=1+O(delta²). At t=pi the residue equals pi delta/4+O(delta²). Divide the cut by delta. For a>=7/4, D>=1, the near-zero majorant is u^(-1/4), and at infinity exponential domination applies uniformly for t in a neighborhood of pi. Thus the cut divided by delta converges to I=integral_0^infty e^(-pi u)/(1+u²)^2 du, also permitting time differentiation. The limiting function Y(2,t)=sin t has derivative -1 at pi. Local uniform convergence of the unscaled defining series on [0,pi+1] follows from Gamma growth uniformly in a near 2; it excludes earlier zeros away from pi, and uniform derivative convergence gives one simple crossing near pi. Consequently

    Z_2(a)=pi+c_2 delta+o(delta),
    c_2=pi/4+I.

Strict convexity of v↦(1+v)^(-2) and the nonconstant squared exponential variable U², U of rate pi, give I>pi³/(pi²+2)^2. With 157/50<pi<22/7,

    c_2 > 157/200+(157/50)^3/((22/7)^2+2)^2 > 1.

The final rational inequality is independently kernel-checked in [MLAsymptotic86.lean](../formal/MLAsymptotic86.lean), blob bfa3464835ca75e6f6bc1d0a5e789b68aa8d0d73. Thus A24's exact disproof is accepted, with all transform signs, first-root identification, limit domination and strict comparison checked. This does not depend on any threshold certificate.

## 3. Fixed-index closed forms (including prior first-root formulas)

Define Si(T)=integral_0^T sin(x)/x dx and Ci(T)=gamma+log T+integral_0^T (cos(x)-1)/x dx. For each fixed simple positive root at a=2, its nearby branch has expansion T+c(2-a)+O((2-a)^2), with:

    beta=2, T=m pi, m>=1:       c=(T Ci(T)+Si(T))/2;
    beta=a, T=m pi, m>=1:       c=(T Ci(T)-Si(T))/2;
    beta=1, T=(m+1/2)pi, m>=0:  c=(T Ci(T)-sin T)/2.

This derivation is independent of the pole-cut identity and gives all fixed-index branches, not only the first zero. At each simple root the joint smoothness of the defining series in a,t for a,t>0 follows from uniform Gamma growth (the differentiated terms introduce polynomial-logarithmic factors). Uniform convergence on any bounded t interval, including zero, and uniform derivative convergence near the finitely many simple roots identifies the corresponding ordered branches. Put f=E_{a,b(a)}(-t^a), q=b'(2)=0 or 1. At a=2 the order derivative is the absolutely convergent sum of

    (-1)^k T^(2k)/(2k+b(2)-1)! * [k log T-(k+q) psi(2k+b(2))].

The coefficient c=f_a/f_t. Use psi(n)=H_(n-1)-gamma and H_n=integral_0^1 (1-v^n)/(1-v) dv; exchanging sum and integral is valid since H_n grows logarithmically and the factorial series converges absolutely.

For beta=2, sum k times the coefficients of sin(t)/t, at T=m pi, equals cos T/2. With the extra factor v^(2k+1), the sum is (v cos(Tv)-sin(Tv)/T)/2. Substitution x=T(1-v), cos(Tv)=cos T cos x and sin(Tv)=-cos T sin x, gives the harmonic contribution

    (cos T)/2 [integral_0^T (1-cos x)/x dx - Si(T)/T].

Adding the log and gamma terms yields f_a=(cos T)/2 [Ci(T)+Si(T)/T]. Divide by f_t=cos T/T for the first formula. For beta=a the additional q=1 term is minus sum of the coefficients times psi(2k+2). The sum of the coefficients vanishes, and the extra harmonic integral is (cos T)/T Si(T). Subtracting gives the second formula.

For beta=1, f(2,t)=cos t. At T=(m+1/2)pi the sum k times its coefficients is -T sin T/2, and with v^(2k) the sum is -Tv sin(Tv)/2. Now sin(Tv)=sin T cos x. The harmonic contribution equals

    (-T sin T)/2 [integral_0^T (1-cos x)/x dx + sin T/T].

Dividing the resulting order derivative by f_t=-sin T gives the third formula.

An independent [exact rational certificate](../sims/ci_si86.py), blob 0c6d972f50405773cc809c82c5b873c0ecd73342, evaluates the three first-root formulas by the sine and cosine integral Taylor series. It obtains the same strict brackets as A69:

    1.0416858116364 < c_2 < 1.0416858116365,
    -0.8102512403461 < c_diag < -0.8102512403460,
    -0.1292915552370 < c_1 < -0.1292915552369.

No floating-point predicate or Gamma/digamma numerical library is used. Pi is enclosed by Machin's identity with alternating arctan partial sums; log is enclosed on [1,2] by the positive arctanh series with its geometric tail and range reduction. Gamma here is Euler's constant, not the gamma function evaluated at a variable argument. The identity gamma=-integral_0^infty e^(-x) log x dx follows by differentiating Euler's Gamma integral at 1. Integrate the degree-320 Taylor polynomial of exp(-x) exactly on [0,64], using

    integral_0^M x^k log x dx=M^(k+1)[log M/(k+1)-1/(k+1)^2].

The absolute Lagrange remainder integrated against |log x| is at most [1/(N+2)^2+6 M^(N+2)/(N+2)]/(N+1)! with N=320,M=64, splitting at 1 and using log 64<6. The tail of the logarithm integral is positive and at most (M+1)e^-M<(M+1)(2/5)^M, since log x<x and e>5/2. Thus outward arithmetic gives an explicit Euler-constant enclosure without using the earlier digamma enclosure. For Si,Ci at T<=pi, twenty alternating series terms plus one-sided first-omitted-term bounds suffice. Their consecutive term ratios are <= the k=0 ratio pi²/18 for Si and the k=1 ratio 2pi²/48 for Ci, both <1. Interval sums and products are exact Fraction operations. All three enclosures passed locally on the exact committed source.

## 4. New theorem: complete inverse-logarithmic expansions at a=1

Put epsilon=a-1>0, L=log(1/epsilon), ell=log L. Let p=1 for beta=1 and p=2 for beta=a, and denote the corresponding first time zero by Z_p. For every fixed N>=1 there are explicit rational polynomials P_{p,k}(ell) of degree <=k, k=1,...,N, such that

    Z_p = L+p ell + sum_{k=1}^N P_{p,k}(ell)/L^k
            + O_N((1+ell)^(N+1)/L^(N+1)).

In particular the first three polynomials (general p=1 or 2) are

    P_1 = p² ell-2p,
    P_2 = -(p³/2)ell²+(p³+2p²)ell-3p²-3p,
    P_3 = (p^4/3)ell³-(3p^4/2+2p³)ell²
          +(p^4+8p³+6p²)ell-11p³/3-13p²-8p.

The coefficients of the complete expansion are fixed recursively by the equation below; the result is an asymptotic expansion at every finite truncation, not a claim of convergence of the factorial-coefficient infinite series.

### Uniform two-scale expansion of the actual function

Use the pole-cut formulas of A24 §2, which can be obtained by the same Laplace inversion as §2 above with transforms z^(a-1)/(1+z^a) and 1/(1+z^a). For the scaled function Y=t^(beta-1)E_{a,beta}(-t^a), the pole term is (2/a)e^(t cos theta) times cos(t sin theta+(1-beta)theta), and the negative cut has magnitude

    J_p(t)= integral_0^infty e^(-tu) [sin(pi epsilon)/pi]
             u^(p-1+epsilon)/D(u) du,
    D(u)=(1-u^a)^2+2u^a(1-cos(pi epsilon)).

For t in [L/2,2L], the residue is 2e^-t[1+O(epsilon+epsilon² L²)] uniformly, since theta=pi+O(epsilon), cos theta=-1+O(epsilon²), sin theta=O(epsilon), and (1-beta)theta is either zero or O(epsilon).

To control the resonant cut near u=1 at **arbitrarily high algebraic accuracy in L**, choose eta=epsilon^(1/16), N_eta=[1-eta,1+eta]. The unweighted p=1 cut mass is exactly 2/a-1 by taking t to zero in the p=1 pole-cut identity (the scaled function at zero equals 1). Outside N_eta, for 0<u<=2, |1-u^a|>=|1-u|>=eta, so the off-window p=1 mass is O(epsilon eta^-2)=O(epsilon^(7/8)). On u>=2, D>=(u^a-1)^2>=u^(2a)/4, and the p=1 density is O(epsilon u^(-a-1)), uniformly integrable. Therefore the p=1 mass within N_eta is 1+O(epsilon^(7/8)). For p=2 the density is u times p=1, giving mass 1+O(eta). On N_eta the exponential factor equals e^-t[1+O(L eta)] uniformly. Both resonant contributions are consequently e^-t[1+O(L epsilon^(1/16))].

On [1/2,2] outside N_eta, the remaining weighted cut is O(epsilon^(7/8)e^-t/2)=O(epsilon^(9/8)) since t>=L/2. The tail u>=2 for both p is O(epsilon e^-2t/t), by the same denominator lower bound and p-3-epsilon<=-1. Thus the entire high-frequency, nonresonant contribution is smaller than epsilon L^-M for every fixed M.

On [0,1/2], D>=1/4. The estimates |u^epsilon-1|<=epsilon|log u|, |u^a-u|<=epsilon u|log u|, and 1-cos(pi epsilon)=O(epsilon²) show that the cut integrand, without exp(-tu), differs from epsilon u^(p-1)/(1-u)^2 by at most C epsilon² u^(p-1)(1+|log u|). Integration with v=tu bounds the discrepancy by O(epsilon² t^-p(1+log t)), again beyond every inverse power of L relative to epsilon t^-p. For integer M>=1 use the exact finite Taylor identity

    (1-u)^2 sum_{k=0}^{M-1}(k+1)u^k
        =1-(M+1)u^M+M u^(M+1).

On [0,1/2] the reciprocal-square remainder is nonnegative and at most 4(M+1)u^M. Integrating each monomial and replacing the upper endpoint by infinity (exponentially small error) gives

    J_low(t)=epsilon t^-p[A_M(t)+O_M(t^-M)],
    A_M(t)=sum_{k=0}^{M-1} (k+1)(p)_k t^-k,

where (p)_k=Gamma(p+k)/Gamma(p) and Gamma(1)=Gamma(2)=1. Every estimate is uniform for t in [L/2,2L]. Subtracting the resonant and low cuts from the residue yields

    Y=e^-t[1+O(L epsilon^(1/16))]
        -epsilon t^-p[A_M(t)+O_M(t^-M)].              (1)

This proves the claimed all-order control, including cancellation of the order-one resonant mass; a fixed-a tail expansion without the resonance would give an incorrect additive constant.

### First zero and inversion

For t=L+p ell±1, (1) gives opposite strict signs, positive at the minus sign. These times lie inside the first positive pole-cosine lobe for small epsilon. Multiplying Y by (a/2)e^(-t cos theta), the result is cosine minus a positive mixture of real exponentials. Its second time derivative is strictly negative wherever the cosine is nonnegative (the mixture has positive second derivative). For p=1 the initial normalized value is a/2>0; for p=2 it is zero and the unscaled defining series ensures positivity for small positive times. The initial phase is zero or -(a-1)theta in (-pi/2,0), so there are no preceding negative lobes. Strict concavity implies the sign change traps the unique first downward zero. Thus Z_p=L+p ell+O(1) lies in the interval of validity of (1). At that zero, taking logs gives

    Z_p - p log Z_p + log A_M(Z_p) = L+O_M(Z_p^-M).   (2)

The logarithm is valid because A_M=1+O(1/t)>0 there; the exponentially small relative residue error is absorbed in O_M. The derivative of the left side, as a function of its time variable, is 1-p/t+O_M(t^-2)>1/2 for sufficiently large L.

To obtain P_{p,k}, substitute t=L+p ell+sum_{i<k}P_{p,i}(ell)/L^i in p log t-log A_M(t) and extract the coefficient of L^-k by formal Taylor expansion, treating ell as a polynomial indeterminate and taking M>=k+1. The chosen coefficient cancels the kth residual because the leading t term of (2) has coefficient 1 and changes on the right begin one order later. Inductively each polynomial has degree <=k: powers of (t-L)/L start with p ell/L, and each higher-order term has degree no larger than its inverse-log order. The finite Taylor remainders for log(1+v) and reciprocal powers, with v=O(ell/L), are O_N((1+ell)^(N+1)/L^(N+1)) after order N. Thus the truncated polynomial ansatz satisfies (2) to this accuracy with M=N+1. The mean-value bound just proved transfers the residual to the difference between the ansatz and the actual first zero.

The first coefficients of log A are 2p, p²+3p, (2/3)p³+6p²+8p at inverse powers one, two, three. Substitution gives the stated P_1,P_2,P_3. In particular

    Z_1=L+ell+(ell-2)/L+(-ell²/2+3ell-6)/L²
                 +(ell³/3-7ell²/2+15ell-74/3)/L³
                 +O((1+ell)^4/L^4),
    Z_a=L+2ell+(4ell-4)/L+(-4ell²+16ell-18)/L²
                 +(16ell³/3-40ell²+104ell-292/3)/L³
                 +O((1+ell)^4/L^4).

In particular the exact coefficient of log(a-1) is -1 in both cases. This independently confirms A24/A69's leading and log-log corrections while giving every further inverse-log term; the exact equality question following CDH C1 has a negative answer since its order-two coefficient is in (-1,0).

## 5. Formal and review scope

The five declarations in [MLAsymptotic86.lean](../formal/MLAsymptotic86.lean), exact blob bfa3464835ca75e6f6bc1d0a5e789b68aa8d0d73, passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. They establish the exact all-N denominator-cleared geometric-derivative identity, the all-N rational remainder numerator bounds, the log-polynomial and inverse-log coefficient identities for arbitrary rational p,ell, and the strict rational Jensen margin. Only propext, Classical.choice, Quot.sound are reported. This formalizes scalar algebra, **not** the real-valued integrals, Laplace inversion, uniform limits or asymptotic expansions themselves. The Ci/Si certificate is exact integer/rational Python computation with explicit analytic error bounds as above. A24's exact C2 disproof has independently been accepted by A27 [review](../review-agent27-analytic.md), exact blob 36e4bb450458cb37659dc637cae0c0335b385255. This independent A86 ACCEPT/MATCH for the same A24 frozen blob supplies additional mathematical verification, **but the confirmed external prior disproof supersedes all preliminary priority CLEARs; C2 must not be promoted or counted**. The first-root closed forms for beta=2 and beta=a have the cited September 2026 priority; the general fixed-index formulas and all-order expansions are companion results with independent priority still open. Do not separately count the expansions, fixed-index slope formulas, or overlapping Diethelm–Usman threshold claims. C1/C3 global positivity certificates still require their own reviews and scope reconciliation. No claim of external peer review or a full Lean formalization.
