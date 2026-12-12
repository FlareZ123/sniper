# Bounded remainder at the exact min-plus logarithmic coefficient

Agent 68, 2026-12-12. **New author-level companion theorem; independent review requested.** This closes the O(1)-remainder gap explicitly left in [A23's critical proof](critical-leading-log-correction-agent23.md), exact blob 28520b9a057148fa25656e8cd8b40ef8ef377557, and [A76's signed transport](signed-window-log-correction-agent76.md), exact blob 19ec981937e20a57cd0c4c4a96c506ff157ea79d. Those manuscripts obtain o(log A) by strict slopes approaching the exact coefficient. Here the spatial slopes are exactly kappa, a bounded perturbation supplies a decaying strict margin, and an additional logistic cutoff reserve controls the moving front. No original count increment or external priority claim.

## 1. Theorems

Let a=pi^2/12, kappa=zeta(3)/(2a). For independent positive leaves with uniformly bounded log, use a unary copy with probability 1-R_j, the sum of two copies with probability R_j(1-b)/2, or their minimum with probability R_j(1+b)/2, 0<=R_j<=1. Bias b is constant within each schedule, possibly different between schedules. Let A=sum R_j, Y=log X_out, and assume |b| A<=Lambda. Write

    q_b(A,u) = 2 sqrt(a/b) asin sqrt(u(1-exp(-b A)))        if b>0,
             = 2 sqrt(a A u)                               if b=0,
             = 2 sqrt(a/(-b)) asinh sqrt(u(exp(-b A)-1))   if b<0,

and Q_lambda(u)=q_b(A,u)/sqrt(A), lambda=bA. For each fixed Lambda and leaf log bound, as A->infinity, uniformly over these schedules,

    E Y = sqrt(A) int_0^1 Q_lambda(u) du - (kappa/2) log A + O(1).   (1)

For each fixed 0<delta<1/2, uniformly for delta<=u<=1-delta,

    quantile_Y(u) = q_b(A,u) - (kappa/2) log A + O_delta(1).          (2)

In fact for each finite r>=1 the L^r norm on (0,1) of

    quantile_Y(u)-q_b(A,u)+(kappa/2) log A

is O_r(1). This is a global bounded-Wasserstein refinement, even though no uniform sup-quantile bound is asserted at the endpoints. In particular the unscaled mean deficit between critical and signed windows of the same activity is its leading sqrt(A) deficit **plus O(1)**, because the exact log corrections cancel.

For the all-one integer critical process, let c_0=0, c_1=2 and

    c_k=1+sqrt(1+sum_{i=1}^{k-1}(c_i-c_{i-1})c_{k-i}).

Then the spatial asymptotic also has bounded remainder:

    sqrt(4a c_k) = log k + kappa log log k + O(1)    (k->infinity).  (3)

Finally put mu_r(lambda)=int_0^1 Q_lambda(u)^r du for r>-2. For every fixed r>0,

    E|Y|^r = A^(r/2) mu_r(lambda)
          - (r kappa/2) A^((r-1)/2) mu_(r-1)(lambda) log A
          + O_r(A^((r-1)/2)).                                      (4)

The last bound, including 0<r<1, strengthens the all-moment expansion in [A68's earlier signed-window extension](all-moments-signed-window-agent68.md). For centered absolute moments of order r>=1, the leading term is A^(r/2) times the centered moment of Q_lambda(U), with error O_r(A^((r-1)/2)); the log term disappears. Thus Var(Y)=A Var(Q_lambda(U))+O(sqrt(A)). The constants in these statements may depend on Lambda, the uniform leaf log bound and the displayed fixed moment or quantile parameters, not on the number, order or sizes of the activity steps.

## 2. Kernel and exact-slope stationary profiles

For a locally finite cumulative mass C on log space, D(C,x) is the double mass of pairs with s,t<=x but exp(s)+exp(t)>exp(x). For density f it is the integral over Omega={(v,w)>=0: exp(-v)+exp(-w)>1} of f(x-v)f(x-w). The exact CDF update is

    S_R^b F = F+R[b F(1-F)-p D(F)],   p=(1-b)/2.

This follows from the CDF of min being 2F-F^2 and that of sum being F^2-D. It is order-preserving by independent coupling and commutes with log translations. D is homogeneous quadratic. The vertical width of Omega is -log(1-exp(-v)); expanding into its positive exponential series gives area 2a and first v and w moments each zeta(3). All polynomial moments are finite. For V>=log 2, the width for v>=V is at most 2exp(-v), so the first-moment loss on deleting v>V or w>V is O((1+V)exp(-V)). The strip v<ell or w<ell has area O(ell(1+|log ell|))=O(ell^(2/3)) for 0<ell<=1. Also int_Omega exp((v+w)/d)<infinity for d>=4 by the same tail estimate.

Fix any 0<sigma<1 (one may take 1/2). For H>=1 and x>=0 put theta=H/(H+x) and

    r_±(x)=x+kappa log(1+x/H) ± (kappa/sigma)(1-theta^sigma),
    C_±^raw(x)=r_±(x)^2/(4a),
    f_±^raw(x)=r_±(x) r_±'(x)/(2a).

Extend these by zero on the negative axis. Exactly

    r_±'=1+kappa/(H+x)*(1±theta^sigma).
    |r_±''|<=C/(H+x)^2,   0<=r_±-x<=2kappa log(1+x/H).

Consequently, uniformly in H>=1, f is comparable to x, its derivative satisfies |f'-1/(2a)|<=C/(H+x), and it is globally Lipschitz including the zero extension. For sufficiently large H its slope is bounded below by a fixed positive m0. (Use f'=(r'^2+r r'')/(2a) and r/(H+x)<=1+C/H.) Both profiles have the **same** asymptotic r_±(x)=x+kappa log(1+x)+O_H(1). The bounded plus/minus terms are the new ingredient.

For either density the kernel expansion gives the quantitative stationary defect

    |(a f(x)^2-D(C,x)/2)/f(x)-kappa| <= C/(1+x),   x>=1.          (5)

Indeed Delta_v=f(x)-f(x-v) satisfies |Delta_v|<=C v, and for v<=x/2,

    |Delta_v-v/(2a)|<=C v/(H+x).

The integral of the difference from v/(2a) over v>x/2 is O((1+x)exp(-x/2)) by the kernel first-tail bound. Expand f(x-v)f(x-w)=f(x)^2-f(x)(Delta_v+Delta_w)+Delta_v Delta_w. The first-moment term divided by f gives kappa+O(1/(1+x)); the mixed-product integral is bounded by the kernel mixed second moment and contributes O(1/f)=O(1/x). This proves (5) uniformly in large H.

For s=r'-1>=0 the exact local ratio is

    (a f^2-C)/f = r s(2+s)/(2(1+s)).

For the minus profile this is <=r s<=kappa(1-theta^sigma)+kappa^2 log(1+x/H)/(H+x). Since log t/t <= C_sigma t^-sigma for t>=1, take H sufficiently large that the last term is <=(kappa/4)theta^sigma. Thus, for all x>=0, with its zero-limit interpretation,

    C_-^raw >= a f_-^raw^2 - [kappa-(3kappa/4)theta^sigma] f_-^raw.    (6)

Combining (5) and (6) gives C-D/2>= (kappa/2)theta^sigma f for x>=X0, with X0 independent of large H: choose X0 large enough that C/(1+x)<=(kappa/4)(1+x)^-sigma and theta^sigma>=(1+x)^-sigma. For all small x in [0,x0] uniformly in H, C<=1 and D<=C^2. On the fixed interval [x0,X0], as H->infinity the profiles and densities converge uniformly to x^2/(4a),x/(2a) with zero extension; the latter has strict D/2<C for each x>0 because on Omega of positive area the product of retreated linear densities is strictly below f(x)^2. Compactness and dominated convergence (bounded densities on this interval, finite kernel area) give strict positivity for large H. Fix such H, and denote the minus profile simply C_-, density f. It satisfies

    C_--D(C_-)/2>=0 everywhere,
    C_--D(C_-)/2>=c f(x)/(1+x)^sigma for x>=X0,
    C_->=a f^2-[kappa-c/(1+x)^sigma] f everywhere on x>=0,           (7)
    f~x, m0<=f'<=M0, |f'-1/(2a)|<=C/(H+x).

For the plus profile, now with H fixed, r>=x and (2+s)/(2(1+s))>=1-s/2, so the exact local ratio is >=kappa+kappa theta^sigma-O_H(1/(1+x)). By (5), D/2-C>=c f(x)/(1+x)^sigma for x>=B sufficiently large. Shift this raw cumulative left by B and clamp the negative-log mass at zero, obtaining C_+(x)=C_+^raw(x+B) for x>=0 and zero to the left. For x>=0 this preserves the restricted mass <=x and only increases the crossing D, because both inputs increase under clamping. Hence, including the atom at zero,

    D(C_+,x)/2-C_+(x)>=c f_+(x)/(1+x)^sigma,  x>=0,                  (8)

where f_+(x)=f_+^raw(x+B) is comparable to 1+x and has bounded derivative. The constants for both profiles are now fixed. Both square-root profiles equal x+kappa log(1+x)+O(1).

## 3. Smoothed critical margin with a retained cutoff reserve

Let h_d be the logistic density with survival K_d(z)=1/(1+exp(z/d)), d>=4 fixed sufficiently large below. Its logarithmic derivative is bounded in absolute value by 1/d, and exp(-|z|/d)/(4d)<=h_d(z)<=exp(-|z|/d)/d. For the lower C=C_-, f=f_-, truncate at arbitrary L and put

    T(y)=int_0^L f(z) h_d(y-z) dz,
    J(y)=int_0^L C(z) h_d(y-z) dz,
    D_s(y)=int_Omega T(y-v)T(y-w) dv dw.

We prove the stronger, two-region lower margin

    J-D_s/2 >= c_d T(y)/(1+y_+)^sigma,                         y<=L/2,    (9)
    J-D_s/2 >= c_d T(y)/(1+L)^sigma + c1 K(1-K)m^2,            y>=L/2,    (10)

where in the second line theta=y-L, K=K_d(theta), m=T(y)/K=E[f(y-Z)|Z>theta], and m is comparable to L. Here f is zero on negative inputs. The constants are strictly positive and the inequalities hold uniformly in y for all sufficiently large L depending on the fixed d. The cutoff term in (10), absent from the previous strict-slope lower proof, is essential.

### 3.1 Left region

Let f_s(y)=E f(y-Z), C_s(y)=E C(y-Z), without truncation. Because the functions f(y-v-Z),f(y-w-Z) are both nonincreasing in Z, their covariance is nonnegative (expand the product of differences on independent Z,Z'). Integrate over Omega to obtain D(C_s,y)<=E D(C,y-Z). By (7),

    C_s-D(C_s)/2 >= E[(C-D(C)/2)(y-Z)] >= c_d f_s(y)/(1+y_+)^sigma.

For the last inequality, when y<=0 both f_s and the integral over z in [X0+1,X0+2] scale comparably to exp(y/d), by the two exponential bounds for h_d and the strict margin on that interval. When y>=0, f_s<=C_d(1+y) since f~z_+ and Z has finite first moment; for y>=X0 integrate over z in [y+1,y+2] where the margin is at least c(1+y)^(1-sigma) and h_d is bounded below by a positive constant. The remaining bounded y interval uses [X0+1,X0+2]. This proves the claimed uniform relative bound with d fixed.

Truncation only decreases the density product, so D_s<=D(C_s). The discarded tail in J is <=C_d(1+L^2)exp((y-L)/d). For y<=0, f_s>=c_d exp(y/d); for 0<=y<=L/2, f_s>=c_d by integrating over z in [y+d,y+2d]. Thus the discarded tail is uniformly negligible relative to f_s/(1+y_+)^sigma as L->infinity. Since T<=f_s this proves (9).

### 3.2 Right region: recover the entire first moment

Let Z_theta have the distribution of Z conditional on Z>theta. For v>=0, the truncated variable is stochastically increasing in theta, whereas its excess above theta has survival (1+exp(theta/d))/(1+exp((theta+s)/d)) for s>=0, decreasing in theta. On common quantiles this gives 0<=Z_theta-Z_(theta-v)<=v. Set z=(y-Z_theta)_+, z_v=(y-v-Z_(theta-v))_+; then 0<=z-z_v<=v. Write K_v=K_d(theta-v), m_v=E f(z_v), Delta_v=m-m_v, and wbar=E z,wbar_v=E z_v. We have 0<=Delta_v<=M0 v.

For 0<=v<=V<=L, put I=int_theta^y K_d and I_v=int_(theta-v)^(y-v) K_d. Since wbar=L-I/K and wbar_v=L-I_v/K_v,

    wbar-wbar_v = (I_v-I)/K_v - I(K_v-K)/(K K_v)
       >= v[1-K_d(y-v)-(1+L/d)(1-K)].                         (11)

Indeed I_v-I>=v(K-K_d(y-v))>=0, K_v<=1, I<=K L, and K_v-K<= (v/d) K_v(1-K) by the derivative formula. Also z>=L/4 except with conditional probability <=2exp(-L/(4d)): for theta>=0 use the conditional excess tail <=2exp(-s/d); for theta<0 use K>=1/2 and y-L/4>=L/4. Thus m is between c L and C L, with c>0 independent of d once L is sufficiently large relative to d.

Choose V=4 log(2+L); for large L this is at most L/8. On the event z>=L/4, also z_v>=L/8. By the quantitative slope estimate in (7), f'(x)>=M_L:=1/(2a)-C/L>0 there. On the exceptional event monotonicity still gives a nonnegative difference; the missing input gap is at most v times its probability. Therefore for 0<=v<=V,

    Delta_v >= M_L v[1-delta_L-(1+L/d)(1-K)],
    delta_L=exp(-(L/2-V)/d)+2exp(-L/(4d)).                    (12)

In contrast with using a fixed slope m0 and fixed cutoff V, M_L approaches 1/(2a) with O(1/L) error, and delta_L is exponentially small for fixed d. The truncated first moment B_V=int_(Omega intersect [0,V]^2)(v+w) equals 2 zeta(3)+O(1/L), by the kernel tail estimate. Put C_V=int_(same region) vw, bounded by the full mixed moment.

For (v,w) in Omega, K_v K_w<=K: after clearing denominators the required inequality follows from exp(-v/d)+exp(-w/d)>=1. On a fixed small square inside Omega the gap is >=c K(1-K) uniformly in d>=1. Explicitly with E=exp(theta/d), a_v=exp(-v/d), a_w=exp(-w/d), the denominator gap is E(a_v+a_w-1)+E^2 a_v a_w, both coefficients bounded below by a common c>0 on that square. Denominator upper bounds by (1+E)^2 yield the gap. After integration write its constant c0>0. Now decompose exactly

    2a K m^2-D_s
      = int_Omega (K-K_v K_w)m^2
        + int_Omega K_v K_w(m^2-m_v m_w).

Both integrands are nonnegative. The first is >=c0 K(1-K)m^2. Restrict the second to v,w<=V; use m^2-m_v m_w=m(Delta_v+Delta_w)-Delta_v Delta_w, (12), and Delta_v Delta_w<=M0^2 vw. Since K_v K_w>=K^2 and the true gap is nonnegative, the lower estimate remains valid multiplied by K^2 even where its RHS is negative. Divide the resulting bound by K m:

    (2a K m^2-D_s)/(K m)
      >= M_L B_V(1-delta_L)
          +(1-K)[c0 m-M_L B_V((1-delta_L)+K(1+L/d))]
          - M0^2 C_V/m.

Because m>=cL with c independent of d, and M_L,B_V uniformly bounded, choose d sufficiently large that the bracket is >=c0 m/2 for all large L. This time **retain** the positive term. Since M_L B_V/2=kappa+O(1/L), delta_L exponentially small and C_V/m=O(1/L), we conclude

    a K m^2-D_s/2 >= [kappa-O_d(1/L)] K m
                         +(c0/4) K(1-K)m^2.                    (13)

On the truncated support z<=L, (7) gives C(z)>=a f(z)^2-[kappa-c/(1+L)^sigma]f(z), including zero on the negative input. Conditional Jensen thus gives J>=a K m^2-[kappa-c/(1+L)^sigma] K m. Combine with (13) and sigma<1, absorbing O_d(1/L) into half the decaying margin. This proves (10), uniformly even as theta->+infinity. No growing smoothing width is required.

## 4. Transport these margins to signed windows

Use A76's exact space/time transport, recalled here to specify the constants. Define

    tau_b(s)=(1-exp(-bs))/b,  tau_0(s)=s,
    phi_b(C)=sin^2(sqrt(b C))/b   (b>0),
            =C                   (b=0),
            =sinh^2(sqrt(-b C))/(-b) (b<0),
    m_b(C)=phi_b'(C).

Use the increasing first sine branch. Direct differentiation gives tau'=1-b tau and phi_b(C)(1-b phi_b(C))=C m_b(C)^2. For either C above set C_b=phi_b(C), f_b=m_b(C) f, H_b=C_b(1-b C_b). Define P(s,x)=min(1,C_b(x)/tau) up to and beyond the first front L=L_b(s) with C_b(L)=tau, zero for negative x; the transported expression is used only up to the first front. The upper profile includes its atom phi_b(C(0)) at zero. For 0<=x<L,

    b P(1-P)-partial_s P=H_b/tau^2.                             (14)

Multiplying by tau^2 reduces this to b C_b(tau-C_b)+tau' C_b=C_b(1-b C_b). In the domain s0<=s<=s0+A+1, |b|A<=Lambda, A large, |b|s<=Lambda+1. The scaled first sine argument stays uniformly below pi^2/4, since b C(L)=[asin sqrt(1-exp(-bs))]^2; the hyperbolic argument is bounded too. Thus phi_b(C)/C, m_b(C) are bounded above/below by positive Lambda-dependent constants, |m_b'|<=C_Lambda |b|. In particular uniformly,

    tau~s, tau'~1, L~sqrt(s), L'=tau'/f_b(L)~1/sqrt(s),
    f_b~f, |f_b'|<=C_Lambda, C_b/f_b<=C_Lambda sqrt(s).

These follow from the explicit smooth functions on the compact scaled interval, using |m_b'|f^2=O(|b|s). The notation ~ in inequalities denotes comparability. Use the same fixed profiles and d as in section 3.

**Upper stationary transport.** For x<=L_b(s+1), the comparison of D(C_b,x) with m_b(C(x))^2 D(C,x) costs at most C_Lambda |b|(1+x)^3: at x-v>=0 the multiplier changes by <=C_Lambda |b|(1+x)v, and f<=C(1+x); integrate first moments. For the atom-density contribution at x>=log 2 the interval of the other crossing input has length <=2exp(-x), with atom multiplier phi_b(C(0))/C(0) differing from m_b(C(x)) by O(|b|(1+x)^2). For x<log 2 all masses are bounded, with multiplier differences O(|b|), including atom-atom. Changing crossing coefficient 1/2 to p also costs O(|b|(1+x)^2). Since H_b=m_b(C)^2 C, (8) therefore implies

    p D(C_b,x)-H_b(x)
      >= c f_b(x)/(1+x)^sigma - C |b|s f_b(x).                   (15)

**Lower smoothed transport.** Use lower profile and L=L_b(s). Let T,J be the untransported truncated convolutions in section 3 with this L, and set T_b=int_0^L f_b(z) h_d(y-z) dz, J_b=int_0^L H_b(z) h_d(y-z) dz. The exact transported margins satisfy

    J_b - (1/2) int_Omega T_b(y-v)T_b(y-w)
       >= c_d T_b(y)/(1+y_+)^sigma - C_d |b|s T_b(y),    y<=L/2,
       >= c_d T_b(y)/(1+L)^sigma + c1' K(1-K)m^2
                                          - C_d |b|s T_b(y), y>=L/2.  (16)

Here K,m are the untransported quantities from section 3, and c1'>0. For clarity, the transport estimate preserves the cutoff rather than merely the decaying term. Freeze the multiplier at m*=m_b(C(y*)), y*=clip(y,0,L). Uniformly in y the weighted first distance satisfies

    int_0^L |z-y*| f(z) h_d(y-z) dz <= C_d T(y).

For y<=0 cancel exp(y/d) in both numerator and denominator using f~z and the exponential density bounds; integrate [d,2d] for a positive denominator. For y>=L cancel exp(-(y-L)/d), using z>=L-d in the denominator and z<=L in the numerator. For d<=y<=L integrate [y-d/2,y] for the denominator and use z<=y+|z-y| for the full exponential first moment; for 0<y<d again use [d,2d]. These bounds hold for L>=2d. Now |m_b(C(z))-m*|<=C |b| L |z-y*|. Since C/f<=C L, |J_b-m*^2 J|<=C_d |b| L^2 T(y). The density log-Lipschitz bound gives |T_b(y-v)-m*T(y-v)|<=C_d |b| L exp(v/d) T(y). The other factors in each difference of products are <=C L; integrate the finite tilted kernel moment to bound the crossing difference by C_d |b| L^2 T(y). As L^2=O(s), m* is bounded above/below, and T_b~T, (9)-(10) prove (16).

## 5. Exact discrete barriers with the decaying margins

### 5.1 Upper CDF

For x<=L(s), apply (14)-(15) directly in the exact S_R^b update. The crossing uses the unaltered restricted mass C_b/tau. For fixed x here C_b(x)/tau(s) is convex in s on the subsequent time interval, since (tau'/tau^2)'=-(b+2tau'/tau)tau'/tau^2<0, b+2tau'/tau=(1+exp(-bs))/tau>0. Hence S_R^b P(s,x)<=P(s+R,x)+C|b|R f_b(x)/s.

For the moving corner L(s)<x<L(s+R), write theta=C_b(x)-tau in (0,Delta), Delta=tau(s+R)-tau=O(R), ell=x-L(s)<=C theta/sqrt(s). Clipping loses density-pair mass <=C s ell^(2/3), and atom-density mass <=C sqrt(s)exp(-x), as in the direct kernel strip bound in section 2. The old CDF equals 1, so its reaction vanishes. H_b(x)=tau tau'+O(theta); convexity gives Delta/(tau+Delta)<=R tau'/tau. Using (15) and subtracting the new CDF yields

    S_R^b P(s,x)-P(s+R,x)
      <= -c theta/s + C R theta^(2/3)/s^(4/3)
         -c R/s^((3+sigma)/2) + C |b|R/sqrt(s)
         + C R exp(-x)/s^(3/2).

Here O(R theta/s^2) is absorbed into -c theta/s for large s, and the negative margin uses f_b~sqrt(s), x~sqrt(s). The first two terms are <=C R^3/s^2 by maximizing -c z^3+C R s^-1/3 z^2 with z=theta^(1/3) (the maximum occurs at z proportional to R s^-1/3). Since sigma<1, R^3<=R and x>=L(s)~sqrt(s), these errors are absorbed by the decaying negative margin. Thus also here S_R^b P(s,x)<=P(s+R,x)+C |b|R f_b(x)/s. For x<0 or x>=L(s+R) the exact comparison below is trivial. On all intervening x, shifting the new CDF argument right by D_+ |b|R gains at least c D_+|b|R f_b(x)/s unless it reaches the front (then the target is 1); this follows from f_b~1+x on the compact signed branch. Choose fixed D_+ sufficiently large. We have

    S_R^b P^+(s,.)(x) <= P^+(s+R,x+D_+ |b| R).                 (17)

### 5.2 Smoothed lower CDF

Let G(s,y)=E P^-(s,y-Z), g=T_b/tau. Time differentiation has no moving boundary term because the truncated CDF is continuous at the front. By (14),

    b G(1-G)-partial_s G = J_b/tau^2+b Var(P^-(s,y-Z)).

The variance is <=d g: for independent W,W' in [0,1], Var(W)<=E|W-W'|/2; integrate the derivative of P over the interval between y-Z,y-Z', where straddling a point z has probability 2K_d(y-z)(1-K_d(y-z))=2d h_d(y-z). Also g is log-Lipschitz with constant 1/d, so D(G)<=C_d g^2 by the tilted kernel moment. Since g<=C/sqrt(s), changing crossing coefficient 1/2 to p costs <=C_d |b|g. Thus (16) gives

    bG(1-G)-partial_s G-pD(G)
       >= c_d g/[s(1+y_+)^sigma] - C_d |b|g, y<=L/2,
       >= c_d g/[s(1+L)^sigma]+c1'' K(1-K)m^2/s^2-C_d |b|g,
                                                   y>=L/2.        (18)

Clamp after fixed right translation B0: define H(s,x)=0 for x<0, H(s,x)=G(s,x-B0) for x>=0. For x>=log 2 the clamp increases D by at most 2G(s,-B0) times the G-mass between log(exp(x)-1)-B0 and x-B0: two formerly negative inputs clamped together do not cross, and if one creates a crossing the other must lie in this interval. Its length is <=2exp(-x); by log-Lipschitzness the mass is <=C exp(-x)g(s,x-B0). Also G(s,-B0)<=C_Lambda C_s(-B0)/s, where C_s is the *untruncated untransported* convolution of C_-. This follows on the used branch by comparability, beyond the front from C(z)>=C(L)~tau. This convolution tends to zero as B0 increases. In the left region (1+y_+)^sigma exp(-x) is bounded for B0>=0; thus choose B0 large to absorb the clamp cost into half the first margin. In the right region x>=B0+L/2, so the cost is exponentially negligible relative to g/[s(1+L)^sigma]. Both margins of (18) survive with smaller fixed positive constants for x>=log 2.

We now give the crucial sharper time-discretization estimate; the old uniform relative bound of order g/(d s) alone would not suffice. For 0<=u<=R<=1,

    |partial_s G(s+u,y)-partial_s G(s,y)|
       <= C u g(s,y)/s^(3/2) + C u h_d(y-L)/s^(3/2).       (19)

Indeed -partial_s G is convolution of C_b(z) 1_(0,L)(z) multiplied by tau'/tau^2. On the old support the time coefficient changes by relative O(u/s) (its logarithmic derivative is -(b+2tau'/tau)=O(1/s)), and C_b/f_b<=C sqrt(s), giving the first term. On the newly added support, width <=C u/sqrt(s), the integrand before convolution is <=C/s; h_d changes by a bounded factor from h_d(y-L). This gives the second term with **the local front density retained**.

The first term in (19) is negligible relative to the decaying margin in either region because L~sqrt(s) and sigma<1. For the second term in the left region use T_b~T, T>=c_d exp(y/d) for y<=0 (integrate [d,2d]) and T>=c_d for 0<=y<=L/2 (integrate [y+d,y+2d], with L sufficiently large). Since h_d(y-L)<=d^-1 exp((y-L)/d), its ratio to g/s is at most C_d sqrt(s) exp(-L/(2d)), negligible even after multiplication by (1+L)^sigma. In the right region h_d(y-L)=K(1-K)/d exactly and m~L~sqrt(s). The ratio of the second term to K(1-K)m^2/s^2 is at most C u/(d sqrt(s)), so the **retained cutoff reserve** absorbs it, uniformly even in both tails of K. Thus (19), integrated over the step, is absorbed by the positive margins of (18) after clamping (take the fixed lower time threshold large). We obtain

    S_R^b H(s,x) >= H(s+R,x)-C_d |b|R g(s,x-B0),   x>=log 2.  (20)

For 0<=x<log 2 use the direct small-mass bound as in A76: y lies in a fixed compact interval, enlarge B0 until C_s(y) is uniformly sufficiently small. H<=C_Lambda C_s(y)/s and -partial_s H>=c_Lambda C_s(y)/s^2 for all sufficiently large s, since the discarded tail is uniformly negligible there and C_b~C on [0,L]. Thus H(s,x)-H(s+R,x)>=R p D(H) because D(H)<=H^2. The adverse reaction is at most |b|R H<=C_d,B0 |b|R g(s,y), using positivity and bounded ratio of the spatial C,f convolutions on the compact interval. This proves (20) also here. At x<0 both CDFs vanish.

Finally shift the new lower CDF to the right by D_- |b|R. If x-D_- |b|R<0 the target is zero. Otherwise the gain H(s+R,x)-H(s+R,x-D_- |b|R) is at least c D_- |b|R g(s,x-B0): the new smoothing density contains the old support with normalization ratio bounded below, and is log-Lipschitz, while the shift is <=1 for sufficiently large A. At zero this lower bound uses the integral on the interval within [0,infinity); any atom of H at zero does not reduce the gain. Choose D_- large and obtain

    S_R^b H(s,.)(x) >= H(s+R,x-D_- |b|R).                    (21)

Parameter order is fixed: sigma, spatial H,B, Lambda, large fixed d, large fixed B0, large fixed initial time s0, then sufficiently large A. All inequalities are uniform for every R in [0,1] and every allowed schedule. In particular there is no growing smoothing scale or accumulated nonintegrable error.

## 6. Iterate and extract bounded remainders

Initially H(s0,.)<=the unit step at log zero<=P^+(s0,.+L_+(s0)). By exact order preservation and translation covariance, (17),(21) give, at total activity A,

    H(s0+A,x-D_- |b|A) <= F_A(x)
       <= P^+(s0+A,x+L_+(s0)+D_+ |b|A).

The translations are O(1), since |b|A<=Lambda and s0 is fixed. The unsmoothed profile quantiles are inverses of sqrt(4a C_±(x)) at q_b(s0+A,u), from the exact phi_b transport. Since the square-root profiles equal x+kappa log(1+x)+O(1), their quantiles are, uniformly on 0<u<1,

    q_profile(u)=q_b(A,u)-kappa log(1+q_b(A,u))+O(1).          (22)

The bounded time shift costs O(1/sqrt(A)) by differentiation of the explicit q_b, uniformly since the signed compact domain keeps the sine argument away from one. The inversion follows by first comparing x and the target q for large q, then replacing log(1+x) by log(1+q) with bounded error; the upper atom at zero affects only bounded q. The lower unsmoothed quantile is also comparable to sqrt(Au) throughout, since r_-~x and q_b~sqrt(Au).

The logarithm in (22) differs from (1/2)log A by O(1) in every finite L^r(0,1): q_b is comparable to sqrt(Au), so the absolute difference is bounded by C+(1/2)|log u|. The logistic shift and clamp of the lower profile change the variable by at most |Z+B0| plus a fixed constant, which has finite moments of all positive orders. In one dimension the quantile coupling minimizes E|V-W|^r for r>=1 (by the monotone rearrangement inequality; sorting finite samples follows from |x-y|^r+|x'-y'|^r<=|x-y'|^r+|x'-y|^r for x<=x', y<=y', then approximate distributions). Hence its quantile differs from its unsmoothed counterpart by bounded L^r norm. The exact CDF sandwich bounds the actual quantile between these two translated quantiles. Its distance to the common reference q_b(A,u)-(kappa/2)log A is pointwise bounded by the sum of the endpoint distances, giving the asserted O_r(1) bound and (1). For bulk quantiles, the unsmoothed lower density is <=C/sqrt(A), and >=c_delta/sqrt(A) in a fixed-width neighborhood of the bulk quantile (also over a sufficiently small fixed fraction of sqrt(A) around it). Smoothing by Z+B0 changes the CDF by O(1/sqrt(A)) by the upper density bound and finite first moment, so its bulk quantiles change by O_delta(1). Clamping has no effect on a bulk positive quantile for large A. This proves (2). Uniformly bounded log leaves are sandwiched between translated unit leaves by homogeneity and monotonicity; quantile shifts are bounded.

For (4), first consider the unsmoothed or deterministically translated profile variable, taking the positive part if necessary. Write q=q_b(A,u)~sqrt(Au). On q>=M for sufficiently large fixed M, (22) is q plus h=-kappa log(1+q)+O(1) with |h|<=q/2. Taylor's theorem for fixed r>0 gives q^r+r q^(r-1)h+O_r(q^(r-2) h^2). The integral over q<M contributes O(1/A), since this set has measure O(1/A) and q^(r-1) is integrable near zero. The quadratic remainder is O(A^((r-2)/2) log^2 A), since int_0^1 u^((r-2)/2) du<infinity for every r>0. In particular it is O(A^((r-1)/2)). The O(1) term in h integrates to O(A^((r-1)/2)), since int q^(r-1)=A^((r-1)/2)mu_(r-1). The log term is (1/2)log A times this integral plus O(A^((r-1)/2)); use the bound C+|log u|/2 and integrability of u^((r-1)/2)|log u|. This proves (4) for those profiles.

For smoothing and clamping the lower V, let W be the absolute logistic shift plus the fixed translation bound, independent of V, so |V_shifted-V|<=W. On V>=2W the positive-power difference is <=C_r W V^(r-1). The lower quantile comparability gives E V^(r-1)<=C A^((r-1)/2) also for r<1. On V<2W the difference is <=C_r W^r and P(V<=2W|W)<=C W^2/A by lower profile quantile comparability. Its contribution is O(E W^(r+2)/A). Therefore smoothing preserves the stated moment error even for r<1, without using an insufficient O(1) absolute moment bound. The CDF sandwich transfers the expansion to the nonnegative unit process by monotonicity of x_+^r. Bounded translations of the unit law give the same positive-part expansion for bounded-log leaves by the same two endpoint comparisons. The negative part contributes O(1/A), since it is bounded by the leaf log bound and is possible only when the unit output is in a fixed bounded log interval; the upper CDF barrier there is O(1/A). This proves (4). The centered-moment statement follows from the bounded L^r norm of the quantile error after subtracting the common log shift, and the O(1) mean error: the centered reference is sqrt(A)(Q_lambda-mu_1). The triangle inequality and |x^r-y^r|<=r|x-y|max(x,y)^(r-1) for nonnegative x,y, or Hölder for the integrated difference, give the stated O(A^((r-1)/2)) error.

## 7. Stationary integer profile

The triangular recurrence for c_k follows from the literal critical atom recursion (A23 §7, independently reconstructed also in A68's uniform ray proof). The sequence is nondecreasing since c_k=lim_n n F_n(k). The new lower C_- can be rounded down in exp-space to a locally finite integer measure with cumulative l_k=C_-(log(k+1)); any original sum <k+1 rounds to sum<=k, and the continuous boundary has zero mass. Hence its discrete crossing is <=D(C_-,log(k+1))<=2l_k. Round C_+ up to integers, cumulative u_k=C_+(log k), including its atom at 1. Any rounded sum<=k implies original sum<=k, hence its crossing is >=D(C_+,log k)>=2u_k. Since D<=u_k^2, u_k>=2. Thus l_k^2-2l_k<=K_k(l), u_k^2-2u_k>=K_k(u), where K_k(v)=sum_{i<k}(v_i-v_{i-1})v_{k-i}. Both roundings set l_0=u_0=0 (C_-(0)=0).

The convolution is monotone in cumulative order on earlier indices: first replace the second cumulative factor by a larger one, then apply summation by parts to the first measure against the nonnegative decreasing weights i->v_{k-i}. More explicitly the difference between weighted cumulative increments up to n is at least the boundary difference of cumulative values at n times the final weight, since each intervening difference is multiplied by a nonnegative decrease in the weight. The positive quadratic branch is monotone: if x>y>=2, then x^2-2x>y^2-2y. Induct on k to get l_k<=c_k<=u_k. This comparison now has an all-order rational Lean proof (see below). Since both square-root bounding profiles equal log k+kappa log log k+O(1), (3) follows with no slope limiting argument.

## 8. Formal verification scope

[BoundedRemainder68.lean](../sims/BoundedRemainder68.lean), exact blob fd7bdc685c94f16eb5f97dd1d59a22bbc38783d0, checks nine declarations in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. In addition to the decaying residual and retained cutoff algebra, it checks the exceptional-event loss, cumulative summation-by-parts boundary inequality, monotonicity of the literal convolution on an arbitrary prefix, and **the full all-order stationary sub/supersolution comparison** for nondecreasing rational sequences. The latter is not a finite numerical check; the proof uses strong induction and explicit positive-branch polynomial comparison. The rational algebra is a certificate for the corresponding real-number argument; the analytic kernel, transcendental profile, integrals, rounding of continuous measures and stochastic/asymptotic arguments are conventional proofs. The earlier exact finite integer-law model MinPlus76.lean and scalar certificates remain applicable. No claim of full Lean formalization or external peer review is made.

This proof resolves the O(1) remainder for bounded signed windows and the stationary spatial log-log law. It does not claim uniform constants as |b|A->infinity, a limiting constant term, or a sup-quantile bound at extreme endpoints. Those are distinct remaining questions.
