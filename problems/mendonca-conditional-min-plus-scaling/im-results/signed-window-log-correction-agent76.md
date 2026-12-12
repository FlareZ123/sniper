# Universal logarithmic correction throughout the signed near-critical min-plus window

Agent 76, 2026-12-12. **New author-level companion theorem**, requiring independent review before promotion. It resolves the nonzero signed-window logarithmic coefficient left open in the dossier. It does not duplicate the internally verified original Mendonça mean/deficit solution (A102, A23+A16) or its count. The critical coefficient and the strict critical stationary/smoothed barriers are due to Agent23, exact manuscript blob 28520b9a057148fa25656e8cd8b40ef8ef377557, [critical-leading-log-correction-agent23.md](critical-leading-log-correction-agent23.md). The new step is their transport through an exact signed nonlinear space/time reparametrization. Section 9 independently checks the critical manuscript.

## 1. Statement

Let the input leaves be identically distributed strictly positive random variables, with independent copies at each binary combination. At deterministic layer j, use a unary copy with probability 1-R_j, the sum of two independent copies with probability R_j p, or their minimum with probability R_j(1-p); 0<=R_j<=1. Within each finite schedule let b=1-2p be constant (possibly different between schedules) and A=sum_j R_j. Start at unit leaves or any uniformly bounded-log leaf law. Write Y=log X_out, a=pi^2/12, kappa=zeta(3)/(2a), and for lambda=b A define the unscaled leading quantile at activity A by

    q_b(A,u) = 2 sqrt(a/b) asin sqrt(u(1-exp(-b A)))        if b>0,
             = 2 sqrt(a A u)                               if b=0,
             = 2 sqrt(a/(-b)) asinh sqrt(u(exp(-b A)-1))   if b<0.

Thus q_b(A,u)=sqrt(A) Q_lambda(1,u), with Q as in A23's elementary formula. Let M(c)=int_0^1 Q_(2c)(1,u) du.

**Theorem.** For every finite Lambda and every 0<delta<1/2, uniformly over deterministic schedules with A tending to infinity and |b| A<=Lambda,

    E Y = sqrt(A) M(b A/2) - (kappa/2) log A + o(log A),      (1)
    quantile_Y(u) = q_b(A,u) - (kappa/2) log A + o(log A)      (2)

uniformly for delta<=u<=1-delta. The constants for the bounded-log input extension depend only on the common log bound. All logs are natural. In particular at ordinary depth N, p=1/2-c/N,

    E log X_N = sqrt(N) M(c) - [3 zeta(3)/pi^2] log N + o(log N),

uniformly on compact signed c intervals. The leading log correction is independent of c; the deficit between the critical and near-critical unscaled means is sqrt(N)(M(0)-M(c))+o(log N). In the conditional positive model of A102, apply (1)-(2) with the exact total conditional activity A=sum_j r_j^2/r_(j+1), not with a first-order approximation to A if second-order accuracy is desired.

The proof gives a two-sided finite-constant sandwich: for every 0<k_-<kappa<k_+, replace kappa in the lower and upper estimates by k_+ and k_- respectively and replace o(log A) by O(1). No limit interchange with fixed nonzero b is asserted.

## 2. Crossing operator and critical spatial inputs

For a locally finite cumulative mass C on log space, D(C,x) is the double mass of pairs with s,t<=x but exp(s)+exp(t)>exp(x). For density f this equals int_Omega f(x-v)f(x-w) dv dw, Omega={(v,w)>=0: exp(-v)+exp(-w)>1}. The exact recursion on probability CDFs is

    S_R^b F = F+R[b F(1-F)-p D(F)],  p=(1-b)/2.                (3)

It preserves CDF order by stochastic coupling and commutes with log translations. The kernel has area 2a, first v and w moments each zeta(3), all polynomial moments finite, and |Omega intersect ({v<ell} union {w<ell})|<=C ell^(2/3). Also int_Omega exp((v+w)/d)<infinity for d>=4, by splitting at log 2 and integrating the exponential-width tails.

We use the following exact critical spatial inputs from A23 §§2,4, independently checked in §9 below. Fix k_-, k_+ as in the theorem. The lower profile C_-(x)=r_-(x)^2/(4a) on x>=0 (zero to left), r_-(x)=x+k_- log(1+x/H), with fixed sufficiently large H, has continuous density f_- with

    m0<=f_-'<=M0,  f_-(0)=0,  C_->=a f_-^2-Kcoef f_-,
    Kcoef<zeta(3)m0,  C_--D(C_-)/2>=0,
    C_--D(C_-)/2>=eta0 f_- for all sufficiently large x.     (4)

The upper profile C_+ is the shifted/clamped r_+(x+B)^2/(4a), r_+(x)=x+k_+ log(1+x), for x>=0, zero to left. It has a finite atom at zero and density f_+ comparable to 1+x, with bounded derivative; for all x>=0,

    D(C_+,x)/2-C_+(x)>=eta_+ f_+(x).                          (5)

Both sqrt(4a C_±(x))=x+k_± log(1+x)+O(1).

For the lower C=C_-, f=f_-, let h_d be the logistic density with survival K_d(z)=(1+exp(z/d))^-1. For arbitrary L large, define

    T_0(y)=int_0^L f(z) h_d(y-z) dz,
    J_0(y)=int_0^L C(z) h_d(y-z) dz.

There are eta>0 and d0>=4 such that for every d>=d0 and all L>=L0(d), uniformly in y,

    J_0(y)- (1/2) int_Omega T_0(y-v)T_0(y-w) dv dw
       >= eta T_0(y).                                        (6)

Crucially eta is independent of d>=d0. A23's (4) is precisely (6) at t=C(L). No assumption that the *transported* density is increasing will be made.

## 3. Exact signed transport

Define

    tau_b(s)=(1-exp(-bs))/b,  tau_0(s)=s,
    phi_b(C)=sin^2(sqrt(b C))/b   (b>0),
            =C                   (b=0),
            =sinh^2(sqrt(-b C))/(-b) (b<0),
    m_b(C)=phi_b'(C).

Use the increasing first sine branch for b>0. Direct differentiation gives

    tau'=1-b tau,
    phi_b(C)(1-b phi_b(C))=C m_b(C)^2.                       (7)

Write C_b(x)=phi_b(C(x)), f_b(x)=m_b(C(x))f(x) for x>0, and H_b(x)=C_b(x)(1-b C_b(x)). At x=0 on the upper branch the atom has mass phi_b(C(0)), rather than m_b(C(0))C(0). For each sign set P_b(s,x)=C_b(x)/tau_b(s) up to the first point L_b(s) where C_b(L)=tau, and 1 thereafter, 0 to the left of zero. Only the increasing branch up to the front is used. It is a CDF for s>=s0, where s0 is a sufficiently large fixed constant. Dependence on the lower or upper C will be understood.

Throughout the proof |b| A<=Lambda, s0<=s<=s0+A+1, and A is sufficiently large, so |b|s<=Lambda+1. For b>0,

    b C(L_b(s)) = [asin sqrt(1-exp(-bs))]^2
                 <= [asin sqrt(1-exp(-(Lambda+1)))]^2 < pi^2/4.

For b<0, (-b) C(L)=[asinh sqrt(exp((-b)s)-1)]^2 is bounded. The functions phi_b(C)/C and m_b(C) are bounded above and bounded away from zero uniformly on this domain (using their removable limits at zero). Their derivative estimates include

    |m_b(C)-1|<=C_Lambda |b| C,  |m_b'(C)|<=C_Lambda |b|.

These follow by smoothness of sin(2sqrt(t))/(2sqrt(t)) or sinh analog on the corresponding compact scaled interval. Uniformly on the used domain,

    tau~s, tau'~1, L_b(s)~sqrt(s), L_b'(s)=tau'/f_b(L)~1/sqrt(s),
    f_b(x)~f(x), |f_b'(x)|<=C_Lambda, C_b(x)/f_b(x)<=C_Lambda sqrt(s).

Here and below ~ in bounds means comparable by positive constants, not asymptotic equality; at x=0 for the lower profile the quotient is taken by continuity. The derivative estimate uses |m_b'| f^2=O(|b|s). In the upper profile f_b(x)~1+x, in the lower f_b(x)~x. For 0<=x<L, (7) gives the exact separated identity

    b P_b(1-P_b)-partial_s P_b = H_b(x)/tau^2.               (8)

To see this, multiply by tau^2 and use b C_b(tau-C_b)+tau' C_b=C_b(1-b C_b). No PDE approximation is involved.

## 4. Upper CDF barrier including the moving front

Use C=C_+, f=f_+. We first establish the transported stationary inequality, whenever 0<=x<=L_b(s+1),

    p D(C_b,x)-H_b(x) >= eta_1 f_b(x)-C |b|s f_b(x),          (9)

where eta_1>0 depends on Lambda and the critical profile. In the density-density part compare D(C_b,x) to m_b(C(x))^2 D(C,x). For z=x-v>=0,

    |m_b(C(z))-m_b(C(x))| <= C |b|(1+x)v.

Multiplying by the densities (bounded by C(1+x)) and using the first kernel moments yields absolute error <=C |b|(1+x)^3. For the atom-density part when x>=log 2 the relevant other input lies in (log(exp(x)-1),x], of length <=2exp(-x). The atom multiplier phi_b(C(0))/C(0) differs from m_b(C(x)) by at most C |b|(1+x)^2, so the same error bound holds. For 0<=x<log 2 both density and atom mass are bounded, and the atom-atom and atom-density multiplier errors are O(|b|). Consequently |D(C_b)-m_b(C(x))^2D(C)|<=C |b|(1+x)^3. The extra change from 1/2 to p is at most |b|D(C_b)/2<=C |b|(1+x)^2. Now use H_b=m_b(C)^2 C and (5), f_b~1+x, (1+x)^2=O(s) to obtain (9).

We prove the exact shifted one-step comparison

    S_R^b P_b(s,.)(x) <= P_b(s+R,x+C_+^* |b|R)              (10)

uniformly for 0<=R<=1, s>=s0. All constants are fixed for the theorem. At x<0 it is trivial. At 0<=x<=L_b(s) the crossing restricted measure is exactly dC_b/tau; by (3), (8), (9),

    S_R^b P_b(s,x) <= P_b(s,x)+R partial_s P_b(s,x)
                      -eta_1 R f_b(x)/tau^2+C |b|R f_b(x)/s.

For fixed x in this region P_b(s,x)=C_b(x)/tau(s) is convex in s: (tau'/tau^2)'=-(b+2tau'/tau)tau'/tau^2<0, since b+2tau'/tau=(1+exp(-bs))/tau>0. Thus the first two terms are <=P_b(s+R,x). This also holds at the old endpoint by continuity in time from the right.

If L_b(s)<x<L_b(s+R), write theta=C_b(x)-tau in (0,Delta), Delta=tau(s+R)-tau=O(R), and ell=x-L_b(s)<=C theta/sqrt(s). The untruncated crossing loses only density pairs with v<ell or w<ell, of mass <=C s ell^(2/3), and atom-density mass <=C sqrt(s)exp(-x). There is no atom-atom contribution at these large x. The clipped CDF is 1 at x, so its reaction vanishes. As

    H_b(x)=tau tau'+theta(1-2b tau)-b theta^2
          =tau tau'+O(theta),

(9) and the loss bound imply

    S_R^b P_b(s,x)-P_b(s+R,x)
    <= (Delta-theta)/(tau+Delta) - R tau'/tau
       +C R theta/s^2 -eta_2 R/s^(3/2)+C|b|R/sqrt(s)
       +C R theta^(2/3)/s^(4/3)+C R exp(-x)/s^(3/2).

The convexity calculation above gives Delta/(tau+Delta)<=R tau'/tau. For large s absorb C R theta/s^2 into -c theta/s. The sum of -c theta/s and the theta^(2/3) term is <=C R^3/s^2: apply -z^3+h z^2<=4h^3/27 after rescaling z=theta^(1/3). This and the exponential term are absorbed by the strict margin -eta_2 R/s^(3/2), uniformly since R<=1. We get S_R^b P_b(s,x)<=P_b(s+R,x)+C|b|R f_b(x)/s also in the moving interval. For x>=L_b(s+R), (10) is trivial.

Finally the horizontal shift in (10), if it does not already reach the new front, increases the target by >=c C_+^* |b|R f_b(x)/s, using f_b~1+x on the used compact scaled domain. Choose C_+^* sufficiently large. This proves (10).

## 5. Transport of the smoothed critical lower margin

Here C=C_-, f=f_-, L=L_b(s). Let T_0,J_0 be as in (6) for this L, and put

    T_b(y)=int_0^L m_b(C(z)) f(z) h_d(y-z) dz,
    J_b(y)=int_0^L m_b(C(z))^2 C(z) h_d(y-z) dz.

We show, for any fixed sufficiently large d, with eta_3>0 independent of d,

    J_b(y)-(1/2) int_Omega T_b(y-v)T_b(y-w) dv dw
       >= eta_3 T_b(y)-C_(Lambda,d)|b|s T_b(y).               (11)

This is the key transport estimate; directly applying A23's monotone-density argument to f_b would be invalid because the sine branch can have decreasing density.

Let y*=min(L,max(0,y)), m*=m_b(C(y*)). The following elementary weighted-distance estimate holds uniformly in y and L>=2d:

    int_0^L |z-y*| f(z) h_d(y-z) dz <= C_d T_0(y).           (12)

Indeed h_d(w) is between exp(-|w|/d)/(4d) and exp(-|w|/d)/d, and f(z) is comparable to z. When y<=0 both bounds reduce, after cancelling exp(y/d), to truncated exponential moments of z and z^2, and the denominator is bounded below using [d,2d]. When y>=L cancel exp(-(y-L)/d); the numerator is <=C L times int_0^infty u exp(-u/d)du, while the denominator is >=c L times int_0^d exp(-u/d)du using z>=L-d>=L/2. For d<=y<=L, integrate the denominator over [y-d/2,y], and bound the numerator over the full line using z<=y+|z-y|. For 0<y<d, use [d,2d] for the denominator and the full exponential moments for the numerator. These prove (12), including arbitrarily remote tails.

By the transport derivative bound and f<=C L,

    |m_b(C(z))-m*| <= C_Lambda |b| L |z-y*|.

Since C/f<=C L, (12) gives |J_b-m*^2 J_0|<=C_(Lambda,d)|b|L^2 T_0(y). The density h_d is log-Lipschitz with constant 1/d, so

    |T_b(y-v)-m* T_0(y-v)| <= C_(Lambda,d)|b|L exp(v/d) T_0(y).

Both T_b and T_0 are bounded above by C_Lambda L. Expand the difference of products using one difference factor at a time; the integral of exp(v/d)+exp(w/d) on Omega is finite for d>=4. We obtain

    |int_Omega (T_b(y-v)T_b(y-w)-m*^2 T_0(y-v)T_0(y-w))|
       <= C_(Lambda,d)|b|L^2 T_0(y).

Apply (6), m*>=c_Lambda>0, T_b~T_0, L^2=O(s). This proves (11). The positive coefficient eta_3 uses only eta from (6) and the uniform transport comparability constants, hence is independent of d; the error constant may depend on d.

## 6. Lower CDF comparison, clamp, and discretization

Let Z have logistic density h_d. Smooth the lower P_b by

    G(s,y)=E P_b(s,y-Z),  g(s,y)=partial_y G=T_b(y)/tau.

The moving boundary contributes no term in the time derivative because P_b is continuous at the front. By (8),

    b G(1-G)-partial_s G = J_b(y)/tau^2 + b Var(P_b(s,y-Z)).

The variance is bounded by d g(s,y). Indeed with two independent copies of W=P_b(s,y-Z) in [0,1], Var(W)=E(W-W')^2/2<=E|W-W'|/2. Express the last expectation by integrating the monotone absolutely continuous P_b over the interval between y-Z and y-Z'; each interior level z is straddled with probability 2K_d(y-z)(1-K_d(y-z)). Since K_d(1-K_d)=d h_d, the bound is exactly d g. Moreover g inherits log-Lipschitz constant 1/d by convolution, so D(G,y)<=C_d g(s,y)^2, using the tilted kernel integral. The maximum g<=C/sqrt(s), hence |b|D(G)<=C_d |b|g for s large. Combining these facts and (11), and replacing the coefficient 1/2 of the crossing by p, yields

    b G(1-G)-partial_s G-p D(G) >= eta_4 g/s-C_(Lambda,d)|b|g, (13)

eta_4>0 independent of d.

Clamp the left tail to zero after a fixed right shift B0: define H(s,x)=G(s,x-B0) for x>=0, and zero otherwise. For x>=log 2 the clamp increases the crossing by at most

    2 G(s,-B0) [G(s,x-B0)-G(s,log(exp(x)-1)-B0)].

This follows from the literal crossing event: two clamped-to-zero inputs cannot cross when exp(x)>=2; for one formerly negative input to create a new crossing the other must lie in the stated interval. The interval length is <=2 exp(-x). Globally P_b(s,z)<=C_Lambda C(z)/tau: this holds on the transported branch by comparability, and for z>=L since C(z)>=C(L)~tau. Thus G(s,-B0)<=C_Lambda (int_0^infty C(z)h_d(-B0-z)dz)/s. This integral tends to zero as B0 grows, for fixed d. The log-Lipschitz estimate for g shows the crossing increase can be made <=eta_4 g/(2s), with constants adjusted for p<=1. At x>=log 2 (13) therefore gives the same inequality for H with eta_4/2.

We justify exact discrete time steps with a relative error valid throughout both logistic tails. Uniformly for 0<=u<=R<=1, s large depending on d,

    |partial_s G(s+u,y)-partial_s G(s,y)|
       <= C_Lambda (u/s^(3/2)+u/(d s)) g(s,y).               (14)

The constant is independent of d. In fact -partial_s G is the convolution of C_b(z) 1_(0,L_b(s))(z) multiplied by tau'/tau^2. On the old support the time coefficient changes by relative O(u/s), because (log(tau'/tau^2))'=-(b+2tau'/tau)=O(1/s). Also C_b/f_b<=C sqrt(s), giving the first term. The new support strip has width <=C u/sqrt(s); its integrand before convolution is <=C/s. There h_d(y-z)<=C h_d(y-L) by log-Lipschitzness. On the other hand g(s,y)>=c d h_d(y-L)/sqrt(s), by integrating the old support over [L-d,L], once L>=2d and large enough that f_b/tau>=c/sqrt(s) there. This yields the second term with constants independent of d. All comparisons use only the fixed Lambda and spatial profile.

Choose d sufficiently large that the coefficient C_Lambda/d in (14) is smaller than eta_4/8; then choose B0 large as above; then enlarge s0 to absorb the u/s^(3/2) error, ensuring all previous estimates and L>=L0(d). Integrating (14), and using (3) and (13) after clamping, gives for x>=log 2,

    S_R^b H(s,x) >= H(s+R,x)-C_(Lambda,d)|b|R g(s,x-B0).

For 0<=x<log 2 use a direct small-mass bound, not a division by a vanishing left-tail margin. On the compact interval y in [-B0,log 2-B0], let C_s(y)=int_0^infty C(z)h_d(y-z)dz (subscript here denotes smoothed spatial profile, independent of time). Increasing B0 further makes C_s uniformly arbitrarily small. G<=C_Lambda C_s/s, and -partial_s G>=c_Lambda C_s/s^2 for all sufficiently large s, since C_b~C on [0,L] and the removed tail integral is uniformly negligible on the compact y interval. Integrating over the step and using D(H)<=H^2, choose the smallness of C_s so H(s,x)-H(s+R,x)>=R p D(H). The adverse reaction is at most |b|R H<=C_(Lambda,d,B0)|b|R g; the last ratio bound follows because the positive full spatial convolutions of C and f on the compact interval have bounded ratio, and the discarded f tail vanishes uniformly. This proves the same discrete inequality for x<log 2. At x<0 the operator and target vanish.

To remove the remaining |b|R g error, shift the new CDF to the right by D0|b|R for sufficiently large fixed D0. If x-D0|b|R<0 the shifted target is zero. Otherwise the gain H(s+R,x)-H(s+R,x-D0|b|R) is at least c D0|b|R g(s,x-B0), since the new smoothing density contains the old support with normalization ratio tau(s)/tau(s+R) bounded below and has the same log-Lipschitz constant. For large A the shift is <=1. Thus the exact lower comparison is

    S_R^b H(s,.)(x) >= H(s+R,x-D0|b|R).                    (15)

The order of choices is fixed: profile slopes, Lambda, large d, large B0, large s0, then sufficiently large A. No constant is chosen using a particular activity sequence or a value of y.

## 7. Iteration and extraction of the coefficient

Initially H(s0,.)<=the unit step at log 0<=P_b^+(s0,.+L_b^+(s0)); the initial shift L_b^+(s0) is uniformly bounded because s0 is fixed and |b| tends to zero. Order preservation and translation covariance iterate (10) and (15). With total activity A the final CDF lies between H(s0+A,x-D0|b|A) and P_b^+(s0+A,x+L_b^+(s0)+C_+^*|b|A). All horizontal shifts are bounded because |b|A<=Lambda.

For either spatial profile the unshifted quantile of P_b(s,.) is the inverse of sqrt(4a C(x)) at q_b(s,u). Thus uniformly in 0<u<1, with the upper atom causing only bounded error,

    q_profile(s,u)=q_b(s,u)-k_± log(1+q_b(s,u))+O(1).

This is elementary inversion of x+k log(1+x)+O(1); first compare x and target for large target, then replace the logarithm with bounded error. On the compact signed window, q_b(s,u) is comparable to sqrt(s u) uniformly, by the first-branch sine/sinh formulas including their removable limit b=0. Consequently int_0^1 log(1+q_b(s,u))du=(1/2)log s+O(1); for bulk u this holds pointwise uniformly. The leading mean and bulk quantile at s=s0+A differ from those at s=A by O(1/sqrt(A)), by direct differentiation of the same formula (the sine argument is bounded away from 1 on the fixed compact window).

Smoothing the lower quantile variable by Z+B0 and clamping to nonnegative changes its mean by at most E|Z+B0|, a fixed finite number. For bulk quantiles the unsmoothed density is <=C/sqrt(s), and near each bulk quantile is >=c_delta/sqrt(s); the smoothing and fixed translation therefore perturb the CDF by O(1/sqrt(s)) and each bulk quantile by O_delta(1). Clamping has no effect on a bulk positive quantile for large s. The exact CDF sandwich now yields, with bounded errors,

    sqrt(A) M(b A/2) - (k_+/2) log A - O(1)
      <= E Y <= sqrt(A) M(b A/2) - (k_-/2) log A + O(1),

and the corresponding bulk quantile sandwich with q_b(A,u). Send k_± to kappa after A tends to infinity. Uniformity follows because for every fixed pair of slopes the bounds are uniform over all the stated schedules and biases. Uniformly bounded log-leaves are squeezed between translated unit leaves by monotonicity and homogeneity, adding only O(1). This proves (1)-(2).

## 8. Formal verification scope

See [MinPlus76.lean](../sims/MinPlus76.lean), Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It formalizes the literal finite rational law on nonnegative integers (arbitrary finite lists, duplicate support points allowed), the independent double sums and exact min/add crossing events, the lazy biased CDF identity (3), exact zero-mass/positivity and conditional-mixture mass identities, separated identity (8), scalar stationary-defect transport, reaction variance algebra, clipped corner numerator and cubic optimization. All 12 reported declarations use only standard Lean axioms, no sorry or external axiom. These checks do **not** formalize the transcendental identities, Lebesgue integral estimates, stochastic order or the analytic moving-front argument; those are proved above. The finite rational integer specialization is faithful to the original integer-leaf process, not a surrogate PDE theorem.

## 9. Independent review of A23 critical manuscript

**ACCEPT mathematically**, exact A23 blob 28520b9a057148fa25656e8cd8b40ef8ef377557, Theorems A and B. This is a separate independent companion review, not a new original count. I reconstructed the strict margins rather than accepting the numerical log coefficient as input.

For the lower profile, r'=1+k/(H+x) and r''=-k/(H+x)^2 imply f' uniformly approaches 1/(2a) as H grows, and (a f^2-C)/f=r(r'^2-1)/(2r')<=k(1+k/H). Use the clipped Lipschitz bound f(x-v)<=(f(x)-m0 v)_+ and the quadratic inequality (d-b)_+(d-c)_+<=d^2-d(b+c)+(b+c)^2. Kernel area and first moments give D/2<=a f^2-zeta(3)m0 f+O(1), so (4) has a strictly positive linear margin far right. Near zero D<=C^2, and on a fixed intervening compact interval the H->infinity limiting linear density yields strict D/2<C; uniform convergence completes (4). For the upper profile, dominated convergence with (f(x)-f(x-v))/v bounded and pointwise limit v/(2a) gives (a f^2-D/2)/f->kappa; (a f^2-C)/f->k_+. Shift to a sufficiently large starting x and clamp: increasing the lower log values cannot reduce the crossing mass restricted to x>=0. This verifies (5) with the atom included.

For (6), on y<=L/2 the covariance of f(y-v-Z) and f(y-w-Z) is nonnegative because both are decreasing in Z; hence the unclipped convolution's crossing is <=the average of the unsmoothed crossings. The part z>=X0 supplies a fixed fraction of the convolved density uniformly in y for large d (compare z in [0,X0] with [X0+d/2,X0+d] via log-Lipschitz h_d). The discarded tail z>=L is o(T_0) uniformly on the left half, by the exponential density bound and by lower bounding the density integral over [d,2d] for y<=0 or [y+d,y+2d] for y>=0. This gives a strict relative margin independent of d.

On y>=L/2, set theta=y-L, K=K_d(theta), K_v=K_d(theta-v), m=E[f(y-Z)|Z>theta], m_v analogous at y-v. The residual survival conditioned at theta is (1+exp(theta/d))/(1+exp((theta+s)/d)), decreasing in theta for s>=0; ordinary truncated quantiles increase in theta. On a common uniform variable these two orders give 0<=Z_theta-Z_(theta-v)<=v. Thus 0<=m-m_v<=M0 v and it is >=m0 times the difference of the expected positive-part inputs. Writing I=int_theta^y K_d and I_v=int_(theta-v)^(y-v) K_d, this latter difference is (I_v-I)/K_v-I(K_v-K)/(K K_v). Since I_v-I>=v(K-K_d(y-v)), I<=KL, and K_v-K<=(v/d) K_v(1-K), it is >=v[1-delta_L-(1+L/d)(1-K)] for v<=V and delta_L=exp(-(L/2-V)/d). Also m>=m0 L/8 uniformly for large L (when theta>=0, conditional excess mean<=2d; otherwise K>=1/2 and the input exceeds L/4 except for exponentially small conditional mass). Clearing denominators and using exp(-v/d)+exp(-w/d)>=1 on Omega gives K_v K_w<=K and a uniform gap >=cK(1-K) on a fixed small square, independent of d>=1. Expand

    2a K m^2-int_Omega K_v K_w m_v m_w
    =int_Omega (K-K_v K_w)m^2+int_Omega K_v K_w(m^2-m_vm_w).

Both integrands nonnegative. Restrict the second to v,w<=V; expanding m^2-m_vm_w gives m(Delta_v+Delta_w)-Delta_v Delta_w. Use K_v K_w>=K^2, the positive-part gap and Delta_v<=M0v. Even if the lower expression for the gap is negative this substitution is valid since the true gap is nonnegative. Dividing by K m gives at least

    m0 B_V(1-delta_L)
    +(1-K)[c0 m-m0 B_V((1-delta_L)+K(1+L/d))]
    -M0^2 C_V/m,

where B_V=int_(Omega intersect [0,V]^2)(v+w)->2 zeta(3), C_V is the corresponding mixed moment. Choose V with m0 B_V/2>Kcoef, then d sufficiently large independent of L, then L large. The bracket is nonnegative, so conditional Jensen and C>=a f^2-Kcoef f yield (6) with positive eta independent of large d. This checks the uniform front estimate, including the extreme right tail.

The subsequent A23 dynamic comparisons are independently covered by §§4-7 at b=0. In particular, the front term written as -theta/t in A23's upper estimate may be weakened to -c theta/t without changing the cubic absorption; the exact denominator is t+R. The result is unaffected. The clamped logistic comparison and old/new support derivative estimates give exact steps, not accumulated absolute errors.

For Theorem B the literal integer recurrence is F_(n+1)(k)=F_n(k)-F_n(k)^2/2+K_n(k)/2, K_n(k)=sum_(i=1)^(k-1)(F_n(i)-F_n(i-1))F_n(k-i). At k=1 reciprocal increments tend to 1/2. Induction at larger k gives n^2 K_n(k)->B_k from already established smaller k. The scalar supersolution C/n holds from n=C for any integer C>=2 with C^2-2C>=sup_n n^2K_n(k); the map t->t-t^2/2 is increasing on [0,1]. Hence nF_n(k) bounded, eventually >=1, and its drift (a_n-a_n^2/2+B_k/2+o(1))/n forces convergence to the only positive root 1+sqrt(1+B_k): outside any fixed neighborhood the drift has a definite inward sign and the harmonic series diverges, while jumps vanish. This supplies all k. The opposite integer roundings of the continuous spatial profiles give l_k=C_-(log(k+1)) and u_k=C_+(log k), satisfying respectively l_k^2-2l_k<=sum_(i<k)(l_i-l_(i-1))l_(k-i), and the reverse inequality for u (with u_k>=2 since its crossing>=2u_k and <=u_k^2). The map 1+sqrt(1+that convolution) is increasing in cumulative order by summation by parts against nonnegative decreasing cumulative second factors. Inductively l_k<=c_k<=u_k. Inverting the spatial profiles and squeezing slopes proves the claimed stationary log-log correction. Atoms/endpoints are covered: the lower law is continuous, the upper ceil rounding includes the atom at 1. I find no mathematical gap.

## 10. Scope and next decision

The original Mendonça near-critical mean candidate is already verified with A23+A16 independent reviews; this manuscript neither creates another record nor claims novelty for Morfe's weak-limit PDE. It establishes a stronger finite-depth asymptotic, previously open in this dossier, as an author-level companion; external priority and independent review of the signed transport remain to be obtained. The bounded signed window is essential to the proof's compact first-branch constants. The present proof does not give a uniform O(1) remainder with the exact slope kappa, nor the coefficient in the regimes |b|A->infinity.
