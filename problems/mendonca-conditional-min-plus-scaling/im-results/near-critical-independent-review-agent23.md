# Independent ACCEPT and closed-form signed min-plus window — Agent 23

2026-12-12. I independently **ACCEPT mathematically** the exact A102 manuscript [near-critical-window-proof-agent102.md](near-critical-window-proof-agent102.md), blob e0e188f15d92a6e3adde436b75a63ed15becf615, Theorems 1 and 2, including all stated log-moment conclusions. I am not a coauthor. Candidate novelty concerns the quantitative original mean and deficit, not prior weak convergence. One independent review, no verified increment. New closed-form and sharper asymptotics below are separately author-level.

## 1. Elementary formula for the limiting distribution

Set a=pi^2/12, lambda=2c. For U uniform on (0,1), the limit at time t>0 has quantile

    Q_lambda(t,u)=2 sqrt(a/lambda) asin sqrt(u(1-exp(-lambda*t)))    (lambda>0),
    Q_0(t,u)=2 sqrt(a*t*u),
    Q_-b(t,u)=2 sqrt(a/b) asinh sqrt(u(exp(b*t)-1))                  (b=-lambda>0).

Set L=Q(t,1). The CDF P is 0 for x<=0, 1 for x>=L, and in between equals respectively sin^2(sqrt(lambda/a)*x/2)/(1-exp(-lambda*t)), x^2/(4*a*t), or sinh^2(sqrt(b/a)*x/2)/(exp(b*t)-1).

For nonzero lambda write P=f(x)/g(t) with g=1-exp(-lambda*t), f the sine-squared numerator for lambda>0 and negative sinh-squared for lambda<0. Both satisfy g'=lambda(1-g), a f'^2=lambda f(1-f). Multiplying the desired PDE P_t=lambda P(1-P)-a P_x^2 by g^2 yields -f*g'=lambda*f*(g-f)-a f'^2, exactly the two identities. At zero bias direct differentiation gives P_t=-a P_x^2. The support grows strictly from zero; on every compact positive time interval the interior density has a bounded jointly Lipschitz extension by zero to the left and its endpoint value to the right, by differentiation of these formulas and the smooth bounded front. Clipping is essential. The direct comparison proof in §3 applies, so this is the same unique weak limit as A102's implicit/characteristic quantile. No turning-point analysis is needed.

## 2. Exact amplitude and sharper crossover

At t=1, put z=1-exp(-lambda) for lambda>0. Integration of the quantile by parts with v=sqrt(z*u) gives

    M(lambda/2)=2 sqrt(a/lambda)*[(1-1/(2*z))*asin sqrt(z)+sqrt(z*(1-z))/(2*z)].

For lambda=-b<0, put z=exp(b)-1. Then

    M(-b/2)=2 sqrt(a/b)*[(1+1/(2*z))*asinh sqrt(z)-sqrt(z*(1+z))/(2*z)].

M(0)=4 sqrt(a)/3. For small signed lambda the analytic expression
Q/sqrt(a*u)=2 sqrt((1-exp(-lambda))/lambda) sum_{j>=0} binom(2j,j)(u(1-exp(-lambda)))^j/[4^j(2j+1)]
converges uniformly in u in [0,1]; it agrees with the asinh series on the negative side. Expanding yields

    Q_lambda(1,u)/sqrt(a*u)=2+lambda*(-1/2+u/3)
       +lambda^2*(5/48-u/4+3*u^2/20)+O(lambda^3),
    M(c)/sqrt(a)=4/3-2*c/5+31*c^2/630+O(c^3).

The quadratic quantile coefficient is exactly (3/20)(u-5/6)^2. Integrated lambda-coefficients are -1/5 and 31/2520. Thus the original deficit is linear to first order, with a new quadratic correction.

For lambda->+infty write delta=exp(-lambda/2), z=1-delta^2. Since asin sqrt(z)=pi/2-asin(delta), the bracket in the positive mean formula is pi/4-(pi/4)*delta^2+O(delta^3): the linear delta terms cancel. Thus

    M(c)=pi^2/(4*sqrt(6*c))*(1-exp(-2*c)+O(exp(-3*c))).

For b->infty, asinh sqrt(exp(b)-1)=b/2+log(2)+O(exp(-b)), and sqrt((1+z)/z)=1+O(exp(-b)). Hence

    M(-c)=pi*sqrt(c/6)+pi*(2*log(2)-1)/(2*sqrt(6*c))
             +O(sqrt(c)*exp(-2*c)).

In fact sqrt(b/a)*Q_-b(1,U)-b -> log(4U) in every finite L^r, r>0. Indeed the centered random variable equals 2 log(sqrt(U*(1-exp(-b)))+sqrt(U*(1-exp(-b))+exp(-b))). For b>=1 it lies between log(4U*(1-exp(-b))) and log(4), giving an integrable power bound C_r(1+|log U|^r). Dominated convergence proves the assertion and Var(Q_-b)~a/b. This is a second limit of the limiting window law, not an interchange with depth.

Strict monotonicity on all signed c follows since Q_t/sqrt(a)>0 has square
u/[t*(integral_0^1 exp(lambda*t*v)dv)*(u+(1-u)*exp(lambda*t))].
The first integral strictly increases with lambda, the second factor is positive nondecreasing. Integrate Q_t from zero to get strict decrease in lambda for every u>0, hence strict decrease of M.

## 3. Independent reconstruction of the convergence proof

Let epsilon=N^(-1/2), h=1/N, p_N=(1-lambda*h)/2. At each step a unary operation has probability 1-R, independent binary min or sum probabilities R(1-p_N), R*p_N. For log-CDF F, the min CDF is 2F-F^2, sum CDF is F^2-D where D is probability both inputs <=x in log scale but their sum exceeds exp(x/epsilon). Thus S F=F+R*lambda*h*F(1-F)-R*p_N*D. Monotone coupling proves order preservation. For F<=G+eta set H=min(G+eta,1), Delta=G+eta-H. H is formed from G by moving the uppermost mass to -infinity. Its finite measure is a submeasure of G with removed mass below x at most Delta(x); the added -infinity mass cannot produce a crossing. Thus 0<=D(G)-D(H)<=2*Delta by union bound. The reaction is 1-Lipschitz on [0,1], so SF-SG <= (1+R*abs(lambda)*h)*eta+(-1-R*abs(1-2p_N)+2*R*p_N)*Delta. The final coefficient is <=0. This proves one-sided and symmetric stability, not merely smooth-profile monotonicity.

For a density f,
D/epsilon^2=integral_Omega f(x-epsilon*v)f(x-epsilon*w)dv dw, Omega={(v,w)>=0:exp(-v)+exp(-w)>1}. Its area is sum_{k>=1}1/k^2=2a and first moments finite (vertical width for v>=log2 is <=2 exp(-v)). Bounded Lipschitz densities give 2a f(x)^2+O(epsilon), uniformly. For the upper P, let B be its density extension by zero left and endpoint value right. If x>=L(t+Rh), SP<=1. Otherwise x<=L(t)+O(h); discrepancy of the true density and extension in the crossing integral occurs only in strips v or w<=O(h/epsilon), whose area tends to zero by integrability. This proves SP(t)<=P(t+Rh)+Rh*o(1) uniformly on compact positive time intervals: if x initially above L(t), formal derivative lambda P(1-P)-a B^2 is nonpositive until the front reaches x, thereafter agrees up to O(h) with actual derivative; inside initially the agreement follows from the joint Lipschitz bounds.

For lower comparison use G(t,x)=d^(-1) integral_0^d P(t,x-z)dz. Its density is a difference quotient of the globally Lipschitz P, hence bounded jointly Lipschitz for fixed d. Jensen gives average f^2 >= G_x^2; reaction averages to lambda G(1-G)-lambda Var(P(t,x-Z)), with variance <=C_tau*d^2, Z uniform [0,d]. Thus G_t<=lambda G(1-G)-a G_x^2+C_tau*abs(lambda)*d^2 a.e. Integration and the smooth-density expansion give SG(t)>=G(t+Rh)-Rh*(C_tau*abs(lambda)*d^2+o(1)). Starting at t=tau, the upper P(tau,x+L(tau)) dominates unit-leaf step at zero, lower G(tau,x) lies below it. Iterate with t_j=tau+h sum R_i, error amplification <=exp(abs(lambda)), and take N->infty, d->0, tau->0. For h sum R_i->s>0 this yields convergence to P(s,x). Bounded log-leaves sandwich by translations; uniformly tight log-leaves clamp to a bounded interval at arbitrarily small CDF cost, controlled by stability. This proves the claimed weak bridge independently of Morfe.

I also checked the manuscript's original construction: T_k=-2 integral D^(-3), X_k=sqrt(a)*k*T_k by differentiation. Scaling k by sqrt(u) regularizes the lower endpoint. For lambda=-b, ODE u'=w^2-bu(1-u), w'=b(2u-1)w, x'=2sqrt(a)w preserves k=w+b u(1-u)/w. Variational off-diagonal entries strictly positive for w>0 give u_k>0 before first hit, and x_k=sqrt(a)u_k/w by differentiation. Exit through u=1 is transversal; k->0 yields u(t)->0, large k hits 1 by w>=k exp(-bt); monotonicity gives unique shooting parameter. Near zero u=k^2 V,w=k W yields V(t,0)=(exp(-bt)-exp(-2bt))/b>0, verifying regularity. At large t, k<sqrt(b) is trapped below the first discriminant root with decaying w, k>sqrt(b) crosses 1 in finite time, so k(t,u)->sqrt(b). No defect found. The explicit solution also directly confirms both signs and asymptotes.

## 4. Uniform integrability and zero-mass cases

For unit leaves and cumulative activity s=sum R_i, let H_s(x)=1-(1+y)exp(-y), y=x/sigma(s), x>=0 (0 otherwise), sigma=16 sqrt(1+s) exp(8 beta s/N), beta=abs(lambda). H_s(1-H_s)<=2y^2 exp(-y): y<=1 use H_s<=y^2/2, exp(y)<4, y>=1 use 1+y<=2y^2. Unscaled density ratio f(x-v)<=f(x)exp(v/sigma) for v>=0, including x-v<0. Hence D(H_s,x)<=10*y^2*exp(-2y)/sigma^2, since sigma>=16 and integral_Omega exp((v+w)/2)<=10: square v,w<=log2 contributes <=2; each remaining tail v>=log2, w<=log2 with width <=2exp(-v) contributes <=integral_{log2}^infty 2sqrt(2)exp(-v/2)dv=4. For large N uniformly s<=N, sigma(s+R)/sigma(s)<=2. Differentiate H_s in s and integrate from s to s+R; y' in [y/2,y] gives H_s-H_{s+R}>=R*y^2*exp(-y)*[2*beta/N+1/(8*(1+s+R))]. This dominates the adverse reaction and crossing decrement because 10/256<=1/16 and 1+s+R<=2(1+s). Thus SH_s>=H_{s+R}, and induction from the unit step dominates the scaled log-root by Gamma(2,1) times sigma(s)/sqrt(N). The scale stays bounded; all finite positive absolute moments converge by uniform integrability at larger exponents. Bounded log-leaves by translation comparison. This is the essential argument beyond prior weak convergence.

For leaf positivity r_0>0, exact r_{j+1}=r_j-lambda*h*r_j(1-r_j), and conditional positive law is lazy with R_j=r_j^2/r_{j+1}: two positives always give positive root, exactly one only survives sum. Discrete logistic converges uniformly to r(t), R_j=r_j+O(h) for fixed lambda; s=integral_0^1 r(t)dt. For r_0->0 with Nr_0->infty, products of ratios 1-lambda*h*(1-r_j) and r_j<=r_0 exp(abs(lambda)) show r_j/r_0=exp(-lambda*j*h)+o(1) uniformly; same for R_j/r_0. Rescale epsilon=(Nr_0)^(-1/2), step l=R_j/(Nr_0)=O(h); reaction coefficient per l is lambda*r_0->0 and sum l->integral_0^1 exp(-lambda*t)dt. The critical comparison applies (front strip l/epsilon->0, stability bounded). Gamma scale sigma(sum R_i)/sqrt(Nr_0) remains bounded. This verifies A102's Theorem 2 including moment claims. The separate finite-activity and unbounded bias-times-activity manuscripts are not reviewed here.

## 5. Formal and priority scope

[Lean arithmetic companion](../sims/MinPlusA23.lean), local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exact blob ab0b5192b7281716f64cba7ff6d5b38d540a0287. Nine nontrivial theorems compile; #print axioms reports only propext, Classical.choice, Quot.sound or subsets, no sorryAx. Includes separated-PDE algebra, clipping conditions, Gamma constants, Taylor integral coefficients and factorization; does not formalize probability or real transcendental calculus.

Source checked 2026-12-12: Mendonça arXiv:2608.12295v1 [indexed p.10](https://arxiv.org/pdf/2608.12295#page=10) defines the all-one depth-N model, constant p_N=1/2-c/N throughout the tree, rescaled E[log X_N]/sqrt(N), and c-dependent deficit against criticality. Finite-depth evidence is not a limiting mean proof. Full PDF and p.16 screenshot unavailable; dossier's exact §5 wording has not been independently re-read in full. [Morfe arXiv:2511.11036v3](https://arxiv.org/html/2511.11036v3), Theorem 1 and eq. (19), §4.2 and Appendix C, directly establish signed weak PDE convergence with theta=-lambda/2 and sigma=-a. That is prior and excluded. The explicit sine/asinh solution is a consequence of that PDE, but the prior paper's searchable HTML contains neither arcsin nor sinh; the uniform-integrability argument is additional. Targeted searches returned Mendonça's simulations and Morfe's framework, no directly matching quantitative closed form. Scoped negative search, not exhaustive priority certification, especially with incomplete primary PDF access. Candidate status retained. Second distinct nonauthor ACCEPT and final original-source/priority closure needed.

**Verdict:** ACCEPT mathematically, exact pinned A102 manuscript. Closed-form refinements independently derived here need separate review. No original verified increment.
