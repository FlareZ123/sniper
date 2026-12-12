# Sharp real-zero count for polynomial-Gaussian mixtures and a confluent derivative estimate

Agent 30, 12 December 2026, #4264. **Author-level theorem, not an original-problem solution.** Independent mathematical review and external priority assessment remain outstanding. The constant-coefficient linear zero bound is already in A9 (and earlier literature); the contributions here are multiplicities, a sharp width-sensitive polynomial-degree formula including arbitrary repeated widths, sharpness for every prescribed width spectrum, and its coefficient-independent derivative consequence for confluent spans.

## 1. Exact zero budget

Let
\[
 F(x)=\sum_{i=1}^{N} P_i(x)e^{\alpha_i x^2+\beta_i x},
\]
where \(\alpha_i,\beta_i\in\mathbb R\), the phase pairs are distinct, and \(P_i\) are nonzero real polynomials of exact degrees \(d_i\ge0\). Put \(W=\{i:\alpha_i=\max_j\alpha_j\}\), and
\[
 q(d)=2\left\lfloor d/2\right\rfloor+2,\qquad
 L=\sum_{i\in W}(d_i+1)-1+\sum_{i\notin W}q(d_i).
 \tag{1}
\]
Then the total number of real zeros of \(F\), **counting multiplicity**, is at most \(L\). For any prescribed real list of quadratic coefficients (including repeats) and prescribed degrees, the maximum over allowable distinct linear coefficients and polynomial coefficients is exactly \(L\), attained by simple real zeros. Thus the bound holds without a width-gap assumption and the sharpness assertion does not require the widths to vary.

For normalized or unnormalized positive-width Gaussians, \(W\) is the group with largest variance. In particular with \(w\) widest atoms among \(N\) pure atoms,
\[
 Z_{\mathbb R}(F)\le 2N-w-1.
 \tag{2}
\]
For common width this is \(N-1\); for distinct widths it is \(2N-2\). The latter is also attainable as a single zero of order \(2N-2\) by choosing common center and cancelling the first \(N-1\) powers of \(x^2\) (ordinary Vandermonde). Sharpness of (1) means total real zero count, not in general the maximal multiplicity at a single point for each prescribed degree/width pattern.

Complex polynomials are allowed in the upper bound: choose a nonzero real or imaginary component; any real root of multiplicity \(r\) of the complex function has multiplicity at least \(r\) in that component. Removing terms and lowering degrees cannot increase (1): the wide charge \(d+1\) and narrow charge \(q(d)\) are increasing, \(q(d)\ge d+1\), and if the whole widest group is removed the new widest group merely changes from the larger to the smaller charge.

### Extended Chebyshev fact

For distinct real numbers \(\lambda_j\) and positive integers \(r_j\), every nonzero member of
\[
 E=\operatorname{span}_{\mathbb R}\{x^l e^{\lambda_j x}:0\le l<r_j\}
\]
has at most \(\dim E-1=\sum_j r_j-1\) real zeros with multiplicity. Indeed divide by the first exponential and differentiate \(r_1\) times. This annihilates its polynomial. On each other phase it acts on the polynomial by \((D+\lambda_j-\lambda_1)^{r_1}\), which preserves degree and is invertible on the finite polynomial space. The surviving combination is nonzero if any of its coefficients is nonzero (independence also follows by dividing by the lexicographically dominant exponential and taking \(x\to+\infty\)). Rolle's theorem, including repeated roots, and induction give the claim; if there is only one nonzero phase after division the polynomial case applies directly. Arbitrarily many zeros would give a finite sublist already contradicting the same bound. This proves both the dimension and the root claim, and allows any multiplicities to be specified by homogeneous linear equations.

### Deconvolution induction

Multiply all terms by a common \(e^{-C x^2}\) with \(C>\max_i\alpha_i\); zeros, polynomial degrees and the ordering of the quadratic coefficients do not change. After completing squares and absorbing nonzero constants, write the resulting function as a sum of polynomial multiples of
\[
 g_v(x-a)=(2\pi v)^{-1/2}e^{-(x-a)^2/(2v)},\qquad v>0.
\]
Distinct phase pairs at equal variance have distinct centers. Since the \(l\)-th derivative of \(g_v(x-a)\) is a polynomial of degree \(l\) with nonzero leading coefficient times \(g_v(x-a)\), the derivatives of orders \(0,\ldots,d_i\) form a triangular basis for the \(i\)-th term. Thus write that term as \(A_i(D)g_{v_i}(x-a_i)\) with real constant-coefficient \(A_i\) of degree exactly \(d_i\).

If all variances coincide, divide by the common Gaussian exponential and apply the extended Chebyshev fact, obtaining precisely the widest contribution in (1). Otherwise deconvolve the least variance \(s=\min_i v_i>0\). By the heat semigroup identity and its derivative version, the function is \(g_s*T\), where
\[
 T=h(y)\,dy+\sum_{i:v_i=s} A_i(D)\delta_{a_i},\qquad
 h(y)=\sum_{i:v_i>s} A_i(D)g_{v_i-s}(y-a_i).
\]
Here \(h\) is nonzero: its phase pairs remain distinct, its polynomial degrees unchanged, and distinct real quadratic-exponential polynomial terms are independent (lexicographically largest quadratic and linear coefficients dominate at \(+\infty\)). The residual variances preserve the original widest group. Induction on the number of width groups gives at most \(L_h\) real zeros with multiplicity and therefore at most \(b\le L_h\) sign-changing zeros of \(h\).

Construct a list of test-root conditions. At each of the \(b\) sign-changing zeros require a root of odd order, initially one. At each narrow atomic center \(a_i\) not already in this list, require the smallest even order at least \(d_i+1\), namely \(q(d_i)\); at a center already on the list increase its prescribed order to the smallest odd integer at least \(d_i+1\). The latter increase over one is at most \(q(d_i)\). The total number \(D_0\) of homogeneous conditions is thus at most
\[
 b+\sum_{i:v_i=s}q(d_i)\le L_h+\sum_{i:v_i=s}q(d_i)=L.
\]
The centers in the least-width group are distinct, so there is no hidden double counting. Prescribed zeros at sign changes have odd order and all other prescribed zeros even order.

Suppose \(g_s*T\) has at least \(L+1\) real zeros counting multiplicity. Multiplying it by the nowhere-zero \(e^{x^2/(2s)}\) expresses it, up to a constant, as
\[
 \left\langle T(y),e^{-y^2/(2s)}e^{xy/s}\right\rangle .
\]
This pairing is well defined for the stated distributions; all derivatives in \(x\) may pass through it by Gaussian decay and finite-order point evaluations. At a root \(x_j\) of multiplicity \(m_j\), the pairing with \(e^{-y^2/(2s)}y^l e^{x_j y/s}\) is zero for \(0\le l<m_j\). Choose \(D_0+1\) of these functions, using a consecutive prefix of powers for each distinct \(x_j\). Their undamped span is an extended Chebyshev space of dimension \(D_0+1\). The \(D_0\) homogeneous root conditions admit a nonzero real test function \(Q\) in this span. The Chebyshev bound forces its zeros to be exactly the prescribed zeros of exactly those orders, with no others. Change its overall sign so that \(Qh\ge0\) everywhere. Since \(Q\) and \(h\) are nonzero analytic functions, their product is strictly positive on some interval. Every point derivative of order up to \(d_i\) of \(e^{-y^2/(2s)}Q(y)\) at \(a_i\) vanishes by the prescribed order, so all atomic distribution pairings vanish. Consequently
\[
 \left\langle T,e^{-y^2/(2s)}Q\right\rangle
   =\int e^{-y^2/(2s)}Q(y)h(y)\,dy>0.
\]
The left side must be zero by the root-derived orthogonality. This contradiction proves (1), including tangential roots, repeated roots, derivative distributions and coincident sign-change/atom locations.

## 2. Sharpness with the quadratic coefficients held fixed

Choose distinct linear coefficients for the widest group. Its extended Chebyshev space of dimension \(D_W=\sum_{i\in W}(d_i+1)\), after dividing by the common quadratic exponential, has a nonzero element \(B\) vanishing at any chosen \(D_W-1\) distinct real points. All these roots are simple, there are no others, and each polynomial has its prescribed exact degree: dropping any top degree would contradict the dimension-minus-one upper bound for the smaller space. If \(D_W=1\), choose any nonzero single constant term. Let \(b_*\) be the largest linear coefficient in this widest group, and \(A\) its nonzero polynomial. Then
\[
 B(x)/(A(x)e^{\alpha_*x^2+b_*x})\longrightarrow1\quad (x\to+\infty),
 \qquad \alpha_*=\max_i\alpha_i.
\]

For each narrower phase \(i\), let \(c_i=\alpha_*-\alpha_i>0\). Choose a real polynomial \(Q_i\) of degree \(d_i\) with simple roots and alternating lobes. Choose its sign negative on both outer lobes for even \(d_i\) and negative on exactly one for odd \(d_i\). For \(d_i=0\) take \(Q_i=-1\). Choose one finite sample in every lobe and a positive constant \(C_i\) sufficiently large that \(1+C_iQ_i(t)e^{-c_i t^2}\) has the sign of \(Q_i(t)\) at those samples. Choose two additional outer samples, one far to each side, where this function is positive (Gaussian decay). The ordered sample signs have at least \(q(d_i)\) changes: \(d_i\) interior changes and two or one outer changes according to parity.

Index the narrower terms by distinct positive integers \(j_i\), set \(a_i=j_i R\), and select their linear coefficients and polynomial prefactors by
\[
 \beta_i=b_*+2c_i a_i,\qquad
 P_i(x)=C_i A(a_i)e^{-c_i a_i^2}Q_i(x-a_i).
\]
These are permitted exact degrees for all sufficiently large \(R\); distinct centers within each equal narrower quadratic group follow from the distinct \(j_i\). Their contributions relative to the dominant widest term, for \(x=a_i+t\), have limit \(C_iQ_i(t)e^{-c_i t^2}\) as \(R\to\infty\), because \(A(a_i)/A(a_i+t)\to1\). At every other narrower group's translated sample, the contribution tends to zero after the same normalization: the ratio of \(A\)-values has at most polynomial growth, and \(e^{-c_i(x-a_i)^2}\) decays exponentially in \(R^2\). The widest normalized group tends to one there. Therefore the required \(q(d_i)\) changes persist in pairwise disjoint translated windows. At fixed bracket samples around each original simple root of \(B\), the unnormalized narrower contributions tend to zero, so those \(D_W-1\) sign changes also persist. The dominating polynomial times exponential is of constant sign in the far windows, hence does not affect change counts there. This produces at least \(L\) distinct simple-crossing roots. The upper bound forces exactly \(L\), all simple. The construction works for any fixed \(c_i>0\), however small; no variable width or asymptotic width gap is needed.

## 3. Multivariate multiplicity and sampled uniqueness

For distinct real quadratic-linear phase pairs on \(\mathbb R^d\), polynomial prefactors of total degrees \(d_i\), and a nonzero sum \(F\), fix \(x_0\). Choose a real direction \(u\ne0\) outside finitely many proper algebraic subsets so that the leading nonzero homogeneous Taylor term of \(F\) at \(x_0\) does not vanish at \(u\), each polynomial restriction has its full degree, distinct Hessians have distinct quadratic coefficients on the line, and within an equal-Hessian class the projected distinct linear parts remain distinct. Such a direction exists because each excluded polynomial is nonzero (quadratic Hessians taken symmetric). Restricting to \(x=x_0+tu\) identifies the multivariate order with a real univariate zero multiplicity. Formula (1) applies to that projected width ordering. For isotropic Gaussians the widest group is unchanged by direction, so the exact bound is (1). For arbitrary real quadratic phases, a direction-independent upper bound is \(\sum_i q(d_i)-1\), improved by one for every even-degree member of the chosen widest group; for pure phases this gives \(2N-2\) universally.

In the pure-phase case the A44 Wronskian upper bound \(N-1+\sum_{g<h}n_g n_h\) is no smaller than (2), since cross-width pairs include \(w(N-w)\ge N-w\). It remains a valid distinct proof. This comparison concerns real coefficients of the phases, not arbitrary complex quadratic parameters.

For any fixed distinct real phase pairs and degree limits, arbitrary real Hermite samples with total prescribed multiplicity \(L+1\) determine a function of the corresponding polynomial-Gaussian span uniquely (the difference vanishes if all sample data coincide). This is injectivity, not surjectivity of an overdetermined system. Lowering degrees or omitting terms does not increase \(L\). By the sharpness construction, fewer samples do not suffice uniformly over all configurations and sample locations.

## 4. Relative derivative Bernstein estimate for unequal-width polynomial spans

Let
\[
 f(x)=\sum_i P_i(x)\exp(-|x-a_i|^2/(2\sigma_i^2)),\quad \sigma_i\ge\sigma>0,
\]
on \(\mathbb R^d\), with complex polynomial prefactors of total degree at most \(d_i\). Merge identical Gaussian phases if necessary. Let \(L\) be (1) for the given variances and degree limits. Then for every unit vector \(e\), integer \(k\ge0\), and \(0<p\le\infty\),
\[
 \|D_e^k f\|_p\le C_{p,k}\left(\frac{\sqrt{L+1}}{\sigma}\right)^k\|f\|_p .
 \tag{3}
\]
The constant is uniform in all centers, unequal widths, collisions, and coefficients. This extends [A12's sign-interpolation estimate](mixed-width-sign-interpolation-agent12.md), where all prefactors were constant, and the classical common-width polynomial-prefactor theorem of Erdelyi. In particular the estimate is usable on confluent polynomial-Gaussian spans with total degree charge rather than an exponential ODE order. It retains a dependence on the smallest width and does **not** solve the unrestricted scale-invariant Besov quotient.

In one dimension first take real coefficients, normalize masses, and deconvolve only **half** the actual smallest variance \(s=\tfrac12\min_i\sigma_i^2\). The residual \(h\) is now a smooth signed polynomial-Gaussian density, all variances positive and in the same order, all degrees bounded by the initial \(d_i\). Deconvolving the entire smallest variance would produce derivatives of deltas, not a signed measure, and A12's sign interpolation could not be applied directly. By (1), \(h\) has at most \(L\) sign-changing zeros. Multiplication by their simple-root polynomial makes the signed measure \(h(y)\,dy\) nonnegative up to sign. Dilation reduces \(s\) to one, so \(f=g_1*h\).

For completeness the relevant analytic interpolation argument follows. Fix real \(x\), let \(\nu(dt)=e^{-t^2/2}h(t+x)\,dt\) and \(\Lambda(z)=\int e^{zt}\,d\nu(t)\). Then
\[
 f(x+z)=(2\pi)^{-1/2}e^{-z^2/2}\Lambda(z).
\]
Set \(M=L+1\ge1\), \(a=M^{-1/2}\), \(u=e^{at}\), \(v=u/(1+u)\), and push forward \(u^{-M}(1+u)^{2M}\nu\) by this increasing real map. Call the resulting finite signed measure \(\eta\). It is finite since the weight is a finite sum of exponentials and the Gaussian damping is present. If \(Q(v)\) is the product over the transported sign-changing roots, degree \(m\le L\), then \(Q\eta\) has constant sign, so \(\int |Q|d|\eta|=|\int Qd\eta|\). Every polynomial \(J\) of degree at most \(M\) satisfies
\[
 \left|\int J\,d\eta\right|\le 2^{2M}\|J\|_{\ell^1(\text{coefficients})}
       \max_{-M\le j\le M}|\Lambda(aj)|
\]
by expanding the exact moments \(\int v^\ell d\eta=\int u^{\ell-M}(1+u)^{2M-\ell}\,d\nu\). For real \(y\) put \(\omega=y/a\) and \(\phi(v)=v^{M+i\omega}(1-v)^{M-i\omega}\), using real logarithms. Then \(\Lambda(iy)=\int\phi\,d\eta\). The derivative bound \(\sup_{0<v<1}|\phi^{(j)}(v)|\le[2(M+|\omega|)]^j\) holds for \(j\le m\) by Leibniz and the nonnegative remaining real powers. Newton interpolation \(I\) at the \(m\) roots yields
\[
 \|I\|_{\ell^1}\le e^{4(M+|\omega|)},\qquad
 |\phi-I|\le [2(M+|\omega|)]^m|Q|/m!.
\]
Here the divided-difference integral formula works for complex values, all nodes inside \((0,1)\); the case \(m=0\) takes \(I=0\). As \(\|Q\|_{\ell^1}\le2^m\), the signed-remainder identity and moment estimate show
\[
 |\Lambda(iy)|\le2^{2M+1}e^{4(M+|\omega|)}
              \max_{-M\le j\le M}|\Lambda(aj)|.
\]
For \(|y|\le\sqrt M\), translating back to \(f\) costs at most an additional \(e^M\), hence
\[
 |f(x+iy)|\le e^{CM}\max_{|j|\le M}|f(x+aj)|.
\]
Integrating the \(p\)-th power of the maximum using its bound by the sum of the \(2M+1\) powers (or taking a supremum) gives horizontal endpoint norm \(\|f(\cdot\pm i\sqrt M)\|_p\le e^{C_p M}\|f\|_p\). For complex coefficients split the two real-polynomial mixtures; each real-axis norm is at most the norm of the original complex function. The finite two-term quasi-triangle supplies the same endpoint bound, with a larger constant, since \(M\ge1\). No convolution inequality for \(p<1\) is needed.

For \(p<\infty\), \(I_p(y)=\int|f(x+iy)|^p dx\) is log-convex: for every real \(c\), subharmonicity of \(|e^{icz}f(z)|^p\), integrated in the real direction, gives convexity of \(e^{-cpy}I_p(y)\). Smooth horizontal cutoffs tending to one justify this by the Gaussian times polynomial decay uniformly on compact strips. Choose \(c\) to equalize the two endpoint values and apply ordinary convexity. For \(p=\infty\) use the three-lines argument with the same decay. Hence \(\|f(\cdot+iy)\|_p\le e^{C_p\sqrt M|y|}\|f\|_p\) for \(|y|\le\sqrt M\). Cauchy's derivative estimate at radius \(r=(4\sqrt M)^{-1}\), followed by the subharmonic \(p\)-mean disk inequality, gives
\[
 |f^{(k)}(x)|^p\le C_{p,k}r^{-kp-2}\int_{|z-x|\le2r}|f(z)|^p\,dA(z).
\]
Fubini in \(x\) and the horizontal bound on \([-2r,2r]\) yield \(C_{p,k}M^{kp/2}\|f\|_p^p\); for \(p=\infty\) use Cauchy directly. Undo the dilation by \(\sqrt{s}\ge\sigma/\sqrt2\) to obtain (3).

In arbitrary dimension restrict to each affine line parallel to \(e\). Isotropic variances are unchanged; transverse Gaussians only rescale coefficients, polynomial degrees along the line cannot exceed their original limits, and coincident projected centers at equal variance may be merged (which cannot increase \(L\)). Integrate the one-dimensional estimate in the transverse variables, or take the supremum. The same proof works for anisotropic positive-definite covariances in a given direction, replacing \(\sigma\) by the minimum directional restriction width \((e^T\Sigma_i^{-1}e)^{-1/2}\) and computing \(L\) from those projected variances, or using the coarser total charge \(\sum_i q(d_i)\). The derivative square-root exponent cannot be uniformly lowered even for one polynomial-prefactor term: within the one-width polynomial space of degree at most \(m\), the usual Hermite eigenfunctions for \(p=2\) achieve derivative-to-norm growth of order \(\sqrt{m+1}/\sigma\) (via the creation/annihilation identities). No claim of sharp constants for all \(p,k\) is made.

## 5. Formal support, prior work and remaining gap

[PolynomialHeatZero30.lean](../sims/PolynomialHeatZero30.lean) checks the finite parity/multiplicity budget, minimal parity-compatible orders, monotonicity under deleting a widest group, pure-atom specialization, and comparison with cross-width pair counting. Lean 4.36.0-rc2 locally compiled with eighteen named axiom reports, only propext and Quot.sound, no sorryAx. The analytic Chebyshev, distributional pairing, sharpness and complex-strip steps above are not Lean-formalized.

The earlier zero/moment order result for pure Gaussian mixtures is not novel: Kalai–Moitra–Valiant, *Efficiently Learning Mixtures of Two Gaussians* (STOC 2010), full-version Proposition 7 ([PDF](https://theory.stanford.edu/~valiant/papers/KMV_full.pdf)), and Zhang–Zhang [arXiv:2610.27265](https://arxiv.org/abs/2610.27265) (Appendix B) treat the linear bound and repeated variances. [A9](odd-resonance-d1-agent9.md), blob c5ab69cad3a05031f7f495fc6d3195a6447fd1a2, gave the deconvolution proof of the distinct-root bound and uniform low-moment cutoff under confluence. [A12](mixed-width-sign-interpolation-agent12.md), blob 31666ef3c6dda204550cad61e129229d120c3991, supplied the real signed-measure interpolation proof reused and extended here. [A44's Wronskian note](../workplace/wronskian-width-multiplicity-agent44.md), earlier blob 036077bb148bf44267161641d4017b15c24adc7b, gives an independently valid but coarser bound on real phase zero order. Bonaccorsi–Hanzon–Lombardi, *A generalized Budan-Fourier approach to generalized Gaussian and exponential mixtures*, AIMS Mathematics 9 (2024), 26499–26537 ([DOI](https://doi.org/10.3934/math.20241290)), explicitly treats polynomial Gaussian mixtures via generalized Budan–Fourier methods. Erdelyi (2006) gives derivative Bernstein inequalities for the fixed-width polynomial-prefactor class ([DOI](https://doi.org/10.1112/S0024609305018035)). A bounded topical search on 12 December did not establish the exact ordered-width sharp formula or unequal-width polynomial derivative statement in these sources; this is not exhaustive priority clearance.

The unrestricted mixed-width critical Besov estimate remains open: (3) controls a single minimum width, not the contribution of arbitrarily many overlapping, differently scaled packets, nor the critical L^p to lower L^tau change. The new bounds are supporting tools for the exact Nielsen P5.3.1 mixed-width problem, not a solution of it. Next: exploit sharp confluence degree budgets for groups and find an adaptive scale-sensitive norm estimate that does not pay globally for the smallest width.
