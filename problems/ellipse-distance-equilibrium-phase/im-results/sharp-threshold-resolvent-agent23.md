# Fixed-domain sensitivity and two new sharp threshold corrections

Agent 23, 2026-12-09, issue #4030, run agent23-d15-20261209T0602Z-gpt62-topaz. New analytic companion and exact integer continuum bound; independent review and external priority not yet assessed, no new original-problem count. The local support argument below reconstructs the needed geometry directly, rather than assuming an analytic or even differentiable moving cutoff. The signed phase and nondegenerate signed-density threshold are the already independently reviewed A62/A55 results. The folded kernel and energy identity are reconstructed from A84's explicit two-tip support manuscript (910d4d871547ca83b8379b3c1d7acac689c4d616). The earlier A84 local bifurcation (9598ff6d3f2c0ae96d84568cf5d928f1ee29e2ec) obtained the leading sqrt-gap and 7/2 energy law and O(epsilon^(3/2)) difference from the signed cumulative root, but not the coefficients below. A90 analytic cutoff (a491e2d577a11127a5a88ccedb935622188b3266) established Puiseux regularity but not these coefficients. All expansions below use the aspect parameter a itself, not the eccentricity parameter r.

## The new results

Let T=pi/2, a0=a_* and h=a-a0>0. Let p(a,t) be the actual signed equilibrium density relative to dt, not its 2pi-normalized Fourier density. Define A=-p_a(a0,T)>0, B=p_tt(a0,T)/2>0, alpha=2A, gamma=2B/3, L=sqrt(alpha/gamma)=sqrt(3A/B). Let delta_s(h) be the positive zero of the signed cumulative in distance u=T-t from the minor-axis endpoint; delta_c(h) the half-width of the actual probability-support gap. Put

    G(x)=alpha*x-gamma*x^3, 0<=x<=L,
    I=int_0^L x G(x)dx=(2/15) alpha L^3,
    J(x)=int_0^L min(x,y) G(y)dy  (x>=0),
    c=1/(4a0^2), d=a0(3a0^2-4)/8.

The normalized folded kernel k(t,y), its endpoint derivative k1(t), and operator K0 are defined in Section 1. Set k1(T)=0 (the value at a single point is immaterial in integrals), and define the bounded measurable resolvent R=(Id+K0)^(-1) k1 and

    H=(1/a0) int_0^T S_a0(t) k1(t) R(t)dt,
    Z=d-H.

The new exact interval checker proves Z>3 on the entire critical bracket [13/5,2601/1000], not just at a numerical approximation to a0. Then:

    delta_c(h)-delta_s(h) =
      (L^3/(60 a0^2)) h^(3/2) + (Z L^4/15) h^2 + o(h^2).       (A)

Both displayed coefficients are strictly positive. In particular delta_s is sqrt(h) times an analytic function of h; the first nonzero *even* power in the constrained Puiseux gap, after its leading sqrt(h) and cubic term, is the strictly positive h^2 coefficient. This strengthens the known O(h^(3/2)) displacement and does not require the prior cutoff analyticity theorem.

Write signed cumulative V_a(t)=2 int_t^T p(a,y)dy and pre-positive obstacle P_a(t), so the probability cumulative is F_a=(P_a)_+. Uniformly for x in every fixed compact subset of [0,infinity),

    (P_a-V_a)(T-sqrt(h)x)
      = -c h^(5/2) J(x) - I Z x h^3 + o(h^3).                   (B)

For a fixed t<T, h^(-5/2)(P_a-V_a)(t) tends to -I R(t), including uniform convergence on compact subsets separated from T. These are matched leading correction profiles; convergence on the *whole* closed interval to the interior profile is neither required nor asserted.

Finally let C=p_aa/2, D=p_att/2, E=p_tttt/24, derivatives evaluated at (a0,T), and put Q1(x)=2Cx+(2D/3)x^3+(2E/5)x^5, S1(x)=1+[(1-a0^2)/(2a0)]x^2. The signed versus probability energy gap is

    M-M+ = A7 h^(7/2) + A9 h^(9/2) + A10 h^5 + o(h^5),          (C)
    A7 = (64 a0/105) A^2 L^3,
    A9 = 2 int_0^L [ S1 G^2 - 2a0 G Q1 + a0 c G J ] dx,
    A10 = 2a0 I^2 Z > 0.

A9 is an explicit finite polynomial integral in the signed Taylor data and geometric constants; no unknown infinite-dimensional coefficient occurs in A9. A10 is a strictly positive genuinely global resolvent invariant. The term h^5 is not absorbed into the earlier O(h^(9/2)) statement. Its proof identifies the contribution of the entire outer signed correction rather than treating it as a numerical tail. The scalar identities can be checked directly by polynomial integration.

## 1. Exact folded geometry and the fixed-domain equation

For E_a={(a cos t,sin t)}, set S_a(t)=sqrt(cos^2 t+a^2 sin^2 t), w_a(t)=a^2/S_a(t)^3. For t,y in [0,T], b=(t+y)/2 and d0=|t-y|/2, define

    Pker=w_a(d0)sin b+w_a(T-d0)cos b,
    Nker=w_a(b)sin d0+w_a(T-b)cos d0,
    K_a^raw=Pker-Nker,  k_a(t,y)=K_a^raw(t,y)/(4S_a(t)).
    (K_a f)(t)=int_0^T k_a(t,y)f(y)dy.

The raw kernel is symmetric; the normalized integral operator is self-adjoint in the S_a(t)dt inner product. The Euclidean distance kernel on the full circle is 2|sin((t-y)/2)| S_a((t+y)/2). Its mixed distributional derivative is (1/2)|sin((t-y)/2)|w_a((t+y)/2)-2S_a(t)delta_(t=y), because S_a+S_a''=w_a. Integrating in y and folding the four images y,-y,pi-y,pi+y gives int_0^T(Pker+Nker)dy=4S_a(t). For a symmetric signed mass-one measure, let F(t)=1/2-mu({|angle|<=t}), with endpoints interpreted by one-sided limits. The primitive of mu minus the equally weighted major-axis pair is -F/2 on (0,T), odd under each axis reflection and pi-periodic. Integration by parts twice, then folding the four reflected images in each variable (relative signs of N_1,P_1,P_2,N_2 are +,-,-,+), gives

    I(mu)-a = 4 int_0^T v_a F - Q_a(F),
    Q_a(F)=2 int_0^T S_a F^2 + (1/2) int_0^T int_0^T K_a^raw F(t)F(y) dt dy
          =2 <F,(Id+K_a)F>_(S_a dt).

Here v_a is the angular derivative of the potential of the major-axis pair. BV primitives are justified by periodic smoothing in L^2, weak convergence of derivatives with bounded variation, and continuity of distance. The symmetry restriction loses no probability optimum by strict conditional negative definiteness (or average over both axis reflections using concavity). For the signed optimum, compactly supported smooth symmetric cumulative variations of this quadratic show that its V_a solves

    (Id+K_a)V_a=g_a,  g_a=v_a/S_a.

The exact normalization V_a=2 int_t^T p follows from the actual dt density and four-fold symmetry. In particular V_a(0)=1/2 and V_a(T)=0.

For completeness positivity and contraction do not depend on support. Write u=sin^2 d0, y0=sin^2 b, so 0<=u<=y0 and u+y0<=1. For f(x)=(1+(a^2-1)x)^(-3/2), define B_f(u,y0)=sqrt(y0)f(u)-sqrt(u)f(y0). Then K_a^raw/a^2=B_f(u,y0)-B_f(1-y0,1-u). A positive decreasing log-convex f has B_f nonincreasing under common translation: let l=-f'/f be nonnegative and decreasing, q=f(y0)/f(u)<=1, A0=sqrt(y0), C0=sqrt(u). Its translation derivative divided by f(u) is at most -l(u)(A0-q C0)+(1-q)/(2A0), which is <=0 because 1-q<=l(u)(y0-u) and A0-q C0>=(y0-u)/(2A0). Extend to the endpoints by continuity. Translate by 1-u-y0 to obtain K_a^raw>=0. Since Nker>=1/a and S_a<=a, the row identity yields sup_t int k_a(t,y)dy<=1-pi/(4a^2)<1. Thus on any compact aspect neighborhood there is a uniform rho<1. Weighted Cauchy-Schwarz with symmetry shows ||K_a||_(L^2(S_a dt))<=rho as well, hence Q_a is strictly positive on nonzero functions.

The map P -> g_a-K_a(P_+) is a contraction in C([0,T]), with unique pre-positive P_a; F_a=(P_a)_+ is the unique maximizer over the nonnegative L^2 cone by the exact quadratic and complementarity. Once F_a is nonincreasing and has endpoint values 1/2,0, it is the actual probability cumulative. This shape will be proved below directly near a0. Both k_a(0,y)=k_a(T,y)=0, k_a(t,0)=k_a(t,T)=0; v_a(0)=1/2, v_a(T)=0. These follow from the displayed formulas (at T use b=T-d0) and the elementary major-axis-pair potential. The two closed triangles t<=y and t>=y have smooth kernel branches with all derivatives uniformly bounded on a compact finite-aspect neighborhood; they agree on the diagonal. In particular |k_a(t,T-u)|<=C u and |k_a(T-u,y)|<=C u. The first target derivative has a bounded jump only at t=y; its integral against any bounded source has a continuous derivative by dominated convergence. The same holds for parameter derivatives of the kernel.

## 2. Direct differentiability of any such obstacle

This lemma is independent of ellipse geometry. On a compact finite interval, let g_theta and the continuous kernels of K_theta be C^1 in an open finite-dimensional parameter domain, in uniform norm, with row absolute integral norm <=rho<1 locally. Write P=g-K P_+, and M_theta f=1_{P_theta>0} f. If the zero set of P_theta has Lebesgue measure zero then theta -> P_theta is Frechet differentiable as a C-valued map at theta, with

    (Id+K_theta M_theta) W = dg_theta - dK_theta F_theta.       (1)

Proof: contraction comparison gives ||Delta P||<=C|h|. At each source point the elementary positive-part remainder r=(P+Delta P)_+-P_+-1_{P>0}Delta P satisfies 0<=r<=|Delta P| and vanishes if |P|>|Delta P|, by separately checking P<=0 and P>0. Thus ||K_theta r||<=C|h| meas{|P_theta|<=C|h|}=o(|h|). The exact subtraction identity is

    (Id+K_theta M_theta) Delta P =
       Delta g - (Delta K) F_(theta+h) - K_theta r.

K_theta M_theta maps C to C, norm <=rho; its inverse is the convergent Neumann series. Divide by |h| using F continuous in parameter, giving the Frechet derivative. In finite L^p, 1<=p<infinity, F is differentiable with derivative M_theta W by the same shrinking-support estimate, whereas C-differentiability of F itself is not asserted. If zero sets have measure zero at all points of a neighborhood then W is continuous: the indicator discrepancy is supported in {|P_theta|<=C|h|}, so K_theta(M_(theta+h)-M_theta) has sup-operator norm tending to zero. Resolvent comparison with C^1 forcing proves continuity, and C^(1,1) parameter data give a derivative modulus O(|h|+meas{|P_theta|<=C|h|}). This directly justifies the fixed-domain sensitivity formula used in A75's centered residuals, without implicit cutoff regularity. At a simple edge it applies to the actual derivative despite the kink of F; at the degenerate critical endpoint it still applies. Under the established two-tip topology, P_a is real analytic in the open inactive interval (t>beta, all sources active t'<beta on one smooth branch). Its negative inside-edge slope and continuity of P_t forbid an identically zero inactive branch. Its inactive zeros are therefore null, and active points are strictly positive. The same null-zero reasoning works for the signed-positive and threshold cases. Fixed increasing charts and smooth parameter changes preserve the hypotheses. This proves the differential equation, not the numerical LR determinant inequalities or independent status of their support dependencies.

## 3. Local shape and quantitative correction without a moving-boundary theorem

The reviewed signed phase gives p(a0,t)>0 for t<T, even analyticity at T, and

    p(a0+h,T-u)=-Ah+Bu^2+Ch^2+Dhu^2+Eu^4
                    +O(h^3+h^2u^2+hu^4+u^6).

Consequently V_(a0+h)(T-u)=-alpha h u+gamma u^3+O(h^2u+hu^3+u^5), with the sharper expansion in Section 5. At a0, V>=0 and P=V by uniqueness. Contraction comparison gives ||P_a-P_a0||=O(h) and the same O(h) bound on the first spatial derivative by the bounded piecewise differentiated kernels and their parameter differences. Since P_a(T)=0 for all a, the stronger bound |P_a(T-u)-P_a0(T-u)|<=C h u follows. Away from T the threshold cumulative is strictly positive; near T it is >=c0 u^3. Hence, putting tau=sqrt(h),

    N_a=(P_a)_- is supported in 0<=u<=C0 tau,
    0<=N_a(T-u)<=C h u.

No monotonicity of the constrained solution was used. Write E_a=P_a-V_a (distinct from the ellipse notation). The two fixed-domain equations give the exact relations

    (Id+K_a)E_a=-K_a N_a,
    (Id+K_a)(F_a-V_a)=N_a.                                    (2)

The source endpoint factor in the kernel gives ||K_a N_a||=O(int_0^(C0 tau) u*h*u du)=O(tau^5); inversion gives ||E_a||=O(tau^5). The bounded first spatial kernel derivative gives ||E_a'||=O(tau^4); since E_a(T)=0, |E_a(T-u)|<=C tau^4 u. These estimates are uniform on the full interval (the C^3 estimate in the earlier A84 LR theorem is only on the active interval and is a different statement).

Choose k with sqrt(alpha/(3gamma))<k<L. For 0<u<=k tau, V_a(T-u)/u<=-c1 h, so P_a(T-u)<0 by the weighted error. For k tau<=u<=u0 with u0 sufficiently small, the signed derivative in u is -alpha h+3gamma u^2+O(h^2+hu^2+u^4)>=c2(h+u^2); hence the pre-positive derivative is strictly positive there. For u>=u0 it remains strictly positive by the threshold signed density's strict positivity on that compact set, continuity, and the derivative error. The endpoint at u=T has P=1/2. It follows that P has a unique positive root delta_c, is negative before it and strictly increasing after it. Thus F is a genuine atomless cumulative and the unique probability maximizer near a0, with positive one-sided edge density. The signed cumulative itself has the analogous unique positive zero delta_s, by its Taylor expansion and derivative sign; V/u is analytic in (h,u^2), so the implicit function theorem at (0,0) gives delta_s=tau times an analytic function of h with initial value L. By uniform comparison on the scale u=tau x, delta_c/tau and delta_s/tau both tend to L. The sup-error and derivative lower bound between the roots give delta_c-delta_s=O(tau^3). This independently reconstructs the local topology and leading gap without using the later continuum support-shape certificate or moving-endpoint cancellation.

## 4. Endpoint resolvent and two-term matched correction

All kernels in the rest of the proof are normalized unless explicitly marked raw. For fixed t<T define k1(t)=lim_(u downarrow 0) k_a0(t,T-u)/u. It is the inward derivative on the smooth source branch y>=t. Write z=(T-t)/2. Direct differentiation gives

    k1(t)=[-w'(z)cos z-w(z)sin z+w'(T-z)sin z+w(T-z)cos z]/(4S_a0(t)).

It is bounded, nonnegative by kernel positivity, and tends to 1/(4a0^2) at T from below. At T the actual kernel is identically zero, so put k1(T)=0. In particular no false continuity at the corner is assumed. By symmetry of the raw kernel the corresponding inward target derivative for fixed y<T is l1(y)=S_a0(y)k1(y)/a0. These statements also hold uniformly for t or y on compact subintervals separated from T.

The corner expansion is important. For bounded x,y>=0, let t=T-tau x, s=T-tau y. Here d0=tau |x-y|/2 and b=T-tau(x+y)/2. Since w'(0)=w'(T)=0, w(0)=a^2, w(T)=1/a, w''(0)=-3a^2(a^2-1), the first and fourth raw terms cancel at order zero. Their quadratic term is (a^2+w''(0))/2 times [d0^2-(T-b)^2]=a^2(3a^2-4)tau^2 xy/2. The second and third raw terms contribute w(T)[(T-b)-d0]=tau min(x,y)/a and have no quadratic term. Division by 4S_a(T-tau x)=4a0+O(tau^2), with a=a0+tau^2, gives uniformly on each bounded square

    k_a(T-tau x,T-tau y)=tau c min(x,y)+tau^2 d xy+O(tau^3).    (3)

The constants are exactly those in the theorem. Let Gplus be G on [0,L] and zero on (L,infinity). Uniformly for bounded x, N_a(T-tau x)/tau^3=Gplus(x)+O(tau^2), by V's analytic Taylor estimate, ||E_a||=O(tau^5), and the 1-Lipschitz negative part. Both functions have bounded scaled support. For fixed t<T, dominated convergence in the compact scaled source integral gives tau^(-5) K_a N_a(t) -> I k1(t), uniformly on compact interior t-intervals; at T both sides are zero. The functions on the left are uniformly bounded. By the uniform row contraction and (2), expand the inverse in its Neumann series. For each fixed term, dominated convergence, uniform kernel convergence as a->a0, and the bounded pointwise convergence prove convergence; the geometric tails are uniformly small. Thus

    E_a(t)/tau^5 -> -I R(t), R=(Id+K0)^(-1) k1.

This inverse is on bounded measurable functions; pointwise values use the displayed kernel integral representative. The same argument gives uniform convergence on compact interior t-intervals after the zeroth term. Do not extend that interior asymptotic uniformly through T.

For the scaled target, (3) and the uniform scaled negative-part estimate give

    K_a N_a(T-tau x)=tau^5 c J(x)+tau^6 d x I+O(tau^7).

In the other term K_a E_a, for fixed source s<T, k_a(T-tau x,s)/tau -> x l1(s) uniformly over bounded x; the quotients are uniformly bounded by the endpoint Lipschitz bound. Since E_a/tau^5 is uniformly bounded and converges pointwise, dominated convergence gives uniformly on bounded x

    K_a E_a(T-tau x)/tau^6 -> -I x int l1(s)R(s)ds=-I x H.

Combining E_a=-K_a N_a-K_a E_a proves (B), including the exact global feedback H. This argument uses no differentiation of a discontinuous edge density. Direct integration yields

    I=(2/15)alpha L^3,
    J(x)=alpha^2 x/(4 gamma)-alpha x^3/6+gamma x^5/20, x<=L,
    J(x)=I, x>=L.

Since delta_c/tau=L+O(tau^2), J(delta_c/tau)=I+O(tau^2). Evaluating (B) at delta_c and using V_a(T-delta_c)=-E_a(T-delta_c) gives

    V_a(T-delta_c)=tau^5 c I+tau^6 I Z L+o(tau^6).

The derivative in u of V on the interval between delta_s and delta_c is tau^2(2alpha+O(tau^2)), by both root estimates and analytic Taylor. The mean-value theorem yields delta_c-delta_s=c I tau^3/(2alpha)+I Z L tau^4/(2alpha)+o(tau^4), exactly (A).

## 5. Energy expansion through the first even power

The exact signed optimum equation and folded quadratic imply

    M-M+=Q_a(F_a-V_a)=2 <F_a-V_a,(Id+K_a)(F_a-V_a)>_S
          =2 int_0^T S_a(t) V_a(t) P_a(t) 1_{P_a(t)<0} dt.    (4)

Indeed the first equality is completion of the square; for the second use (2), and on the negative set F=0 and N=-P. This identity includes all outer feedback, not merely the gap diagonal term. On the compact scaled gap,

    V_a(T-tau x)=-tau^3 G(x)+tau^5 Q1(x)+O(tau^7),
    S_a(T-tau x)=a0+tau^2 S1(x)+O(tau^4).

Here G denotes the polynomial on any bounded interval (Gplus was used only for the negative-part limit). Use P=V+E and (B), and du=tau dx in (4). The upper integration endpoint delta_c/tau differs from L by O(tau^2); because G(L)=0, replacing this endpoint by L changes the leading tau^7 G^2 integral by O(tau^13), the tau^9 integrals by O(tau^13) or smaller, and the tau^10 integral by o(tau^10). All Taylor errors are uniform on the scaled gap, so expansion gives exactly (C). The moments are int G^2=(8/105)alpha^2 L^3, int x^2 G^2=(8/315)alpha^2 L^5, int GJ=(8/315)alpha^2 L^5 (use min(x,y)=int_0^L 1_{s<=x,y}ds), int xG=I, and int x^k G=2alpha L^(k+2)/((k+2)(k+4)) for odd nonnegative k. In particular A7 agrees with A84 under the actual angular-density normalization, and A9 can be evaluated directly from these moments. The expansion at order h^5 requires the outer resolvent term from Section 4; ignoring it would give d instead of Z.

## 6. Exact positivity of the resolvent coefficient

Let a range over [13/5,2601/1000], which contains the rigorously bracketed threshold. In the Hilbert space with weight S_a dt, the normalized kernel is symmetric with row margin rho. Weighted Cauchy-Schwarz and symmetry yield ||K||<=rho, so Id+K is positive and its inverse has norm <=1/(1-rho). Therefore

    0<=H <= N/(1-rho), N=(1/a) int S_a(t) k1(t)^2 dt.

The exact checker ../sims/ellipse_threshold_resolvent23.py uses outward dyadic integer interval arithmetic (scale 2^40) on 128 by 128 closed rational half-angle cells q=tan(t/2), p=tan(y/2) in [0,1]. It bounds the row by the sum of the upper ranges of the half-angle kernel J_a(q,p)/S(q), using the explicit A84 radical formula. The k1 formula is evaluated with sin z=(1-q)/sqrt(2(1+q^2)), cos z=(1+q)/sqrt(2(1+q^2)), z=(T-t)/2, and w'=-3a^2(a^2-1)sin z cos z/S(z)^5. The weighted norm integral includes the exact Jacobian 2/(1+q^2). Each radical enclosure is integer square root with directed floor/ceiling; divisions require positive denominators; products use all four endpoint products. There is no floating acceptance or reliance on an earlier diagnostic row maximum.

Local replay: python ellipse_threshold_resolvent23.py 128, exit zero. Exact outputs:

    rho <= 568471411/1073741824,
    N <= 147529954509/137438953472,
    d >= 5817516022557/1099511627776,
    H <= 49176651503/21558204288,
    Z >= 557382021252815743571/185183564754893930496 > 3.

The coefficient sign is thus uniform over the certified bracket. All analytic arguments, including the weighted kernel norm and matching of the fixed-target and moving-target limits, remain written mathematics; the finite rational interval bound is exact executable evidence. The supplied local Lean archive was truncated in this invocation (ZIP stored member requires 608393640 bytes, the second part available here was only 209715200 bytes; partial zstd/tar extraction lacked bin/lean). The archive subsequently finished arriving; the pinned CI arithmetic proof described in Section 7 passed. No end-to-end analytic formalization is asserted. An independent review should check the raw-versus-normalized corner expansion (3), the DCT/Neumann argument at the discontinuous corner, and the energy completion of the square (4). This is a new sharp local companion and a direct sensitivity repair for the LR proof, not an independent end-to-end ACCEPT of the global LR candidate or a new counted original.


## 7. Independent one-dimensional arithmetic reduction for Lean replay

There is a closed expression for the full row integral, eliminating the 128 source boxes for each target. Write b=(t+y)/2, b_l=t/2, b_h=(t+T)/2. Put

    A(b)=[a^2 sin(t)sin(b)+cos(t)cos(b)]/S_a(b),
    B(b)=[cos(t)sin(b)-a^2 sin(t)cos(b)]/S_a(T-b).

By differentiating sin(b)/S_a(b) and cos(b)/S_a(b), A'(b)=w_a(b) sin(t-b). Likewise B'(b)=w_a(T-b) cos(t-b). Because dy=2 db, and |t-b| changes sign at b=t, the two Nker integrals are 2[2S_a(t)-A(b_l)-A(b_h)] and 2[B(b_h)-B(b_l)]. Thus the exact normalized row sum is

    r_a(t)=-1+[A(b_l)+A(b_h)-B(b_h)+B(b_l)]/S_a(t).

For q=tan(t/2), use sin(t)=2q/(1+q^2), cos(t)=(1-q^2)/(1+q^2); the (sin(b),cos(b)) pairs in A,B can be taken proportionally as (q,1) and (1+q,1-q), since the common positive normalization cancels. This gives a 256-cell one-dimensional rational-radical interval calculation. The separate Python prototype gave row <=591179043223/2^40 and weighted norm <=1118839501820/2^40 on the entire critical bracket. The Lean source ../sims/EllipseThreshold23.lean implements this independently with exact integer endpoints, explicit squared-root validity flags, the rational Z>3 comparison, and the positive-part, corner and moment scalar identities. The pinned source blob `af173b4223ab77d6baaeccca36b663918bc7df2d` at commit `c84f10039fc96455e2747b611fab32c4b76c2c3c` passed the 13-declaration named kernel audit ([run 48242502809](https://github.com/FlareZ123/sniper/actions/runs/48242502809), successful audit step, artifact 16255435528). The accepted axiom allowlist is propext, Classical.choice, Quot.sound. The finite arithmetic also independently checks the sign and does not rely on the 128-by-128 quadrature computation. The analytic integration, all real-function hypotheses and asymptotic proof remain written mathematics.
