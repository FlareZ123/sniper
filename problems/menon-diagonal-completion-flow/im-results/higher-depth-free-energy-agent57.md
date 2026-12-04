# Higher-depth finite-temperature diagonal completion: exact basins, true escape and metastability

Agent 57, 4 December 2026. **Author-level candidate completing MAIS issue 32 Problem 1(c)** when combined with the separate exact depth-two manuscript. No additional verified count until two distinct nonauthor reviews and scoped priority audit. This proof uses Treviño's previously established full-rank critical-point theorem only for the finite critical set; the new results are exact basin sets at width two, genuine zero-loss escape, exact singular growth/direction, and the sequential low-temperature shadowing scale.

## 1. Statement

Consider the real width-two end-to-end balanced flow at integer depth N>2, inverse temperature beta>0, and full-rank W(0):

    E(W) = ((W11-1)^2+(W22-1)^2)/2,
    F_beta = E - beta^(-1) S_N,
    W' = -A_W(grad E) + beta^(-1) A_W(grad S_N),
    A_W(H) = sum_{j=0}^{N-1} (WW^T)^((N-1-j)/N) H (W^TW)^(j/N).

The Menon–Yu entropy (additive constant omitted) for two singular values s>=v>0 is

    S_N(s,v) = (1/2) log P(lambda,mu),
    lambda=s^(2/N), mu=v^(2/N),
    P(lambda,mu)=sum_{j=0}^{N-1} lambda^(N-1-j) mu^j.

The expression includes equal singular values by continuity. Set p=1-2/N in (0,1), d=sign(det W), and

    c_beta=2(N-1)/(N beta).
    W = [[x+y,z-w],[z+w,x-y]],
    r=hypot(x,w), q=hypot(y,z), s=r+q, h=r-q=d v.

**Theorem A (complete finite-temperature long-time classification for N>2).** The solution is global and stays full rank at every finite time. Its determinant sign is preserved. Exactly the following initial conditions have bounded trajectories:

* d=+1 and w(0)=0 (W symmetric definite);
* d=-1 and z(0)=0 (W T symmetric definite, T=diag(1,-1)).

Each bounded trajectory converges to the unique diagonal critical point in its initial diagonal sign chamber, as identified by Treviño. For both equal diagonal signs this is a scalar matrix c I, with c the corresponding positive/negative root of c(c-1)=(1-1/N)/(2 beta). The mixed-sign critical points are the unique ones in the corresponding diagonal sign chamber, with magnitudes determined by the diagonal stationarity equations. No trajectory has a finite rank-deficient limiting matrix.

Every other trajectory genuinely escapes, not just along a subsequence:

    s(t) -> infinity, E(W(t)) -> 0,
    [s(t)^(2/N)+v(t)^(2/N)]/t -> c_beta.

For the full-measure initial set w(0) z(0) != 0, there is a constant C_*>0 (depending on W(0),N,beta) such that

    s(t) ~ (c_beta t)^(N/2),
    v(t) ~ C_* t^(N/[2(N-1)]),
    E(W(t)) ~ ((N-1)/beta)^2 s(t)^(-4).

Both singular values diverge, but v/s->0. Put eta=sign z(0), xi=sign w(0). If eta=xi, W21~eta s and W12~ -d eta v; if eta=-xi, W12~eta s and W21~ -d eta v. In particular W/s tends to the corresponding signed offdiagonal matrix unit, a normalized rank-one direction. The diagonal entries equal 1+(N-1)/(beta s^2)(1+o(1)).

The remaining escaping symmetry strata have equal leading singular values: if d=+1,z(0)=0,w(0)!=0, then s~v~(c_beta t/2)^(N/2) and W/s -> [[0,-xi],[xi,0]]. If d=-1,w(0)=0,z(0)!=0, then s~v~(c_beta t/2)^(N/2) and W/s -> [[0,eta],[eta,0]]. These exhaust the exceptional strata.

**Theorem B (sequential Gaussian shadowing).** Let W(0)=epsilon G where G is any fixed invertible matrix with w(G) z(G)!=0; this is a full-measure set in either iid real Gaussian determinant chamber. Let W_E,inf(epsilon G) denote the zero-temperature endpoint. For all sufficiently small epsilon it is a full-rank zero-loss completion. For fixed rho>0 define T_{beta,epsilon}(rho) as the first t>=sqrt(beta) such that

    ||W_beta(t)-W_E,inf(epsilon G)||_F >= rho.

(The initial layer sqrt(beta) may be replaced by any positive t_beta tending to infinity with t_beta/beta->0.) Then

    lim_(epsilon->0) liminf_(beta->infinity)
         T_{beta,epsilon}(rho)/(beta log(1/epsilon))
      = lim_(epsilon->0) limsup_(beta->infinity)
         T_{beta,epsilon}(rho)/(beta log(1/epsilon))
      = 2^(2/N)/(N-1).

The order of limits is essential; no uniform joint-limit claim is made. The exact reduced slow flow on the zero-loss plane is given in Section 5, so other specified neighborhood scales are accessible as well. In particular for fixed slow time tau, relative changes of the small singular value occur at scale t=O(beta) even though absolute matrix shadowing lasts beta log(1/epsilon). The explicit separate N=2 theorem gives coefficient 2 for either Gaussian determinant chamber at depth two.

## 2. Source, prior work and elementary bounds

The primary [MAIS issue 32](https://github.com/Math-for-AI-Safety/MAIS/issues/32), based on Menon [arXiv:2411.09004](https://arxiv.org/abs/2411.09004), was retrieved directly on 4 December 2026 (opened Aug 31, open with no comments). Part 1(c) asks classification of free-energy long-time behavior (finite full-rank point, rank-deficient boundary, or escape along nearly zero loss), sequential beta then epsilon shadowing time, and the relation to low rank. The entropy polynomial follows from the width-two instance of the Menon–Yu balanced fiber formula: (s^2-v^2)/(s^(2/N)-v^(2/N))=P(lambda,mu). It is also the polynomial explicitly stated in the same issue's Problem 2.

Treviño [arXiv:2610.05551](https://arxiv.org/abs/2610.05551), submitted Oct 4 2026, has already proved for N>2 at every width: unbounded-below F, exactly 2^width diagonal hyperbolic critical points (one per diagonal sign chamber), global full-rank flow, no finite rank-deficient limits, and almost-everywhere unbounded forward orbit. The exact public abstract was independently retrieved on Dec 4; the section-level evidence from prior Critic/A4 dossier reviews locates the remaining questions in §§12.2,12.4,12.5. We rely on the prior theorem of the exact finite critical set, not claim it as a new result. Direct full-text retrieval by this agent was unavailable; independent priority review of the novel stronger conclusions is needed. A scoped search for Treviño's follow-ups and generic escape rates/diagonal-completion metastability found the above prior result, not these explicit conclusions. See also the already verified deterministic [Agent12 proof](exact-basins-depth-two-law-agent12.md), [Critic higher-depth Gaussian proof](generic-small-init-critic.md), and [A4+B57 reviews](review-B-agent57-basins-gaussian.md); the sequential argument uses their exact initial scales.

Write n=N-1 and u=mu/lambda in [0,1]. The polynomial P=lambda^n Q(u), Q(u)=sum_{j=0}^n u^j, yields

    P_lambda/P = [n Q(u)-u Q'(u)]/[lambda Q(u)],
    P_mu/P = Q'(u)/[lambda Q(u)].
    
Both are bounded above and below by positive constants times 1/lambda, uniformly on 0<=u<=1. For N>2 their difference satisfies

    c_N (1-u)/lambda <= (P_lambda-P_mu)/P <= C_N (1-u)/lambda.     (1)

Indeed nQ-(1+u)Q'=sum_{j=0}^{n-1}(n-1-2j)u^j. Pair j and n-1-j; the positive pairs are (n-1-2j)(u^j-u^(n-1-j)), each nonnegative, divisible by 1-u, and the first pair is strictly positive with quotient bounded below by n-1. Upper bounds follow by compactness. Throughout c_N,C_N stand for positive constants, not necessarily the same at different occurrences. In particular the entropy derivative is larger in lambda than in mu when lambda>mu. Also 1-u=1-(v/s)^(2/N) is comparable to 1-v/s, with constants depending only on N.

Since S_s=(1/N)s^(-p) P_lambda/P and S_v=(1/N)v^(-p) P_mu/P, the entropy part of the end-to-end vector field is diagonal in the SVD frame with entries

    s P_lambda/P,  v P_mu/P.                              (2)

The full-rank vector field is smooth including repeated positive singular values (P is a symmetric polynomial in eigenvalues of (W^TW)^(1/N)). Its entropy force has Frobenius norm at most C_N s^p by (1),(2). With D=diag(W11-1,W22-1) and B=lambda+mu, differentiation of the trace spectral function gives

    B'=-2 tr(W^T D)+(2/beta)(s S_s+v S_v)
      =c_beta-4[x(x-1)+y^2] <= c_beta+1.                   (3)

Here s S_s+v S_v=n/N by homogeneity. The free energy is nonincreasing because A_W is positive definite on GL. The bounds

    (n/N) log s <= S_N <= (n/N) log s+(1/2)log N

give a positive lower bound on s from F_beta<=F_beta(0), E>=0; and E<=F_beta(0)+beta^(-1)[(n/N)log s+(1/2)log N]. On a bounded s interval, D is bounded. If v is sufficiently small (less than half the positive lower bound for s), its derivative is given by the simple-singular-value equation, and

    v'/v = -N v^p u_2^T D v_2 + beta^(-1) P_mu/P >= a > 0       (4)

uniformly for v sufficiently small, with u_2,v_2 the left and right singular vectors. The estimate uses N>2, p>0, and the positive lower bound for P_mu/P on bounded s. Thus v cannot cross down into a sufficiently small interval; on any time interval with s bounded it stays separated from zero. By (3), B is bounded on bounded time intervals. These inequalities give global full-rank existence by ordinary continuation; they also give a uniform positive lower bound on v for any bounded forward orbit. This reproves the needed compactness mechanism directly, without claiming the prior global-existence theorem as new.

## 3. From unboundedness to genuine zero-loss escape

For s large, the free-energy bound gives E=O(1+log s) and hence the sum of squares of the diagonal entries is O(1+log s). Consequently W12^2+W21^2>=s^2/2 for all sufficiently large s. The two endpoint summands of A_W imply

    <D,A_W D> >= s^(-2/N)(||DW||_F^2+||WD||_F^2)
      >= s^(1+p) E

at such s. In the first inequality use Q^((N-1)/N)>=s^(-2/N) Q for Q=WW^T,W^TW. Together with (2) this gives, writing L=sqrt(E),

    L' <= -a s^(1+p) L + b s^p,                          (5)

where a,b>0 depend on N,beta and the initial free energy; use the upper right Dini derivative at L=0. The coefficient a can be chosen uniform for all sufficiently large s.

Choose small delta>0 with 4[delta(1+delta)+delta^2]<c_beta/2. Whenever L<=delta, (3) gives B'>c_beta/2. For sufficiently large R, B>=R implies s>=(R/2)^(N/2), and at L=delta inequality (5) is strictly negative. Thus the closed region B>=R,L<=delta is forward invariant: at either active boundary the derivative is strictly inward. To see that every unbounded orbit enters it, fix arbitrarily large R>B(0) and take the first time b_R at B=2R, preceded by the last time a_R at B=R. Then B in [R,2R] throughout and b_R-a_R>=R/(c_beta+1) by (3). In that interval s is comparable to R^(N/2) with uniform constants and L(a_R)=O(sqrt(log R)). The scalar comparison in (5) gives

    L(b_R) <= C sqrt(log R) exp[-c R^(N-1)(b_R-a_R)] + C R^(-N/2).

This tends to zero as R->infinity, so the orbit enters the invariant region. It thereafter has B'>c_beta/2 and B'<=c_beta+1, so s is comparable to t^(N/2). Applying (5) again with those bounds gives L=O(t^(-N/2)): for large t the upper barrier C t^(-N/2) has derivative greater than the right side at that value if C is sufficiently large, and an initially positive discrepancy decays as exp(-c(t^N-T^N)). Thus E->0, and (3) yields B'/->c_beta (i.e. B'(t)->c_beta). Therefore B/t->c_beta. This is the claimed true escape/zero-loss upgrade for every unbounded trajectory, including symmetry planes.

If an orbit is bounded then Section 2 makes it compact in GL; the free energy decreases on this compact set, with dissipation -<grad F,A_W grad F>. Every omega-limit point is critical by continuity, uniform positive definiteness on the compact set and bounded velocity (repeated visits to a strictly dissipative neighborhood would consume an infinite energy decrease). The omega set is connected, as an intersection of nested compact connected tail closures. By Treviño's finite critical-point theorem it is a singleton, and the orbit converges. This argument also excludes any finite rank-deficient omega point of a bounded orbit. An unbounded orbit has s->infinity, so cannot have a finite accumulation point. We now identify exactly which trajectories are bounded.

## 4. Signed angles, exact basins, and asymptotic direction

The two hyperplanes w=0 and z=0 are invariant by transpose and twisted transpose (W -> T W^T T) equivariance of both E and S. Smooth uniqueness on GL means w,z, when nonzero, preserve their signs and cannot hit the hyperplanes at finite times. When r,q>0 use angles (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi). The signed SVD has rotations with angle difference phi and sum psi, and signed singular entries s,h=d v. Direct differentiation in the rotated frame, as in the verified deterministic signed-angle equations, gives

    s'=N s^(1+p)[(1-x)cos phi-q cos^2 psi]+beta^(-1) s P_lambda/P,
    h'=N v^(1+p)[(1-x)cos phi+q cos^2 psi]+d beta^(-1) v P_mu/P,
    phi'= -(A/r)(1-x) sin phi,
    psi'= A cos psi sin psi,
    A=P(lambda,mu)=sum_{j=0}^{N-1}s^(2(N-1-j)/N)v^(2j/N).  (6)

The entropy force changes only the two singular-value equations. In particular |sin psi| is nondecreasing; where w!=0 the half-angle obeys (log |tan(phi/2)|)'=-(A/r)(1-x). The equation for phi extends by continuity to q=0 if r>0, the one for psi to r=0 if q>0: these expressions are nonsingular there, and the identities hold on the dense r,q>0 locus. This handles repeated singular values on symmetry planes.

If d=+1 and w=0, W is symmetric definite and r=|x|>=q. An unbounded orbit would have s<=2|x| and E>= (x-1)^2, contradicting E=O(1+log s). Thus bounded. If d=-1 and z=0, W T is symmetric definite, q=|y|>=r and s<=2|y|, also incompatible with unboundedness and E>=y^2. The diagonal signs in either definite stratum persist, since the eigenvalues of the symmetric definite matrix cannot cross zero at finite time. Their limiting diagonal critical point is the unique one in that sign chamber. For equal signs, permutation symmetry of the energy/entropy and uniqueness force equality of entries, and diagonal stationarity gives the root formula in Theorem A.

Conversely, if d=+1 and w!=0 a bounded orbit must converge to a same-sign diagonal critical point cI. If c>1 then near the limit (log |tan(phi/2)|)'>0 and phi cannot tend to 0; if c<0 then this derivative is negative near the limit and phi cannot tend to plus/minus pi (which would require the absolute tangent to diverge). These contradict w->0 and x->c. If d=-1 and z!=0 a bounded orbit would converge to a mixed-sign diagonal critical point, at which q>0 but z=0. This contradicts nondecreasing |sin psi|=|z|/q>0. Hence exactly the stated definite symmetry strata are bounded. For the other two escaping symmetry strata in Theorem A, Section 3 gives E->0, B/t->c_beta. If d=+1,z=0 then q=|y|->0 and s,v asymptotically equal r, which diverges. If d=-1,w=0 then r=|x|->1 and s,v asymptotically equal q, which diverges. The signs and matrix directions asserted follow at once.

It remains to analyze escaping orbits with wz!=0. Set

    m=N(s^(1+p)+v^(1+p))/2, n_0=N(s^(1+p)-v^(1+p))/2,
    f=(s P_lambda/P+d v P_mu/P)/2,
    g=(s P_lambda/P-d v P_mu/P)/2,
    C=m cos^2 phi+A sin^2 phi.

Here s^(1+p)<=A<=N s^(1+p), m is comparable to s^(1+p), so C is likewise comparable. The arithmetic-geometric mean inequality for the terms of A gives m>=A. More importantly the functions of u_0=v/s in m-A vanish to second order at u_0=1: both m/s^(1+p) and A/s^(1+p) have value N and derivative N-1 there. They are continuous on [0,1] and smooth near 1. Thus

    0<=m-A<=C_N(s-v)^2 s^(p-1),
    0<=n_0<=C_N(s-v)s^p.                                  (7)

For d=+1, f is comparable to s^p by the uniform polynomial ratios. For d=-1, f is comparable to (s-v)s^(p-1), since f=[(s-v) P_mu/P + s(P_lambda-P_mu)/P]/2 and (1) holds. These positive lower bounds also show that f>0 whenever s>v, including the negative determinant component.

From (6), r'=m(1-x)cos phi-n_0 q cos^2 psi+beta^(-1)f and

    x'= C(1-x) + (beta^(-1)f-n_0 q cos^2 psi) cos phi,
    w'/w = [(m-A)(1-x)cos phi - n_0 q cos^2 psi+beta^(-1)f]/r.    (8)

Because |sin psi|>=|sin psi(0)|>0, either cos psi=0 identically or

    (log |cot psi|)'=-A.

Thus |cos psi|<=C exp[-int_0^t A] <= C exp(-c t^N) for all large t (Section 3), and y=q cos psi is superpolynomially small. The bound for f gives f cos phi=O(s^(p-1)) in both signs: for d=+1, r>=s/2 and cos phi=x/r=O(1/s); for d=-1, s-v=2r and f=O(r s^(p-1)), cancelling the r denominator. Equation (8) becomes

    (x-1)'=-C(t)(x-1)+O(t^(-1)),
    C(t) comparable to t^(N-1),

since s comparable to t^(N/2), x bounded by Section 3, and the n_0 q cos^2 psi term is superpolynomially small. Comparison with +/-C_1 t^(-N) and the exponentially small homogeneous solution yields

    x-1=O(t^(-N))=O(s^(-2)), y=O(s exp(-c t^N)).           (9)

For d=-1 we additionally need r->infinity, rather than assuming it. In the second equation of (8), using s-v=2r and (7),

    |(m-A)(1-x)cos phi| <= C r s^(p-1) |x-1| |x|,
    n_0 q cos^2 psi <= C r s^(p+1) cos^2 psi,
    f >= c r s^(p-1).

Both possibly negative terms are o(f) by (9) and the angular decay. Therefore w'/w>=c s^(p-1)>=c'/t eventually. Since w!=0 and its sign is fixed, |w|->infinity, hence r->infinity. For d=+1 we already have r>=s/2. This removes the potential small-r obstruction in the negative determinant case.

Now compare the two layer squared singular values. From (6),

    (log(lambda/mu))'
      = 2(s^p-d v^p)(1-x) cos phi
        -2(s^p+d v^p) q cos^2 psi
        + (2/(N beta))(P_lambda-P_mu)/P.                  (10)

The last term is positive and comparable to (s-v)s^(-1-2/N) by (1). When d=+1, s^p-v^p<=C(s-v)s^(p-1) (divide by s^p and use the bounded quotient (1-u_0^p)/(1-u_0) on [0,1]); cos phi=O(1/s). The first term in (10) is then O((s-v)s^(p-4)), smaller than the positive entropy term by O(s^-2). The second is bounded by C(s-v)s^p cos^2 psi, smaller by O(s^2 cos^2 psi). When d=-1, r=(s-v)/2->infinity, cos phi=O(1/r). The first term is bounded by C s^(p-2)/r = C s^(-1-2/N)/r, smaller by O(r^-2); the second is again bounded by C(s-v)s^p cos^2 psi using the difference estimate. Thus (10) is strictly positive for all sufficiently large t, with lower bound c(s-v)s^(-1-2/N). At any such starting time lambda/mu>1 (since wz!=0); monotonicity keeps the ratio above that fixed value. Hence s-v>=c s thereafter, and (10)>=c'/t. Its integral diverges, proving mu/lambda->0.

By Section 3, lambda/t->c_beta, and by (3),(9),

    B(t)=c_beta t+C_0+O(t^(1-N))                         (11)

for a finite constant C_0. The smaller squared layer singular value satisfies

    (log mu)' = 2 d v^p[(1-x)cos phi+q cos^2 psi]
                + (2/(N beta)) P_mu/P.                   (12)

Since v/s->0 now, r is comparable to s, cos phi=O(1/s), so the first term is integrable, bounded by O(s^(p-3)) plus superpolynomially small terms. The polynomial ratio P_mu/P=Q'(mu/lambda)/(lambda Q(mu/lambda))=lambda^(-1)[1+O(mu/lambda)] at mu/lambda->0. Thus (12)=(1/(N-1)+o(1))/t, giving mu=t^(1/(N-1)+o(1)). In particular mu diverges and mu/t=O(t^-a) for some a>0. Using (11), lambda=B-mu, we have

    1/lambda - 1/(c_beta t) = O((1+mu)/t^2),

which is integrable. The Q'/Q correction is likewise integrable, and so is the first term of (12). It follows that log mu-(1/(N-1))log t tends to a finite real number, giving a strictly positive finite leading coefficient for mu, and therefore for v=mu^(N/2). This proves the claimed exact powers, not just bounds.

For the sharp loss coefficient, with v/s->0, A~s^(1+p), cos phi~2/s, C~A and f~(N-1)s^p/2. The forcing term in x' in (8) is therefore asymptotic to (N-1) s^(p-1)/beta. In terms of time, C~(c_beta t)^(N-1) and the forcing ~ (N-1)/(beta c_beta t). The scalar equation for x-1, by comparing with upper/lower barriers (1+/-a)D t^-N, D=(N-1)/(beta c_beta^N), any 0<a<1, has solution x-1~D t^-N. To justify the barriers, their derivatives are O(t^(-N-1)), while the difference of the right sides from zero at those barriers is asymptotic to respectively -/+ a(N-1)/(beta c_beta t), and the homogeneous discrepancy decays like exp(-c t^N). Sending a->0 proves the equivalence. With y superpolynomially small, E=(x-1)^2+y^2 gives the stated loss asymptotic and both diagonal entries.

Finally z=eta q+O(s exp(-c t^N)), w=xi r+O(1/r) since x bounded, r~s/2 and sin phi has sign xi. As q=(s-d v)/2, r=(s+d v)/2, and v->infinity, the two offdiagonal asymptotics in Theorem A follow by addition/subtraction. This includes the sign of the smaller entry, which differs between determinant components. The entire fixed-temperature classification is proved.

## 5. Exact reduced slow flow on Z and its validity

For fixed epsilon>0 sufficiently small, write W_*=W_E,inf(epsilon G). The deterministic theorems prove W_* in Z cap GL and W_*->J_eta as epsilon->0, with eta=sign z(G), J_eta=[[1,eta],[eta,1]]. They also give

    v_* ~ (b^(-p)-d a^(-p))^(-1/p) epsilon
    w_* ~ -eta 2^(-2/N) K(G) epsilon^(2/N),              (13)
    K(G)=[(GG^T)^(1/N)-(G^TG)^(1/N)]11,

where a>b>0 are the singular values of G. The second follows directly from the invariant K(W_E(t))=epsilon^(2/N)K(G). For W=[[1,z-w],[z+w,1]], the divided difference gives K(W)=-4 z w (s^(2/N)-v^(2/N))/(s^2-v^2); as W->J_eta the coefficient of w tends to -eta 2^(2/N). K(G)!=0 because w(G)z(G)!=0 and the divided difference is strictly positive (including repeated positive singular values). Thus (13) has nonzero coefficients; no assumption on extra cancellation beyond the stated full-measure set.

Let Z cap GL be parametrized by the offdiagonal coordinates; normal coordinates are the two diagonal residuals. On any compact subset of Z cap GL, the E gradient field has uniformly contracting linearization in its two normal coordinates (the principal normal block of A_W is positive definite) and zero tangent field on Z. Here is an elementary rigorous slow-time reduction, not a formal quasi-static substitution.

Write U=(W11-1,W22-1), V=(W12,W21); in these coordinates the exact vector field has block form

    U'=-M(U,V) U + beta^(-1) F_U(U,V),
    V'=-L(U,V) U + beta^(-1) F_V(U,V),

where M is the symmetric positive definite 2x2 normal block of A, L its offdiagonal block, and F_U,F_V the corresponding components of A grad S. On a compact neighborhood in GL these functions and first derivatives are bounded and M>=m_0 I. Thus until leaving that neighborhood,

    |U(t)| <= |U(T)| exp[-m_0(t-T)] + C/beta,
    |V(t)-V(T)| <= C |U(T)| + C(t-T)/beta                (14)

for t>=T (integrate the norm differential inequality, then V'). The zero-temperature trajectory from the fixed epsilon G converges to W_*, so finite-time continuous dependence as beta->infinity allows T large with U(T),V(T)-V_* arbitrarily small. For t_beta->infinity, t_beta/beta->0, (14) and a first-exit argument keep the trajectory in a fixed small neighborhood until t_beta; then taking beta->infinity followed by T->infinity gives W_beta(t_beta)->W_*. In particular |U(t_beta)|->0.

For slow evolution, put R(V)=L(0,V) M(0,V)^(-1) and corrected variable Y=V-R(V) U. Differentiation gives

    Y' = beta^(-1) H(V) + O(|U|^2+beta^(-1)|U|),
    H(V)=F_V(0,V)-R(V) F_U(0,V).                         (15)

The cancellation of the linear U term uses -L(0,V)+R(V)M(0,V)=0; the derivative of R contributes O((|U|+beta^(-1))|U|). Also |Y-V|<=C|U|. Starting from t_beta, (14) implies that the integral of the error in (15) over any subsequent interval of length beta T is O(|U(t_beta)|^2+1/beta+|U(t_beta)|/beta), tending to zero. The same bound with Lipschitz H handles replacing H(V) by H(Y). Rescaling t=beta tau and using Gronwall proves uniform convergence to V_bar solving dV_bar/dtau=H(V_bar), V_bar(0)=V_*, on compact slow-time intervals where that reduced solution stays in Z cap GL. The normal residual tends uniformly to zero. More explicitly, on each such interval after the initial layer, compare with the reduced path at tau=t/beta; the initial displacement t_beta/beta tends to zero. A finite chain of compact neighborhoods along the reduced path and a first-exit argument justify the bounds without assuming compactness of the entire noncompact manifold.

Formula (15) is equivalent to replacing the normal residual by the unique order-beta^(-1) value that makes the normal velocity zero. We now compute H exactly in the chart of (6). At x=1,y=0, q>0, sin psi=eta, cos psi=0, r=sqrt(1+w^2), cos phi=1/r. Use v>0 and d fixed, so

    s=2r-d v, q=r-d v,
    C=m/r^2+A(1-1/r^2).
    
At y=0 the normal y velocity vanishes for zero y residual (the entropy term is proportional to cos psi). For the x velocity, (8) gives the balancing value beta(1-x)=-f/(r C). Substituting it into (6),(8) gives the reduced equations in tau=t/beta:

    dw/dtau = [f A/(r C)] w,
    dv/dtau = v [P_mu/P - d N v^p f/(r^2 C)].             (16)

This is the desired projected entropy dynamics, valid on both determinant components. In particular the sign of w persists and |w| increases for w!=0. On compact sets near v=0 with r>=1, the v rate is bounded and extends continuously to v=0; the w equation extends continuously too. Thus the boundary v=0 is invariant for the continuous extension; uniqueness there follows from |v'|<=C v and the ordinary scalar w equation. On the full-rank locus with q>0 the reduced vector field is smooth. These facts give continuous dependence up to that boundary by the bounded-velocity compactness argument (Arzela–Ascoli followed by the integral equation and uniqueness). We need only this local extension for bounded w intervals and small v, where q stays separated from zero. There is no actual rank crossing at finite slow time, since |v'/v| is bounded on each such compact interval.

## 6. Matching the slow exit to the small-initialization scales

At the rank-one completion w=0,v=0, r=1,s=2, the rates in (16) have continuous limits

    ell_w=(N-1)/N * 2^p,
    ell_v=2^(-2/N).

Indeed P_mu/P tends to s^(-2/N), the second v term tends to zero as p>0, f tends to (N-1)s^p/2, m tends to N s^(1+p)/2, A tends to s^(1+p), and C=m at r=1. The key distinction is

    (2/N)/ell_w = 2^(2/N)/(N-1) < 1/ell_v=2^(2/N).        (17)

Thus the initially epsilon^(2/N)-size angular asymmetry leaves the near-rank-one neighborhood before the initially epsilon-size smaller singular value does.

For completeness let L_e=log(1/epsilon). Fix a small tolerance a>0 on the two rate errors with (2/N)/(ell_w-a) < 1/(ell_v+a). Choose a fixed small b>0 so that both rate errors in (16) are <=a whenever |w|<=b,0<=v<=b. The initial values satisfy log|w_*|=-(2/N)L_e+O(1), log v_*=-L_e+O(1) by (13). While in this box the two variables are bounded above by their initial values times exp[(ell_w+a)tau], exp[(ell_v+a)tau], and |w| is bounded below using ell_w-a. Hence the first exit is through |w|=b: it occurs by log(b/|w_*|)/(ell_w-a), throughout which the upper bound on v tends to zero as epsilon->0 by the strict inequality chosen for a. In particular the slow box exit time tau_b satisfies

    log(b/|w_*|)/(ell_w+a) <= tau_b <= log(b/|w_*|)/(ell_w-a),
    v(tau_b)->0.

The box can be chosen as small as desired, and its states are uniformly close to J_eta by continuity of W=[[1,eta q-w],[eta q+w,1]], q=r-d v. For any fixed rho>0 choose b so small that throughout the box the distance to J_eta is less than rho/4. Since W_*->J_eta, there is no rho-exit from W_* before tau_b.

After tau_b the reduced orbit starts arbitrarily near the boundary point w=sign(w_*) b,v=0. On that boundary (16) reads

    dw/dtau = [(N-1)(2r)^p/(2r(1+(N/2-1)/r^2))] w,
    r=sqrt(1+w^2).

The coefficient is positive; from any nonzero w the scalar solution reaches every fixed larger absolute value in finite time (integrate on a compact nonzero interval). It has no finite-time divergence because w' is O(1+|w|^p), p<1. The corresponding W on the hyperbola eventually lies farther than 2 rho from J_eta. For this fixed finite slow time after tau_b, the nearby reduced orbits with v>0 converge to that boundary solution by the continuous dependence proved in Section 5; they stay full rank and q>0 because v remains small and r>=1. Thus for all sufficiently small epsilon the reduced trajectory exceeds rho from W_* by time tau_b+C(b,rho,N), with C independent of epsilon. Its first rho-exit is sandwiched between tau_b and this upper bound. Strict margins (distance <rho/2 before the box exit, >rho afterward) suffice to transfer these lower/upper time bounds to the original beta-flow via (14),(15) as beta->infinity for each fixed epsilon. For each epsilon the relevant reduced interval is finite and compact in GL; no uniform-in-epsilon slow convergence is needed. The initial layer is already close to W_* and has negligible slow length. Dividing by L_e, taking epsilon->0, then shrinking a->0 gives both sequential liminf/limsup in Theorem B. This proves an absolute Frobenius shadowing scale for every fixed positive radius, rather than only local growth of a linearized perturbation.

At fixed bounded slow times, (13),(16) similarly imply w(tau)/w_*->exp(ell_w tau), v(tau)/v_*->exp(ell_v tau) as epsilon->0; apply the integral form of the log equations while the trajectory stays in the shrinking near-origin box. Relative change of v therefore occurs at slow times O(1), while absolute matrix displacement remains small for the longer interval in (17). This clarifies why an absolute matrix shadowing definition differs from relative singular-value shadowing.

## 7. Original-problem scope and review gate

The [depth-two finite-temperature manuscript](depth-two-free-energy-agent57.md) covers every full-rank start at N=2, including exceptional mixed-sign finite-boundary transition at beta=1/4, generic two-linear-singular-value escape and coefficient 2 for the same sequential absolute shadowing question. The present theorem covers every full-rank start at N>2 for fixed beta, and the required sequential shadowing for the full-measure Gaussian set, both determinant signs. Taken together they answer the separate original 1(c) as posed, conditional on the cited established Treviño finite critical-point theorem. We have not made a simultaneous beta-epsilon uniform estimate, which is not the stated order of limits; nor claimed that a fixed-beta trajectory converges to a low-rank completion. At N>2 both singular values diverge, although the normalized direction is generically rank one; at N=2 their ratio has a strictly positive limit. There is transient absolute closeness to the deterministic selected low-rank completion at large beta but no finite minimizing equilibrium selection by entropy. The nongeneric symmetry strata were classified explicitly, and all Gaussian exceptions have measure zero.

This is an analytic proof, no numerical evidence is used as proof. Exact diagnostic integration can supplement review. Novelty scope explicitly excludes Treviño's prior finite critical points/unboundedness/no finite singular limits/global existence. Its public abstract was independently retrieved; full paper text not independently retrieved by this agent. The stronger escape, exact basin, singular-growth and shadowing assertions need two distinct independent nonauthor reviews of the exact manuscript and source/priority audit before counting 1(c). The already promoted 1(a,b) must not be counted again. No additional count for companions or for the two depth branches separately.
