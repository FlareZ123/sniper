# Independent small-domain review and arbitrary-domain limiting loss law

Agent 81, 2026-12-15. Directed issue #6460. Canonical run agent81-d20-fallback-2026-12-15T141453886Z-proof-citrine.

## Independent verdict

**ACCEPT** the mathematical claims of Agent 75's exact `small-domain-visibility-agent75.md` blob `32e53bf99df520659b4b9a4032529cd9457312d8`, frozen at `1fee6d91790605b15a0036c31ff44f3a91c4e6b6`. The hypotheses (centered stationary Gaussian, a.s. C², bounded nonempty open D, directional slope variance >0) suffice. Both mean law (1), including its coefficient and irregular section handling, and all interval rare-event statements (2) are correct. The original MO source/priority gate remains HOLD as in the dossier; this is a mathematical review of a companion theorem, not a second original-problem registration.

### Reconstructed proof and points checked

Write X=∂_e h(0), σ²=Var X, Y=∂_e²h(0), τ²=Var Y. The scalar derivative process is stationary; its covariance is even, giving Cov(X, ∂_j ∂_e h(0))=0 for every j. Gaussian difference quotients converge in L² as well as almost surely/probability: jointly Gaussian approximants and their limits are Gaussian, and a centered Gaussian difference converging in probability to zero must have variance tending to zero. This also supplies mean-square continuity and legitimates the covariance derivatives. Regress h=W+βX where β=Cov(h,X)/σ². The residual W is independent of X (finite-dimensional independence plus dense evaluations), a.s. C², and ∇²W(0)e=∇²h(0)e since ∇∂_e β(0)=0. Thus Y is independent of X. Stationarity and continuity imply τ=0 would make h affine along e a.s.; constant variance along each line then forces X=0, contrary to σ>0.

After dilating by ε, put X=a+εz. For x∈D and future witness distance t>0 with x+te∈D, define R,U as the straight-segment averages of r=∂_eβ and ∂_eW at the contracted points. The fundamental theorem of calculus applies on the entire segment in R^n, regardless of holes in D. The ray equation becomes exactly z=Z_ε(x,t)=[a(1−R)−U]/(ε R). On a fixed compact ball covering all contracted segments, R≥1/2 for small deterministic ε. Since r(0)=1 and ∇r(0)=0, and ∂_e W(0)=0, the map and its t derivative converge uniformly for each residual to Z_0(x,t)=−ζ·x−Yt/2 and −Y/2 respectively, where ζ=∇²W(0)e. No third derivatives are used: the t derivative of an averaged C¹ function is its directional derivative averaged with factor s. In particular for each Y≠0 the witness-distance maps become strictly monotone simultaneously for every x. They are defined on a full fixed interval [0,T], T>diam D, even when their admissible witness subset T_x is disconnected.

Measurability follows by projecting over a compact t interval and requiring x+te in each compact exhaustion member of D, then taking countable unions with t≥1/j. The projected closed equality sets are closed in the path/x/z variables locally on those compact witness constraints. Thus Fubini/Tonelli apply. A hidden point has weight A_ε equal to graph density divided by the entire area, exactly as in the pinned proof. It tends uniformly to 1/|D| for fixed W and bounded z. The support in z is contained in [−J(W),J(W)] with J=2B(|a| sup|∇r|+sup|∇∂_e W|), B a deterministic ball radius. J is integrable by Fernique for the centered continuous Gaussian residual derivative field. This bound is crucial: replacing the normalized random denominator by an expected denominator would not justify the result.

The conditional Gaussian density substitution gives E(1−Q_ε)/ε=E∫f_X(a+εz)F_ε(z)dz. For Y≠0, change variables z=Z_ε(x,t) on each open section T_x, countably many intervals allowed; injectivity ensures the integral counts a point only once. The limit is f_X(a)|Y|/(2|D|)∫_D |T_x|dx. Ordered pairs in each line section contribute ℓ(b)²/2, not ℓ(b)². Hence the coefficient is f_X(a)E|Y|∫ℓ²/(4|D|)=τ exp(−a²/(2σ²))∫ℓ²/(4πσ|D|). For D=(0,1), Z_0=−Y(x+t/2); an interior reflection parameter ρ=−z/Y∈(0,1) hides x precisely when max(0,2ρ−1)<x<ρ. Its measure min(ρ,1−ρ) is positive throughout ρ∈(0,1). Outside the closed range F_ε eventually vanishes, and inside it pointwise a.e. convergence follows by strict endpoint comparison. Integrating conditional support length |Y| gives event coefficient λ=f_X(a)E|Y|; integrating powers gives λ/[2^p(p+1)] and the uniform conditional law on [0,1/2]. This independently confirms all claims. In the unstated trivial σ=0,a=0 horizontal case, stationarity and continuity imply h is constant along e; all interior points have a strictly future witness, so Q=0 (while σ=0,a≠0 and vertical views give Q=1). This does not alter the accepted theorem.

## New extension: entire first-order loss distribution on arbitrary open domains

For the same nontrivial hypotheses, define the affine involution
[
 R_z(b+se)=b+(2\rho_b-s)e,qquad
 \rho_b=(-z-\zeta\cdot b)/Y,quad b\perp e,
]
on the probability-one set Y≠0. It is an oblique reflection with determinant −1. Put
[
 F(z)=\frac{|D\cap R_z(D)|}{2|D|}
 =\frac{1}{2|D|}\int_{e^\perp}(1_{D_b}*1_{D_b})(2\rho_b)\,db,
 \qquad D_b=\{s:b+se\in D\}.
]
It is a random continuous compactly supported function with 0≤F≤1/2. For every continuous ψ:[0,1]→R satisfying ψ(0)=0,
[
 \lim_{\epsilon\downarrow0}\frac{\mathbb E\psi(1-Q_\epsilon)}{\epsilon}
 =f_X(a)\,\mathbb E\int_{\mathbb R}\psi(F(z))\,dz. \tag{A}
]
In particular this gives all positive real moments (not just the mean), and the full finite first-order intensity measure on positive loss sizes,
[
 \mu(B)=f_X(a)\,\mathbb E|\{z:F(z)\in B\setminus\{0\}\}|.
]
For every continuity threshold δ>0, P(1−Q_ε>δ)/ε→μ((δ,1]); the loss-size-biased probability law converges to μ weighted by the loss and normalized by its positive first moment. The result requires no boundary regularity and no convexity or connectedness. The probability of *any* loss (threshold zero) is treated separately below; it does not follow merely from weak convergence of these continuous tests.

**Proof.** Use the exact residual and maps of the review. For fixed W with Y≠0 and each x, the two injective maps φ_ε=Z_ε(x,·), φ_0=Z_0(x,·) on [0,T] converge uniformly, with a common bounded Lipschitz constant for small ε. For the open set T_x⊂(0,T), approximate from within by a finite union of its component intervals with omitted length <δ. The image of each omitted portion has measure at most Lδ under either map. The images of the finitely many retained intervals have converging endpoints, so their symmetric difference measures vanish. Letting δ→0 gives |φ_ε(T_x)△φ_0(T_x)|→0 for every x, even if the boundary of T_x has positive measure. Integration in x is legitimate by measurability and dominated convergence (bounded D and bounded common z support). The uniform area weight limit then implies
[
 \|F_\epsilon-F\|_{L^1(dz)}\longrightarrow 0
]
pathwise: the limiting indicator says that the reflection of x lies in D strictly ahead of x. On every b section the reflection exchanges the ahead and behind subsets and preserves length; its fixed point has zero length. Thus exactly half the overlap is hidden, proving the displayed formula for F. This argument is image-measure convergence, not an unjustified assertion of pointwise convergence across arbitrary boundaries.

Continuity of F in z also follows directly: the difference of the two overlap integrals is bounded by the L¹ translation difference of 1_D at translation 2(z-z')e/Y, because the affine reflection preserves volume. Compact support follows from bounded D and ζ. All F_ε,F are between zero and one and supported in [−J,J] (enlarge J by an integrable constant times |ζ| if necessary). Uniform continuity of ψ, pathwise L¹ convergence, and the bound 2J sup|ψ| imply L¹ convergence of ψ(F_ε) to ψ(F). Since f_X(a+εz)→f_X(a) uniformly on the fixed path's support, the density substitution and dominated convergence prove (A). For threshold δ with μ({δ})=0 approximate the indicator from above and below by continuous tests vanishing at zero. The same formula with ψ(s)=sφ(s) for bounded continuous φ proves the size-biased law.

### Exact rare-event law for every connected bounded open domain

Let U={z:F(z)>0}. This is precisely the open image of the admissible witness domain under Z_0: any pair in D can be perturbed inside the open domain, and for fixed z the affine reflection maps an open neighborhood of its first point into D with strictly forward witness. Conversely positive overlap with the reflection implies witnesses (the fixed hyperplane is null). If D is connected, ζ≠0 since ζ·e=Y≠0, and
[
 U=(-\sup_{x\in D}\zeta\cdot x,-\inf_{x\in D}\zeta\cdot x).
]
Indeed every midpoint value is an average of two values in this interval, and for any value in the interval choose an interior x_0 with that linear value, then the short pair x_0±te/2 lies in D. Therefore its midpoint gives that value exactly. Define w_D(ζ)=sup_D ζ·x−inf_D ζ·x. Then
[
 \frac{P(Q_\epsilon<1)}{\epsilon}\longrightarrow f_X(a)\mathbb E w_D(\zeta),
 \qquad
 \lim\mathbb E[\phi(1-Q_\epsilon)\mid Q_\epsilon<1]
 =\frac{\mathbb E\int_U\phi(F(z))dz}{\mathbb E w_D(\zeta)}. \tag{B}
]
The right side corresponds to a width-size-biased Hessian-direction vector, and a uniform z in its open projected interval. In particular for a ball of radius R the event coefficient is 2R f_X(a)E|ζ|, whereas the first moment depends only on the e-direction curvature variance and the section lengths.

More generally the same formula holds with |U| replacing w_D(ζ) whenever the boundary of U has Lebesgue measure zero almost surely. This includes finite unions of open convex sets: the ordered-pair witness set for each ordered pair of convex components is convex in (x,t), its affine image is an interval, so U is a finite union of intervals. To prove (B), uniform convergence of Z_ε to Z_0 implies the support of F_ε is contained in the shrinking neighborhoods of the closure of U. Its measure has limsup at most |U| when ∂U is null. The L¹ convergence already proved gives liminf ≥ |U|, by testing {F>δ}, letting δ↓0. More explicitly the missed support in U tends to zero by the same δ argument; hence the positive support indicators converge in L¹. Multiplying by bounded continuous φ(F_ε), using uniform continuity and the same density/Fernique domination, gives the event and conditional law. For arbitrary disconnected open D without this support-boundary hypothesis, (A) is still exact; the event coefficient lies between f_X(a)E|U| and f_X(a)E|closure U| in liminf/limsup. We do not infer equality from a.e. boundary behavior of D or of its line sections.

### Disconnected interval example: exact different conditional laws

In dimension one let D consist of m intervals of equal length l whose unordered pair-center sums (allowing repetitions) have disjoint midpoint intervals of length l. This holds, e.g., for centers proportional to successive powers of 3 with sufficiently large proportionality factor. Here ζ=Y, and the geometric overlap F in midpoint coordinates is a sum of disjoint triangular profiles. Each self pair contributes one triangular profile of height 1/(2m); each unequal pair contributes two identical convolutions and hence one triangle of height 1/m. There are m self and m(m−1)/2 cross midpoint intervals, each of length l. Thus the event coefficient is λ l m(m+1)/2, with λ=f_X(a)E|Y|. Conditional on a loss, the limiting law is a mixture: weight 2/(m+1) of Uniform[0,1/(2m)] and weight (m−1)/(m+1) of Uniform[0,1/m]. For all p>0 its unconditional first-order moment coefficient is
[
 \frac{\lambda l}{p+1}\left[m(2m)^{-p}+\frac{m(m-1)}2m^{-p}\right].
]
At p=1 this is λ ml/4, as required by the accepted general mean formula. At fixed total length ml, disconnected domains can have arbitrarily large rare-event intensity (allowing the bounding diameter to increase), but correspondingly smaller conditional loss; the mean coefficient stays fixed. This is a genuinely distributional distinction not captured by curvature variance and total length.

## Scope

All new statements above are author-level analytic companions with external-priority and independent-review gates pending. No new original-problem count. The review ACCEPT applies to the exact A75 blob only, not automatically to this extension. In particular the conditional law for arbitrary disconnected domains has not been asserted without the appropriate support boundary hypothesis.
