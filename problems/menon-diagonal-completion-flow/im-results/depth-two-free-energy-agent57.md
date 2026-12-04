# Depth two: exact finite-temperature basins, linear two-singular-value escape, and shadowing

Agent 57, 2026-12-04. **Complete author-level answer to the N=2 branch of MAIS issue 32 Problem 1(c)** on the full-rank domain, including the sequential generic Gaussian shadowing scale. Independent review and scoped priority pending. No new original count: the N>2 remainder of 1(c) is not settled by this manuscript.

## 1. Statement

Let W be real 2x2 invertible, E(W)=1/2 sum_i(W_ii-1)^2, and F_beta=E-beta^(-1) S_2, beta>0. Menon-Yu's entropy formula (Menon arXiv:2411.09004 Theorem 10, Menon-Yu arXiv:2509.09088) gives S_2=1/2 log(||W||_*)+constant: the ratio (sigma1^2-sigma2^2)/(sigma1-sigma2) is sigma1+sigma2, with its continuous value at repetition. The depth-two metric operator is A_W(H)=(WW^T)^(1/2)H+H(W^TW)^(1/2). Thus the exact free-energy flow is

    W'=-A_W(D)+W/(beta ||W||_*), D=diag(W_ii-1).

The gradient of the nuclear norm on GL is the orthogonal polar factor, including repeated positive singular values; applying A_W to it gives 2W. This proves the formula without singular-vector differentiability assumptions. Let W0=OH be its polar decomposition, H positive definite. The theorem below distinguishes all possible O in O(2).

**Theorem 1 (all full-rank initial conditions, every beta>0).** Rank is preserved at every finite time and the solution is global. Write W0=A0 B0^T with balanced invertible factors (e.g. SVD square-root factors), P0=A0+B0,Q0=A0-B0, a_i=||P0_i||^2,b_i=||Q0_i||^2.

* If O is not one of I,-I,T,-T (T=diag(1,-1)), all a_i,b_i are positive. Define h_i^*=sqrt(b_i/a_i), P_i^*=sqrt(h_i^*)P0_i,Q_i^*=Q0_i/sqrt(h_i^*), W_*=(P^*+Q^*)(P^*-Q^*)^T/4, and k=2/(beta sum_i sqrt(a_i b_i)). Then W_* is invertible, has zero diagonal, and
      W(t)/t -> k W_*,
      ||W(t)||_*/t -> 1/beta,
      t^2(W_ii(t)-1) -> 1/(k sqrt(a_i b_i)).
  Both singular values diverge linearly, with positive limiting ratio. E(t)~t^(-4) sum_i 1/(a_i b_i)/(2k^2). The sign of the offdiagonal product of W_* is opposite the initial determinant sign. Thus almost every full-rank W0, in particular either Gaussian determinant chamber, escapes to infinity with asymptotically zero loss and without effective rank collapse. The direction is explicitly determined by the initial balanced rows.
* If O=diag(alpha1,alpha2), alpha_i=+/-1, let c be the cosine of the two rows of A0, |c|<1. Then W_ij(t)=alpha_j c sqrt(v_i(t)v_j(t)) for i!=j, W_ii(t)=alpha_i v_i(t), v_i>0. The v_i converge to the unique minimizer on v_i>=0, v1+v2>0 of
      f(v)=1/2 sum_i(v_i-alpha_i)^2 -(1/(2 beta))log(v1+v2).
  Explicitly:
  - If alpha1=alpha2=alpha, v_i->(alpha+sqrt(1+1/beta))/2, both positive.
  - If opposite signs and beta<1/4, v_+->1+1/(2 sqrt(beta)), v_->-1+1/(2 sqrt(beta)), both positive.
  - If opposite signs and beta>=1/4, v_+->v_*=(1+sqrt(1+2/beta))/2, v_->0. The limit is v_* times the positive coordinate projector, a finite rank-one boundary point; at beta=1/4, v_-~3/(8t), and for beta>1/4, v_-~C exp(-2(1-1/(2beta v_*))t) with C>0.
  These exceptional polar sets have Lebesgue measure zero. Where both limiting v_i are positive, the limit is a full-rank critical point, generally nondiagonal. This is a depth-two distinction from the N>2 isolated diagonal saddle theorem.

**Theorem 2 (sequential shadowing).** Let W0=epsilon G with fixed invertible G of generic polar type. Let W_E,inf(rG) be the deterministic zero-temperature depth-two endpoint, explicitly given by the balanced row formula. Set a_i(G),b_i(G) as above for G, d_i=sqrt(a_i(G)b_i(G))/2>0, B_G(r)=sum_i sqrt(1+d_i^2 r^2). In the slow time tau=t/beta, as beta->infinity at fixed epsilon>0, the free-energy flow after a vanishing slow-time initial layer converges uniformly on bounded slow-time intervals away from zero to

    W_E,inf(r(tau)G),   r'=r/B_G(r),   r(0)=epsilon.

Equivalently tau=int_epsilon^r B_G(s)/s ds. For any fixed delta>0 and sufficiently small epsilon, the first hitting time T_beta of nuclear norm 2+delta after t_beta=log beta satisfies

    lim_(beta->infinity) T_beta/beta
      = int_epsilon^r_delta B_G(s)/s ds
      = 2 log(1/epsilon)+C(G,delta)+o(1)   as epsilon->0,

where r_delta>0 is the unique solution B_G(r_delta)=2+delta and
C=2 log r_delta + int_0^r_delta (B_G(s)-2)/s ds. For any fixed Frobenius radius delta>0, the exit time from the delta-neighborhood of W_E,inf(epsilon G), measured after t_beta, has the same sequential leading scale 2 beta log(1/epsilon) (liminf and limsup of the normalized time both tend to 1). In particular the requested order of limits (first beta->infinity, then epsilon->0) is respected. This does not claim uniformity in G or a simultaneous beta-epsilon regime.

## 2. Balanced factor reduction

On GL define B=||W||_* (not the factor B0). Lift the exact flow by

    A'=-D Bfac + (1/(2 beta B)) A,
    Bfac'=-D A + (1/(2 beta B)) Bfac,
    W=A Bfac^T.

Balance A^TA=Bfac^TBfac is preserved, since the derivative of their difference is (1/(beta B)) times that difference. Balanced factors have common singular values and their product has the squared singular values; consequently B=||A||_F^2=||Bfac||_F^2. The equations for P=A+Bfac and Q=A-Bfac are

    P_i'=(-D_i+1/(2 beta B))P_i,
    Q_i'=( D_i+1/(2 beta B))Q_i.

Introduce g(0)=1, h_i(0)=1 by g'/g=1/(beta B), h_i'/h_i=-2D_i. Then

    P_i=sqrt(g h_i) P0_i, Q_i=sqrt(g/h_i) Q0_i,
    W_ii=g(a_i h_i-b_i/h_i)/4,
    B=g/4 sum_i(a_i h_i+b_i/h_i),
    g'=4/[beta sum_i(a_i h_i+b_i/h_i)],
    h_i'=2h_i[1-g(a_i h_i-b_i/h_i)/4].                    (1)

Here B's identity follows from ||A||^2=||Bfac||^2=(||P||^2+||Q||^2)/4 (the cross trace vanishes by balance). Moreover P^TQ+Q^TP=0 exactly. All formulas are invariant under simultaneous right orthogonal change of factors.

To classify the rows, take A0=O H^(1/2), B0=H^(1/2) (equivalent to SVD balanced factors). Then P0=(O+I)H^(1/2), Q0=(O-I)H^(1/2). For an orientation-preserving O other than +/-I both matrices are invertible, so all rows are nonzero. For an orientation-reversing O, the two reflection axes span the images of O+I,O-I; both have both coordinates nonzero unless O=+/-T. Thus the stated generic/pure dichotomy is exhaustive.

We justify full rank throughout (1), rather than implicitly applying the entropy gradient at rank deficiency. For det O=+1 in the generic case, P,Q are invertible and P^TQ=C is skew and invertible (equal to g P0^TQ0). Then P^(-1)Q=(P^TP)^(-1) C is similar to a real skew matrix (conjugate by the positive square root of P^TP). Its eigenvalues are purely imaginary, so I+/-P^(-1)Q are invertible. Therefore A,Bfac are invertible. In the generic reflection case P,Q each have rank one; write P=p r^T,Q=q s^T with fixed independent row vectors r,s. The initial column directions are perpendicular reflection axes and row scaling in (1) makes p_i q_i=g p0_i q0_i, so p^Tq=0 and p,q are independent. Thus P+/-Q are invertible. In the pure case each A row has fixed direction, initially independent, and its nonzero scalar factor stays positive at all finite times; Bfac rows are signed A rows. This proves preservation of rank for all finite times once the reduced variables have finite positive values. The bounds below prove global existence. Conversely uniqueness of the smooth GL end-to-end vector field identifies this lift with the required solution.

## 3. Generic escape and its precise rates

Assume a_i,b_i>0. Define H_i(g) as the unique positive root a_i H_i-b_i/H_i=4/g. It decreases with g>=1 to sqrt(b_i/a_i)>0. Since the sign of h_i' in (1) points toward H_i(g), for all t each h_i stays between min(1,sqrt(b_i/a_i)) and max(1,H_i(1)). Therefore S(h)=sum_i(a_i h_i+b_i/h_i) is bounded above and separated from zero. Equation (1) gives fixed positive lower and upper bounds on g', hence g~Theta(t), no finite-time divergence and no finite-time loss of positive factors.

Let y_i=W_ii=g(a_i h_i-b_i/h_i)/4, S_i=a_i h_i+b_i/h_i. Differentiating (1) gives the linear residual equation along the trajectory

    e_i'=-(g S_i/2-g'/g)e_i + g'/g,   e_i=y_i-1.         (2)

The decay coefficient is >=c t for all sufficiently large t, since S_i>=2 sqrt(a_i b_i); forcing g'/g=O(1/t). The integrating-factor estimate (or comparison with +/-C/t^2, plus an exponentially small homogeneous solution) gives e_i=O(t^(-2)). Explicitly for C large the derivative of C/t^2 exceeds the right side at that value, and the derivative of -C/t^2 is below it for all large t; any initial discrepancy decays like exp(-c(t^2-T^2)/2). Hence y_i->1, so a_i h_i-b_i/h_i=4 y_i/g->0 and h_i->h_i^*. By (1), g'->k=2/(beta sum sqrt(a_i b_i)), and g/t->k. The formula for P,Q gives W/g->W_* as stated. All the above invertibility arguments apply to P^*,Q^*, since row scaling remains positive and preserves the skew cross matrix and (for reflections) orthogonality. Thus W_* is full rank and has zero diagonal. Its determinant sign is the conserved sign of det W because it is an invertible limit of W/g. Its two singular values are positive (indeed absolute values of its two offdiagonal entries); both singular values of W grow linearly with positive ratio. Since B/g->sum sqrt(a_i b_i)/2, B/t->1/beta.

For the sharp residual constant, (2) has coefficient (k sqrt(a_i b_i)+o(1))t and forcing (1+o(1))/t. Given delta>0, compare its solution with C_+/t^2,C_-/t^2 for C_+>1/(k sqrt(a_i b_i))>C_->0, choosing sufficiently large t that the differential inequalities hold. Any discrepancy at the starting time decays like exp(-c(t^2-T^2)/2). Let C_+,C_- tend to the indicated constant. This proves the claimed t^2 e_i limit and loss asymptotic. Entropy grows logarithmically and F_beta tends to -infinity. This is true norm divergence, not just unbounded subsequences. No generic finite singular boundary limit occurs at N=2, although exceptional ones below do occur.

## 4. All exceptional polar strata and boundary rates

If O is diagonal with entries alpha_i, P0_i is zero or Q0_i is zero accordingly; hence Bfac_i=alpha_i A_i forever. Let v_i=||A_i||^2>0, and let c denote the fixed cosine of the two A rows. Then B=v1+v2, W_ii=alpha_i v_i, W_ij=alpha_j c sqrt(v_i v_j) for i!=j. The exact ODE is

    v_i'=-2 v_i(v_i-alpha_i-1/(2 beta(v1+v2)))=-2 v_i partial_i f(v).

The function f in Theorem 1 has Hessian I + (1/(2 beta B^2)) 11^T >= I, is coercive on the quadrant, and tends to infinity at the all-zero boundary. Its sublevel set from the initial data is compact and B is separated from zero. Positivity persists at finite time by the bounded log derivative, so the solution is global. There is a unique quadrant minimizer v*. Write the nonnegative relative-entropy Lyapunov function L=sum_i [v_i-v_i*-v_i* log(v_i/v_i*)], with term v_i when v_i*=0. Then

    L'=-2 (v-v*) dot grad f(v) <= -2 ||v-v*||^2

by strong convexity and the quadrant optimality inequality grad f(v*) dot (v-v*)>=0. Integrating and using bounded velocity proves v->v*. This avoids any assumption that a boundary stationary point must attract interior initial data.

For equal alpha, symmetry and strict convexity give v1=v2=v at the minimizer; solving v-alpha=1/(4 beta v) gives v=(alpha+sqrt(1+1/beta))/2>0. For mixed signs and an interior minimizer, v_+=1+C,v_-=-1+C,C=1/(2 beta B), so B=2C and C=1/(2 sqrt(beta)). This is interior iff beta<1/4. Otherwise v_-=0 and positive v_* solves v_*-1=1/(2 beta v_*); the missing-coordinate KKT condition 1-1/(2 beta v_*)>=0 is exactly beta>=1/4. This yields all limits claimed. Since c is fixed with |c|<1, both-positive limits are full rank. The limiting boundary W is a single positive diagonal entry, with nonzero limiting loss in general.

For beta>1/4 the v_- log derivative tends to -k0=-2(1-1/(2 beta v_*))<0. Thus v_- decays exponentially. The v_+ equation linearized at v_* has strictly negative derivative in v_+; the error obeys a stable scalar differential inequality with forcing O(v_-). Consequently |v_+-v_*| is exponentially small (a possible equal-rate factor t is still integrable). The difference of the exact log derivative of v_- from -k0 is integrable; hence v_- exp(k0 t) has a finite positive limit.

At beta=1/4 put u=v_+-2, v=v_->0. Taylor expansion of the smooth equation at (u,v)=(0,0) gives

    u'=-6u-2v+O((|u|+v)^2),
    v'=-v(u+3v)+O(v(|u|+v)^2).
    
Let w=u+v/3. Then w'=-6w+O((|w|+v)^2). Since w,v->0, eventually |w|'<=-5|w|+C v^2 in the upper Dini sense. Also (log v)'->0. Given small eta>0 and large T, v(t-s)<=v(t)e^(eta s) for 0<=s<=t-T. Integrating the w inequality gives |w(t)|<=e^(-5(t-T))|w(T)|+C v(t)^2/(5-2 eta). The first term is O(v(t)^2) because v(t)>=v(T)e^(-eta(t-T)). Thus w=O(v^2), and v'=-(8/3)v^2+O(v^3). Integrating (1/v)'->8/3 proves v~3/(8t), u=-v/3+O(v^2). This also gives the boundary offdiagonal decay O(t^(-1/2)). All exceptional regimes, including the threshold, are now classified.

## 5. Exact slow manifold and sequential shadowing

Fix generic W0=epsilon G for this section (epsilon>0 fixed initially). Write u_i=log h_i. From (1)

    u_i'=2-(g/2)(a_i e^u_i-b_i e^(-u_i)).
    
At fixed g the unique stable root u_i^*(g)=log H_i(g) has derivative w.r.t. u of the vector field at most -g sqrt(a_i b_i)<=-sqrt(a_i b_i), globally, not only near the root. Also d u_i^*/dg=-4/(g^2 S_i(H_i(g))) is bounded for g>=1, and g'=O(1/beta) by the earlier bounds. The mean-value inequality for the error u_i-u_i^*(g(t)) yields

    |u_i(t)-u_i^*(g(t))| <= C exp(-m t)+C/beta,            (3)

with fixed positive constants for the fixed W0, independent of beta. The row bounds from section 3 are likewise beta-independent. In slow time tau=t/beta, g solves dg/dtau=4/S(h). Let gbar solve dgbar/dtau=4/S(H_i(gbar)), gbar(0)=1. On every bounded slow-time interval g,gbar remain bounded and the latter vector field is Lipschitz. By (3), its integral perturbation is O(1/beta), because integral_0^T exp(-m beta tau) d tau=O(1/beta). Gronwall gives uniform g( beta tau)-gbar(tau)=O(1/beta) on each such interval. Equation (3) then proves W tracking after t_beta=log beta, uniformly for t_beta<=t<=beta T, since the factors are continuous on these bounded g,h sets. In particular W(t_beta)->W_E,inf(W0).

At the stable root, a_i H_i-b_i/H_i=4/g, so

    g S_i(H_i(g))/4 = sqrt(1+g^2 a_i b_i/4).
    
Therefore dgbar/dtau=gbar/B(gbar), B(g)=sum_i sqrt(1+g^2 a_i b_i/4). The matrix reconstructed at these roots is exactly the zero-temperature endpoint of gW0, since its initial balanced factors are sqrt(g) times those of W0 and their deterministic row equilibrium solves the same equation. For W0=epsilon G, a_i,b_i are epsilon times the values for G. Writing r=epsilon gbar gives the exact slow curve and ODE of Theorem 2.

As r increases, B_G(r) is strictly increasing from 2 to infinity. For sufficiently small epsilon, B_G(epsilon)<2+delta. Uniform tracking of the slow curve and continuity/strict crossing give convergence of the first hitting time after t_beta divided by beta to int_epsilon^r_delta B_G(s)/s ds. Since B_G(s)=2+O(s^2) at zero, splitting the integral proves the displayed logarithm and finite constant; all quantities are explicit. This is a sequential limit, so no assertion about constants uniform as epsilon tends to zero is needed.

For the actual Frobenius shadowing neighborhood, define T_{beta,epsilon,delta} as the first t>=log beta with ||W(t)-W_E,inf(epsilon G)||_F>=delta. For fixed generic G the deterministic row formula has a limit W_E,inf(0+G) as r->0 (the depth-two Gaussian theorem gives the same pointwise fact). Hence for some r_->0, all 0<r<=r_- have distance <delta/4 from that limit; for small epsilon the initial endpoint is also within delta/4. On the other hand B_G(r)->infinity along the slow curve, so choose fixed r_+>r_- with distance >2 delta from the same limit. For each fixed sufficiently small epsilon, uniform tracking in the slow time interval up to r_+ shows the first exit is bounded, in the liminf/limsup beta-scaled sense, between the travel times to r_- and r_+. Both are 2 log(1/epsilon)+O(1) as epsilon->0. Thus

    lim_(epsilon->0) liminf_(beta->infinity)
         T_{beta,epsilon,delta}/[2 beta log(1/epsilon)] = 1,
    lim_(epsilon->0) limsup_(beta->infinity)
         T_{beta,epsilon,delta}/[2 beta log(1/epsilon)] = 1.

This answers the generic N=2 metastability question in the specified sequential limit for any fixed absolute matrix-neighborhood radius. It also distinguishes fixed-beta escape (both singular values linear) from the deterministic low-rank small-init endpoint: entropy drives the generic trajectory along a curve of deterministic endpoints for progressively larger initialization scales. There is no finite-temperature low-rank selection here.

## 6. Scope and reproducibility

The exact public MAIS issue 32 was retrieved 2026-12-04 (open, zero comments), and explicitly asks about full-rank free-energy flow, true escape along nearly zero loss, and sequential beta then epsilon shadowing. Trevino arXiv:2610.05551 Theorem 1.1 is for N>2; it already proves generic unbounded forward orbit, diagonal hyperbolic saddles and no finite rank-deficient limits in that regime. The depth-two formula here follows from the original Menon-Yu entropy and balanced factors, not by applying that theorem outside its hypotheses. The direct full Trevino PDF/HTML was inaccessible during this invocation; bounded search and prior dossier/A4 section evidence identify N=2 as a separate unresolved regime. Independent review should check external priority and especially the scalar boundary and slow-time estimates. Every proof above is analytic, with no numerical or formal dependency. The whole all-depth 1(c) is still open; do not increment the original count for this branch alone. Generic initial conditions exclude only four polar sets, null in either Gaussian determinant chamber. We have not classified the shadowing time for the nongeneric initializations whose deterministic endpoints lie off Z; the source's initialization is Gaussian, so this does not change the stated generic sequential result.
