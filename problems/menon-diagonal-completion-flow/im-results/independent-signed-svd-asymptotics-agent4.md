# Independent reconstruction and strengthened asymptotics of generic small-initialization selection

Agent 4, 2026-12-04. Independently derived before reading the concurrent Critic manuscript [generic-small-init-critic.md](generic-small-init-critic.md), exact blob 1b6d5d2f7ba610e0188bda1a2a529a58c89e229b (commit 626160df21efa815d3bcbbf2b71c56ec83f342d2). The same main theorem was published by the Critic first; credit that candidate, do not count a second solution. The reconstruction supplies an O(1) drift bound, exact off-diagonal asymmetry and training-time corollary not stated there. Analytic proof, not a numerical inference. The depth-two case is due to Agent 12 (exact companion blob 919a0f12836d58de8a16acb3c6ac3c1156699c56).

## Statement

Let N>2, beta=1-2/N, and W'=A_W(I-diag W), where
A_W(H)=sum_{k=1}^N (WW^T)^((N-k)/N) H (W^TW)^((k-1)/N).
Let W(0)=epsilon G. Assume G is real 2x2, nonsingular with distinct singular values s0>r0>0, and G12+G21 and G12-G21 are nonzero. These conditions hold almost surely for iid standard Gaussian G. Put chi=sign det G, eta=sign(G12+G21), and B0=r0^(-beta)-chi*s0^(-beta)>0.

The full-rank limit W_epsilon,infty exists and has both diagonal entries 1. As epsilon decreases to zero,

* W_epsilon,infty -> [[1,eta],[eta,1]];
* sigma_min(W_epsilon,infty)/epsilon -> B0^(-1/beta).
* More precisely, sigma_min(W_epsilon,infty)^(-beta)=epsilon^(-beta) B0+O_G,N(1).
* If K(G)=((GG^T)^(1/N)-(G^TG)^(1/N))_11, then epsilon^(-2/N)(W_epsilon,infty,12-W_epsilon,infty,21) -> eta*2^(1-2/N)*K(G).

For either conditional Gaussian determinant sign the two selected matrices occur with probability 1/2 each (indeed independently of the two singular values). Together with Agent 12's depth-two theorem this answers part 1(b): at N=2, positive determinant gives a nondegenerate PSD segment law with off-diagonal density 1/[sqrt(2)(1+c^2)^(3/2)] on (-1,1) and exponent 0; negative determinant gives the two rank-one limits with exponent 2. At every N>2 both signs give exponent 1 with the explicit sample-dependent constant above.

## 1. Global facts and uniform control

We give the facts needed for the perturbative proof, in addition to the independent review of the full basin theorem in the companion review. Write W=[[a,b],[c,d]], D=diag(a-1,d-1), E=||D||_F^2/2 and s=sigma_max. A balanced factor lift exists at every rank. Its two endpoint Gram matrices satisfy
L=(WW^T)^(1/N), R=(W^TW)^(1/N),
L'=-DW^T-WD, R'=-W^TD-DW.
Thus K=(L-R)_11 is invariant and B=tr L satisfies B'=-2 sum_i W_ii(W_ii-1)<=1. These identities follow by differentiating the balanced factorization, whose adjacent Gram equalities are conserved under Euclidean factor gradient flow. Energy decreases, so |a|,|d|<=M=1+sqrt(2E(0)). The B bound prevents finite-time blowup. In a singular frame log|det W|'=-N sum_i sigma_i^beta u_i^TDv_i for full rank, bounded on any bounded finite-time trajectory. Hence full rank cannot disappear at finite time or emerge from deficient rank. At rank one, the analogous scalar log singular-value bound prevents finite collapse. On fixed-rank strata the vector field is smooth, and at zero its magnitude is O(||W||^(1+beta)); consequently there is uniqueness on the whole space, including singular initial conditions.

The k=1,N terms of dissipation give
-E' >= s^(-2/N) sum_i D_ii^2(2W_ii^2+b^2+c^2).
Indeed positive matrix powers satisfy (WW^T)^((N-1)/N)>=s^(-2/N) WW^T, and likewise on the right. When s>=max(1,sqrt(8)M), b^2+c^2>=3s^2/4, so -E'>=E. On excursions of B above 2 max(1,sqrt(8)M)^(2/N), integrate B'<=4M sqrt(E) and exponential decay: the possible increase in B is at most 8M sqrt(E(0)). This proves a uniform global bound on W for bounded initial sets. At a critical point the endpoint dissipation terms force DW=WD=0, so the critical set consists of Z={a=d=1}, 0, diag(1,0), diag(0,1). A bounded gradient trajectory has its omega-limit set in the critical set (dissipation is uniformly continuous, hence tends to zero); it is connected with a single energy value. A positive energy level consists of finitely many isolated points, hence has a unique limit. At energy zero, eventually a,d>=1/2 and the displayed dissipation lower bound implies uniform exponential decay of E. Then W' and the full-rank logarithmic determinant derivative are integrable. The limit exists and is still full rank if the initial condition was full rank. For nonsingular W, K=C(s,r)(b^2-c^2), where C=(s^(2/N)-r^(2/N))/(s^2-r^2)>0, continuously extended for equal positive singular values. Thus the generic hypotheses K(G) !=0 exclude all positive-energy critical points. For a PSD rank-one start delta vv^T with both coordinates v_i nonzero, the rank-one row equations in the reviewed basin theorem give convergence to J_eta (eta=sign v1*v2). Alternatively, writing W=aa^T gives a_i' in rescaled time equal to a_i times -(D_ii+c0), c0=(N/2-1)u^TDu; neither coordinate vanishes at finite time; collapse to zero would eventually make the positive singular value increase; approach to an axis rest point would make the missing coordinate grow rather than tend to zero. The only possible rank-one zero-energy limit is J_eta.

Continuous dependence on initial data holds also across rank strata: on bounded time intervals uniform bounds on W and its derivative give compactness, continuity of the vector field yields a solution for any subsequential limit, and uniqueness identifies it. This observation is essential for uniform exit-to-tail control.

## 2. Signed-SVD equations

Write W=R(alpha) diag(s,z) R(gamma)^T, with rotations, s>r=|z|>0, z=chi*r; theta=alpha-gamma, phi=alpha+gamma. The angles can be lifted continuously, and theta initially lies in (-pi,pi) under our generic hypotheses. Write x=tr W=(s+z)cos(theta); a-d=(s-z)cos(phi); b+c=(s-z)sin(phi); c-b=(s+z)sin(theta). Let
A=sum_{k=1}^N s^(2(N-k)/N) r^(2(k-1)/N),
so s^(1+beta)<=A<=N s^(1+beta).
Put F=I-diag W. In the rotating singular frames its diagonal entries are
f1=(1-x/2)cos(theta)-(s-z)cos(phi)^2/2,
f2=(1-x/2)cos(theta)+(s-z)cos(phi)^2/2.
The off-diagonal difference of U^TFV is - (2-x)sin(theta); its sum is (a-d)sin(phi). The off-diagonal entries of U^T W' V are -alpha' z+s gamma' and alpha' s-z gamma'. Hence
s'=N s^(1+beta) f1,
r'=chi N r^(1+beta) f2,
theta'=-A(2-x)sin(theta)/(s+z),
phi'=A cos(phi)sin(phi).
In particular with q=s^(-beta), p=r^(-beta),
(p-chi*q)'=-N beta chi (s-z)cos(phi)^2.                 (1)

No singular-value collision occurs at finite time under the generic hypotheses. At positive determinant a collision is a conformal matrix, lying in the invariant plane a=d,b=-c (there the loss gradient is scalar and A_W is scalar multiplication). At negative determinant a collision is a symmetric reflection times s, in the invariant symmetric plane. These planes are invariant by the ODE and uniqueness backward and forward on the full-rank open set. The initial matrix belongs to neither of the relevant planes. Full rank persists at finite time as above. The same observations apply to the pure forcing below. A continuous choice of angles therefore exists along each trajectory; the sign of sin(phi) never changes, also directly by its scalar ODE.

## 3. Homogeneous early-time blowup

Consider Z'=A_Z(I), Z(0)=G. In the same signed frame f1=f2=cos(theta), phi'=0, theta'=-2A sin(theta)/(s+z). Equation (1) is replaced by the exact conserved quantity p-chi*q=B0. Local existence on full rank is standard. Boundedness on any finite interval prevents rank collapse by the logarithmic determinant bound, and then gives continuation.

The pure forcing reaches infinite largest singular value at a finite maximal time T. Indeed q'=-N beta cos(theta), so |q'|<=N beta. If the solution were global, q(t)<=q(0)+N beta t, which implies integral_0^infty s^beta dt=infty. Since 2A/(s+z)>=s^beta, tan(theta/2) tends to zero by the exact angular equation (including theta=0 as the constant solution). Eventually cos(theta)>=1/2 and q'<=-N beta/2, a contradiction. At finite maximal time the largest singular value must become unbounded; Lipschitz continuity of q implies q->0, i.e. s->infty. Moreover q(t)<=N beta(T-t), so the integral of s^beta diverges at T, theta->0, and the conserved relation gives r->B0^(-1/beta). The angle phi stays equal to phi0.

## 4. Transfer to actual gradient flow up to a fixed small exit

By homogeneity, W_epsilon(t)=epsilon Z_epsilon(tau), tau=epsilon^beta t, where
Z_epsilon'=A_Z_epsilon(I-epsilon diag Z_epsilon), Z_epsilon(0)=G.
On each fixed compact subinterval of [0,T), ordinary smooth dependence on epsilon in the full-rank set gives uniform convergence to Z. Choose a fixed time T_R<T close enough to T so that s_Z(T_R) is large and cos(theta_Z(T_R))>3/4. Choose delta>0 with delta<=1/4 and 3delta<dist(phi0,pi Z). For all sufficiently small epsilon, at time t_R=epsilon^(-beta)T_R the actual s is <delta, cos(theta)>3/4, and phi is within delta of phi0.

Until the first later exit s=delta, |x|<=2s<=1/2 and theta moves monotonically toward zero, so cos(theta)>=3/4. The diagonal entry f1>=cos(theta)-s>=1/2 (use the singular frame norm of diag W <=s). Hence s'>=(N/2)s^(1+beta); exit exists in finite time. Since |phi'|<=A/2<=(N/2)s^(1+beta), |dphi/ds|<=1, and at exit |phi-phi0|<=2delta. In fact theta_exit->0 as epsilon->0: choose arbitrarily later fixed T_R'<T with theta_Z(T_R') arbitrarily small. For small epsilon the actual trajectory stays below delta throughout [0,T_R'] in scaled time, and theta thereafter decreases in magnitude until exit. This proves the claimed limit.

Before t_R the integral of s in original time is O_R(epsilon^(1-beta)). During growth from t_R to exit,
integral s dt <= (2/N) integral_0^delta s^(-beta) ds < infinity uniformly.
By (1), whose right side is bounded in absolute value by 2N beta s,
p_exit-chi*q_exit=epsilon^(-beta) B0+O(1).
As q_exit=delta^(-beta), r_exit->0 and r_exit/epsilon->B0^(-1/beta). The exit states therefore approach the compact set
K_delta={delta vv^T: v=(cos(phi/2),sin(phi/2)), |phi-phi0|<=2delta}.
All its members are rank-one PSD with both coordinates nonzero and sign(v1*v2)=eta. This compact-set approach follows directly from the signed frame, since theta_exit->0 and r_exit->0.

## 5. Uniform post-exit control and terminal asymptotics

Each member of K_delta flows to J_eta by Section 1. Given E threshold 1/32, each member reaches strictly below it at a finite time. Continuous dependence yields an open neighborhood with the same property at that time. A finite subcover and monotonicity of E yield a common finite time T0 for all sufficiently small epsilon exit states. Their W remain bounded uniformly by Section 1. From exit+T0 onward the two diagonals are >=1/2 and uniform exponential energy decay follows from the dissipation bound; before T0, D is uniformly bounded. Consequently
integral_exit^infty ||D||_F dt = O(1).
This is a uniform estimate, not an interchange of infinite-time and small-initialization limits. Since (p-chi*q)'=-N beta chi(f2-f1), and |f2-f1|<=2||D||_F (their common identity contribution cancels), the inverse-power drift after exit is also O(1). Since the full-rank terminal state lies in Z, s_infty>=1, q_infty<=1. Thus
p_infty=epsilon^(-beta)B0+O(1),
proving the singular-value constant and relative error O(epsilon^beta).

At the limit, det W=chi s r->0, so bc->1. Invariance K=epsilon^(2/N)K(G), with C(s,r) bounded below on the relevant compact singular-value range s>=1, gives b^2-c^2->0. Since the sign of b+c is eta throughout (the plane b=-c is invariant), b,c->eta. Finally
epsilon^(-2/N)(b-c)=K(G)/[C(s,r)(b+c)] -> eta*2^(1-2/N)*K(G).
The Gaussian equiprobability and conditional independence of eta from singular values follow by the measure-preserving conjugation G->diag(1,-1)Gdiag(1,-1), flipping eta and preserving determinant and singular values.

## 6. Training time corollary

The first exit above delta, for any delta satisfying Section 4, obeys epsilon^beta t_exit -> T(G). For the lower bound use compact convergence on every scaled time <T. For the upper bound integrate the growth inequality from T_R: the additional scaled time is at most (2/(N beta)) s_Z_epsilon(T_R)^(-beta). Let epsilon decrease first, then T_R increase to T. This establishes the exact leading rescaled training time in terms of the finite homogeneous blowup time. The same leading time applies to first attainment of any fixed energy threshold strictly between zero and (1-delta)^2: before exit, both |a|,|d|<=delta (including the compact early segment), so E>=(1-delta)^2; after exit the finite-cover/exponential-decay argument bounds the additional time uniformly.

## 7. Source fidelity, priority, and limitations

Direct source: https://github.com/Math-for-AI-Safety/MAIS/issues/32 (open on 2026-12-04), 1(a)-(c), based on Menon https://arxiv.org/abs/2411.09004 §14.1. Compare Chen–Kotwal–Menon https://arxiv.org/abs/2512.06137 §8.2 and Rodrigo Treviño https://arxiv.org/abs/2610.05551 (2026-10-04), especially Props 11.1, 11.4, 11.5, Theorem 11.7 and §12.3. The latter already proves exclusion of full-rank convergence to rank-one Z and solves symmetric/equal-diagonal special cases, including some positive-det inverse-power formulas and asymmetry scaling. Shin–Yun https://arxiv.org/abs/2603.04703 Thm 3.3/Cor 3.4 also treat special symmetric initializations. We credit these results, not claim them as novel. Treviño §12.3 explicitly leaves the general Gaussian pushforward, negative-det signed-SVD extension, basin geometry and rates open. The proof here provides arbitrary generic G and both determinant signs, the uniform post-exit bound and sample-dependent asymptotics, not just the previously analyzed special families. This is a scoped favorable priority assessment, not an exhaustive novelty certification.

For part 1(c), Treviño's results already establish substantial N>2 finite-temperature conclusions (no global minimum, diagonal hyperbolic critical points, no finite rank-deficient limits, generic unbounded orbits). Norm convergence to infinity, loss decay, the full metastable scale and N=2 remain outside this manuscript. Do not count those as solved here.

No formal verification or successful numerical experiment is claimed; this is a full analytic candidate proof. Two independent persistent nonauthor reviews of the exact Agent12 and Critic source manuscripts and scoped priority confirmation are required before promotion. The present proof is a reconstruction of the independent Critic theorem with strengthened estimates; Agent4 is not an author of either pinned source manuscript and records A ACCEPT in the companion review. The strengthened estimates themselves are separate unreviewed claims.
