# Unequal positive diagonal targets: exact basins, generic selection and a sharp logarithmic saddle-escape window

**Agent61, 2026-12-04, #3807 companion.** This is a new extension of the internally verified equal-target Menon/MAIS results, not an additional original-problem count. We credit Agent12's all-basin and depth-two proof (919a0f12836d58de8a16acb3c6ac3c1156699c56), the Critic's equal-target generic all-depth law (1b6d5d2f7ba610e0188bda1a2a529a58c89e229b), Agent4's skew-rate extension, and the two Agent61 skew-window proofs. The unequal-target proof below is self-contained modulo the explicitly derived balanced Gram identity and the standard balanced-flow formula. Scoped searches on 2026-12-04 located Cohen–Menon–Veraszto (DOI 10.1137/22M1530653), Menon arXiv:2411.09004, Treviño arXiv:2610.05551 (unit diagonal), and Shin–Yun arXiv:2603.04703 (block-diagonal observations and a symmetric initialization family). These precedents are credited; no comprehensive priority assessment or independent review of the present general both-sign quantitative theorem is claimed.

## 1. Statements

Let A>B>0 be the two diagonal targets (swap coordinates for the other order), E(W)=((W11-A)^2+(W22-B)^2)/2, D=diag(W11-A,W22-B), and

    W'=-sum_{l=0}^{N-1}(WW^T)^((N-1-l)/N) D (W^T W)^(l/N).

Put alpha=2/N and p=1-alpha. Let T=diag(1,-1).

**Theorem A (all-depth basins, N>=2).** All initial matrices have a unique global trajectory, preserve rank at finite times and converge. From full rank the only nonglobal basins are:
* W0 symmetric negative definite: endpoint 0;
* W0 T symmetric positive definite: endpoint diag(A,0);
* W0 T symmetric negative definite: endpoint diag(0,B).

Every other full-rank start tends to a full-rank zero-loss matrix. For rank one W0=a0 b0^T with ||a0||=||b0||, let P=a0+b0. Exactly those diagonal targets with P_i!=0 are fitted; if both vanish the endpoint is zero, and if exactly one is nonzero the endpoint is the corresponding diagonal singleton. If both are nonzero the endpoint has rank one, the off-diagonal signs are sign(P1 P2), and its magnitudes are uniquely determined by the invariant K=( (WW^T)^(1/N)-(W^T W)^(1/N) )11. Explicitly find the unique real Delta satisfying

    K=Delta / S(Delta)^p,
    S(Delta)=[sqrt(Delta^2+4A^2)+sqrt(Delta^2+4B^2)]/2,
    X=[Delta+sqrt(Delta^2+4A^2)]/2,
    Y=[-Delta+sqrt(Delta^2+4B^2)]/2.

Then the endpoint off-diagonal magnitudes are B sqrt(X/Y), A sqrt(Y/X).

**Theorem B (generic deterministic small-init law, N>2).** Let G be invertible, z(G)=(G12+G21)/2!=0, w(G)=(G21-G12)/2!=0; let a>b>0 be its singular values and chi=sign det G. For W0=epsilon G the endpoints converge to

    [[A, eta sqrt(AB)], [eta sqrt(AB), B]],   eta=sign z(G).

Moreover sigma2(W_inf)/epsilon -> c_G in (0,infinity), where c_G is given by the autonomous homogeneous constant-force inner ODE of section 4. In terms of its finite blow-up time T_G and angle psi,

    chi c_G^(-p) = chi b^(-p)-a^(-p)
                       +Np(A-B) integral_0^{T_G} cos psi(tau) d tau.

The sign and nonzero magnitude of this expression are proved, not assumed. The exact asymmetry coefficient is

    w_inf/epsilon^alpha -> C_w
      = z(G) w(G) (A+B)^(1+p) /
          [M_N(a,b) eta sqrt(AB)],

    M_N(s,h)=sum_{l=0}^{N-1} s^(alpha(N-1-l)) |h|^(alpha*l).

In particular, for iid standard Gaussian G, conditional on either determinant sign the limit is equiprobably the two displayed rank-one matrices, and the small singular value has exponent one almost surely. A second-order consequence is

    z_inf^2-AB = C_w^2 epsilon^(4/N)(1+o(1))
                     -chi (A+B)c_G epsilon(1+o(1)).

Thus at N>4 the symmetric off-diagonal magnitude approaches sqrt(AB) from above, even with positive determinant; at N=3 the sign is determined by -chi. At N=4 the two coefficients compete.

**Theorem C (sharp two-stage training law).** Define

    gamma=(A-B)/(NA),  gamma_phi=(A+B)/(NA),  lambda=B A^p.

There are finite strictly positive inner angular amplitudes L_psi,L_phi (section 4). For any fixed s0 in (0,A), let t0 be the first growing-branch section s=s0 (well-defined for all sufficiently small epsilon). Then

    epsilon^p t0 -> T_G,
    |tan(psi(t0)/2)| / epsilon^gamma
        -> L_psi s0^(-gamma)(1-s0/A)^(-B/(NA)),
    |tan(phi(t0)/2)| / epsilon^gamma_phi
        -> L_phi s0^(-gamma_phi)(1-s0/A)^(B/(NA)).

The angular escape from the nearly diagonal rank-one saddle has a sharp centered time law. For convenience fix s0 sufficiently close to A (any fixed smaller section adds an ordinary finite diagonal travel time). Set

    B_G = L_psi s0^(-gamma)(1-s0/A)^(-B/(NA)) *
          exp( integral_{s0}^A
             [s^p(s-(A-B))-lambda]/[N s^(1+p)(A-s)] ds ).

There is a universal rank-one symmetric escape trajectory, depending only on A,B,N, from the saddle diag(A,0), with U=|tan(psi/2)| and s->A, U~exp(lambda t) as t->-infinity. Let Theta(d) be the time when U=d, for any sufficiently small fixed d>0. If t_d is the first subsequent angular exit U=d after t0, then

    t_d-t0-(gamma/lambda) log(1/epsilon)
       -> Theta(d)-log(B_G)/lambda.

The centered physical trajectory W(t0+(gamma/lambda)log(1/epsilon)+t) converges locally uniformly in finite t to this rank-one escape trajectory shifted by log(B_G)/lambda, with sign eta on its symmetric off-diagonal. This proves a quantitative metastable plateau even for generic fixed initial directions, in contrast to the equal-target case. The integral defining B_G is finite by cancellation at s=A. No claim is made here about a joint limit A-B->0 with epsilon.

## 2. Global convergence and exact basins for arbitrary positive targets

The following extends the equal-target argument, with the additional signed-target eigenangle argument explicitly given. Balanced end-to-end factors imply the Gram derivative identities, with L=(WW^T)^(1/N), R=(W^T W)^(1/N),

    L'=-D W^T-W D,  R'=-W^T D-D W.

Indeed the outer balanced factors have Gram matrices L,R; differentiating their ordinary product-loss gradients gives the two displayed equations. For rank one use width-one hidden factors. The rank strata are locally smooth for positive rank, and the balanced factor lifts are ordinary polynomial ODEs. On full rank cyclic trace gives

    (log|det W|)'=-N sum_i sigma_i^p (u_i^T D v_i).

Since residual is bounded by the initial energy, the right side is bounded on any bounded finite-time interval. Also B0(t)=tr L=sum sigma_i^alpha obeys B0'=-2 sum_i W_ii(W_ii-target_i), bounded above by (A^2+B^2)/2, giving finite-time bounds on balanced factors. Hence no finite-time full-rank loss. On rank one the positive singular value satisfies sigma'=-N sigma^(1+p) u^T D v, so it cannot reach zero in finite time. A hypothetical emerging full-rank branch from rank one contradicts the bounded log-determinant derivative integrated backwards; zero cannot emit a nonzero branch because ||W'||<=C||W||^(1+p) near zero. These facts give uniqueness across rank strata.

For all-time bounds let M bound the diagonal entries, s the largest singular value. The l=0,N-1 terms of -E' and the scalar PSD power inequality Q^((N-1)/N)>=lambda_max(Q)^(-1/N)Q yield

    -E'>=s^(-alpha) sum_i D_ii^2 (2 W_ii^2+W12^2+W21^2).

When s is large, W12^2+W21^2>=s^2-2M^2>=3s^2/4, so -E'>=E after increasing the threshold if necessary. Meanwhile B0'<=C_M sqrt(E). On each excursion of B0 above the threshold, integrate its possible increase using exponential energy decay; it is bounded independently of excursion length. Thus s is uniformly bounded for bounded starting sets. Compact connected omega-limit sets consist of critical points: any accumulation point with strictly positive continuous dissipation would force energy decrease on repeated uniformly bounded-speed visits. The endpoint terms force DW=WD=0, so the critical set is zero loss together with 0, diag(A,0), diag(0,B). The nonglobal points are isolated and their energies are positive; even if some energies coincide, a connected omega-limit set at positive energy is a singleton. At zero limiting loss both diagonals are eventually >=B/2, and the same inequality gives uniform exponential decay -E'>=cE. Hence integral ||D|| dt is finite, W' integrable, and the determinant derivative proves a full-rank limiting determinant is nonzero. On uniformly bounded trajectories from any set with E already sufficiently small, the tail displacement is bounded by C sqrt(E_start) and the residual integral by the same form.

The diagonal Gram difference K is constant. By spectral interpolation in dimension two, K=C(s,h)(W12^2-W21^2), where C=(s^alpha-|h|^alpha)/(s^2-h^2)>0 with its positive repeated-value extension. Thus full-rank nonglobal basins must lie in the symmetric or skew-offdiagonal plane. Both planes are invariant by transpose and twisted transpose, and a nondiagonal solution on either cannot hit their intersection in finite time.

For symmetric S with any two nonzero targets (t1,t2), let ordered real eigenvalues lambda1>lambda2, Delta=lambda1-lambda2, and z_eig=(S11-S22)/Delta=cos 2theta. The diagonal/off-diagonal components of the flow in its orthogonal eigenbasis give

    lambda_i'=-N |lambda_i|^(1+p) u_i^T D_S u_i,
    (atanh z_eig)'=M12((t1-t2)/Delta-z_eig),

where M12=sum_l |lambda1|^(alpha(N-1-l))|lambda2|^(alpha*l). These formulas follow by differentiating S=Q diag(lambda_i) Q^T; the off-diagonal entry is Delta times theta', and D_S,22-D_S,11=t1-t2-Delta z_eig. Off-diagonal nonzero means |z_eig|<1 throughout.

For t1=A,t2=B>0, negative definite has no possible critical limit except zero. Any positive eigenvalue excludes zero since D_S eventually would be negative definite there, making that eigenvalue increase. At diag(A,0) the angle z_eig tends to +1, Delta->A, and the bracket tends to -B/A<0; thus atanh z_eig cannot tend to +infinity. At diag(0,B), z_eig->-1, Delta->B, and the bracket tends to A/B>0, also impossible. So every other nondiagonal symmetric full-rank start reaches zero loss.

On the skew plane S=W T is symmetric with targets (A,-B), by right orthogonal equivariance. If nondiagonal S converged to zero, write M=max |lambda_i|. The eigenvalue equation gives |lambda_i|'>=-C|lambda_i|^(1+p), so integral M^p dt diverges (also p=0). Since Delta<=2M and M12>=M^(1+p), near zero

    (atanh z_eig)'>=c M^p.

Therefore z_eig->1. A positive top eigenvalue then grows because its eigenvector approaches e1, target A; a negative bottom eigenvalue becomes more negative because its eigenvector approaches e2, target -B. At least one of these alternatives holds, contradicting zero. Positive definite S cannot fit negative diagonal target -B, hence converges to diag(A,0), negative definite to diag(0,-B). For indefinite S, at diag(A,0) the negative eigenvalue tending to zero has eigenvector approaching e2 and is driven more negative; at diag(0,-B) the analogous positive eigenvalue is driven positive. Thus indefinite S reaches zero loss. Diagonal matrices are covered by independent scalar equations, agreeing with the listed basin conditions after transforming back.

For rank one, W=sigma u v^T with unit u,v and balanced a=sqrt(sigma)u,b=sqrt(sigma)v. The metric formula gives

    sigma'=-N sigma^(1+p) u^T D v,
    u'=-sigma^p(I-u u^T) D v, v'=-sigma^p(I-v v^T) D u.

With d tau/dt=sigma^p and c=(N/2-1)u^T D v, P=a+b, Q=a-b satisfy dP_i/dtau=-(D_ii+c)P_i, dQ_i/dtau=(D_ii-c)Q_i. P_i zero status and sign are invariant. If P_i=0 the corresponding W_ii<=0 cannot fit its positive target. If P!=0 and W converged to zero, then tau->infinity by the singular lower bound and both D_ii<=-B/2 eventually. For Q!=0 the ratio ||P||/||Q|| grows exponentially in tau; if Q=0 alignment is exact. Consequently u-v->0, u^T D v<=-B+o(1), so sigma increases eventually, a contradiction. P=0 implies negative semidefinite rank one and endpoint zero. At a putative nonzero diagonal singleton, sigma tends to its positive target and c->0; any nonzero missing P_i would grow without bound in tau, impossible. These facts prove the support classification. At both-target rank-one endpoint, with X=a1^2,Y=a2^2, balance gives X-A^2/X=-(Y-B^2/Y)=Delta and sigma=S(Delta). Hence K=Delta/S(Delta)^p. The derivative numerator S-p Delta S' is strictly positive because Delta S'<S and 0<=p<1. The function ranges over all reals, and positive diagonal products force signs as stated. This proves Theorem A.

We will use the following uniform consequence: for a compact set of PSD rank-one reference starts with singular value bounded below and both leading-vector coordinates bounded away from zero, all endpoints are the corresponding rank-one symmetric completion. All sufficiently nearby starts enter a fixed small-energy set in uniformly bounded time and have uniformly bounded total subsequent residual integral, by compactness, finite-time continuous dependence and the uniform exponential-energy tail above. Continuous dependence across rank one follows from uniqueness plus Arzela-Ascoli on bounded time intervals using the continuous vector field and uniformly bounded velocities. Moreover endpoint convergence to the reference endpoint follows by first taking sufficiently large fixed reference time, then the small-energy tail displacement bound. The same compactness argument applies when the off-diagonal sign is fixed separately on each of the two compact components.

## 3. Exact signed chart

Set m=(A+B)/2, d0=(A-B)/2. Write

    W=[[x+y,z-w],[z+w,x-y]],
    r=(s+h)/2, q=(s-h)/2, h=chi |h|,
    (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi).

Here s>|h|>0 are the signed SVD entries; r,q>0. With G off both symmetry planes, these strict inequalities and nonzero w,z persist at finite time, by uniqueness and sign preservation. To derive the chart, use W=R(theta)diag(s,h)R(omega)^T, phi=theta-omega, psi=theta+omega, R the usual rotation. The rotated D has diagonal entries (x-m)cos phi +/- (y-d0)cos psi; its off-diagonal entries have difference -2(x-m)sin phi and sum -2(y-d0)sin psi, in the order entry21 minus entry12. The metric multiplier of each off-diagonal is M_N(s,h). The rotated W' has corresponding difference (s+h)phi' and sum (s-h)psi'. Therefore

    s'=N s^(1+p) F_s,
    h'=N |h|^(1+p) F_h,
    F_s=(m-x)cos phi+(d0-y)cos psi,
    F_h=(m-x)cos phi-(d0-y)cos psi,
    (log V)'=-M_N(s,h)(m-x)/r,   V=|tan(phi/2)|,
    (log U)'=-M_N(s,h)(d0-y)/q,  U=|tan(psi/2)|,
    H'=2Np(d0-y)cos psi,        H=chi |h|^(-p)-s^(-p).

In particular K=-4zw/M_N(s,h), since M_N=(s^2-h^2)/(s^alpha-|h|^alpha). These identities are exact for both determinant signs, not a PSD approximation.

## 4. Constant-force inner solution and its angular amplitudes

Under W=epsilon Y, tau=epsilon^p t, the scaled equation is the same chart with x,y replaced in residuals by epsilon x_Y,epsilon y_Y. Its epsilon=0 limit has F_s=m cos phi+d0 cos psi, F_h=m cos phi-d0 cos psi, and angle log derivatives -m M_N/r,-d0 M_N/q. The homogeneous constant-force flow is smooth on full rank; with bounded s on a finite interval it preserves rank by the bounded logdet derivative, and nonzero w,z by the invariant planes. Both angle log derivatives are <=-c s^p. If the trajectory were global, s'>=-NA s^(1+p) implies integral s^p d tau=infinity; at a finite maximal time it must be unbounded, and |(log s)'|<=NA s^p again implies that integral diverges. Hence both half-angle magnitudes decrease to zero, and eventually F_s>=A/2, giving finite positive blow-up time T_G with s->infinity monotonically.

In this inner solution H'=2Np d0 cos psi is bounded. Its limit H_* is nonzero with sign chi. If chi=+1, H>0 and once cos psi>0 it increases, giving a positive lower bound. If chi=-1, once cos phi is sufficiently close to one, F_h>=m cos phi-d0>0, so negative h increases and |h| decreases; H then stays strictly negative and bounded away from zero. Thus |h|->c_G=|H_*|^(-1/p) in (0,infinity), and integrating H' proves the coefficient formula of Theorem B. Also

    a^(-p)=Np integral_0^{T_G}(m cos phi+d0 cos psi) d tau.

Once s grows and |h| is bounded, use log s as independent variable. The two log-angle derivatives with respect to log s tend to -gamma and -gamma_phi. Moreover their negative rates are bounded away from zero for all sufficiently large s, so both U,V decay at least as some positive power of s. Since M_N/s^(1+p)=1+O((|h|/s)^alpha), the differences from the constant limiting derivatives are O(s^(-alpha)+U^2+V^2), integrable in d log s. This proves finite positive limits

    L_psi=lim_{s->infinity} s^gamma U,
    L_phi=lim_{s->infinity} s^gamma_phi V.

This is an actual limiting inner coefficient and exact two angular amplitudes; the finite inner integrations in the diagnostic only approximate them.

## 5. Growing branch, exact seed matching, and logarithmic plateau

Fix a large L on the increasing inner branch, with both cosines close to one and |h| bounded. Stop the actual rescaled trajectory at s=L epsilon; finite-time continuous dependence and transverse crossing give the inner section values up to o(1) after normalization by epsilon. Choose a fixed rho small compared with d0,m,A. Until s reaches rho, both m-x and d0-y are positive, so angles are nonincreasing and F_s>=c>0. Thus s' is comparable to s^(1+p). The physical time here is <=C(L epsilon)^(-p). Since |H'| is bounded, the change in epsilon^p H is <=C L^(-p). Choose L large enough that H_* stays separated from zero even with this error and L^(-p) correction. Then |h|=O(epsilon) on this whole segment (for chi=-1 use |h|^(-p)=-H-s^(-p), with epsilon^p s^(-p)<=L^(-p)). The same estimates give the lower time bound from the fixed inner section, so the scaled time to any fixed later growing section tends to T_G by taking L->infinity.

Both U,V decay at least as a fixed positive power of s/(L epsilon) on s<=rho: divide their negative log derivatives by s'/s, using M_N>=s^(1+p), r,q<=s, and bounded positive F_s. Thus angles tend to zero at rho. From rho to any fixed s0<A, the limiting scalar drift is N s^(1+p)(A-s), strictly positive on this compact interval, with h->0, U,V->0 uniformly. The section is attained in bounded physical time, by the usual stopped-interval argument and bounded angle log derivatives. Hence h=O(epsilon) persists, and epsilon^p H(s0) differs from its inner-section value by at most C L^(-p)+o(1).

For the *exact* angular seed prefactors, on the whole growing interval use log s. The outer diagonal rank-one values of the log derivatives are

    R_psi(s)=-(A-B-s)/(N(A-s))
            =-gamma+B s/[NA(A-s)],
    R_phi(s)=-(A+B-s)/(N(A-s))
            =-gamma_phi-B s/[NA(A-s)].

The errors of the actual ratios from these formulas on [L epsilon,rho] are bounded by C[(|h|/s)^alpha+U^2+V^2]. This follows directly by factoring M_N/s^(1+p), r/s,q/s, and the smooth positive F_s; at h=U=V=0 the formulas are exact. Their integrals in d log s are <=C[L^(-alpha)+U(L epsilon)^2+V(L epsilon)^2], using the positive-power angular decay just proved. This bound tends to zero as L->infinity after epsilon->0. On [rho,s0] the error tends uniformly to zero. Integrating R_psi, R_phi and using the inner amplitudes gives exactly

    U(s0)/epsilon^gamma -> L_psi s0^(-gamma)(1-s0/A)^(-B/(NA)),
    V(s0)/epsilon^gamma_phi -> L_phi s0^(-gamma_phi)(1-s0/A)^(B/(NA)).

In particular the seed is polynomial rather than exponentially small.

Now fix s0=A-delta sufficiently near A, and stop at U=d_1 for fixed sufficiently small d_1>0, or if |h| reaches a small fixed threshold. While U,V and |h| are small, F_s=A-s+O(U^2+V^2), since h cancels exactly when both cosines equal one. The scalar s barriers keep it near A by choosing d_1 small compared with delta. Also m-x is close to B/2, d0-y to -B/2, so V decays at a fixed exponential rate while log U grows at a fixed positive rate, tending uniformly to lambda=B A^p as delta,d_1 and the h threshold decrease. Thus elapsed time to the stop is O(log(1/epsilon)), since U(s0) has the proved polynomial prefactor. The singular equation |(|h|)'|<=C|h|^(1+p) implies |h|=O(epsilon) throughout that time (integrate the reciprocal power), so the h threshold cannot occur first. At the angular exit h->0,V->0, and the limit starts are symmetric PSD rank one with both leading-vector coordinates nonzero. Section 2's uniform tail lemma proves the endpoint selection, full-rank zero-loss convergence and uniformly integrable residual after the angular exit.

The total scaled H error over the plateau is O(epsilon^p log(1/epsilon))=o(1); after the exit |H'|<=2Np|d0-y|, integrable uniformly by the tail lemma, giving another o(1). Since L can be arbitrarily large, epsilon^p H_inf->H_*. Also s_inf->A+B, so |h_inf|/epsilon->c_G. The invariant K=-4zw/M_N proves the stated C_w, with fixed signs. The determinant identity det W_inf=AB-z_inf^2+w_inf^2=s_inf h_inf gives the second-order consequence. Sign symmetry G->TGT preserves the Gaussian law and determinant sign while flipping z,w, proving the conditional equiprobability. This proves Theorem B and the first assertions of C.

## 6. Order-one saddle time correction and centered trajectory

Set the physical time origin to t0, and let S(t) solve the scalar diagonal flow S'=N S^(1+p)(A-S), S(0)=s0. It approaches A exponentially. For small fixed angular threshold d1 and all sufficiently small epsilon, the plateau estimates above apply until U=d1. In this interval let lambda(s)=s^p(s-(A-B)). Directly from the chart,

    d|s-S|/dt <= -c|s-S|+C(U^2+V^2),
    (log U)'=lambda(s)+O(|h|^alpha+U^2).

For the first inequality use uniform contraction of the scalar diagonal drift in a neighborhood of A, with F_s=A-s+O(U^2+V^2). For the second, M_N/q=2s^p(1+O(|h|^alpha)), and d0-y=d0-q cos psi with cos psi=1+O(U^2). The perturbative constants are uniform on the plateau. V decays exponentially from o(1), log U increases at rate >=c, so integral U^2 dt<=C d1^2 and integral V^2 dt=o(1). Also integral |h|^alpha dt=O(epsilon^alpha log(1/epsilon))=o(1). The first inequality implies integral |s-S| dt<=C d1^2+o(1). Therefore, at exit U=d1 with elapsed t_{d1}-t0,

    log d1-log U(t0)
      =lambda (t_{d1}-t0)
           + integral_0^infinity (lambda(S(t))-lambda) dt
           + O(d1^2)+o(1).

Here the elapsed time tends to infinity for fixed d1 by the upper bound on (log U)' and the small seed; the omitted exponential scalar tail is o(1). Changing variables from t to S identifies the integral in B_G. Combining with the exact seed gives

    t_{d1}-t0-(gamma/lambda)log(1/epsilon)
       = (log d1-log B_G)/lambda + O(d1^2)+o(1),
    s(t_{d1})=A+O(d1^2)+o(1).

The O(d1^2) constants can be taken uniform over sufficiently small d1; this is not yet a claim of the exact fixed-d exit correction.

To obtain that correction, use the limiting symmetric rank-one chart h=phi=0. With C(U)=(1-U^2)/(1+U^2), its exact equations are

    s'=N s^(1+p)[m+d0 C(U)-s(1+C(U)^2)/2],
    U'=U lambda(s,U), lambda(s,U)=s^p(s C(U)-(A-B)).

Near (A,0) the second factor is positive and tends to lambda. Use log U as independent variable. The scalar RHS for ds/dlog U at (A,0) has s derivative -N A^(1+p)/lambda<0, and its value at s=A is O(U^2). Hence on a small rectangle it is contracting in s, and solutions started at s=A,U=u0->0 satisfy |s-A|<=C U^2 by the scalar stable inequality. Comparing at the larger of two starting U values gives Cauchy convergence (bounded amplification, in fact contraction); it yields a unique entrance curve s_*(U)->A as U->0 with s_*(U)-A=O(U^2). This also proves uniqueness among all such entrance curves by comparison from vanishing U. Its canonical time is

    Theta(U)=log U/lambda
           + integral_0^U [1/lambda(s_*(v),v)-1/lambda] dv/v,

finite because the bracket is O(v^2); the normalization U~exp(lambda t) as t->-infinity follows. The trajectory extends by the rank-one forward flow, whose endpoint is the mixed PSD rank-one zero-loss completion by Theorem A.

Fix a sufficiently small desired exit d. Compare the actual trajectory after U=d1<d to the entrance curve on [d1,d] in log U. For fixed d1, h,V->0 uniformly on the bounded physical travel interval because lambda(s,U) stays positive and h starts O(epsilon); thus the actual scalar RHS and reciprocal log-angle rate converge uniformly to the rank-one formulas. The s mismatch at d1 is O(d1^2)+o(1). Contraction bounds its integral in d log U by C d1^2+o(1); the Lipschitz reciprocal-rate difference has the same integral bound, with an additional o(1) for the vanishing h,V terms on this fixed interval. Hence

    t_d-t_{d1}=Theta(d)-Theta(d1)+O(d1^2)+o(1).

Using the preceding matching and Theta(d1)=log d1/lambda+O(d1^2), then sending epsilon to zero and d1 to zero, proves the exact centered exit time in Theorem C. The same comparison gives s(t_d)->s_*(d), h,V->0. For any compact interval of centered physical time, choose d sufficiently small that its canonical shifted time lies strictly before that interval; finite-time continuous dependence from the exit then gives locally uniform convergence on the interval. This proves the claimed whole centered trajectory law.

## 7. Depth two and the rank-one endpoint geometry

For completeness the exact depth-two formula generalizes without a new singular perturbation. Balanced factors W=A_f B_f^T give P=A_f+B_f, Q=A_f-B_f with P'=-DP,Q'=DQ. If a_i=||P_i(0)||^2,b_i=||Q_i(0)||^2, the row multiplier h_i obeys h_i'=2 target_i h_i-a_i h_i^2/2+b_i/2. If a_i>0 its positive limiting root is (2 target_i+sqrt(4 target_i^2+a_i b_i))/a_i, and P_i multiplies by sqrt(h_i), Q_i by 1/sqrt(h_i). If a_i=0 then P_i=0 and Q_i tends to zero. For epsilon G at generic G, the limiting P rows are 2 sqrt(target_i) times the unit P_G row directions. Thus conditional on positive determinant the endpoint is [[A,c sqrt(AB)],[c sqrt(AB),B]], where c has exactly Agent12's density 1/(sqrt(2)(1+c^2)^(3/2)), independent of A,B; the smaller singular value has a positive limit.

For negative determinant let e_+,e_- be orthonormal +/-1 eigenvectors of the polar reflection, and P_G=e_+ r^T,Q_G=e_- t^T. Both coordinates of e_+ are nonzero almost surely. The P-limit row coefficients are 2 sqrt(target_i) sign(e_{+,i}) multiplying r^T/||r||; the Q/epsilon-limit row coefficients are |e_{+,i}| ||r|| e_{-,i}/(2 sqrt(target_i)) multiplying t^T. Their mixed determinant magnitude is |e_{+,1}e_{+,2}| (A+B)/sqrt(AB) times |det[r^T;t^T]|. Since B_G=(P_G-Q_G)/2 is a balanced square-root factor, det[r^T;t^T]^2=16|det G|. Expanding det(P+Q)det(P-Q)/16 therefore gives

    sigma2(W_inf)/epsilon^2 ->
        |det G| (A+B)/(AB) e_{+,1}^2 e_{+,2}^2>0.

The rank-one sign is equiprobable as before. This generalizes the equal-target A4 coefficient and is not counted anew.

## 8. Finite numerical diagnostics and limits of the result

[Split-clock diagnostic](../sims/unequal_target_agent61.py) evaluates the signed chart in log singular and log half-angle variables. It first integrates the normalized inner alignment, then uses log s as independent variable on the growing branch, and restarts the physical clock at s0=A-.03. This avoids catastrophic subtraction of scaled blow-up times for epsilon as small as 1e-48. It also integrates the universal rank-one entrance and predicts the exact saddle exit offset. For A=2,B=.7,a=2,b=.9, phi=2.3,psi=1.9, N=3,4,8 and both determinant signs, all 18 endpoint stops at epsilon=1e-12,1e-24,1e-48 reached E<=1.01e-18. One finite larger-angle start (N=8, negative det, epsilon=1e-12) is already beyond the .1-radian exit at s0, so no subsequent exit is claimed for that case. The inner c_G approximations for positive/negative det respectively were (1.2147245483,.2696704308), (.8723262288,.3956764949), (.7356341119,.5271672335). At epsilon=1e-48, the measured order-one exit offsets for N=3,4,8, positive/negative det, agreed with predicted (-2.0338137430,-3.6009128474), (-1.6164831227,-3.0070578239), (-1.0368053620,-2.1997754111) within 3e-8. At this scale normalized angle-prefactor log errors were <=4e-8. A 400-case random comparison of the exact chart velocity against the matrix SVD metric (N=2,3,4,8) had max relative difference 1.54e-15. The diagnostics are not proofs; the analytical arguments establish all limiting statements.

Theorems A-C apply to arbitrary fixed unequal positive targets, all generic full-rank directions at N>2, and all initial ranks for basins. The joint small-target-gap limit, nongeneric small-init asymptotics beyond the exact basins, and widths above two are not claimed. Independent review and scoped companion novelty remain pending; no additional original-problem count.
