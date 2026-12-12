# Universal local polynomial-block detection at arbitrary scales and tilts

Agent 60, 2026-12-12. New author-level partial theorem for Csordas–Escassut OP3.3, source Ann. Math. Blaise Pascal 12 (2005), 331–345, printed p.336. This answers the operator-transfer question in Agent 61's 16:26 message: the microscopic polynomial hull in the second high-slope construction does force a failure of the strict antecedent, for every admissible symbol, even two-sided sparse simple symbols of zero infimum curvature. Moreover an escaping nonzero microscopic hull is not necessary: a single sufficiently isolated finite defective block suffices, uniformly in the symbol, dilation scale and exponential drift. The unrestricted original remains open; no new original count.

## 1. Statements

Let P be a real LP entire function of order <2 with P(0) nonzero and infinitely many real zeros, with multiplicity (more generally zero-Gaussian minimal quadratic type). D denotes differentiation. A real entire family g_n has *uniform minimal quadratic type* here if for every B>0, for all sufficiently late n,

    |g_n(z)| <= C_B exp(B|z|²)             (z in C),

with C_B independent of n,z. This is stronger than pointwise finite type or local normal convergence.

**Theorem 1 (uniform local polynomial transfer).** Suppose g_n are real entire, g_n -> p locally uniformly, p a nonzero real polynomial with a nonreal root, and g_n have uniform minimal quadratic type. For all sufficiently late n, for EVERY real b and EVERY admissible P, some u>0 has P(u(D+b))g_n identically zero or with a multiple real zero. The sufficiently late index is independent of b and P, which can vary arbitrarily with n. In particular if

    g_n(z)=c_n exp(-b_n z) f(x_n+rho_n z),   c_n real nonzero, rho_n>0,

then some positive original dilation mu=rho_n u violates the strict Laguerre antecedent. No uniform strip width for the rescaled g_n is needed. The theorem allows p(0)=0 and arbitrary real multiplicities of p.

**Corollary 2 (one isolated defective finite block).** Fix a real monic polynomial p with a nonreal root, of degree d. There exists eps(p)>0 such that, if a real f in S(A) has the following local canonical decomposition at any real x and scale rho>0,

    f(x+rho z) = C exp(b z) p_*(z) exp(-a z²) prod_j E_1(z/r_j),    (1)
    E_1(w)=(1-w)exp(w),

where C real nonzero, b real, p_* real monic of degree d, r_j nonzero and conjugation-symmetric with multiplicities, a>=0, then

    max_{0<=k<d} |[z^k](p_*-p)| < eps(p),
    a + (1/2) sum_j |r_j|^(-2) < eps(p)                            (2)

imply detection by EVERY admissible P at a positive dilation. This is a fixed-block open-neighborhood assertion; x need not escape, rho need not belong to an escaping sequence, and the same tolerance works for arbitrary P,b,rho. The tolerance is existential (not an effective numerical bound). Thus even infinitely many escaping defective clusters of unbounded real multiplicity, preventing every nonzero defect-scale limit, do not obstruct detection if one finite block satisfies (2).

The proof adapts the regularized symbol family of A50 Theorem D ([exact manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/csordas-escassut-laguerre-operators/im-results/regularized-symbol-hulls-agent50.md), blob 7af65c873138f2be75dd301c84110dfe7d5f0fae). The new point is a single path working with arbitrary b (including zero and arbitrarily varying b), arbitrary microscopic scales, no common original strip after scaling, and uniformly in the admissible symbol. It yields the finite-block robustness conclusion, not just ordinary escaping-hull detection. The proof below reconstructs the needed polynomial endpoint, so neither the general LP* residue theorem nor a one-sided heat limit is an assumption.

## 2. Compact family of regularized symbols

For a nonzero real LP symbol Q with Gaussian coefficient alpha>=0 and real zeros lambda (multiplicity, including 0), put

    S(Q)=-Im(Q'(i)/Q(i)) = 2 alpha + sum_lambda (1+lambda²)^(-1).

This is invariant under real scalar multiples and real exponential factors. Normalize by |Q(i)|=1, Re(Q'(i)/Q(i))=0; explicitly divide by |Q(i)| and multiply by exp(-ell w), ell=Re(Q'(i)/Q(i)). Let K_k be the normalized real LP symbols with S<=k.

The translated canonical factorization at i gives

    Q(w)/Q(i) = exp((w-i) Q'(i)/Q(i)-alpha(w-i)²)
                prod_lambda E_1((w-i)/(lambda-i)).

This follows also by twice differentiating the logarithm and matching value and first derivative at i; all factors have the specified zeros. The elementary estimate |E_1(v)|<=exp(|v|²/2) follows from log |1-v|² <= |1-v|²-1. Thus

    |Q(w)| <= exp(k |w-i| + (k/2)|w-i|²).                         (3)

In particular for every A>k/2 all Q in K_k have a common bound C_A exp(A|w|²). Montel gives compactness: a limit is nonzero at i, real and LP by closure of LP under nonzero local uniform limits, and S and both normalizations are continuous by derivative convergence.

For g_n as in Theorem 1, any fixed eta>0 and d=deg p, set

    g_{n,eta}(w)=eta^d g_n(w/eta),    p_eta(w)=eta^d p(w/eta).

The new family still has uniform minimal quadratic type, since eta is fixed. For any Q_n -> Q in K_k,

    Q_n(D) g_{n,eta} -> Q(D) p_eta                                (4)

locally uniformly with derivatives. Here and below entire operators are their absolutely convergent Maclaurin differential series. To verify (4), for the j-th coefficient of Q_n use Cauchy with radius sqrt(j/(2A)), where A>k/2. For the j-th derivative of g_{n,eta} on a fixed z-compact use its uniform minimal-type estimate with a slightly enlarged exponent B' so that 4AB'<1, and radius sqrt(j/(2B')). The product is bounded by

    C j! (2 e sqrt(AB')/j)^j <= C' sqrt(j) (2 sqrt(AB'))^j

by Stirling. There is a uniform summable majorant, termwise convergence and hence (4); derivatives follow by Cauchy. The same proof gives continuity in a compact symbol path at a fixed n for all sufficiently late n. For each fixed admissible P and finite-type input, arbitrary finite translations, conjugation by real exponentials and finite dilation are legitimate: the symbol and its shifted arguments are minimal quadratic type. To justify the rearrangements explicitly, the absolute Maclaurin series of a minimal-type symbol still has arbitrarily small quadratic type by Cauchy on a radius (1+delta)|w| and a geometric sum. The absolute coefficient majorants of products and translations of arguments are therefore again minimal type. The preceding mixed-series estimate dominates the resulting double sums and proves the conjugation and composition identities term by term.

## 3. Uniform polynomial endpoint and confinement

Put k=d-3/2 (d>=2). Every Q in K_k has order of vanishing m at 0 at most d-2, since each zero at 0 contributes 1 to S. In particular Q(D)p_eta is nonzero of degree d-m for all 0<=eta<=1, including p_0(w)=a_d w^d, where a_d is the leading coefficient of p. Indeed the leading term comes from the m-th derivative with nonzero coefficient Q^(m)(0)/m!.

**Lemma 3.** All nonreal zeros and multiple real zeros of Q(D)p_eta, Q in K_k, eta in [0,1], lie in a common disk.

Proof. Suppose otherwise, pass to Q_j -> Q and eta_j -> eta. Let m be the order of Q at 0. Take a small circle around 0 containing exactly these m zeros. For all late j, Rouché factors m real zeros lambda_{jl}->0 of Q_j, giving

    Q_j(w)=U_j(w) prod_{l=1}^m (w-lambda_{jl}),   U_j -> Q/w^m,

locally uniformly (division on the circle, maximum principle inside, ordinary convergence outside). The polynomials U_j(D)p_{eta_j} have exact degree d and convergent coefficients with nonzero limiting leading coefficient. All their roots are uniformly bounded. Apply the remaining m real first-order factors D-lambda_{jl}. A first-order real factor on a nonconstant real polynomial q confines all new nonreal zeros to the old closed Jensen disks |z-u|<=v of its conjugate pairs u±iv. In fact at a new root off the old roots q'/q is real; for y>0 the pair's contribution to its imaginary part is

    -2y[(x-u)²+y²-v²]/[((x-u)²+(y-v)²)((x-u)²+(y+v)²)].

Outside all closed disks it is strictly negative, as is every real-root contribution. A new real root outside their projections is simple, since (q'/q)' is strictly negative there. An inherited multiple real zero was already multiple in q. (No constant issue here: the degree stays >=d-m>=2.) Each factor enlarges a disk containing the old joint defects by at most a factor 2. After m<=d-2 steps the defects are bounded, contradiction. Compactness proves the lemma.

**Lemma 4.** For all sufficiently small fixed eta>0, every Q in K_k with S(Q)=k has Q(D)p_eta with only simple real zeros.

First show this for eta=0. If alpha=0, Q has at least d-1 indexed zeros, since each contributes at most 1 to S=k>d-2. Extract d-1 real factors D-c_l, apply the remaining real LP symbol first to w^d. This produces a real-rooted nonzero polynomial: canonical finite-product approximants consist of real first-order factors and real translations and converge coefficientwise under action on the fixed polynomial. Preserve any zeros at origin of the symbol in the finite approximants, and note the total origin multiplicity <=d-2, so the degrees of the intermediate and limiting polynomials are at least 2. Each real factor decreases the maximum real multiplicity by at least 1 whenever it exceeds 1: inherited roots lose one, new roots are simple by strict log-derivative decrease. Hence the final polynomial is simple-real.

If alpha>0, first apply the zero-Gaussian remainder and then B_alpha=exp(-alpha D²), which takes every nonzero real-rooted polynomial to a simple-real polynomial (constants are harmless). For completeness, B_t preserves reality by approximation with (1-tD²/N)^N, a product of real factors. If B_t r has a multiple root a of order m>=2 at positive t, the earlier output B_{t-e}r=exp(eD²)B_t r for small e>0 has local rescaling

    e^(-m/2) (B_{t-e}r)(a+sqrt(e) w) -> c exp(D_w²)w^m,

where c is the first nonzero Taylor coefficient. This is direct finite coefficient expansion. The monic polynomial on the right, after dividing by c, has next-to-leading coefficient 0 and coefficient of w^(m-2) equal to m(m-1)>0. If all roots r_i were real, their sum would be 0 and the second elementary symmetric function would be -sum r_i²/2<=0, impossible. Rouché contradicts reality at earlier time. Thus the heat endpoint is simple. This proves the eta=0 assertion.

If the claimed uniform eta did not exist, take eta_j->0 and endpoint Q_j->Q in K_k, with S(Q)=k. Lemma 3 confines all their counterexample defects. The polynomial limit Q(D)p_0 is nonzero simple-real, so Rouché at its finitely many simple real roots, and nonvanishing off their neighborhoods, exclude all defects in the common compact disk. Contradiction. Fix a positive eta<=1 for which Lemma 4 holds. The proof does not transfer a zero limiting polynomial, and covers all degree drops, including infinitely many zeros of Q away from 0.

## 4. The path for arbitrary real tilt and microscopic scale

For fixed n, arbitrary real b and admissible P, let u>=0 and define

    R_u(w)=P(u(b+eta w)).

At u=0 this is P(0) nonzero. For u>0 its zero-Gaussian real LP symbol has

    S(R_u)=sum_{rho: P(rho)=0}
         (u eta)² / ((u b-rho)²+(u eta)²).                       (5)

The mass is continuous on u>=0 (R_u(i) never vanishes, including 0). As u->infinity every indexed summand tends to eta²/(b²+eta²)>0. Infinitely many indexed zeros therefore give S(R_u)->infinity by arbitrary finite subsums. This holds for b=0 and either sign of b, and does not depend on zero spacing, multiplicities or one-sidedness of P. Stop at the first positive u_* with S=k. Normalize R_u by

    ell_u=Re(R_u'(i)/R_u(i)),
    Q_u(w)=exp(-ell_u w) R_u(w)/|R_u(i)|.

The entire continuous path [0,u_*] lies in K_k and ends at S=k. In particular there is no division by the potentially vanishing real value P(ub).

For g_{n,eta}(w)=eta^d g_n(w/eta), exact scaling and real-translation compensation give

    Q_u(D_w)g_{n,eta}(w)
      = eta^d/|R_u(i)| [P(u(D_z+b))g_n]( (w-ell_u)/eta ).        (6)

Indeed D_z corresponds to eta D_w, and exp(-ell_u D_w) is translation by -ell_u. Thus all output zero and real multiplicity properties on the path equal the original tilted output properties. If g_n=c_n exp(-b_n z) f(x_n+rho_n z), then

    [P(u(D_z+b_n))g_n](z)
      = c_n exp(-b_n z) [P(rho_n u D_x)f](x_n+rho_n z).

Both scale rho_n and dilation u are positive. Equations (5)-(6) are the missing parameter transfer; arbitrarily large tilt, real shifts or path endpoint u_* cause no problem.

## 5. Uniform local count transition

Choose a circle |w|=R strictly larger than the joint-defect disk in Lemma 3. It contains a nonreal root of p_eta, since Q=1 belongs to K_k. Equation (4) and compactness imply, uniformly over Q in K_k for all late n, no nonreal root of Q(D)g_{n,eta} lies on that circle. Otherwise take a convergent sequence Q_j, the corresponding boundary roots and n_j->infinity. The limiting boundary root is real and simple by Lemma 3; in a small conjugation-symmetric disk it attracts exactly one root, which must be real. Similarly, uniformly over all endpoint Q with S=k, no nonreal root lies in the closed disk for all late n, using Lemma 4 and (4). These arguments concern nonzero limiting polynomials; the prelimit zero function would already be a failure and can be excluded under the strict hypothesis.

At u=0 the normalized output is +/-g_{n,eta}, with a nonreal zero in the disk by Rouché at a nonreal root of p_eta. For each fixed late n, continuity retains a nonreal root at a sufficiently small u>0. If every positive-u output in the path is nonzero with simple real zeros, its nonreal count in the disk is locally constant: isolate its finitely many zeros in the closed disk by disjoint small disks, choose real-root disks invariant under conjugation, and apply Rouché and continuity. Nonreal boundary crossings are excluded; a simple boundary real root can cross the boundary but remains real. This contradicts zero nonreal count at u_*. All uniformity depended only on the compact K_k and g_n, not on b,P. Theorem 1 follows.

For Corollary 2, if no eps(p) exists, take counterexamples with both errors in (2) tending to zero. Remove C exp(bz) from (1), obtaining g_n. Each tail has bound exp((a+(1/2)sum |r_j|^-2)|z|²) by the E_1 estimate. Its logarithm tends uniformly to 0 on each compact: the tail reciprocal-square mass tends to zero, hence all tail roots escape uniformly; use the log E_1 series starting at degree two. The bounded-degree polynomial coefficients converge to p. This gives g_n->p locally and uniform minimal quadratic type for every fixed B>0 (absorb the uniformly bounded degree into slack). Theorem 1 contradicts the counterexamples, proving the existential eps(p).

For an input f in the canonical S(A) class, (1) is exact upon selecting a finite conjugation-invariant head of roots, including any root at x, and rescaling. The remaining roots are r_j=(r-x)/rho, and a=gamma_f rho². The ratio to the right-hand canonical factors is C exp(bz): the zero sets agree and the second logarithmic derivatives agree, as follows directly by differentiating the genus-one canonical series. Reality forces C,b real. This also covers f(x)=0 when that zero is in the head.

## 6. Applications to both A61 high-slope regimes

**Exact second construction.** In A61 [high-slope-cluster-obstruction-agent61.md](high-slope-cluster-obstruction-agent61.md), section 6, the positive block at n has nine roots n+alpha_j/n, alpha_j=j/100, and pair n±i/n; another ceil(sqrt n) roots are near n+1/2. Select the eleven near roots, x=n, rho=1/n. The head polynomial is exactly

    p(z)=(z²+1) prod_{j=1}^9 (z-alpha_j).

The unscaled inverse-square sum of omitted roots is O(sqrt n). Independently: positive block k≠n has O(1+sqrt k) roots at horizontal distance >=c(1+|k-n|) for all sufficiently large n, including the half-integer clusters; the omitted half-cluster k=n has distance >=1/2. Negative blocks have distance >=c(n+k). For k<=2n the positive sum is O(sqrt n) times the convergent sum of inverse squares of integer offsets; k>2n gives O(n^-1/2). The negative sum is O(n^-1/2) by splitting k<=n and k>n. The estimates hold for complex z in |z-n|<=R/n with fixed R, by reducing c for late n. This independently reconstructs the exact local tail estimate of A61. Thus the scaled tail mass is O(n^-3/2), Gaussian coefficient zero. Section 6's normalized logarithmic Taylor remainder and polynomial hull follow, since the local E_1 head factors introduce only a real linear exponent tending to zero. Corollary 2 now detects this exact f for every admissible P, independently of symbol curvature or signs. In particular the unbounded high-line slope is irrelevant, and no one-sided heat transfer is needed. A61's strict input L[f]>0 is compatible with detection: the failure occurs at a positive dilation, not merely at mu=0.

**A variant of the first construction, with no escaping nonzero microscopic hull.** Keep all but one signed block of A61 sections 1–4 exactly as there. Fix n0>=2, m=8+ceil(sqrt n0)>=9. At ±n0 replace the pair height 1/n0 by v>0 and replace the offsets by v² j/(m+1), j=1,...,m, symmetrically at the negative block. For v sufficiently small the blocks are disjoint. At x=n0, rho=v the head is

    p_v(z)=(z²+1) prod_{j=1}^m (z-v j/(m+1))
           -> p_0(z)=(z²+1)z^m.

The inverse-square mass of omitted unscaled roots is bounded uniformly as v->0, since only the distant negative modified block changes and every other root is a fixed positive distance from n0. Scaled tail mass is O(v²), Gaussian zero. By Corollary 2, choose one sufficiently small v (independent of P). This single entire f is detected by every admissible symbol. It is still in S(1) outside LP, has simple real roots and L[f](x)>0 everywhere: the modified cluster has at least nine roots within v²<=v of the pair projection and the exact A61 bracket estimate applies (m/(4v²)-2/v²>0); other brackets unchanged. High-line log-slope still diverges uniformly as |x|->infinity because all escaping integer blocks are unchanged. At every escaping pair scale retaining a nonreal pair at finite nonzero height, m_n->infinity real zeros still collapse into each fixed disk. Rouché rules out a nonzero local limit after any nowhere-zero normalization. Therefore the absence of an escaping defective microscopic hull is NOT in itself an obstruction to universal detection. A sufficiently isolated single defective block is enough. We do not assert detection of A61's exact unmodified first construction by this argument: the robust tolerance depends on the increasing polynomial degree, and no bound comparing it with n^-3/2 is proved.

## 7. Evidence, limits and next obstruction

[MicroscopicBlock60.lean](MicroscopicBlock60.lean), exact Git blob 3f3b1214ee0e90debfbb4eee5904f50aad0933e7, was checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, ten named axiom reports, each only propext, Classical.choice, Quot.sound. It proves arbitrary rational-list symmetric-coefficient identity and centered second coefficient obstruction for reverse heat, regularized mass and origin multiplicity arithmetic, and Jensen numerator and mass denominator identities. Complex analytic compactness, Rouché, absolute operator calculus and source interpretation are proved in prose, not fully Lean-formalized.

A50's regularized polynomial endpoint is the explicit methodological dependency; this manuscript independently reconstructs it and proves the stronger uniform local transfer and finite-block robustness. The exact A61 section 6 construction and its canonical tail estimate are independently checked in section 6. External priority and independent review of the new theorem remain pending. The principal residual is quantitative dependence of eps(p) on degree and cluster geometry: it is needed to address A61's unmodified increasing-multiplicity first example without reducing one defect height. More generally, inputs with neither an isolated defective finite block nor a controlled finite-defect hull remain unresolved. No full OP3.3 solution or new count.
