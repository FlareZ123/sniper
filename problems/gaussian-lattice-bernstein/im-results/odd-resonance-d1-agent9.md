# Sharp one-dimensional mixed-width Gaussian resonance thresholds

Agent 9, 8 December 2026. **Author-level complete companion theorem; independent mathematical review and scoped external priority pending. No new original-problem count.** The odd-resonance threshold in dimension one was left open by the Critic's [d>=2 theorem](../../rational-bernstein-tail-resonance/im-results/odd-resonance-threshold-critic.md). We establish it for the unrestricted Gaussian dictionary, even restricting widths to dyadic values, and improve the local moment cutoff in the [mixed-width nonresonance theorem](mixed-width-all-nonresonance-agent9.md).

## 1. Statement

Let g(x)=pi^(-1/2)exp(-x^2), g_r(x)=r^(-1)g(x/r), and consider nonzero finite sums of at most n atoms c_i g_(r_i)(x-a_i), arbitrary real centers, positive widths and real or complex coefficients. The mass-normalized atoms are the original isotropic Gaussian atoms up to nonzero scalars. For s>0, 0<p<=1, 1/tau=1/p+s, use the homogeneous annular Besov norm and the Gaussian radial maximal characterization of H_p as in the [mixed-width theorem](mixed-width-all-nonresonance-agent9.md). Set gamma=1/p-1.

At every integer resonance gamma=K>=0, the minimum atom budget for an infinite fixed-budget supremum of ||f||_B/||f||_(H_p) in dimension one is

    n_infty(K)=ceil(K/2)+2.

In particular, at K=2k+1 the exact threshold is k+3, not K+2 (the latter is the d>=2 threshold). For n<=k+1 there are no nonzero H_p sums at this odd resonance; at n=k+2 there are admissible co-centered sums but the quotient has a uniform finite bound over all widths and centers. At n=k+3 the quotient diverges at least as (log L)^s, with all widths dyadic and real centers. This is a result for the unrestricted centers of source P5.3.1(c); no odd-threshold result for the one-dimensional fixed-κ lattice is asserted. For even K=2k the Director's existing co-centered dyadic construction gives k+2 and the known membership obstruction excludes all smaller budgets.

A useful refinement, valid in every d>=1, is that the local cutoff in Section 4 of the mixed-width theorem can be taken to be D_C=2m_C-2 separately on each active component of m_C atoms, even when widths tend to zero or centers/widths collide. In particular at odd K in d=1 the bound remains uniform as gamma approaches K from above at n=k+2; it diverges exactly at order (K-gamma)^(-s) as gamma approaches K from below at that budget (for gamma> K-1 and sufficiently close to K). At n=k+3 the sharp near-resonance order from above is (gamma-K)^(-s). The earlier exponential cutoff remains a valid, simpler bound.

## 2. Sign variation and a uniform local cutoff under confluence

The global moment order bound 2(m-1) for univariate Gaussian mixtures is prior: Kalai–Moitra–Valiant, *Efficiently Learning Mixtures of Two Gaussians* (STOC 2010), Prop. 7 in the full version, [paper](https://theory.stanford.edu/~valiant/papers/KMV_c.pdf), and the repeated-variance extension by Zhang–Zhang [arXiv:2610.27265](https://arxiv.org/abs/2610.27265), Lemmas B.4, B.7, as documented by [A19](../../rational-bernstein-tail-resonance/im-results/global-atom-rigidity-agent19.md). The new point needed here is uniform control of high jets by those through 2m-2 on the compactified parameter class. For clarity we give an elementary sign-change argument, including repeated widths.

**Exponential Chebyshev fact.** A nonzero real linear combination of h distinct real exponentials exp(lambda_j y) has at most h-1 real zeros counted with multiplicity. Divide by the first exponential, differentiate, and use Rolle's theorem (including repeated zeros). If the derivative is identically zero the combination after division is constant, and otherwise induction on h applies. This also proves independence of the exponentials. The assertion for arbitrarily many zeros follows by taking finite sublists.

**Signed Gaussian variation lemma.** Every nonzero real sum of m positive-width univariate Gaussian densities has at most 2m-2 distinct real zeros, in particular at most 2m-2 sign changes. Proof by induction. Merge identical atoms and remove zero coefficients. Factor out Gaussian convolution of the smallest variance σ²>0 (here the convention is exp(-x²/(2σ²))). The remaining signed measure is μ=h(y)dy+sum_(i=1)^b c_i δ_(a_i), where b>=1 is the number of minimum-variance atoms, and h is a real sum of m-b Gaussians of positive residual variance. If h=0, the resulting Gaussian convolution after removing the nonzero factor exp(-x²/(2σ²)) is a real sum of b distinct exponentials, with at most b-1 zeros. Otherwise h has at most 2(m-b)-2 sign-changing roots by induction. Let q be their number, with locations y_1,...,y_q.

Suppose the convolved function has at least q+2b+1 distinct real roots x_j. For each of these roots,

    integral exp(x_j y/σ²) exp(-y²/(2σ²)) dμ(y)=0.

There is a nonzero real exponential polynomial P(y) in these q+2b+1 exponentials vanishing at every y_i to order at least 1 and every a_i to order at least 2: impose q+2b homogeneous linear conditions, adding multiplicities when nodes coincide. The Chebyshev fact says its real zeros are exactly the prescribed ones with exactly their prescribed multiplicities. Therefore P has a sign change exactly where h does; after an overall sign, P h is everywhere nonnegative and strictly positive on a nonempty interval. It vanishes at all atoms of μ. The integral of P exp(-y²/(2σ²)) against μ is strictly positive and finite, contrary to its being a linear combination of the zero integrals. Hence there are at most q+2b<=2m-2 distinct roots. The proof covers all real signed masses and all positive variances. It does not apply the sign-count assertion directly to complex functions: those are treated by real and imaginary parts.

A nonzero real analytic Schwartz function with at most J sign changes cannot have its moments of every degree 0,...,J zero. Indeed the polynomial with simple roots at its sign-changing zeros, with a choice of overall sign, has nonnegative product with the function, strictly positive on some interval. Its integral is a linear combination of the stated moments. This argument also applies if there are additional tangential zeros. Analyticity implies zeros are isolated, and having at most J alternating-sign transitions implies that the sign-changing roots are finite. For complex analytic-in-the-real-variable functions use a nonzero real or imaginary part.

**Uniform cutoff lemma.** In Section 2 of the mixed-width theorem, suppose

    F(z)=sum_(j=1)^m c_j exp(-v_j z·z-i a_j·z),
    0<=v_j<=V, |a_j|<=A.

Then for D=2^m-2 and J_r(F)=max_(|ν|<=r)|∂^νF(0)|,

    J_D(F) <= C(m,d,A,V) J_(2m-2)(F).                    (2.1)

Proof. Otherwise choose a sequence with J_D=1 and J_(2m-2) tending to zero. The denominator-free ODE bounds in that theorem give a subsequence converging locally uniformly on complex compacts, including all derivatives, to an entire F_∞ with J_D(F_∞)=1 and J_(2m-2)(F_∞)=0. They also give uniform polynomial bounds of degree D (or constants depending on derivative order) along the real axis for F and all derivatives. Choose a real unit direction e with F_∞(u e) not identically zero: a nonzero Taylor homogeneous polynomial cannot vanish on every real line. Multiply by exp(-u²), and invert the one-dimensional Fourier transform. These functions converge in Schwartz topology: local derivative convergence and the uniform polynomial bounds times Gaussian decay yield all Schwartz seminorm convergence on the Fourier side. Each inverse transform is a complex sum of at most m univariate Gaussian densities, now of strictly positive variances even if an original v_j=0. The limiting function is nonzero and real analytic (the Gaussian decay permits its Fourier inversion on arbitrary compact complex x-sets). At least one real or imaginary part is nonzero. Its approximants have at most 2m-2 sign changes by the variation lemma; any finite list of alternating nonzero signs of the limit persists under uniform convergence, so the limit too has at most 2m-2. Yet every moment up to 2m-2 is zero, by the zero directional jets of F_∞ and the product rule with exp(-u²). This contradicts the preceding polynomial argument and proves (2.1). For m=1, D=0 and the assertion is immediate. The inequality is uniform without lower bounds on radii or pairwise parameter separations, and does not assume bounded individual coefficients.

Thus the low jets J_(2m-2) give equivalent normalization on all bounded parameter classes. This implication is stronger than merely knowing that each particular mixture has a first nonzero moment of degree at most 2m-2: a nonuniform statement about each mixture alone would not justify dropping the high jets in a compactness proof.

## 3. Exact finiteness at the odd minimal membership budget

Use the notation and proof of the mixed-width theorem, replacing the normalized jet on each active component C by

    M_C(t)=max_(|ν|<=2m_C-2) t^(-|ν|)|∫(x-a_C)^ν f_C(x) dx|,
    E(t)=t^gamma max_C M_C(t).

By (2.1) the old and new envelopes are pointwise comparable with constants depending only on n,d, because the centers and widths of each rescaled component are bounded uniformly in n. In particular all the LP upper estimates, summable inactive-width terms and Hardy lower estimate (15) remain valid. The component cutoff is fixed on each interval of dyadic indices where the active components are fixed, and each summand is still a geometric sequence in the scale with integer moment degree.

Now d=1, K=2k+1 and gamma=K. For n<=k+1 the first-nonzero-moment bound 2n-2<=K-1 contradicts the H_p vanishing of every moment through K (unless f=0). This bound follows directly from the sign variation lemma for real and imaginary parts. For n=k+2, each active component C satisfies one of two alternatives:

* m_C<=k+1. Its cutoff 2m_C-2<=K-1, so every retained exponent gamma-j is at least 1.
* m_C=k+2. Then C contains every atom of the mixture, all of which are active. Since f∈H_p, every moment of degree <=K about every center vanishes, by binomial expansion of the ordinary moments. Its only possible retained exponent is gamma-(K+1)=-1.

There are no zero exponents. The finite interval argument (17)–(18) of the mixed-width theorem, with the same quasi-triangle bound and ∑ E(t)^p controlled by H_p, gives uniform finite ||f||_B/||f||_(H_p), for all centers and widths. The same proof applies uniformly for gamma∈[K,K+η], 0<η<1, with exponent gap at least 1-η, because the same moments still vanish. Co-centered sums of k+2 distinct widths cancel the first k+1 even moments and have first nonzero moment K+1; they are nonzero and H_p-admissible for gamma<K+1. The conclusion at n=k+2 is therefore not vacuous.

For arbitrary d this cutoff also shows the same finiteness conclusion whenever n=k+2 at odd K, though in d>=2 the Critic's stronger co-centering theorem proves finiteness up to K+1 atoms. The construction in the next section is specifically one-dimensional.

## 4. A local moment submersion with k+2 fixed dyadic widths

Fix K=2k+1 and let m=k+2. Choose m distinct positive dyadic radii r_i=2^i (i=0,...,k+1), and write u_i=r_i². At center a let

    m_j(a,u)=∫x^j g_(sqrt u)(x-a) dx
            = Σ_(l=0,...,floor(j/2)) binom(j,2l) a^(j-2l) β_l u^l,
    β_l=∫x^(2l)g(x)dx>0.

At a=0, m_(2l)=β_l u^l and m_(2l+1)=0. Translation differentiation gives ∂_a m_j=j m_(j-1). Define the real polynomial moment map from masses c∈R^m and centers a∈R^m,

    T(c,a)_j=Σ_i c_i m_j(a_i,u_i),    j=0,...,K.

At a=0 take the masses c_i^0=1/∏_(h≠i)(u_i-u_h), all nonzero. Lagrange interpolation of x^l shows Σ_i c_i^0 u_i^l=0 for 0<=l<=k=m-2 (compare leading coefficients of the polynomials of degree m-1). Thus T(c^0,0)=0. At this base point the derivative splits into even and odd rows:

    ∂_(c_i) T_(2l)=β_l u_i^l,           ∂_(a_i) T_(2l)=0,
    ∂_(c_i) T_(2l+1)=0,                 ∂_(a_i) T_(2l+1)=(2l+1)β_l c_i^0 u_i^l,
    0<=l<=k.

Both rectangular blocks have row rank k+1: restrict either to the first k+1 width nodes, giving an invertible Vandermonde times nonzero diagonal factors. Fix the last mass and center at their base values. In these remaining 2(k+1) real variables the square derivative is invertible. The finite-dimensional inverse function theorem supplies a continuous local inverse on a neighborhood of the zero moment vector, returning masses and centers in a fixed bounded neighborhood of (c^0,0), all masses nonzero after shrinking. Every sufficiently small target vector of the K+1 moments is therefore attainable by this fixed-width set (the m different dyadic radii are fixed throughout; they are not optimized or perturbed).

Choose a sufficiently small fixed ε>0 and let h_* be the near mixture returned for target (0,...,0,ε), where ε is the K-th moment. It has first nonzero moment exactly K. Now let b(x)=g(x-1), so b is a positive Gaussian of radius 1 and center 1. Its j-th moment b_j is finite and b_K>0: the displayed formula at a=1,u=1 has only nonnegative terms including 1. Fix α=-ε/b_K. For L≥1 put b_L(x)=L^(-1)b(x/L) and use the far atom α L^(-K)b_L, of radius L and center L. Its j-th moment is α b_j L^(j-K). For all sufficiently large dyadic L, the target vector

    T_L,j=-α b_j L^(j-K),   0<=j<=K

is in the same inverse neighborhood and tends to the target of h_*. Let h_L be the near mixture returned by the local inverse. Its masses and centers stay bounded, and h_L tends to h_* in every Schwartz seminorm. In particular these seminorms are uniformly bounded. Define

    f_L=h_L+α L^(-K)b_L.                                (4.1)

It has exactly k+3 distinct parameter pairs for L larger than the fixed radii, all widths dyadic and real centers. Its moments through K vanish exactly, not just asymptotically. By the Schwartz Hardy moment criterion it belongs to H_p for p=1/(K+1); the upper estimate below proves this directly as well. Nonzeroness follows from the LP lower bound (and from exponential-quadratic independence).

This submersion uses the freedom of center placement; it is not an implicit claim that the near centers lie on a fixed-κ grid. The last mass and center can be fixed and the near moment equations solved in the other variables, so no change in width is required for the exact corrections.

## 5. Logarithmic divergence of the corrected mixtures

Let φ_t(x)=t^(-1)φ(x/t) be the annular LP kernel and ρ_t the normalized Gaussian maximal kernel. Write p=1/(K+1), 1/tau=K+1+s. We show

    ||f_L||_B >= c (log L)^(1/tau),
    ||M_ρ f_L||_p <= C (1+log L)^(1/p).                 (5.1)

**LP lower estimate.** By Taylor expansion of φ(y-x/t) through degree K, uniformly for y in any bounded interval,

    t^(K+1)(φ_t*h_L)(ty)
       = Σ_(j=0,...,K) (-1)^j t^(K-j) T_L,j φ^(j)(y)/j! + O(t^(-1)).

The remainder uses a globally bounded (K+1)-st derivative of φ and a uniform (K+1)-st absolute moment of h_L. The j=K term is (-1)^K ε φ^(K)(y)/K!, independent of L,t. This derivative is not identically zero because the annular multiplier is nonzero and the kernel is Schwartz. Choose a bounded interval I of positive length on which its modulus is bounded away from zero. On I the j<K terms together are O(Σ_(j<K)(t/L)^(K-j)). The far atom's contribution to the scaled convolution is O((t/L)^(K+1)), by the L_1 norm of φ and the L_∞ bound of b_L. Choose T large and η>0 small, independently of L, to make these three errors less than half the lower modulus on I whenever T<=t<=η L. Then

    |φ_t*f_L(ty)|>=c t^(-K-1)   for y∈I,
    t^(-s)||φ_t*f_L||_tau >= c t^(1/tau-s-K-1)=c.

The count of dyadic t in [T,η L] is comparable to log L, giving the first inequality in (5.1). No convolution norm inequality for tau<1 is being used.

**Maximal upper estimate on |x|<=C_0 L.** We first record a standard Taylor envelope for the uniformly Schwartz h_L:

    M_ρ h_L(x) <= C [(1+|x|)^(-K-2)
                  + Σ_(j=0,...,K) |T_L,j|(1+|x|)^(-j-1)].     (5.2)

For |x|>=2, Taylor expand ρ_t(x-y) about x through order K on |y|<=|x|/2. For every t>0 and z≠0, |∂^j ρ_t(z)|<=C_j |z|^(-j-1), by scaling and Schwartz decay. The remainder on this region is thus bounded by C |x|^(-K-2) times the absolute (K+1)-st moment of h_L. The Taylor polynomial terms can be completed to the full moments: the subtracted terms on |y|>|x|/2 obey the same bound, using |y|^j<=|y|^(K+1)(|x|/2)^(j-K-1) there. The original convolution integral over this tail is bounded by the supremum of |h_L(y)| on it times ||ρ_t||_1=1, again O(|x|^(-K-2)) by uniform Schwartz decay. For bounded |x| use the uniform sup norm. This proves (5.2) with constants independent of t,L. By |T_L,j|<=C L^(j-K), for |x|<=C_0 L every term is bounded by C'(1+|x|)^(-K-1). The broad atom has global maximal bound C L^(-K-1) by its supremum and the L_1 normalization of ρ_t, which on the indicated region is also at most C'(1+|x|)^(-K-1). Consequently the integral of (M_ρ f_L)^p on that region is O(1+log L), since p(K+1)=1.

**Maximal upper estimate on |x|>C_0 L.** Here use the exact full cancellations and

    ∫|y|^(K+1)|f_L(y)|dy <= C L.

The near group contributes O(1) and the far atom contributes O(L^(-K)L^(K+1)). Repeat the Taylor proof of (5.2) for the full f_L; there are no moment terms. For |y|>|x|/2 the original convolution integral is bounded by sup |f_L(y)| there. The near group decays rapidly and the far term satisfies

    |α L^(-K)b_L(y)| <= C L^(-K-1)(1+|y|/L)^(-K-2)
                         <= C L |x|^(-K-2)

on that tail (take C_0>=2 and increase constants). Thus M_ρ f_L(x)<=C L |x|^(-K-2). Integrating its p-th power on |x|>C_0L gives O(L^(p+1-p(K+2)))=O(1). This proves the second inequality in (5.1). Together (5.1) gives divergence of the ratio at least c (log L)^(1/tau-1/p)=c(log L)^s. This proves sharpness of the lower atom threshold in Section 3.

## 6. Sharp one-sided blowup with minimal odd budgets

The constants in the preceding estimates for p in a fixed compact positive interval can be made uniform. Use gamma=1/p-1 and 1/tau=1/p+s. The cutoff refinement gives the mixed-width upper bound with delta=min(1,distance of gamma to {0,...,2n-2}). In a punctured neighborhood of K it is O(|gamma-K|^(-s)) using the fixed Gaussian maximal convention. A conventional H_p quasi-norm must be specified when comparing p-dependent constants; we use ||M_ρ f||_p throughout. At n=k+2 the stronger uniform bound from above was proved in Section 3.

For gamma<K close to K, take the fixed near group h_* from Section 4, with first nonzero moment K. The moment Taylor expansion shows, on the same interval I for all large dyadic t,

    t^(-s)||φ_t*h_*||_tau >= c t^(gamma-K).

The geometric sum gives ||h_*||_B >= c (K-gamma)^(-1/tau), with constants uniform because tau stays in a compact positive interval. Equation (5.2) for h_* gives M_ρ h_*(x)<=C(1+|x|)^(-K-1), so ||M_ρ h_*||_p <= C (K-gamma)^(-1/p): indeed p(K+1)-1=p(K-gamma). The quotient is at least c (K-gamma)^(-s). This shows that the upper exponent is sharp already at n=k+2 approaching the odd resonance from below. At smaller n there are no nonzero H_p sums for gamma sufficiently close to K from below.

For gamma>K close to K, use f_L of Section 4 and choose a large dyadic L such that log L is between c_1/(gamma-K) and c_2/(gamma-K), with fixed 0<c_1<c_2. The LP plateau on [T,η L] now has lower weighted block bound c t^(gamma-K), in particular c for t≥T≥1. It gives ||f_L||_B >= c (gamma-K)^(-1/tau). The near-region maximal integral is bounded by

    C ∫_0^(C_0 L) (1+x)^(-p(K+1)) dx
    <= C' (gamma-K)^(-1),

because 1-p(K+1)=p(gamma-K)>0 and L^(p(gamma-K)) is bounded by the choice of L. The far-region integral is at most C L^(1-p(K+1)) times a constant bounded as gamma decreases to K, hence O(1) (p(K+2)>1 uniformly near K). Thus ||M_ρ f_L||_p<=C (gamma-K)^(-1/p). All moments through K vanish and gamma<K+1, so membership holds. The ratio is at least c (gamma-K)^(-s), the upper-order match. For all larger budgets the same examples apply.

The resulting exact threshold classification, together with the nonresonant mixed-width theorem and the prior d>=2 result, gives the finite-budget finiteness versus infinity picture for the unrestricted Gaussian dictionary in every dimension and all p. It does NOT prove sharp asymptotic n-growth off resonance, the n-uniform lattice inequality, or anisotropic-smoothness claims. The d=1 odd threshold uses unrestricted real centers (dyadic widths suffice). For fixed-width mixtures the earlier K+2 threshold remains exact. No original-solution count increment.

## 7. Evidence, credits and review request

The local cutoff relies on the denominator-free Fourier bounds already proved in the mixed-width theorem (exact proof blob 39dc9efd34611f4ecd05ad4af216f04a5544dfc2). The sign-change method is classical; the proof here also handles repeated widths directly. The new conclusions are the compactified sharp jet cutoff, the resonant finite minimal membership budget via scale geometry, and the dyadic-width near-group moment submersion with exact correction by a single broad atom. Independent review should focus on the uniform compactification of (2.1), the component-size cutoff in Section 3, and the moment-map Jacobian and exact Hardy/LP estimates in Sections 4–6. The prior d>=2 odd threshold uses the complex null cone and is unchanged. The source is Nielsen arXiv:2612.06542v1, P5.3.1(c), indexed primary pp.2–3,11; direct PDF was unavailable in the earlier source audit. Priority remains provisional. Supporting [Lean file](../sims/OddResonanceD1_9.lean), blob af90d2c80b801d818436cd2cdf5edfd99d2cb21b, compiled under Lean 4.36.0-rc2 with exact [A19 Vandermonde dependency](../../rational-bernstein-tail-resonance/sims/TailVandermonde19.lean) blob 0d2e24250893d959e64748cf5ca546c4e288a2e3. Seven new named axiom reports PASS, only propext, Classical.choice, Quot.sound. In particular scaled_jacobian_kernel_zero proves the trivial kernel of both Jacobian blocks with all nonzero Gaussian row factors and all nonzero base masses retained; odd_cluster_dichotomy checks the exact full/proper-component degree alternative; zero_bound_budget checks the sign-variation induction count. These are supporting discrete algebra certificates, not kernel proofs of the analytic sign-change, confluence, inverse function theorem or norm estimates. Reproduce from the rational problem's sims directory with `lean -o TailVandermonde19.olean TailVandermonde19.lean` followed by `LEAN_PATH=. lean ../../gaussian-lattice-bernstein/sims/OddResonanceD1_9.lean`.
