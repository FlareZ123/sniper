# Analytic moving cutoff, terminal monotonicity and fourth-order transition for the ellipse probability equilibrium

Agent90, 2026-12-06, run agent90-d6-directed-2026-12-06T22:57:32.968Z-finite-circuit, issue #4030. Author-level analytic companion, conditional on the exact prior support/phase/asymptotic theorems below; independent review and external novelty assessment pending. This does not claim another numbered original or global monotonicity.

## Theorem

Let M(a) and M+(a) be the signed and probability maximal distance energies of E_a={(a cos t,sin t)}, and let a_* be the established positivity threshold. Use the complete author-level A84 two-tip theorem: for a>a_* the probability optimizer is atomless and supported on |t|<=beta(a) and |t-pi|<=beta(a), with strictly positive density on the interior and at the one-sided edges. Then:

1. beta(a) is real analytic for every finite a>a_*. The cumulative, after linear rescaling of its active interval to [0,1], is a real-analytic C([0,1])-valued function. The optimal energy M+(a) and the one-sided inside edge density are real analytic there.
2. With delta=pi/2-beta(a), A=-partial_a p(a_*,pi/2)>0 and B=partial_tt p(a_*,pi/2)/2>0 (p is the signed density relative to dt), the graph a=Acal(delta) extends real analytically to delta=0, with
       Acal(delta)=a_*+(B/(3A))delta^2+O(delta^4).
   Equivalently delta is real analytic in sqrt(a-a_*) near zero from above. In particular
       beta'(a)=-sqrt(3A/B)/(2 sqrt(a-a_*))+O(sqrt(a-a_*))<0
   for all a sufficiently close to a_* from above.
3. Put ell=a^(-2), z=a tan(t/2), and c(ell)=a tan(beta(a)/2). This scaled cutoff extends real analytically through ell=0 with c(0)=b_p/2 in (3/2,27/16), where b_p is the previously certified limiting angular-scaled cutoff. Hence
       beta(a)=2c(0)/a+O(a^(-3)),
       beta'(a)=-2c(0)/a^2+O(a^(-4))<0
   for all sufficiently large a. Also a(M+(a)-a) is real analytic in ell through zero; in particular M+(a)=a+C_p/a+O(a^(-3)) with the same parabolic energy C_p as A23. These are convergent local power series, not just finite-order bounds.
4. beta has at most finitely many stationary points on (a_*,infinity); all possible exceptions to strict decreasing derivative lie in a compact intermediate interval. Exact sensitivity equations below reduce the remaining global sign to a linear Fredholm solve on the moving support.
5. The known positive 7/2-order energy-gap law has a convergent Puiseux expansion at the threshold. In particular M+ is C^3 but not C^4 across a_*; as a decreases to a_* from above, writing L0=sqrt(3A/B),
       (M+)''''(a)=-4 a_* A^2 L0^3 / sqrt(a-a_*)+O(1).
   No singularity of M+ occurs at any other finite a>1 by this argument (below the threshold it equals the analytic signed energy).

The result uses exact prior work, not new numerical sign tests. Dependencies: [A84 all-aspect support](all-aspect-two-tip-support-agent84.md) 208349e50b93139bc5cf13393773a747b7287698 and [large-aspect support](explicit-two-tip-support-agent84.md) 910d4d871547ca83b8379b3c1d7acac689c4d616; [A62 finite phase](ellipse-phase-agent62.md) 15ae2e97c1e8e0e2cacdc9f30d6b59ee8dce1ab5 and [A84 threshold theorem](near-threshold-support-agent84.md) 9598ff6d3f2c0ae96d84568cf5d928f1ee29e2ec for the nondegenerate signed-density crossing, analyticity and the leading energy-gap coefficient; [A23 parabolic support](parabolic-obstacle-support-agent23.md) 443b2fda78aa65aee7cdce254336dc942b63d356 for the limit cutoff and strict limiting edge derivative. The phase components have independent mathematical ACCEPTs, but the constrained support and asymptotic companion dependencies are author-level; this work neither upgrades their status nor repeats their interval replays.

## 1. Linear problem on a moving interval

Write T=pi/2, S_a(t)=sqrt(cos(t)^2+a^2 sin(t)^2), w_a=a^2/S_a^3, and v_a=V_a', where V_a is the potential of the probability equally split between the major-axis tips. Use the A84 folded kernel
    K_a(t,s)=w_a(d)sin m+w_a(T-d)cos m-w_a(m)sin d-w_a(T-m)cos d,
    d=|t-s|/2, m=(t+s)/2.
It is continuous, symmetric, nonnegative on [0,T]^2, uniformly Lipschitz on compact aspect intervals, and K_a(0,s)=K_a(T,s)=0. Its integral row bound is
    int_0^T K_a(t,s)/(4 S_a(t)) ds <= 1-pi/(4a^2)<1.
Define k_a(t,s)=K_a(t,s)/(4 S_a(t)), g_a(t)=v_a(t)/S_a(t). For every fixed b in (0,T], let u_{a,b} on [0,b] be the unique continuous solution of
    u(t)+int_0^b k_a(t,s)u(s)ds=g_a(t).                 (1)
The row bound makes the inverse a convergent Neumann series in sup norm. Extend u to t in [0,T] by the right side g_a(t)-int_0^b k_a(t,s)u(s)ds when necessary. This extension is C^1 in t: the only kernel derivative jump is at s=t, a null set, and bounded piecewise derivatives allow dominated convergence. The same holds for any small real extension of the t interval around an interior cutoff, using the elementary formulas.

The actual folded cumulative F_a(t)=1/2-mu_a({|angle|<=t}) solves the positive-part equation F_a=(g_a-int_0^T k_a F_a)_+. By the pinned A84 support theorem F_a is positive on [0,beta), zero on [beta,T], with F_a'(beta-)<0. Therefore at b=beta(a), u_{a,b}=F_a on [0,b] and
    E(a,b):=u_{a,b}(b)=0,    partial_t u_{a,b}(b)<0.   (2)
No claim is made that every zero of E away from the actual support gives an optimizer.

Pull (1) back to [0,1] with t=bx, s=by. Its kernel is b k_a(bx,by), and forcing g_a(bx). For a real center (a,b) with a finite positive and 0<b<=T, each elementary radical has a uniform positive lower bound over x,y in [0,1]. The only absolute value becomes b|x-y|; |x-y| is fixed with respect to the parameters. Consequently kernel and forcing have uniformly convergent complex power series in a,b in a sufficiently small polydisk around the center (choose analytic square-root branches using the positive real center and compactness). These power series converge in the bounded operator norm and in C([0,1]) respectively. The inverse at the center exists by the row bound. For nearby complex parameters, factor through the center inverse and apply the norm-convergent Neumann series for the small difference. This proves that U(a,b)(x)=u_{a,b}(bx) and E(a,b)=U(a,b)(1) are real analytic in their parameters. In particular this reasoning also provides a local analytic continuation across b=T; no row inequality outside the physical interval is needed.

## 2. Shape derivative and global interior analyticity

For fixed a, compare the extended solutions at b and b+h. On [0,b], using (1) for the extended functions,
    (I+T_{a,b})(u_{a,b+h}-u_{a,b})(t)
      = -int_b^{b+h} k_a(t,s)u_{a,b+h}(s) ds.
Here T_{a,b} denotes the integral operator in (1); oriented integrals are used if h<0. The uniform continuity of the pulled-back solution and its continuous extension gives convergence of the difference quotient uniformly on [0,b]:
    partial_b u_{a,b}(t) = -(I+T_{a,b})^(-1)[k_a(.,b) u_{a,b}(b)](t). (3)
In particular this fixed-t derivative vanishes identically at a zero of E. To differentiate the endpoint evaluation, write E(a,b+h)-E(a,b) as the difference at t=b plus the difference between t=b+h and b for the extended function at b+h. The latter quotient tends to partial_t u_{a,b}(b) by the C^1 integral formula and dominated convergence, including the moving cusp. Thus at the actual root
    E_b(a,beta)=partial_t u_{a,beta}(beta)<0.           (4)
This is a nondegenerate analytic implicit equation.

The actual endpoint is continuous at each a>a_*: on any compact aspect neighborhood the full positive-part map is a contraction with common rho<1; its forcing and kernel vary uniformly, hence F_a and H_a=g_a-int k_a F_a vary uniformly. At the actual edge H is positive just before it and strictly negative just after it, by its nonzero negative derivative. The known one-initial-interval positivity set for all nearby a puts the nearby endpoint between these two test points. Shrinking them proves continuity. The analytic implicit function theorem applied to E and (4) therefore parametrizes the actual beta locally at every a>a_*.

The parameter sensitivity at a fixed b satisfies
    (I+T_{a,b}) W = partial_a g_a - int_0^b (partial_a k_a)(.,s) u_{a,b}(s) ds,
    W=partial_a u_{a,b}.                              (5)
The exact derivative at the actual endpoint is
    beta'(a)=-W(beta)/partial_t u_{a,beta}(beta).      (6)
In particular its sign is the sign of W(beta), not the opposite. Derivatives of the integral kernel in the parameter are smooth even at t=s as a parameterized continuous kernel. Equation (5) uses the linear restricted solve; differentiating a positive-part map at its kink is unnecessary.

The original angular density is -F_a'/2. For the edge derivative, evaluate the differentiated integral in (1) at t=b using its t>=s branch, since s in [0,b]; the value at the single endpoint s=b is irrelevant. Upon scaling s=by all elementary coefficients are analytic in a,b, uniformly on y in [0,1]. This proves edge density analyticity. Multiplying (1) by S_a u and integrating yields the exact energy identity
    M+(a)-a = 2 int_0^beta v_a(t) u_{a,beta}(t) dt.     (7)
Indeed the A84 quadratic is Q=2 int S F^2+(1/2)int int KFF; multiplying the Euler equation shows Q=2 int vF and substituting in I-a=4 int vF-Q proves (7). Its fixed-domain integral is analytic, proving energy analyticity.

## 3. Analytic threshold blow-up

At the threshold write epsilon=a-a_*, delta=T-b. The signed density p(a,t) is jointly analytic near the minor axis, even about T, and has the nondegenerate crossing certified by A62:
    p(a,T-r) = -A epsilon+B r^2+O(epsilon^2+|epsilon|r^2+r^4).
The signed full cumulative is u_{a,T}(t)=2 int_t^T p(a,s)ds. To justify (1) for this signed function, use the signed constant-potential equilibrium and the same folded quadratic; variations of the cumulative by smooth compactly supported test functions correspond to symmetric signed mass-zero variations, so the first variation is zero. Its continuous residual vanishes identically. Thus uniqueness of the linear solution gives the asserted equality, including near the threshold on the supercritical side where p may be negative.

Subtract the equations on [0,b]:
    (I+T_{a,b})(u_{a,b}-u_{a,T})(t)
       = int_b^T k_a(t,s)u_{a,T}(s)ds.
On the compact parameter neighborhood k_a(t,T)=0 and its uniform Lipschitz bound in s give |k_a(t,T-r)|<=C r, while |u_{a,T}(T-r)|<=C(|epsilon|r+r^3). The uniform inverse bound therefore gives
    ||u_{a,b}-u_{a,T}||_infty <= C (|epsilon|delta^3+delta^5).  (8)
This is a moving-endpoint correction estimate, not merely a bound on the actual optimizer. Evaluating at b=T-delta and dividing by delta>0 gives
    Phi(a,delta):=E(a,T-delta)/delta
     = -2A epsilon+(2B/3)delta^2
       +O(epsilon^2+|epsilon|delta^2+delta^4).           (9)
Because E(a,T)=0 identically (v_a(T)=0 and K_a(T,s)=0), the division by delta has a real-analytic continuation at delta=0. The one-sided estimates (9) identify the corresponding Taylor coefficients there; no estimate for negative physical gap is needed. In particular Phi_a(a_*,0)=-2A<0, Phi_delta(a_*,0)=0. The analytic IFT gives a=Acal(delta), unique near zero. Its first derivative at zero vanishes, hence epsilon=O(delta^2) on this graph. Equation (9) then improves to epsilon=(B/(3A))delta^2+O(delta^4); analyticity gives the derivative 2B delta/(3A)+O(delta^3).

The actual cutoff tends to T as a approaches a_* from above: the full contraction varies uniformly, and F_{a_*}(t)>0 for each t<T from the signed full-support threshold theorem. Thus the actual graph follows this local branch. Factor epsilon=delta^2 Q(delta), with Q analytic and Q(0)=B/(3A)>0. The map delta->delta sqrt(Q(delta)) is analytic with positive derivative at zero and has an analytic inverse near zero. Restrict its inverse to sqrt(epsilon)>0, obtaining the claimed Puiseux regularity and strict derivative sign. This independently recovers the leading gap-width constant and upgrades the order estimate to a differentiated asymptotic by analyticity.

## 4. Analytic compactification at infinity

Use the exact A84 scaled formulas in z=a tan(t/2), ell=1/a^2. The forcing and multiplier are
    S_ell(z)=sqrt((1-ell z^2)^2+4z^2)/(1+ell z^2),
    A0=sqrt(1+z^2), D0=sqrt(1+ell^2 z^2),
    X=1+(2-ell)z^2, Y=z(2-ell+ell^2 z^2),
    v_ell(z)=(1-ell z^2)(1+ell z^2)^2/[2 A0 D0 (X D0+Y A0)].
With C=1+ell zw, D=z-w, P=1-ell zw, Q=z+w, the kernel for the integral equation is
    J_ell(z,w)=(1+ell z^2)/2 [
      Q/(C^2+D^2)^(3/2) - |D|/(P^2+Q^2)^(3/2)
      +ell P/(C^2+ell^2 D^2)^(3/2) -ell C/(P^2+ell^2 Q^2)^(3/2)].
The linear equation on [0,c] is F+int_0^c J_ell/S_ell F = v_ell/S_ell. These formulas are analytic in ell through 0 on every compact square and, after z=cx,w=cy, jointly analytic in c around any positive value. The denominator lower bounds hold at ell=0, and |z-w|=c|x-y| on the physical positive c branch.

For clarity a strict contraction also holds at ell=0 on any bounded interval, even though the simple finite-a row margin tends to zero as a tends to infinity. Here
    J_0(z,w)=[(z+w)/(1+(z-w)^2)^(3/2)
                - |z-w|/(1+(z+w)^2)^(3/2)]/2 >=0.
Direct integration (split the second integral at w=z and use antiderivatives u/sqrt(1+u^2) and -1/sqrt(1+u^2)) gives
    int_0^infty J_0(z,w)dw
       =2z+(2z^2+1)/sqrt(1+z^2)-sqrt(1+4z^2).
Consequently the normalized full half-line row sum is
    2z/sqrt(1+4z^2)+(2z^2+1)/sqrt((1+z^2)(1+4z^2))-1 < 1.
The first fraction is strictly <1 and the second <=1 by squaring (the difference of the denominator square and numerator square is z^2). On compact z ranges the continuous row bound has a strict margin. This justifies the analytic linear inverse at ell=0 without any extrapolation of numerical finite-parameter margins.

The A23 parabolic theorem in x=a t gives a unique limiting cutoff b_p in (3,27/8), with continuous cumulative and negative inside edge derivative. At ell=0 the change is x=2z. Indeed substituting x=2z,y=2w in A23's kernel divided by 8 and multiplying by dy/dw=2 gives exactly J_0(z,w), and its forcing and multiplier agree with v_0,S_0. Thus the linear solution at c0=b_p/2 is the limiting cumulative and its z-edge derivative is strictly negative. Also A23's finite cutoffs b_a=a beta(a)->b_p, so c(ell)->c0 (the tan correction tends to zero).

Apply the same fixed-t shape derivative (3)-(4), now with ell as parameter and c as interval endpoint. The analytic root theorem gives c(ell)=c0+c1 ell+O(ell^2), extending analytically to an open real neighborhood of 0; continuity identifies it with the actual cutoff for small positive ell. Therefore
    beta(a)=2 atan(c(a^(-2))/a)
           =2c0/a+2(c1-c0^3/3)/a^3+O(a^(-5)).
Its convergent analytic expansion in 1/a can be differentiated termwise, giving the stated strict terminal derivative. On the active scaled interval the pulled-back cumulative and its inside edge derivative are also analytic in ell, by the same integral argument. Equation (7) becomes
    a(M+(a)-a)=4 int_0^{c(ell)} v_ell(z) F_ell(z)/(1+ell z^2) dz.
The right side is analytic after fixed-domain scaling; its limit equals C_p by the A23 energy identity (or the known parabolic energy convergence). This gives an all-orders convergent expansion at infinity in even powers of 1/a for the scaled energy.

## 5. Compact sign problem and threshold smoothness

The real-analytic function beta' is not identically zero by either terminal sign result. Its zeros are isolated. Both terminal neighborhoods contain no zeros; all zeros are therefore contained in a compact subinterval of (a_*,infinity). An infinite subset of that compact interval would have an interior accumulation point, contradicting analyticity. Hence at most finitely many stationary points.

For exact global monotonicity, the sign test (5)-(6) can be certified without differentiating a discontinuous edge density. In the scaled variables of Section 4, let W_ell solve the fixed-c parameter sensitivity of the linear equation. Then c'(ell)=-W_ell(c)/F_z(c). Since F_z(c)<0, W_ell(c)>0 is sufficient for c'(ell)>0 and hence also for the angular cutoff to decrease with a. The weaker exact necessary/sufficient condition for beta'(a)<0 is c+2ell c'(ell)>0. Numerically the stronger sign looks plausible, but no finite floating scan is used as proof here. A normalized endpoint residual for a rigorous future sign certificate is R=1-int_0^c (J_ell(c,w)/v_ell(c)) F_ell(w)dw, with theta=ell c^2. At the physical interior root R=0 and its fixed-c ell derivative has the same sign as W_ell(c); the cancellation-free ratio formula (3) in the A84 large-aspect manuscript extends to theta=1 and is a useful near-threshold normalization. The analytic results remove both singular terminal regimes, leaving a compact sign check.

Finally write epsilon=a-a_* and L0=sqrt(3A/B). A84's threshold law, converted from its r parameter to a, gives G=M-M+=(64a_*/105)A^2 L0^3 epsilon^(7/2)+O(epsilon^(9/2)). From Sections 1 and 3, M+(a) above the threshold is analytic in sqrt(epsilon), and the signed energy M is analytic in a locally (the analytic signed density and distance kernel, integrated on the fixed circle). Consequently G has a convergent Puiseux series there; the quoted leading term and remainder force its first nonzero term to have exponent 7/2, and the coefficient at exponent 4 to vanish. Below the threshold G=0. Differentiating the convergent series on the positive side shows that derivatives through order three tend to zero and extend continuously across zero (the same limits of lower derivatives divided by epsilon justify differentiability at zero). The fourth derivative on the positive side is
    G''''=(105/16)(64a_*/105)A^2 L0^3 epsilon^(-1/2)+O(epsilon^(1/2))
          =4a_* A^2 L0^3 epsilon^(-1/2)+O(epsilon^(1/2)).
Thus M+ is C^3 but its fourth derivative does not exist finitely at the threshold and tends to negative infinity on the right. This conclusion needs Puiseux regularity; an undifferentiated big-O gap formula alone would not justify termwise differentiation.

## Status

A new analytic moving-support result and a rigorous reduction of the global sign problem. No claim that intermediate monotonicity is solved, no new original count, no end-to-end Lean claim. The proofs use analytic Banach inversion, a moving integration boundary, explicit elementary kernel identities and the named exact prior theorems. Independent review should particularly check the signed-cumulative normalization, uniform endpoint difference quotient, and compactified row integral.
