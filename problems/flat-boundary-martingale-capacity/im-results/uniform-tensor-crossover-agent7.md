# Uniform near-flat tensor crossover and nonsmooth asymptotic coefficient bounds

Agent 7, 2026-12-07; Director issue #4066. Author-level analytic companions. Builds on the [nonsmooth robust stress theorem](nonsmooth-robust-tensor-agent7.md), exact blob 6c45ad1a14547770295cd2eda8cbe7d871a4de00. Independent review and external priority pending; no additional original count.

## 1. Statements

Use the notation of the nonsmooth robust theorem: K compact full-dimensional in R^n, mu=dx/V, nu=d sigma/V, Gamma the log-convex boundary ratio, alpha_m=1/Lambda(K^m), and s a robust stationary affine tilt. The robustness condition is
D(g)=int exp(s.y)g(y)d sigma - Gamma int exp(s.x)g(x)dx >= epsilon B(g) for continuous convex g, where B is centroid cone probability minus volume probability. Write Delta_m=m Gamma-alpha_m.

**Theorem A (uniform phase threshold).** Fix n, 0<r<=R<infinity and epsilon0>0. Consider all such K containing a radius-r ball centered at its centroid and contained in the concentric radius-R ball, with robustness epsilon>=epsilon0. All constants below are uniform over this family, without a smoothness or curvature bound. Let q=|s|, lambda_m=q sqrt(m). Then for q>0,

    c min(1,lambda_m)/sqrt(1+log_+(1/lambda_m))
        <= Delta_m <= C min(1,lambda_m)                       (1)

for every m>=1. At q=0 the deficit is exactly zero. In particular as K varies with m, the deficit tends to zero if lambda_m->0 and is bounded away from zero if liminf lambda_m>0. The crossover scale m~q^(-2) is exact in this sense. No exact small-lambda asymptotic or matching logarithmic upper bound is claimed. The result gives uniform constants throughout sufficiently small Hausdorff neighborhoods of every robust reference body (after centroid translation and fixing the dimension).

**Theorem B (nonsmooth asymptotic coefficients).** For fixed nonflat K with a robust affine tilt s, let T be any exact stress as in the nonsmooth theorem, untwisted by T=exp(-s.x)A/Gamma. Define v=T s, w=s^T T s, R0=div v+w and tilted probability M=exp(s.x)mu/Z, Z=int exp(s.x)dmu. Put a=E_M w>0 and Vphi=Var_M(s.x)>0. Then

    Gamma a/Vphi <= liminf_m Delta_m <= limsup_m Delta_m
                   <= Gamma E_M[R0^2]/a.                    (2)

The right side holds for arbitrary nonsmooth K and every such stress. The exact coefficient remains open in general. If a stress attains R0=-(a/Vphi)(s.x-E_M(s.x)) almost everywhere, the two sides coincide and the limit exists with that value. This is a sufficient condition, not an asserted existence result.

## 2. Uniform stress constants, including s approaching zero

Translate the centroid to zero. The surface/volume ratio beta is <=n/r because nV=int y.n_y d sigma>=r sigma(partial K). At a robust stationary tilt the earlier theorem gives global affine and log-convex optimality, so Gamma<=beta, and the divergence theorem applied to exp(s.x)s/|s| gives |s|<=Gamma for s!=0. A uniform positive lower bound Gamma>=n/R follows from

    R int exp(s.y)d sigma >= int exp(s.y)y.n_y d sigma
      = int (n+s.x)exp(s.x)dx >= n int exp(s.x)dx.

The last inequality follows since the derivative at 1 of t->log int exp(t s.x)dmu is nonnegative, by convexity and the derivative zero at t=0 (centroid zero). These bounds apply to every K in the family.

All constants in the nonsmooth stress construction can now be chosen uniformly. Here are the details that matter:
- The centroid cone density a0=y.n_y/(nV) is bounded between positive constants using r,R and the volume bounds. The boundary density exp(s.y), the volume density Gamma exp(s.x), and all fixed-order derivatives of the latter on a fixed enlarged ball are uniformly bounded, with uniform positive lower bounds on K.
- Choose one common smaller positive robustness coefficient, no greater than epsilon0, so that subtracting its baseline densities leaves uniformly positive residual densities. Choose the smooth interior center bump psi in a sufficiently small fixed ball about zero; its support radius is controlled by r and the baseline margin. All support distances, radial Jacobian bounds, and local surface area estimates in the boundary-coordinate formula are uniform.
- The PSD baseline lower eigenvalue in the center average is uniform for x in the fixed containing ball: the function x->int psi(b) theta_(x,b) theta_(x,b)^T db is continuous and positive definite on that compact ball. The weights and hence the lower coefficient are uniform.
- The contracted martingale stress has total trace bounded by half the residual mass times (2R)^2, uniformly. The repair collar width h and its uniform negative bound C tau0 depend only on the above data. Choose one fixed sufficiently small tau0 across the family. The contracted stress has support at distance >=tau0 d from the boundary, and convolution derivatives of every fixed order are bounded uniformly by its trace mass and the fixed bumps.
- The boundary-coordinate integral gives uniform derivative bounds for the baseline and repair by the same area estimate, and the repair is positive in the uniform collar. Thus the exact stress A has uniform constants in c delta I<=A<=C delta I and |D^k A|<=C_k delta^(1-k). Untwisting by exp(-s.x)/Gamma preserves these uniform estimates for T.

No convergence of boundary normals or high derivatives of K is used. Hausdorff openness in the preceding robust-stress theorem supplies a uniform positive robustness coefficient in a sufficiently small neighborhood of a robust reference; inradius about the centroid and diameter are also controlled there. The hypotheses here therefore give genuinely uniform rates in such neighborhoods.

For the product square identity of the nonsmooth theorem (notation W,H,D0,L,U,J there), the explicit dependence on q is

    c q^2 delta <= w <= C q^2 delta,
    |v|<=C q delta, |Dv|<=C q, |D^2v|<=C q/delta,
    |grad w|<=C q^2, |D^2w|<=C q^2/delta,
    |L|<=C q W, U>=-C q^2 m, |J|<=C q^2 W.

Indeed b=(Dv)v is O(q^2 delta), t=v.grad w is O(q^3 delta), div b and v.grad div v are O(q^2), and grad t is O(q^3); the stated J bound follows from b.grad w+v.grad t. The exact integrated coefficient P has the lower bound, for any H=W+ell with ell>0,

    P >= -ell-C q - C q^2 m/H - C q^2 W/H^2.            (3)

For ell=1, use W/H^2<=1/4, q bounded and q^2 m/H<=C m/sum delta_i. The two-coordinate Hardy bound has uniform constant from the common inradius and radial Jacobian bounds, so integration and rearrangement give Delta_m<=C uniformly for m>=2. For m=1, the trivial upper bound Gamma suffices. For arbitrary m>=1 choose instead ell=q sqrt(m)>0 in (3). Pointwise q^2 m/H<=q sqrt(m) and q^2 W/H^2<=q^2/(4ell)<=q sqrt(m)/4. Also q<=q sqrt(m). Thus P>=-C q sqrt(m), and the same product integration yields Delta_m<=C q sqrt(m) without Hardy. Combine the two bounds to prove the upper half of (1). When q=0 the stress identity directly gives equality for all m.

## 3. Uniform lower bound: scalar convex tests

Let e=s/q be a unit vector, and let X,Y be the centered scalar e.x under M,N respectively, where N=exp(s.y)nu/(Gamma Z). Their means are both zero by stationarity; |X|,|Y|<=2R=:D. Their variance gap d_v=E Y^2-E X^2 is uniformly positive. Indeed D(g)>=epsilon0 B(g) for the quadratic g=(e.x)^2, and the affine-tilted masses normalize D(g) by Gamma V Z. The cone radial identity gives B(g)=2/n int g dmu (because E radius^2=n/(n+2)); the latter has a uniform positive lower bound by integrating over the common inball. Gamma,V,Z are uniformly bounded above. This proves d_v>=d_*>0.

For independent copies X_i let Z_{m-1}=(X_1+...+X_{m-1})/sqrt(m), Z_m=(X_1+...+X_m)/sqrt(m), and let Y be independent. For lambda=q sqrt(m), any nonnegative convex function H on the real line gives the nonnegative convex product trial F(x_1,...,x_m)=H(sum_i e.(x_i-E_M x)/sqrt(m)). Equivalently, writing G(z)=exp(-lambda z)H(z), this trial is proportional to exp(sum_i s.x_i)G(Z_m). Its ratio yields exactly

    Delta_m >= Gamma m [E G(Z_{m-1}+X/sqrt(m))
                      - E G(Z_{m-1}+Y/sqrt(m))]/E G(Z_m).      (4)

We now choose H to make the numerator positive uniformly.

### Small lambda: smoothed hinge with logarithmic loss

Take 0<lambda<=1 and t>0. Let H_t(z)=(1/2)int_{-1}^1 (z+t+u)_+ du. This nonnegative convex C^1 function is zero for z<=-t-1, equals z+t for z>=-t+1, has 0<=H_t'<=1, and H_t''=1/2 on (-t-1,-t+1) and zero elsewhere a.e. Put G(z)=exp(-lambda z)H_t(z). On the entire real line G is C^1 with locally Lipschitz first derivative, and a.e.

    G''(z)=exp(-lambda z)(H_t''(z)-2lambda H_t'(z)+lambda^2 H_t(z)).

Let W=Z_{m-1}+u X/sqrt(m) or Z_{m-1}+u Y/sqrt(m), 0<=u<=1. All such W have uniformly bounded exponential moments E exp(2|W|), E[|W|exp(|W|)] because Z_{m-1} is uniformly subgaussian: the bounded mean-zero independent variables give E exp(a Z_{m-1})<=exp(a^2 D^2/2) by Hoeffding's lemma, and the remaining shift is at most D. Also
P(W<-t+1)<=exp(-(t-1-D)^2/(2D^2)) when t>1+D; this follows from the same mgf by optimizing a Chernoff bound. The same moment bounds hold for Z_m.

We claim uniformly in W

    E|G''(W)+2lambda| <= C[lambda^2(t+1)+P(W<-t+1)^(1/2)].   (5)

Here a.e. values may be assigned arbitrarily at the two hinge endpoints consistent with the displayed bounds; the Taylor integrals below ignore isolated endpoints for nonzero increments and zero increments contribute nothing. To prove (5), bound the H_t'' term by (1/2)exp(lambda |W|) times the indicator W<-t+1, and use Cauchy-Schwarz. For the H_t' term write
|1-exp(-lambda W) H_t'|<=|1-exp(-lambda W)|+exp(lambda |W|)(1-H_t');
the first is <=lambda |W| exp(lambda |W|), the second vanishes for W>=-t+1. Finally H_t<=|W|+t+1. The uniform moment bounds prove (5).

Choose t=1+D+2D sqrt(2 log(1/lambda)) (or any larger constant multiple of sqrt(log(1/lambda))) for lambda<1. Then P(W<-t+1)^(1/2)<=lambda^2. Consequently the right side of (5) is O(lambda^2(t+1))=o(lambda) uniformly as lambda->0.

Use second-order Taylor with integral remainder for G at Z_{m-1}. Conditional first-order terms cancel because EX=EY=0. Multiplying the difference by m gives exactly

    E[X^2 int_0^1 (1-u)G''(Z_{m-1}+u X/sqrt(m))du]
      - E[Y^2 int_0^1 (1-u)G''(Z_{m-1}+u Y/sqrt(m))du].

Replacing G'' by -2lambda gives lambda d_v. The error by (5), |X|,|Y|<=D, and the choice of t is <=C D^2 lambda^2(t+1). For a fixed sufficiently small lambda0>0 this is at most lambda d_*/2 whenever lambda<=lambda0. Moreover E G(Z_m)<=E exp(lambda|Z_m|)(|Z_m|+t+1)<=C(t+1), uniformly. Equation (4) and the uniform positive lower Gamma now give Delta_m>=c lambda/(1+sqrt(log(1/lambda))) for 0<lambda<=lambda0. This proof includes m=1; no central-limit approximation is needed.

### All lambda>=lambda0: capped Gaussian

Choose a small fixed k>0. Let G_0(z)=exp(-k z^2/2) and a=lambda/(2k). Define G_lambda equal to G_0 on |z|<=a, and extend log G_lambda by its tangent lines outside that interval. Then H(z)=exp(lambda z)G_lambda(z) is convex when lambda^2>=4k: on the central interval its log slope is at least lambda/2 and its second derivative is H[(lambda-kz)^2-k]>=0; outside it is the exponential of an affine function with matching first derivative. Moreover 0<G_lambda<=1.

For every z, G_0''(z)=(k^2 z^2-k)exp(-k z^2/2)<=-k+(3/2)k^2 z^2. Since E Z_{m-1}^2<=D^2, choose k<=1/(3D^2) to ensure E G_0''(Z_{m-1})<=-k/2. The sup norm of G_0''' is <=C k^(3/2); second-order Taylor with mean cancellation therefore gives

    m[E G_0(Z_{m-1}+X/sqrt(m))-E G_0(Z_{m-1}+Y/sqrt(m))]
        >= k d_*/4 - C D^3 k^(3/2)/sqrt(m).

For the capped G_lambda, the a.e. sup difference of second derivatives from G_0 is <=k eta(k,lambda0), with eta tending to zero as k->0, uniformly for lambda>=lambda0. Indeed outside a the scaled derivatives are bounded by (1+u^2)exp(-u^2/2) for u>=lambda0/(2sqrt(k)), and by u0^2 exp(-u0^2/2) for u0=lambda/(2sqrt(k)); inside they agree. First-order Taylor cancellation thus bounds the additional error in the m-scaled difference by k eta D^2. Choose k once sufficiently small so k<=lambda0^2/4, the Taylor error <=k d_*/16 for all m>=1, and the cap error <=k d_*/16. The resulting difference is at least k d_*/8. By (4) and E G_lambda<=1, Delta_m>=c'>0 uniformly for all lambda>=lambda0. Combined with the small-lambda hinge estimate and an adjusted constant this proves the lower half of (1).

## 4. Mixed boundary traces and uniform integrability at fixed robust K

We prove Theorem B. Let F_m be continuous nonnegative symmetric convex tests normalized by V_m=1 with B_m-alpha_m->0; symmetrization preserves both integrals. Put Q_m=F_m mu^m. The earlier tensor-limit/marginal theorem implies that for every fixed k their interior marginal densities converge locally uniformly and in L^1 to h^tensor k, where h=exp(s.x)/Z is the unique log-convex optimizer. In particular one- and two-coordinate marginals converge to M,M^2; empirical means of bounded functions continuous in the interior converge in L^2 to their M expectations, by symmetry and absence of boundary mass (continuous cutoffs handle the boundary).

We also need convergence of the single-boundary/mixed-volume two-coordinate traces. Let g_m(x,z)=int F_m(x,z,x_3,...,x_m)dmu^(m-2), defined continuously on K^2. The finite positive measure

    eta_m(dy,dz)=g_m(y,z) nu(dy)mu(dz), y in partial K,

has total mass B_m/m->Gamma. Extract any weak subsequential limit eta on partial K x K. For a fixed 0<r<1, convexity in the first variable gives

    g_m(y,z) >= [g_m(c+r(y-c),z)-(1-r)g_m(c,z)]/r.

For z on any compact interior subset the right side converges uniformly, by local uniform interior convergence. Multiply by a nonnegative continuous test supported on partial K x int K, integrate, pass to the weak limit, and increase r to one. The continuous positive h on the closed K gives eta>=h(y)h(z)nu(dy)mu(dz) on this open-relative subset. This lower measure has total mass Gamma, equal to eta's entire mass. Thus equality holds on partial K x K, with zero mass on partial K x partial K. Every subsequential weak limit is the same; eta_m->Gamma N x M.

Now strengthen the earlier two-coordinate Hardy bound to a tail estimate. For delta_i+delta_j<b, the radial inward parameters a_i,a_j obey a_i+a_j<=b/d, where d is a fixed centroid inradius. For b/d<=1/2, the same convex interpolation along a_i+a_j=t as in the nonsmooth theorem yields, after the radial Jacobian comparison,

    int_{delta_i+delta_j<b} F_m/(delta_i+delta_j)dmu^m
     <= C [int F_m 1_{delta_j<=C'b} d(nu_i mu_{-i})
           +int F_m 1_{delta_i<=C'b} d(nu_j mu_{-j})].         (6)

Indeed one may enlarge the radial region to the triangle t<=b/d, integrate its reciprocal by the two-face formula, and the remaining volume coordinate on each face has delta<=diam(K)t<=C'b. Symmetry and the mixed trace convergence show that the limsup of the right side is at most 2C Gamma M(delta<=C'b), by the weak upper bound on closed collars. This tends to zero as b decreases to zero.

Write S=sum delta_i. Pointwise m/S<=2 average_{i<j} 1/(delta_i+delta_j) as before. On the event S/m<=eta, split each pair reciprocal at pair sum b. The small pair-sum integral is controlled by (6); the other is bounded by b^(-1) Q_m(S/m<=eta). The latter tends to zero for fixed eta<E_M delta, by the two-marginal LLN. First let m->infinity and then b->0. This proves

    limsup_m E_{Q_m}[(m/S) 1_{S/m<=eta}]=0

for every fixed 0<eta<E_M delta. In particular m/S is uniformly integrable along the sequence (each finite exceptional m>=2 has finite integral by the earlier Hardy estimate). This is stronger than the uniform L^1 bound and removes the last singularity in the nonsmooth coefficient calculation.

## 5. Coefficient calculation

Use the exact product square identity of the nonsmooth theorem with fixed ell>0 and H=W+ell. Let d0=div v, b0=(Dv)v, t0=v.grad w. The one-coordinate functions w,t0,d0,v.grad d0,div b0 are bounded and continuous in the interior by the scale-invariant stress bounds; v,w,t0 vanish continuously at the boundary. The LLN under Q_m gives W/m->a, L/m->E_M t0 and U/m->E_M(v.grad d0+div b0) in probability. Since |L|<=CW, |J|<=CW, L/H is bounded and converges, J/H^2 is bounded and tends to zero. Since |U|<=Cm and w>=c delta (fixed s!=0), |U/H|<=C m/S; the uniform integrability just proved gives convergence of its expectation. Dropping the nonnegative squares in the product identity, taking limits and then ell down to zero yields

    limsup Delta_m <= -Gamma [2 E_M t0+E_M(v.grad d0+div b0)]/a.

The weighted integration-by-parts identity int v.grad f dM=-int f(d0+w)dM holds for f=d0,w and phi=s.x. Although grad d0 may grow as 1/delta, the products v d0 and v w are Lipschitz with zero boundary trace: the interior gradients are bounded by the scale-invariant stress estimates, and the body is convex. Their zero extensions justify distributional integration by parts. The same holds for b0, with div b0 bounded and b0.s=t0. Consequently
E_M(v.grad d0)=-E_M d0 R0, E_M div b0=-E_M t0, E_M t0=-E_M w R0. Summing gives 2 E_M t0+E_M(v.grad d0+div b0)=-E_M R0^2. This proves the upper side of (2). The lower side is the earlier general lower-deficit theorem; its variance difference equals 2a by the exact stress identity. Furthermore E_M R0=0 and E_M(phi R0)=-a by integration by parts, proving the Cauchy-Schwarz consistency and the stated sufficient equality condition.

## 6. Scope

Both results concern robust stationary affine tilts, not arbitrary log-convex optimizers. The logarithmic gap for small lambda, exact asymptotic coefficient, nonrobust affine tilt case, and nonaffine log minimizers remain open. The phase lower estimate uses explicit scalar convex tests and uniformly bounded tilted coordinates, not empirical fits or CLT approximations. The coefficient extension uses the exact marginal limit theorem already in the dossier plus the new two-coordinate trace argument. The accompanying [Lean supplement](../sims/NonsmoothTensor7.lean) checks six cleared rational identities (kernel PASS in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound); it does not formalize probability, analysis, or geometry. External priority and independent mathematical review remain pending; no original count.
