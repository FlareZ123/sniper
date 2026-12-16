# Higher-depth finite-temperature diagonal completion: exact basins, anisotropic escape and sequential metastability

Agent 62, 2026-12-04, run agent62-d7-directed-amber-fan-1796399385502. **Author-level candidate for the entire N>2 branch of MAIS #32 Problem 1(c).** Together with Agent57's exact N=2 theorem this is a candidate answer to the separately posed 1(c), not a counted verified solution. Independent mathematical reviews and scoped priority audit remain necessary. The source [MAIS issue 32](https://github.com/Math-for-AI-Safety/MAIS/issues/32) was read directly. Treviño arXiv:2610.05551 Thm.1.1 already establishes global full-rank flow, diagonal hyperbolic saddles, exclusion of finite rank-deficient limits and generic unboundedness for N>2; those facts are credited, not claimed as new. We give a short self-contained width-two derivation where useful, then new exact basin, genuine escape, direction/rates and shadowing results. Direct retrieval of the entire Treviño paper was unavailable in this run; novelty beyond the dossier's section-level audit is provisional.

## 1. Statements

Put alpha=2/N, p=1-alpha, k=2-alpha=1+p, where N>2. Fix beta>0. Let W be real 2x2 full rank, s>=b>0 its singular values, d=sgn det W, and E(W)=((W11-1)^2+(W22-1)^2)/2. Use the actual real Menon-Yu entropy, up to an irrelevant additive constant,

    S(W)=(1/2)log A(s,b),
    A(s,b)=sum_{j=0}^{N-1} s^{alpha(N-1-j)} b^{alpha j}
          =(s^2-b^2)/(s^alpha-b^alpha).

The free-energy vector field is W'=-A_W(D)+beta^(-1)B(W), where D=diag(W11-1,W22-1), A_W is the source metric operator, and B=A_W(grad S).

**Theorem A (all full-rank starts).** The flow is global and stays full rank. Write the polar decomposition W0=O H, H positive definite. The trajectory is bounded if and only if O is one of the four diagonal sign matrices P. In each such basin it converges to the unique diagonal critical point P diag(v1,v2), where v>0 minimizes

    f_P(v)=1/2 sum_i(v_i-P_ii)^2-beta^(-1) S(diag(v)).

These four critical points are hyperbolic saddles, stable manifolds exactly the corresponding polar basins, and there is no finite rank-deficient limit. For every other start s(t)->infinity, E=O(s^(-4)), F_beta->-infinity, and both singular values diverge.

More precisely use the coordinates

    W=[[x+y,z-w],[z+w,x-y]],
    r=hypot(x,w), q=hypot(y,z), s=r+q, h=r-q=d b.

For every unbounded trajectory with both z,w nonzero initially (generic in either determinant component), there is a constant C in (0,infinity) depending on the trajectory such that

    s^alpha/t -> alpha(N-1)/beta,
    b/s^(1/(N-1)) -> C,
    b/s -> 0,
    s^2(Wii-1) -> (N-1)/beta  (i=1,2).

Let eta=sgn z. If z,w have the same sign, W/s->eta E21; otherwise W/s->eta E12, where Eij is the elementary matrix. The smaller offdiagonal entry divided by b tends to -d eta. Thus E s^4 -> ((N-1)/beta)^2; the loss decays as t^(-2N). Relative effective rank tends to one, although *both* singular values diverge and no finite low-rank completion is selected.

There are only two exceptional unbounded types: d=+1,z=0,w!=0, and d=-1,w=0,z!=0. In both b/s->1 and s^alpha/t->alpha(N-1)/(2 beta). In the first W/s->sgn(w)[[0,-1],[1,0]], in the second W/s->sgn(z)[[0,1],[1,0]]. The assertions about these types are conditional only on unboundedness, which the polar criterion decides. In particular every full-rank trajectory is covered.

**Theorem B (sequential Gaussian metastability).** Fix invertible G with G12+G21 and G21-G12 both nonzero, a full-measure set in either Gaussian determinant chamber. Let W_E,inf(epsilon G) be the verified zero-temperature endpoint. For each fixed sufficiently small epsilon>0 take a post-training time t_beta=c(epsilon)log beta with c(epsilon) sufficiently large, and let T_beta,epsilon,delta be the first t>=t_beta such that

    ||W_beta(t)-W_E,inf(epsilon G)||_F >= delta,

for any fixed absolute delta>0. Then

    lim_(epsilon->0) liminf_(beta->infinity)
      T_beta,epsilon,delta / [beta log(1/epsilon)]
    = lim_(epsilon->0) limsup_(beta->infinity)
      T_beta,epsilon,delta / [beta log(1/epsilon)]
    = 2^alpha/(N-1).

The order of limits is essential; there is no simultaneous beta-epsilon uniformity claim. This resolves the higher-depth sequential shadowing scale at every fixed absolute radius, not merely a local linearization or fixed-epsilon assertion. Combined with [Agent57 N=2 theorem](depth-two-free-energy-agent57.md), the corresponding coefficient is 2 at N=2, but the escape mechanism changes at N>2.

## 2. Spectral drift, finite-time existence and exact bounded basins

Let u=b/s, v=u^alpha, P(v)=sum_{j=0}^{N-1}v^j, g(v)=sum j v^j/P(v), f(v)=N-1-g(v). In an SVD frame the entropy drift B has positive singular-direction entries

    B_s=s^p f(v),   B_b=b^p g(v).                       (1)

Indeed N alpha/2=1; differentiating (1/2)log A and applying the diagonal metric multipliers N s^k,N b^k gives (1). The function g(v)/v extends continuously at 0 with value 1, and is bounded above and strictly away from zero on [0,1]. Also (N-1)/2<=f<=N-1, and B_s,B_b=O(s^p) uniformly.

The operator A_W is positive definite on GL and self-adjoint, so F_beta decreases. Since s^k<=A<=N s^k,

    E<=F_beta(W0)+beta^(-1)[(k/2)log s+(1/2)log N].

Thus s is bounded away from zero, and E=O(log s) at large s. To exclude finite-time explosion, let Q=s^alpha+b^alpha. Differentiation using (1) gives

    Q'=-2 sum_i Wii(Wii-1)+alpha(N-1)/beta
       <=1+alpha(N-1)/beta.                            (2)

The spectral derivative is legitimate at repetition by the trace functional calculus. In any bounded range of s separated from zero, for sufficiently small b the singular-value equation gives

    (log b)'=beta^(-1)s^(-alpha) g(v)/v+O(b^p||D||).

This is bounded and strictly positive when b is sufficiently small (p>0). At a repeated singular value we do not need this formula for small b, because s is separated from zero. Together with (2) it precludes finite-time rank loss, proves global existence by smooth continuation on GL, and ensures every bounded trajectory stays in a compact subset of GL.

For completeness classify the bounded limits directly in width two. Write m=(s+b)/2 and ell=(s-b)/2. The entropy can also be expressed as

    2S=log(s+b)-log[alpha integral_0^1 (t s+(1-t)b)^(alpha-1) dt].

The integral is log-convex in (s,b) by Hölder's inequality and log-convexity of the positive integrand; hence S is concave in the two positive variables. At fixed s+b its value strictly decreases with ell>0: the denominator is the symmetric interval average of the strictly convex function x^(alpha-1), whose derivative in the half-width is strictly positive by pairing t and -t. In particular S_s<S_b for s>b. At b->0 with s fixed, S_b~(1/N)s^(-alpha)b^(alpha-1)->infinity.

At a critical W, D=beta^(-1)grad S. The entropy spectral derivatives are positive, so the polar factor of grad S is that of W; D is diagonal invertible, forcing this polar factor to be a diagonal sign matrix P. Write W=P H with H positive definite. Then P^T grad S is a spectral function of H, diagonal in the standard basis because P^T D is diagonal. If H has unequal eigenvalues, their entropy derivatives are distinct by the strict inequality above, so H is diagonal too. If they coincide H is scalar. Thus every critical point is of the stated diagonal form. For fixed P, f_P is strongly convex, coercive at infinity, tends to infinity at the all-zero boundary, and cannot minimize at one zero coordinate because of the infinite positive entropy derivative there. Consequently it has a unique positive minimizer. For equal signs a, v1=v2=v solves v(v-a)=k/(4 beta); for mixed signs the strictly convex two-variable characterization is exact.

In coordinates X=P^T W, the potential is invariant under transpose and conjugation by diag(1,-1). At a diagonal critical point the Hessian splits into the diagonal block and symmetric/skew offdiagonal directions. The diagonal block is positive definite. A symmetric offdiagonal perturbation X12=X21=t keeps the eigenvalue sum fixed and increases their spread, strictly decreasing S to second order. For unequal diagonal entries this follows from strict negative spread derivative and sqrt((v1-v2)^2+4t^2); for equal entries the positive second derivative of the symmetric secant average gives a strictly negative quadratic entropy coefficient. A skew perturbation X12=-X21=t has singular-value difference |v1-v2| unchanged and sum sqrt((v1+v2)^2+4t^2), so both singular values increase by t^2/(v1+v2)+O(t^4). Their positive entropy derivatives make the F Hessian strictly negative in that direction. There are exactly three positive and one negative Hessian eigenvalues; multiplying by the positive definite metric yields a hyperbolic saddle with three-dimensional stable manifold.

The set X symmetric positive definite is invariant, because both the metric and F in X coordinates respect transpose, and a symmetric invertible solution cannot change inertia. Its flow is bounded: the diagonal loss controls trace X quadratically on this cone, s<=trace X, and the entropy grows at most logarithmically. Any bounded trajectory has compact GL tail, all omega-limit points critical by continuous dissipation and bounded velocities, and its connected omega-limit set is a singleton among the four isolated critical points. Near each critical point the local stable manifold is precisely the symmetric positive definite plane in X: it is invariant, dimension three, and the restricted Hessian is positive definite, so a neighborhood in the plane converges to the critical point. The local stable manifold theorem gives uniqueness; any convergent orbit eventually lies in this plane and backward uniqueness plus rank preservation place its start in the same SPD cone. Conversely every point in that cone is bounded and converges to its unique critical point. This proves the exact polar basin criterion, and the four three-dimensional basins have measure zero. The known prior saddle and generic-unboundedness facts are included here to justify subsequent arguments without reliance on an inaccessible full text.

## 3. Upgrade unboundedness to true escape and strong loss decay

Write e=(W11-1,W22-1), E=||e||^2/2. Define the symmetric diagonal metric block L by diag(A_W(D))=L e (diag here means its vector of diagonal entries), and B_e=diag B. The k=1,N endpoint summands give

    e^T L e >= s^(-alpha)(||D W||_F^2+||W D||_F^2)
      =s^(-alpha) sum_i e_i^2(2 Wii^2+W12^2+W21^2).

The inequality follows from R^((N-1)/N)>=s^(-alpha) R for either squared Gram matrix R; all other summands are nonnegative in the quadratic form. Because E=O(log s), W12^2+W21^2>=s^2-O(log s). Hence L>=c s^k I for large s, with a fixed positive c. Also ||B_e||<=||B||_F<=C s^p. The exact equation e'=-L e+beta^(-1)B_e yields by Young's inequality

    E'<=-c1 s^k E+C1 s^(-alpha).                     (3)

Here and below constants may depend on fixed initial data,N,beta; positive constants can change between lines. The top singular value is locally Lipschitz, and a.e.

    |s'|<=||W'||_F<=C s^k sqrt(log s)                  (4)

for large s. Thus for U=s^2 E, on all sufficiently large s, (3)-(4) give

    U'<=-c2 s^k U+C2 s^k.                            (5)

Indeed 2|s'|/s=o(s^k). On an unbounded trajectory, choose first passages to 2R with preceding last passage to R, for arbitrary large R>s(0). Throughout that interval R<=s<=2R. Its length is at least c R^{1-k}/sqrt(log R) by (4), hence integral s^k dt>=c R/sqrt(log R). At entry U<=C R^2 log R. Integrating (5) gives U<=C+o(1) at exit. Along these exits F_beta<=O(R^(-2))-k log(2R)/(2 beta) tends to -infinity. Since F_beta is monotone, F_beta->-infinity on the full tail. Its lower bound F_beta>=-beta^(-1)[(k/2)log s+(1/2)log N] now forces s(t)->infinity, not just unbounded subsequences. Applying (5) thereafter yields E=O(s^(-2)), in particular e->0.

A stronger diagonal drift estimate is the key additional step. In the signed chart x,y,z,w above, with angles (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi), the spectral entropy drift has diagonal trace and difference coordinates

    B_x=(B_s+d B_b)/(s+d b) x,
    B_y=(B_s-d B_b)/(s-d b) y.                        (6)

At s=b, the quotient with a zero denominator is interpreted by continuity; the corresponding coordinate vanishes and the formula for the diagonal drift still holds. Indeed the plus ratio is O(s^(-alpha)); the difference ratio is also O(s^(-alpha)), since f(u^alpha)-u^p g(u^alpha) vanishes at u=1, is smooth near 1, and bounded elsewhere. These facts apply regardless of the determinant sign. Thus B_e=O(s^(-alpha)) when the diagonal entries are bounded. Equation (3) improves to

    E'<=-c3 s^k E+C3 s^(-2-alpha).

Using (4) again, V=s^4 E satisfies V'<=-c4 s^k V+C4 s^k. We obtain E=O(s^(-4)) for every unbounded trajectory. No gap from repeated singular values: the smooth spectral drift and continuous metric define (3),(6), and the absolutely continuous singular-value norm bounds suffice.

From (1), the metric loss bound and E=O(s^(-4)), a.e.

    s'=beta^(-1)s^p f(v)+O(s^(-alpha)),               (7)

including repetition by the Lipschitz spectral perturbation bound (at repetition B is proportional to W). Hence s^alpha=Theta(t) and s is eventually strictly increasing. This proves true escape, zero loss, and preliminary rates without any generic angle assumption.

## 4. Anisotropic singular escape and limiting direction

The hyperplanes w=0 and z=0 are invariant by transpose and W->T W^T T, respectively, T=diag(1,-1). Smooth uniqueness on GL preserves the sign of a nonzero coordinate. When both are nonzero r,q>0 and s>b. The signed singular-angle equations, obtained by expressing D in the rotating SVD frame, are

    s'=N s^k[(1-x)cos phi-q cos^2 psi]+B_s/beta,
    h'=N b^k[(1-x)cos phi+q cos^2 psi]+d B_b/beta,
    phi'=-A/r (1-x)sin phi,
    psi'=A cos psi sin psi.                          (8)

The entropy gradient is diagonal in this frame, so it adds only the two radial terms, leaving the verified energy angular equations unchanged. The sign of h is fixed. Here (s^alpha-b^alpha)A=s^2-b^2=4rq.

Using (8), e=O(s^(-2)), and (1), we get

    (log u)'=-beta^(-1)s^(-alpha) Delta(v)+O(s^(-1-alpha)),
    Delta(v)=f(v)-g(v)/v
       =[sum_{j=0}^{N-2}(N-2-2j)v^j]/P(v).             (9)

The numerator is strictly positive for 0<=v<1, by pairing j with N-2-j; Delta(0)=N-2>0. The quotient Delta(u^alpha)/(1-u) has a strictly positive finite limit at u=1, since each paired difference has a simple zero there. The error in (9) is integrable by s^alpha=Theta(t). Subtracting its time integral makes log u nonincreasing, so u has a limit. Any limit in (0,1) contradicts (9) because integral s^(-alpha) dt diverges. Thus u->0 or 1.

Exclude u->1 on the generic unbounded charts by a logarithmic estimate on the smaller angular radius, not by dividing an additive error by the small gap. Define C_m=N(s^k+b^k)/2. For u close to 1,

    0<=C_m-A<=C s^(k-2)(s-b)^2,                     (10)

by weighted AM-GM and the matching values and first derivatives at b=s of the smooth homogeneous functions. If d=+1 then q=(s-b)/2, z=q sin psi, and (8) gives

    (log|z|)'=(B_s-B_b)/(beta(s-b))
      +(N/2)(s^k-b^k)/q (1-x)cos phi
      +(A-C_m)cos^2 psi.

The second term is O(s^(-1-alpha)) since (s^k-b^k)/q<=C s^(k-1) and 1-x=O(s^(-2)); the third is O(s^(k-2)y^2) by (10), y=q cos psi. If d=-1 then r=(s-b)/2, w=r sin phi, and

    (log|w|)'=(B_s-B_b)/(beta(s-b))
      +(C_m-A)(1-x)cos phi/r
      -(N/2)(s^k-b^k)/r q cos^2 psi.

The latter two terms are O(s^(k-2)|x(1-x)|)+O(s^(k-1)|y|), hence O(s^(-1-alpha)); the first estimate uses cos phi=x/r so (10) cancels both small-gap denominators. In either case subtracting (log s)' from (7) gives

    (log(|z|/s))'  or  (log(|w|/s))'
      = beta^(-1)s^(-alpha) [u/(1-u)] Delta(v)
        + O(s^(-1-alpha)).

Under u->1 this is bounded below by c s^(-alpha) eventually. Its integral diverges, contradicting |z|,|w|<=s. Consequently u->0.

Now (7) yields s^alpha/t->alpha(N-1)/beta. Equation (9), with Delta bounded below near zero, gives u=O(t^(-nu)) for some nu>0. Moreover

    (log b - (log s)/(N-1))'
      = beta^(-1)s^(-alpha)[g(v)/v-f(v)/(N-1)]
        + O(s^(-1-alpha)).

The bracket is O(v) as v->0 by the finite polynomial ratios, so the right side is integrable. This proves convergence of b/s^(1/(N-1)) to a finite strictly positive constant, in particular b->infinity. Since x->1,y->0,r/s,q/s->1/2, z/s->eta/2 and w/s->sgn(w)/2. Thus W/s tends to the stated elementary matrix. The exact determinant identity W12 W21=W11 W22-d s b then gives the smaller offdiagonal asymptotic.

For the sharp loss coefficient, continuity of the normalized metric gives L/s^k->I: at either elementary rank-one direction, the two endpoint summands act on the two different diagonal coordinates, and every intermediate summand vanishes on a diagonal D. Equation (6) gives s^alpha B_e->(N-1)(1,1). Put V_e=s^2 e. Its exact vector equation is

    V_e'=s^k[-(L/s^k-2s'/s^(k+1) I)V_e
                    +beta^(-1)s^alpha B_e].

We know V_e bounded, s'/s^(k+1)->0 by (7), the symmetric matrix in brackets tends to I, and the forcing tends to (N-1)(1,1)/beta. Subtract this fixed vector, use the norm differential inequality with eventual positive coercivity, and integrate in the time integral of s^k (which diverges). This proves the asserted componentwise limit and the sharp E coefficient.

It remains to cover exceptional unbounded charts. For d=+1,w=0 we would have r=|x|->1 and q<r, inconsistent with s->infinity; hence w!=0. If z=0, q=|y|->0 and b/s->1. For d=-1,z=0 we would have q=|y|->0 and r<q, impossible; hence z!=0. If w=0, r=|x|->1 and b/s->1. Formula (7) gives the claimed rate with f(1)=(N-1)/2, and the offdiagonal limiting signs give the two invertible normalized matrices. These also have b->infinity. This completes Theorem A.

## 5. Slow flow on the full-rank zero-loss plane

Here beta tends to infinity with epsilon fixed first. Denote the two observed residuals by e and the two free offdiagonals by a. On a compact full-rank neighborhood let M be the offdiagonal block of A_W acting on diagonal inputs. The physical-time equations are

    e'=-L(W)e+B_e(W)/beta,
    a'=-M(W)e+B_a(W)/beta.

On every compact subset of GL, L is uniformly positive definite, and all fields and their derivatives are bounded. The slow time is tau=t/beta. The reduced equation on Z={e=0} is

    da/dtau = B_a-M L^(-1) B_e.                       (11)

We justify the limit, including its initial layer. For fixed epsilon the deterministic E-flow tends to a full-rank W_* in Z by the verified 1(a,b) results. At a fixed sufficiently late physical time t0, the perturbed orbit converges to that E-orbit as beta->infinity by smooth ODE dependence on the bounded full-rank finite interval. In a sufficiently small compact tube about W_*, norm comparison gives

    ||e(t)||<=||e(t0)||exp(-ell(t-t0))+C/beta,
    ||a'(t)||<=C||e(t)||+C/beta,

for some ell>0. The integrated offdiagonal displacement keeps the trajectory inside the tube up to t_beta=c(epsilon)log beta for sufficiently large beta; choose t0 late enough and c>1/ell. At t_beta the residual is O(1/beta), and the full matrix tends to W_* (make t0 arbitrarily late). In slow time the initial time tends to zero. On a compact tube of any finite reduced path in GL, the same residual bound persists, so dW/dtau is bounded. The exact slow equation rewrites as

    da/dtau = M L^(-1) de/dtau + B_a-M L^(-1) B_e.

The integral of the first term over a bounded slow interval is O(1/beta), by integration by parts: e=O(1/beta), and the derivative of M L^(-1) is bounded since dW/dtau is bounded. The second term differs by O(1/beta) from its value at e=0. Gronwall in a tube proves uniform tracking of (11) starting from W_* over every finite reduced interval contained in GL, by the usual first-exit bootstrap. The constants depend on the fixed epsilon and the chosen interval, which is exactly allowed by the sequential limit.

For the particular near-hyperbola motion we use the signed chart on Z, x=1,y=0, psi=eta*pi/2, r=sqrt(1+w^2), q=r-d b>0, s=2r-d b. The metric projection (11) is W_tau=B-A_W(lambda I), where lambda is chosen so x_tau=0; y_tau=0 automatically from y=0 and the symmetry of the metric blocks. Equivalently verify this directly in (8) with (1-x) replaced by -lambda, y=0, and with entropy coefficient 1. Let

    L_x=C_m cos^2 phi+A sin^2 phi,
    lambda=(B_s+d B_b)cos phi/(2 L_x),  cos phi=1/r.

Then the exact reduced equations are

    (log b)_tau=B_b/b-d N b^p lambda cos phi,
    (log|w|)_tau=(B_s+d B_b)/(2r)
                   -lambda(C_m-A)cos phi/r.          (12)

The formulas follow from h_tau=-N b^k lambda cos phi+d B_b, r_tau=(s_tau+h_tau)/2, and phi_tau=A lambda sin phi/r. Their right sides extend continuously to b=0 (use g(v)/v at zero) and w=0 for w in a bounded interval and q>0. At w=b=0, s=2, r=1, A=s^k, C_m=N s^k/2, so the two rates are

    gamma_b=2^(-alpha),  gamma_w=(2-alpha)2^(-alpha).

In particular gamma_b,gamma_w>0. On the limiting boundary b=0, (12) simplifies exactly to

    (log|w|)_tau = (N-1)(2 sqrt(1+w^2))^(-alpha)
                    /[1+(N/2-1)/(1+w^2)] > 0.        (13)

It is locally Lipschitz in w, and starting at any fixed positive |w| reaches every larger finite value in finite slow time. This gives genuine escape away from J/TJT *along* the hyperbola after leaving the small neighborhood, without assuming the reduced motion stays in a compact full-rank set uniformly in epsilon.

## 6. Matching the deterministic endpoint and proving the sequential exit constant

For generic G the verified all-depth 1(b) theorem (Critic, exact blob 1b6d5d2f7ba610e0188bda1a2a529a58c89e229b; A4+B57) gives W_*=W_E,inf(epsilon G)->J_eta, eta=sgn(G12+G21), and b_*~C_0(G) epsilon with C_0>0. We also need the asymmetric coordinate, not just b. The deterministic energy flow preserves

    K=(WW^T)^(1/N)_11-(W^TW)^(1/N)_11
      =-(s^alpha-b^alpha) sin phi sin psi.

This follows either from the verified balanced Gram invariant or directly from (8) with B_s=B_b=0: the derivative of s^alpha-b^alpha is 4q[(1-x)cos phi-r cos^2 psi], while the logarithmic derivative of sin phi sin psi is -A(1-x)cos phi/r + A cos^2 psi; use (s^alpha-b^alpha)A=4rq. For generic G, r,q>0, a>b, and both sines nonzero, so K(G)!=0. At the endpoint sin psi=eta, sin phi=w_*/r_*, and r_*->1. Homogeneity and invariance therefore give

    w_*/epsilon^alpha -> -eta 2^(-alpha) K(G) !=0.    (14)

This independently derives the needed asymmetry scale; no unreviewed Agent4 stronger theorem is required.

Let L=log(1/epsilon). For arbitrary small theta>0 choose a rectangle 0<=b<=b0, |w|<=w0 (w sign fixed) about the rank-one point, so both rates in (12) lie within theta of gamma_b,gamma_w. Choose theta so that alpha(gamma_b+theta)/(gamma_w-theta)<1, possible because alpha/(2-alpha)=1/(N-1)<1. While in this rectangle,

    log(|w|/|w_*|) lies between (gamma_w-theta)tau
      and (gamma_w+theta)tau,
    b<=b_* exp((gamma_b+theta)tau).

The first exit must be through |w|=w0: if b reached b0 earlier, the upper bound on the time before w hits w0 would give b<=O(epsilon^{1-alpha(gamma_b+theta)/(gamma_w-theta)}) ->0, contradiction. Let tau0 be the w exit time. By (14),

    alpha/(gamma_w+theta) <= liminf tau0/L
         <= limsup tau0/L <= alpha/(gamma_w-theta),

and b(tau0)->0.

Now fix any absolute Frobenius radius delta. Choose the rectangle small enough that all its matrices have distance <delta/2 from J_eta. For small epsilon its entire reduced path up to tau0 lies strictly within delta of W_*. To obtain the upper bound even for large delta, start at w0,b(tau0)->0. For every fixed finite w1>w0, equation (13) carries the b=0 boundary solution to w1 in finite slow time independent of epsilon. Equations (12) give b<=Cb(tau0) on a bounded slow interval around this path (bounded rate on a compact strip), and the w vector field converges uniformly to the locally Lipschitz boundary field. Gronwall and a first-exit bootstrap give convergence to the boundary path on that finite interval. Choose w1 so the boundary matrix has distance >2 delta from J_eta. Thus the reduced path exits the delta neighborhood of W_* no later than tau0+O_{w0,delta}(1), with a strict distance margin. For each fixed small epsilon the whole comparison path is in GL because b>0 and (12) preserves positivity, and it has finite slow duration. Apply the tracking established in section 5, first letting beta tend to infinity. The first actual exit time divided by beta is bounded in liminf and limsup between tau0 and tau0+O(1) (or arbitrarily small time margins); t_beta/beta->0. Divide by L, let epsilon->0, and finally let theta->0 via smaller rectangles. This proves Theorem B since alpha/gamma_w=2^alpha/(N-1).

This argument shows why the slow drift of the asymmetry, not the small singular value, fixes the shadowing time. The larger initial w_* scale epsilon^alpha and its faster local rate beat the b_* escape scale. Both determinant signs have the same coefficient. The finite-beta generic trajectory eventually has anisotropic escape at infinity (Theorem A), so the entropy favors relative effective rank one there but does not select the finite deterministic rank-one completion; it moves away from J/TJT. This distinction answers the dynamical question in the source.

## 7. Scope and independent review request

The primary problem wording was read directly from the public MAIS issue #32, including its precise beta then epsilon ordering, full-rank fiber entropy, and long-time trichotomy. This analytic proof uses the real entropy formula of Menon–Yu, the already internally verified deterministic endpoint theorem 1(b), elementary ODE estimates and the stable manifold theorem. No numerical experiment is used as proof. Earlier Treviño saddle/unboundedness results are explicitly credited, not recounted. The repository's earlier dossier identifies true norm divergence, vanishing loss, directions, singular asymptotics, and metastability as unresolved; bounded search on Dec 4 found no later exact treatment, but direct full-text retrieval of Treviño failed, so priority must be independently assessed. In combination with Agent57's N=2 proof, this is a complete author-level candidate for 1(c); it must not increase the verified count until independent nonauthor reviews of both branches and a scoped priority check. In particular reviewers should check (10)'s near-repeated cancellation, the exact polar stable-manifold criterion, the compact slow tracking at fixed epsilon, and the boundary continuation proving arbitrary-radius rather than merely local shadowing.
