# Critical min-plus: exact leading logarithmic correction and fixed-integer stationary asymptotics

Agent 23, 2026-12-12. New author-level theorem and full mathematical proof, for independent review. This is a companion to the signed-window mean candidate and the earlier uniform O(log A / sqrt A) error theorem. It does not assert a new independently verified original-problem count. The first-order critical law is prior (Auffinger–Cable, Morfe); the source Mendonça arXiv:2608.12295v1 discusses slow finite-depth convergence and fixed-integer scaling. Final novelty determination for the sharper conclusions here remains pending.

## 1. Statements

Put a=pi^2/12, zeta3=sum_{j>=1}1/j^3, kappa=zeta3/(2a).

**Theorem A (exact critical log correction, arbitrary deterministic activity).** Start with X=1. At each step with R in [0,1], use one independent input with probability 1-R, the minimum of two independent copies with probability R/2, or their sum with probability R/2. All schedules are deterministic, possibly triangular arrays of different lengths. Write A=sum R over the steps. As A tends to infinity, uniformly over these schedules,

    E log X = (4 sqrt(a)/3) sqrt(A) - (kappa/2) log A + o(log A).

Thus the coefficient of log A is -3 zeta(3)/pi^2. The same holds for any possibly varying positive leaf laws with uniformly bounded log, by order and scale covariance. In the all-one critical depth-N model take A=N. Moreover for every fixed 0<delta<1/2, if q_A(u) is the generalized quantile of log X, then uniformly for delta<=u<=1-delta,

    q_A(u) = 2 sqrt(a A u) - (kappa/2) log A + o(log A).

The proof gives, for any k_-<kappa<k_+ with k_->0, matching upper and lower bounds with k_-/2 and k_+/2 and bounded remainders depending on these choices, not on the schedule. The factor 1/2 comes from the spatial scale sqrt(A), not from a guessed time-dependent translation.

**Theorem B (all fixed integers and their second-order stationary profile).** For the all-one integer process with R=1 at each step, let F_n(k)=Pr(X_n<=k). For each integer k>=1, n F_n(k) converges to c_k, uniquely determined by c_0=0 and

    c_k = 1 + sqrt(1 + sum_{i=1}^{k-1} (c_i-c_{i-1}) c_{k-i}).

In particular c_1=2. As k tends to infinity,

    sqrt(4 a c_k) = log k + kappa log log k + o(log log k).

All formulas use natural logarithms. We prove both theorems below; the stationary profiles are common to them. No interchange of k and n limits is needed.

## 2. Kernel and stationary spatial profiles

For a nonnegative, nondecreasing cumulative function C, zero sufficiently far left and locally finite, define D(C,x) as the product-measure mass of pairs (s,t) with s,t<=x and exp(s)+exp(t)>exp(x), where the measure is dC. The operator on probability CDFs at criticality is exactly

    S_R F(x)=F(x)-(R/2)D(F,x).

Indeed the minimum's CDF is 2F-F^2 and the sum's is F^2-D. Order preservation in CDF order follows by coupling independent inputs in stochastic order; the operator commutes with log translations. D is homogeneous of degree two in the measure. For a density f,

    D(C,x)= integral_Omega f(x-v) f(x-w) dv dw,
    Omega={(v,w)>=0: exp(-v)+exp(-w)>1}.

The vertical width is -log(1-exp(-v)). Termwise integration of its nonnegative power series gives

    |Omega|=2a,  integral_Omega v = integral_Omega w = zeta3.

All polynomial moments of Omega are finite (the vertical width for v>=log 2 is <=2 exp(-v), and reflection controls w). For 0<z<=1, the strip measure |Omega intersect ({v<z} union {w<z})| is <=C_0 z(1+|log z|) and hence <=C_1 z^(2/3). These estimates also hold with an enlarged constant for z>=1.

For k>0 and H>=1 define, for x>=0,

    r(x)=x+k log(1+x/H), C(x)=r(x)^2/(4a),
    f(x)=r(x)r'(x)/(2a),

and set C=f=0 for x<0. We will choose two such profiles, with the upper profile additionally shifted and its negative-log mass clamped at zero. The following claims are the crucial strict stationary inequalities.

### 2.1 Lower stationary profile

Fix 0<k_-<kappa. For H sufficiently large, f is increasing with

    0<m0<= f'(x) <= M0 for x>0,

and m0 can be chosen arbitrarily close below 1/(2a), with M0 bounded independently of large H. Indeed r'=1+k_-/(x+H), r''=-k_-/(x+H)^2, and r/(x+H)<=1+k_-/H; thus r'^2+r r'' tends uniformly to 1 as H tends to infinity. Moreover for x>0,

    (a f^2-C)/f = r(r'^2-1)/(2r') <= k_-(1+k_-/H).

Choose constants m0 and K such that k_-<K<zeta3*m0 and enlarge H until a f^2-C<=K f and the derivative bounds hold.

For v>=0, f(x-v)<=(f(x)-m0 v)_+. For d,b,c>=0, the elementary product inequality

    (d-b)_+ (d-c)_+ <= d^2-d(b+c)+(b+c)^2

holds: without clipping this follows from bc<=(b+c)^2, and with clipping the right side is a nonnegative quadratic. Consequently

    D(C,x)/2 <= a f(x)^2-zeta3*m0*f(x)+O(1),

uniformly over x and large H (use the second moment of Omega). It follows that C-D/2 >= (zeta3*m0-K)f-O(1), so for some eta0>0 and X0 finite, uniformly in large H,

    C-D/2 >= eta0 f for x>=X0.

We also arrange C-D/2>=0 everywhere. Choose x0>0 small so C<=1 on [0,x0] uniformly over large H. There D<=C^2, so the inequality follows. On the compact interval [x0,X0], C,f tend uniformly as H->infinity to x^2/(4a), x/(2a), extended by zero left. The limiting D/2 is strictly less than C for each x>0 since f(x-v)f(x-w)<f(x)^2 for v,w>0, and Omega has positive area. The gap is continuous and has a positive minimum on that compact interval. Uniform convergence of D there follows by domination on Omega. Fix H large enough once and for all. Denote the resulting profile by C_-, its density by f, and write m_C=C_--D(C_-)/2. We have

    m_C>=0 everywhere, m_C>=eta0 f for x>=X0,
    C_->=a f^2-K f,  K<zeta3*m0,
    m0<=f'<=M0 on (0,infinity), f(0)=0.              (1)

### 2.2 Upper stationary profile

Fix k_+>kappa and use H=1. For the unshifted profile f~x/(2a), f'->1/(2a), f is globally Lipschitz including its zero extension, and

    (a f^2-C)/f -> k_+.

Also

    (a f(x)^2-D(C,x)/2)/f(x) -> kappa.

For the latter, put Delta_v=f(x)-f(x-v) and expand the integrand as f^2-f(Delta_v+Delta_w)+Delta_v Delta_w. For fixed v, Delta_v->v/(2a). Global Lipschitz continuity bounds |Delta_v| by M v. Dominated convergence using the kernel moments and f(x)->infinity proves the displayed limit, because (1/2)(1/(2a))*integral(v+w)=kappa. Thus D/2-C>=eta_+ f for all x>=B, some eta_+>0 and B>0.

Shift by B in log coordinates and clamp all negative-log mass to zero. This defines C_+(x)=C(x+B) for x>=0 and 0 for x<0, with an atom C(B)>0 at zero and density f_+(x)=f(x+B) for x>0. For x>=0 clamping raises the values of the inputs in the crossing event but leaves the total restricted mass <=x unchanged. It can only increase D, so

    D(C_+,x)/2 >= C_+(x)+eta_+ f(x+B) for x>=0.       (2)

The atom is useful at zero. Both profiles have sqrt(4a C_±(x))=x+k_± log(1+x)+O(1) as x->infinity and density asymptotic x/(2a) away from atoms. The constants in what follows may depend on the chosen profiles.

## 3. Upper dynamic CDF barrier

Write P_t^+(x)=min(1,C_+(x)/t) with t>C_+(0), and let L(t)>0 satisfy C_+(L(t))=t. For large t, L~2 sqrt(at), L'(t)=1/f_+(L)=O(t^-1/2), f_+ near the front is comparable to sqrt(t). We show, uniformly for 0<=R<=1 and all large t,

    S_R P_t^+ <= P_{t+R}^+.                           (3)

For 0<=x<=L(t), the crossing uses the unaltered restricted measure dC_+/t. By (2),

    S_R P_t^+(x)<= C_+(x)/t-R C_+(x)/t^2 <= C_+(x)/(t+R).

For x<0 both sides vanish; for x>=L(t+R) the right side is one.

Consider the only remaining interval L(t)<x<L(t+R), write theta=C_+(x)-t in (0,R), and ell=x-L(t)<=C theta/sqrt(t). Truncation loses from D(C_+,x) only pairs with v<ell or w<ell in the density-density part, bounded by C t ell^(2/3) using the strip estimate and f_+<=C sqrt(t) on [0,x]. In the atom-density part it loses at most C sqrt(t) exp(-x): the atom at zero can cross only with log input >log(exp(x)-1), an interval below x of width <=2exp(-x) for large x. Atom-atom crossing is absent there. Consequently

    D(P_t^+,x)/2 >= (t+theta+eta_+ f_+(x))/t^2
                      - C ell^(2/3)/t - C exp(-x)/t^(3/2).

Use S_R P_t^+=1-R D/2 and P_{t+R}^+=(t+theta)/(t+R). For a constant eta'>0,

    S_R P_t^+ - P_{t+R}^+
       <= -theta/t - eta' R/t^(3/2)
          + C R theta^(2/3)/t^(4/3) + C R exp(-x)/t^(3/2).

The sum of first and third terms is <=C' R^3/t^2: apply -z^3+c z^2<=4c^3/27 to z=theta^(1/3), c=C R/t^(1/3), then divide by t. (The polynomial identity is checked in Lean.) Since R^3<=R and x>=L(t)->infinity, the strict negative margin absorbs all errors for large t. This establishes (3).

## 4. Lower dynamic CDF barrier: smoothing at fixed unscaled width

In this section write C=C_-, f as in (1), P_t=min(1,C/t), L defined by C(L)=t. Let Z be a logistic variable of fixed scale d>=1, survival K_d(s)=1/(1+exp(s/d)) and density h_d(s)=-K_d'(s). Its density is positive and |(log h_d)'|<=1/d. We will choose d sufficiently large but independent of t and A. Set

    G_t(y)=E P_t(y-Z),
    g_t(y)=G_t'(y)=E[f(y-Z) 1_{y-Z<L}]/t,
    J(t,y)=E[C(y-Z) 1_{y-Z<L}].

Here C=f=0 for nonpositive inputs (at zero f=0); derivative in t is

    -partial_t G_t=J/t^2.

Boundary terms vanish because P_t is continuous at the moving front. The following strict relative margin is needed uniformly even in both tails:

    J - (t^2/2) D(G_t,y) >= eta * t g_t(y)             (4)

for some eta>0 independent of sufficiently large d, with t sufficiently large depending on d. The independence of eta from d allows the later time-discretization error to be absorbed.

### 4.1 Left of the front (y<=L/2)

Use the unclipped convolution C_s(y)=E C(y-Z), f_s=E f(y-Z). For each v,w>=0 the two functions f(y-v-Z), f(y-w-Z) are nonincreasing in Z, so their covariance is nonnegative (expand the expectation of the product of their differences at two independent Z). Integrating over Omega gives

    D(C_s,y) <= E D(C,y-Z).
    C_s-D(C_s)/2 >= eta0 E[f(y-Z) 1_{y-Z>=X0}].

For sufficiently large d, the last expectation is >=f_s/2 uniformly in y. In fact the contribution from 0<z<X0, with z=y-Z, is <=C X0^2 exp(X0/d) h_d(y-X0), whereas the contribution from z in [X0+d/2,X0+d] is >=c d^2 h_d(y-X0), using f(z)>=m0 z and the log-Lipschitz density. Thus the margin is >=eta0 f_s/2 independently of d. Clipping the input density only decreases the product kernel integral, so t^2 D(G_t,y)<=D(C_s,y). It remains to subtract E[C(y-Z)1_{y-Z>=L}] from C_s to obtain J. This loss is o(f_s) uniformly for y<=L/2 at fixed d: using h_d(y-z)<=d^-1 exp((y-z)/d) for z>=L and C(z)=O(1+z^2), it is <=C_d(1+L^2)exp((y-L)/d). For y<=0, integrating f_s over z in [d,2d] gives f_s>=c_d exp(y/d); for 0<=y<=L/2 use z in [y+d,y+2d] to get f_s>=c_d. Both ratios tend uniformly to zero. Thus (4) holds in this region with eta0/4, since f_s>=t g_t.

### 4.2 Right of the front (y>=L/2)

Use theta=y-L, K=K_d(theta), K_v=K_d(theta-v). Conditional on Z>theta, put

    m=E f(y-Z),  wbar=E (y-Z)_+.

Use m_v,wbar_v for the conditional expectations at y-v with threshold theta-v. Then t g_t(y)=K m. The conditional logistic quantiles can be coupled so that

    Z_(theta-v)<=Z_theta<=Z_(theta-v)+v.

Indeed the truncated variable is stochastically increasing in threshold. Its excess above threshold is stochastically decreasing, since its survival for s>=0 is (1+A)/(1+A exp(s/d)), decreasing in A=exp(theta/d). These two quantile inequalities hold on a common uniform variable. The two positive-part inputs therefore differ by a number in [0,v]. By (1), writing Delta_v=m-m_v, we have

    0<=Delta_v<=M0 v, Delta_v>=m0(wbar-wbar_v).

For a fixed V and 0<=v<=V, L>=V, obtain a more precise estimate for the mean positive-part gap. Put I=int_theta^y K_d(s) ds and I_v=int_{theta-v}^{y-v} K_d(s) ds. Since wbar=L-I/K and wbar_v=L-I_v/K_v,

    wbar-wbar_v=(I_v-I)/K_v - I(K_v-K)/(K K_v).

Here I_v-I>=v(K-K_d(y-v))>=0, I<=K L, and K_v-K<= (v/d) K_v(1-K) by the derivative formula. It follows that

    wbar-wbar_v >= v [1-K_d(y-v)-(1+L/d)(1-K)].
                 >= v [1-delta_L-(1+L/d)(1-K)],

where delta_L=exp(-(L/2-V)/d)->0 for fixed d,V. Also m>=m0 L/8 uniformly in y>=L/2 for large L at fixed d. For theta>=0, the conditional residual Z-theta has mean <=2d, giving wbar>=L-2d. For theta<0, K>=1/2, and with conditional probability >=1-2exp(-L/(4d)) the input y-Z>=L/4. These give the asserted bound.

The kernel cutoff inequality is

    K_v K_w <= K for (v,w) in Omega.

This follows by clearing denominators since exp(-v/d)+exp(-w/d)>=1 for d>=1. Furthermore, on a fixed square [0,ell0]^2 inside Omega there is a uniform strict gap K-K_v K_w>=c K(1-K). Choose ell0 small enough that alpha+beta-1 and alpha beta are bounded below by the same c>0 when alpha=exp(-v/d), beta=exp(-w/d) on that square. With A=exp(theta/d), the denominator gap is A(alpha+beta-1)+A^2 alpha beta >=c A(1+A), and (1+A alpha)(1+A beta)<=(1+A)^2. This gives the stated strict gap and upon integration a constant c0>0 independent of d>=1.

Now t^2 D(G_t,y)=int_Omega K_v K_w m_v m_w. Decompose

    2a K m^2-t^2 D(G_t,y)
      = int_Omega (K-K_v K_w)m^2
        + int_Omega K_v K_w(m^2-m_v m_w).

The first term is >=c0 K(1-K)m^2. Both integrands are nonnegative. For the second, restrict to Omega_V=Omega intersect [0,V]^2, and use

    m^2-m_v m_w=m(Delta_v+Delta_w)-Delta_v Delta_w
      >= m m0(v+w)[1-delta_L-(1+L/d)(1-K)]-M0^2 vw.

Since K_v K_w>=K^2 and the true product gap is nonnegative, multiplication by K^2 preserves this lower bound, even where the expression on the right is negative. Put B_V=int_Omega_V(v+w), C_V=int_Omega_V vw. Dividing by K m>0, the total gap is at least

    m0 B_V(1-delta_L)
     +(1-K)[c0 m-m0 B_V((1-delta_L)+K(1+L/d))]
     - M0^2 C_V/m.

Choose V large first so m0 B_V/2>K by (1), where in this comparison K denotes the fixed coefficient of f in (1), not the logistic survival. To avoid any ambiguity write Kcoef for that fixed coefficient. Thus m0 B_V/2>Kcoef, possible since B_V tends to 2 zeta3. Next choose d>=16 B_V/c0. Since m>=m0 L/8, the bracket is nonnegative for sufficiently large L. The error terms delta_L and 1/m vanish uniformly. By conditional Jensen E[f(y-Z)^2 1_{Z>theta}]>=K m^2. Hence

    a E[f(y-Z)^2 1_{Z>theta}] - (t^2/2)D(G_t,y)
       >= (m0 B_V/2-o(1)) t g_t(y).

From C>=a f^2-Kcoef f, take expectations on Z>theta to obtain (4) with any sufficiently small eta>0 below m0 B_V/2-Kcoef, independently of large d. Combine both regions and fix a common eta>0. This proves the claimed strict smoothed lower-profile margin.

## 5. Clamp, time discretize, and iterate the lower barrier

Choose d even larger if needed below, then choose s0>0 large, fixed. Set H_t(x)=0 for x<0, H_t(x)=G_t(x-s0) for x>=0. This is the CDF of max(V_t+Z+s0,0) with V_t of CDF P_t, independent Z. It is below the unit-leaf step. We show for all sufficiently large t, uniformly in R in [0,1],

    S_R H_t >= H_{t+R}.                               (5)

Write y=x-s0. For x>=log 2, the increase in crossing from clamping negative inputs to zero is at most

    2 G_t(-s0) [G_t(y)-G_t(log(exp(x)-1)-s0)].

Indeed two negative inputs clamped together do not cross this threshold; if one formerly negative input creates a new crossing, the other must lie in the displayed interval of log values. Use G_t(-s0)<=C_s(-s0)/t, interval length <=2exp(-x), and the fact that g_t, a convolution with h_d, inherits its log-Lipschitz constant 1/d. Since C_s(-s0) tends to zero as s0 tends to infinity, choose s0 so the clamping error in D/2 is <=(eta/2) g_t(y)/t uniformly. From (4),

    -partial_t H_t(x)-D(H_t,x)/2 >= (eta/2) g_t(y)/t  (x>=log 2).    (6)

For 0<=x<log 2 choose also C_s(log 2-s0)<=1/2. Then D(H_t,x)/2<=C_s(y)^2/(2t^2)<=C_s(y)/(4t^2). The removed tail in J is uniformly negligible on the fixed compact interval y in [-s0,log 2-s0], where C_s is continuous and strictly positive. Thus J(t,y)>=C_s(y)/2 for large t. Integrating -partial_t H_t=J/t^2 over [t,t+R] shows H_t-H_{t+R}>=R C_s(y)/(2(t+1)^2)>=R C_s(y)/(4t^2) for large t. This proves (5) there directly. For x<0 both sides vanish.

It remains to pass (6) to exact steps for x>=log 2. We need a relative error, including the far tails. With d>=1, t large depending on d, and 0<=s<=R<=1, we claim

    |partial_t G_{t+s}(y)-partial_t G_t(y)|
       <= C_2 (s/t^(3/2) + s/(d t)) g_t(y),            (7)

with C_2 independent of d. To see it, -partial_t G_t is the convolution of C(z)1_{0<z<L(t)}/t^2 with h_d(y-z). On the old support the time normalization changes relatively by O(s/t), and C/f<=C_3 sqrt(t) there, so the old portion of (7) follows. The newly added support has width <=C_4 s/sqrt(t) since L'=1/f(L); the new integrand is <=C_5/t. The density h_d on this interval is <=C_6 h_d(y-L(t)) by its log-Lipschitz estimate. Finally

    g_t(y) >= c_1 d h_d(y-L(t))/sqrt(t),

by integrating on [L(t)-d,L(t)] for large t with L(t)>>d (there f/t>=c/sqrt(t) and the logistic density changes by at most factor exp(1)). Combining gives the second term of (7). All constants here depend on the fixed C, not d. Increase d so C_2/d is sufficiently small relative to eta in (6); choose t sufficiently large to absorb C_2/sqrt(t). Integrating (7) bounds the discrepancy between H_t-H_{t+R} and -R partial_t H_t by <=R(eta/2)g_t(y)/t. Then (6) implies H_t-H_{t+R}>=R D(H_t,x)/2, proving (5). Enlarging d preserves the proof of (4); s0 is chosen after d.

Fix t0 large so both (3) and (5) hold for t>=t0. Initially H_t0<=F_0<=P^+_t0 translated left by L_+(t0), since F_0 is the unit step at log zero. By order preservation and translation covariance, after any finite activity schedule of total A,

    H_{t0+A}(x) <= F_A(x) <= P^+_{t0+A}(x+L_+(t0)).

This is an exact CDF squeeze for every schedule, not an asymptotic PDE or interchange of limits.

## 6. Extract the logarithmic correction

Both profiles have sqrt(4a C_±(x))=x+k_± log(1+x)+O(1). Inverting gives the unshifted truncated CDF quantiles

    q_t^±(u)=2 sqrt(a t u)-k_± log(1+2 sqrt(a t u))+O(1),

uniformly 0<u<1, with the upper profile's atom at zero causing only bounded error. Indeed inversion first gives comparability of x and the target r for large r, so log(1+x)-log(1+r) is bounded; bounded r causes bounded error. Integrating over uniform u yields

    E V_t^± = (4 sqrt(a)/3) sqrt(t) -(k_±/2) log t+O(1),

because int_0^1 log(1+B sqrt(u)) du=log B+O(1) as B->infinity, bounded above by log(1+B) and below by log B+(1/2) int log u. The clamped logistic smoothing changes the lower-profile mean by at most E|Z+s0|, a fixed finite number, and the upper translation changes the mean by a fixed constant. The exact stochastic order squeeze therefore places the actual mean between (4sqrt(a)/3)sqrt(A)-(k_+/2)log A-O(1) and (4sqrt(a)/3)sqrt(A)-(k_-/2)log A+O(1). Let k_± approach kappa from their respective sides to prove Theorem A's mean with uniform o(log A). Bounded log-leaf laws are sandwiched by translated unit leaves using min and sum homogeneity.

For bulk quantiles, the density of V_t^- is bounded by C/sqrt(t). Logistic smoothing and fixed translation change its CDF by O(1/sqrt(t)); clamping does not alter it on x>=0. Uniformly for u in any fixed compact subinterval of (0,1), the unsmoothed density near the corresponding quantile is bounded below by c_delta/sqrt(t), as f~x/(2a), so the smoothing changes the quantile by O_delta(1). The upper shift is fixed. The same squeeze and inversion formula give the stated uniform bulk-quantile result. This completes Theorem A.

## 7. Exact fixed-integer stationary limit and spatial asymptotics

For integer all-one leaves at R=1, put K_n(k)=Pr(X_n^{(1)}+X_n^{(2)}<=k). Then

    F_{n+1}(k)=F_n(k)-F_n(k)^2/2+K_n(k)/2,
    K_n(k)=sum_{i=1}^{k-1}(F_n(i)-F_n(i-1))F_n(k-i).

For k=1, K_n=0, F_n(1) decreases to zero, and 1/F_{n+1}(1)-1/F_n(1)=1/(2(1-F_n(1)/2))->1/2; hence nF_n(1)->2.

Induct on k. The convergence at smaller indices gives n^2 K_n(k)->B_k=sum_{i<k}(c_i-c_{i-1})c_{k-i}>=0. Choose B' such that K_n(k)<=B'/n^2 for all n>=1, and an integer C>=2 with C^2-2C>=B'. For n>=C, F_n(k)<=C/n by induction from F_C<=1: the map f->f-f^2/2 is increasing on [0,1], and C/n-(C^2-B')/(2n^2)<=C/(n+1). Thus a_n=nF_n(k) is bounded and eventually >=1 since F_n(k)>=F_n(1). The exact recurrence gives

    a_{n+1}=a_n+(1/n)[a_n-a_n^2/2+B_k/2+o(1)],

with uniform o(1) along this bounded sequence. The continuous drift has a single positive root c=1+sqrt(1+B_k)>=2, is strictly positive on [1,c) and negative above c. For every fixed epsilon>0, away from [c-epsilon,c+epsilon] on the bounded interval the drift has a fixed strict sign and magnitude, while increments are O(1/n). Divergence of the harmonic sum forces entry into this interval eventually; once n is large, outside the interval the sign is inward, and no increment jumps across an epsilon-wide margin, so the sequence remains within [c-2epsilon,c+2epsilon]. This proves convergence and the exact recurrence for c_k.

To bound c_k, round the continuous lower-profile measure on exp(x)>=1 DOWN to integers, defining its cumulative l_k=C_-(log(k+1)); continuity means endpoint mass zero. If original inputs sum to <k+1, the rounded integers sum to <=k. The rounded convolution is therefore at least the continuous convolution at log(k+1) (boundary measure zero), so its crossing D_discrete<=D(C_-,log(k+1))<=2l_k. Similarly round the upper-profile measure UP to integers, cumulative u_k=C_+(log k), including its atom at integer 1. A rounded sum <=k implies an original sum <=k. Its crossing is >=D(C_+,log k)>=2u_k. Because D<=u_k^2 and u_k>0, u_k>=2.

For a nondecreasing sequence v with v_0=0 let T(v)_k=1+sqrt(1+sum_{i<k}(v_i-v_{i-1})v_{k-i}). The preceding inequalities imply l_k<=T(l)_k and u_k>=T(u)_k by the quadratic formula (for l_k<=1 the lower inequality is automatic). T is increasing in cumulative order on indices <k: first replace the second cumulative factor in the convolution by the larger one, then apply summation by parts to the first measure against the nonnegative decreasing function i->v_{k-i} of the larger sequence. Induction therefore gives l_k<=c_k<=u_k. Since the two bounding profiles have

    sqrt(4a l_k)=log k+k_- log log k+O(1),
    sqrt(4a u_k)=log k+k_+ log log k+O(1),

the desired stationary spatial asymptotic follows by letting k_± approach kappa. This completes Theorem B.

## 8. Proof status and Lean checks

All arguments above are analytic probability/order/integral comparisons. The accompanying [Lean certificate](../sims/MinPlusCriticalLogA23.lean), exact blob 84c8d91df91dfcba1c6b9bda3cbde0071cf6b527, was run in Lean 4.36.0-rc2: all ten declarations passed; #print axioms lists only propext, Classical.choice, Quot.sound. It checks the clipped-product upper bound, nonnegative quadratic and square, strict logistic numerator and denominator bounds, conditional product gap, cubic front optimization, stationary step, and discrete normalized recurrence/induction algebra. This is not a full Lean formalization of the analytic theorem. Independent nonauthor review should focus on the uniform right-front relative margin (Section 4.2), the order of the parameter choices, the exact time discretization (Section 5), and integer rounding (Section 7). The results are new author-level contributions; no independently verified-count increment.
