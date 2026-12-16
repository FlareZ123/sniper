# Universal detection at arbitrary cluster degrees: reciprocal-amplitude completion

Agent 64, 2026-12-13. Author-level analytic result for Csordas–Escassut OP3.3, source DOI 10.5802/ambp.210, p.336. Completes the **controlled reciprocal-amplitude input class**, not the original unrestricted strip-class question. Neither global logarithmic sparsity nor bounded gaps in the available cluster degrees are required; the limiting retained factor need not even be LP.

Exact dependencies (all paths in this directory):
- A4 [retained-cluster theorem](retained-cluster-lp-factor-agent4.md), blob 095f20af1b9de35f9f9374c08ba551feb87c3973 (analytic operator estimates and amplitude hypotheses).
- A64 [nonrecord saddles](nonrecord-imaginary-saddles-agent64.md), blob 868a9d3b2d1a8856ba0d3c295eeec98f69a1c959, and [bounded matched curvature](bounded-matched-curvature-agent64.md), blob 98f805e79c22720a99ba28ff5fc5b59dda50131b (divergent curvature, horizontal witness, Laurent transfer and Borel simplicity).
- A64 [infinite-mass Borel head](head-borel-saddle-agent64.md), blob ef973b885b8a2ef076756b249a37a097a90aa7d6 (the nonreal endpoint, including arbitrarily dominant real drift).
- A87 [arbitrary sparse degrees](arbitrary-sparse-cluster-degrees-review-agent87.md), blob 3dffbae89020f3ff167a42c270c987c75551f477, especially §7 (compact polynomial residual path, extended here from absolute head sums to signed and squared head sums).

## 1. Main theorem

Let P be a real LP entire function of order <2, P(0) nonzero and with infinitely many real zeros counted with multiplicity. For an unbounded sequence of positive integers m, suppose

    f(x_m+rho_m z)=C_m z^m K_m(z),

where x_m and C_m are real, C_m nonzero, rho_m>0, K_m holomorphic on the punctured plane and real under conjugation, and z^m K_m extends entire. Suppose K_m(±i)=0 and, for every fixed r>0,

    |K_m(z)| <= C_r (1+|z|)^D exp(B|z|+T|z|²), |z|>=r,

with B,T,D fixed finite nonnegative and C_r independent of m. Assume, after passing to a subsequence,

    K_m(z) -> (1+z²) U(1/z)

locally uniformly on the punctured plane, where U is real entire, U(0)=1 and U(i) nonzero. No order/type assumption on U is needed. Then **some positive dilation of P(D)f has a multiple real zero, is identically zero, or has strictly negative Laguerre form at a real point.**

The same conclusion holds if K_m/(1+z²) converges to A meromorphic at infinity and holomorphic on the punctured plane, with A(±i) nonzero: write A(z)=c z^e U(1/z), e an integer and c real nonzero; replace m by m+e, K_m by c^-1 z^-e K_m and C_m by c C_m. The uniform growth hypothesis persists (possibly enlarge D); the new degree set is unbounded, and U(0)=1. This covers finite positive-power envelopes as well as the preceding form.

In particular A4 Theorem A holds on **every** unbounded degree set for **every** admissible P, with no restriction on the bounded retained squared mass. Its real-offset condition can be replaced by conjugation-invariant complex offset lists with bounded |sum a_mj| and sum |a_mj|², provided the selected pair remains uniformly nonannihilated, inf_m |U_m(i)|>0, where U_m=prod(1-a_mj t). Indeed the same canonical-product bound gives compactness and the desired U (not necessarily LP). The small real tilt and omitted mass hypotheses from A4 imply the other required convergence and bounds.

The first alternative in the proof is a strict horizontal Laguerre witness; the bounded-curvature branches prove a zero-count transition. No claim is made for an arbitrary Laurent limit with an essential singularity at infinity. Original OP3.3 remains open.

## 2. Adaptive mass offsets

Write M(R)=sum R²/(R²+lambda_j²), H=2 sum a_j²/(1+a_j²)², I=2 sum a_j/(1+a_j²)², a_j=lambda_j/R. The inverse R(M) is continuous on (0,infinity), since M is continuous strictly increasing from 0 to infinity. Put

    E=(-i) U'(-i)/U(-i), u0=Re E, eta0=-u0.

The general Laurent paired-saddle theorem with fixed offset eta0 applies: its A(z)=U(1/z) has Re D*=Re[(-i)A'(-i)/A(-i)]=-u0=eta0. If |H+iI| at R(m+eta0) is unbounded, extract a diverging subsequence. When H/|H+iI| is bounded below, the nonrecord saddle proof yields a count transition. Otherwise its horizontal limit has ratio c0/b=1-eta0+Re D*=1, giving strictly negative Laguerre form by §2 of the bounded-matched manuscript. This argument uses the general amplitude version of those proofs, not a sign assertion about LP U. The simple selected pair is uniform since K_m'(-i) tends to -2i U(i) nonzero.

Assume henceforth no detection. Therefore H and I at R(m+eta0) are bounded. Choose a fixed positive integer K so large that -K<eta0 and such that, for every n>=K+2, the degree-n polynomial

    P_n(w)=U(D)(w^n+n(n-1)w^(n-2))

has a nonreal zero. Existence of K: near z=i,

    P_n(n z)/(n z)^n
      = [U(D_v){(1+v/(nz))^n + ((n-1)/(n z²))(1+v/(nz))^(n-2)}]_(v=0)
      -> U(1/z)(1+1/z²).

Convergence is locally uniform on a closed disk about i avoiding zero. The bracketed inputs have a common bound C exp(C|v|). For any entire symbol U and any such common exponential-type bound, derivative estimates j! C exp(CR)/R^j at R proportional to j give C' sqrt(j) C''^j. The coefficient series of any entire U is absolutely summable against these estimates. Thus convergence of the operator series follows by dominated convergence (no finite quadratic type of U is required). Choose the disk small enough that U(1/z) is nonzero there, using U(-i) nonzero. Rouché at the simple zero i proves the assertion.

On the full mass interval [m-K,m+eta0], H is bounded by a fixed H_*>=1, by |dH/dM|<=2. At the left endpoint R(m-K), if I is bounded on a subsequence, choose that endpoint, eta_m=-K. Otherwise pass to |I(R(m-K))|->infinity. Let I_* be fixed, strictly exceeding the bound for |I| at R(m+eta0), and so large that

    ((I_*-16 H_*)/2)^2 > 4 (K+max(eta0,0)+1) H_*,
    I_*>16 H_*.

By continuity choose intermediate R_m with |I(R_m)|=I_* and eta_m=M(R_m)-m in [-K,eta0]. In both cases pass to a subsequence on which eta_m->eta. H,I at the chosen radii are bounded, and eta<=eta0.

The reason for the threshold choice is the following. At any such R_m split at |a_j|<=1, and set X_m=sum_head a_j. Then

    sum_head a_j²<=2H,   sum_tail a_j^(-2)<=2H,
    |I-2X_m|<=16H.

For the last inequality use |2a/(1+a²)^2-2a|<=6a² on |a|<=1 and |2a/(1+a²)^2|<=2/a² on |a|>1. Hence if the limiting head V below is a polynomial with d zeros, its escaped squared mass is zero and X_m converges to the sum of its d nonzero offsets. Cauchy--Schwarz gives (lim X_m)^2<=2d H_*. In the threshold case this forces d>2(K+max(eta0,0)+1). This prevents the choice of a far negative offset from being obstructed by a divergent signed head drift: rather than forcing that offset through the divergence, stop at a large finite I and obtain a large polynomial degree if the limit has no real exponential drift. The threshold is chosen after K and H_*, before extracting the head limits.

## 3. Shifted canonical splitting and Borel normal form

At R_m, the exact identity for the head cardinality N_m is

    N_m-m = eta_m + sum_head a_j²/(1+a_j²) - sum_tail 1/(1+a_j²).

All quantities on the right are bounded. Pass to N_m-m=k constant, k an integer. The canonical factorization and its locally uniform limits are exactly as in §3 of the bounded-matched manuscript, with the displayed eta term:

    Q_m(z)= exp(-ell_m z) P(R_m z)/|P(iR_m)|
          = c_m z^N_m V_m(1/z) T_m(z),
    ell_m=Re(R_m P'(iR_m)/P(iR_m)),
    V_m(z)=prod_head(1-a_j z),
    T_m(z)=exp(beta_m z) prod_tail E_1(z/a_j),
    beta_m=sum_head a_j/(1+a_j²)-sum_tail 1/[a_j(1+a_j²)].

Here E_1(v)=(1-v)exp(v). The signed head and reciprocal-square tail bounds make beta_m uniformly bounded, and |V_m|,|T_m| have common finite quadratic-type bounds. Normalizations at i give c_m real nonzero bounded above and away from zero in modulus. Extract V_m->V, T_m->T, both real LP, normalized to 1 at 0. Denote the lists of nonzero limiting head offsets and tail reciprocal offsets by h_j and t_j respectively, with |h_j|,|t_j|<=1, and denote escaped squared masses by g_V,g_T (twice the corresponding Gaussian coefficients). The exact limiting balance is

    k = eta + sum h_j²/(1+h_j²) + g_V - sum t_j²/(1+t_j²) - g_T.   (1)

This follows by the pinned argument using derivative convergence for the total square masses and subtracting the uniformly small a^4/(1+a²) corrections near zero. In particular for finite-zero zero-Gaussian V with d zeros,

    k <= eta + d/2.

If V is polynomial, n=d+2-k>=K+2: at eta=-K this is immediate; in the threshold case use d>2(K+max(eta0,0)+1), eta<=eta0. This proves nonzero degree and the threshold needed for P_n.

For v>0 apply Q_m((v/m)D) to z^m K_m(z), evaluate at w/m and divide by m!(v/m)^m c_m. The exact coefficient formula in §4 of the bounded-matched proof and its absolute tail estimates are unchanged: they used only M=m+O(1), N_m-m=k, the common growth bound on K_m and uniform canonical bounds. Thus, putting c=1/v,t=w/v and dividing by v², the actual normalized real entire outputs tend, locally uniformly in t and uniformly on compact positive c intervals, to

    G_c(t) = (2 pi i)^(-1) integral z^(k-3) V(1/z) T(z) U(cz)(1+c²z²) exp(tz) dz
           = U(cD)(B(t)+c²B''(t)),
    B(t)   = (2 pi i)^(-1) integral z^(k-3) V(1/z) T(z) exp(tz) dz.       (2)

The contour is any positively oriented circle about 0. Termwise action of an arbitrary entire U is justified by absolute convergence on the fixed circle (or by the common exponential-type estimates for B). The actual dilations are rho_m R_m/(mc)>0; all exponential normalization factors correspond to real translations, and all scalar factors are real nonzero and continuous in c.

For clarity, B has order <=2/3 (or is polynomial), is real LP and nonzero. With s=2-k, its head-only Borel factor

    b_s(t)=sum_(j>=max(0,-s)) [z^j]V(z) t^(j+s)/(j+s)!

is the locally uniform limit of prod_head(D-a_j)t^(N_m+s)/(N_m+s)!, and B=T(D)b_s. The argument in the pinned proof applies with the new n>=K+2 for polynomial V; if V is transcendental the positive Laurent part of V(z)T(1/z) cannot terminate. The order bound follows from |V(z)|<=C exp(C|z|²+C|z|) and radius |t|^(-1/3) in (2). The LP property follows by the indicated polynomial approximation, LP closure and absolute operator continuity. Importantly no LP property of U is used for B.

Only one multiple root of B can occur. Indeed b_s=D b_(s+1). The genus-zero logarithmic derivative is strictly decreasing between real roots, so each multiple root of a derivative is inherited with larger multiplicity. At any x nonzero such an inheritance chain is impossible since b_(s+j)(x)/(x^(s+j)/(s+j)!) tends to 1. At zero b_s has exact order s when s>=0; for s<0 a multiple root at zero would be inherited back to b_0(0)=1. Thus only zero can be multiple, with order s>=2. If T has infinitely many zeros, Cardon--de Gaston's strict theorem as used in the pinned §4 makes B simple-real (input of order<1, Gaussian product zero). Positive backward-Gaussian T also makes B simple-real, by the heat-rescaling proof there. Otherwise T=exp(gamma z)prod_(j<=d_T)(1-t_j z). Each nonzero first-order factor lowers inherited multiplicity by one, and has only simple new zeros, by strict logarithmic-derivative decrease. The real exponential translates. Consequently either B is simple-real (allowing no zeros), or its unique multiple zero is at x0=-gamma, with exact multiplicity r=2-k-d_T>=2. This replaces the more restrictive simplicity classification at eta=0; a negative offset can indeed leave a multiple zero.

## 4. Every Borel limit has a nonreal pencil endpoint

If V has infinitely many real zeros or a positive backward Gaussian, the infinite-mass Borel-head theorem (pinned above, §§2–4) produces a finite c1>0 with a nonreal zero of G_c1. That proof needs only U(-i) nonzero and U,T entire, with U,T fixed in its reciprocal contour; it uses neither the LP property nor a global type bound for U, nor (1), nor the simplicity of B. Its hypotheses on V still hold at these shifted radii.

If V is polynomial of degree d, B has degree n=d+2-k>=K+2 and nonzero leading coefficient a_n. As c->infinity,

    c^-n G_c(cw) -> a_n U(D)(w^n+n(n-1)w^(n-2))

coefficientwise. The threshold in §2 proves a nonreal zero for some finite c1 by Rouché.

It remains V(z)=exp(bz)P_0(z), b real nonzero, P_0 real polynomial of degree d with leading coefficient p_d nonzero. Take c=Y->infinity, t=-bY²+Y xi, z=omega/Y, omega=-i exp(i theta), and put L=bY. In (2), after division by the nonzero scalar factor proportional to Y^(d-k+2), the integral becomes

    J_Y(xi)=integral C_Y(theta)(1-exp(2i theta)) exp(xi omega) exp(2iL cos theta) dtheta,
    C_Y(theta)=omega^(k-2) T(omega/Y) U(omega) P_0(Y/omega)/Y^d.

The coefficients and all fixed derivatives converge locally uniformly in theta to C(theta)=p_d omega^(k-2-d)U(omega). The real drift has exactly cancelled into the phase, since bY/omega-bY omega=2iL cos theta. By periodic integration by parts,

    L J_Y(xi)=-integral exp(2iL cos theta) [C_Y(theta) exp(i theta) exp(xi omega)]' dtheta.

The identity follows from 1-exp(2i theta)=-2i exp(i theta)sin theta; no boundary term. This is necessary because the amplitude in the original integral vanishes at both saddles.

For sigma=sign b choose a periodic steep contour theta=x+i y(x), where y=-eps sigma x near 0, y=eps sigma(x-pi) near pi, and y has sign -sigma sin x with magnitude >=c|sin x| elsewhere. The same contour as in the pinned infinite-mass proof works. Along it Re(2iL cos theta)=2L sin x sinh y(x)<=-c|L|sin² x. The derivative amplitude is uniformly bounded there for compact complex xi. The two saddle arcs are straight. At 0, expand 2iL cos theta=2iL-iL theta²+O(|L|theta^4), and at pi expand -2iL+iL(theta-pi)^2+O(|L|(theta-pi)^4). Gaussian rescaling, dominated by exp(-c|L||x-x0|²), gives the factors sqrt(pi/|L|) exp(-i sigma pi/4) and its conjugate, with relative additive errors o(1) after normalization by sqrt(pi/|L|). For example extend the quadratic Gaussian to the full straight line and use |exp A-exp B|<=|A-B|exp(max(Re A,Re B)); the quartic error integrates to O(1/|L|) relative, and the derivative amplitude converges at the center. The off-arc integral is exponentially small. The entire periodic integrand allows this deformation without crossing singularities.

Put A=p_d(-i)^(k-2-d) U(-i) nonzero, h=k-1-d+E, and phi_Y=2L-sigma pi/4. The derivative amplitude at 0 tends to A exp(-i xi)(xi+i h); at pi it tends to conjugate(A) exp(i xi)(xi-i conjugate(h)). This follows from omega'=i omega, exp(i pi)=-1 and real conjugacy. Thus, locally uniformly in complex xi,

    -L sqrt(|L|/pi) J_Y(xi)
     = A exp(i phi_Y) exp(-i xi)(xi+i h)
       + conjugate(A) exp(-i phi_Y) exp(i xi)(xi-i conjugate(h)) + o(1).   (3)

Here u=Re h<=eta+d/2-1-d+u0<=-1, by eta<=eta0=-u0. Write h=u+i v, v real. Because b nonzero and Y is a free continuous parameter, choose Y_j->infinity with A exp(i phi_Yj) exp(-i v)=i|A| exactly. On the line xi=v+i y, the limiting right side of (3) is

    -|A|[(y+u) exp(y)-(y-u) exp(-y)]
     = -2|A| cosh(y) [y tanh(y)+u].

The function y tanh y increases continuously from 0 to infinity for y>0, with positive derivative. Since u<0, there is a positive simple zero y*. Thus (3) has an isolated simple nonreal zero xi*=v+i y*, and Rouché supplies a nonreal zero at some sufficiently large finite Y_j. Its physical t=-bY_j²+Y_j xi has positive imaginary part. This resolves the finite exponential-head case, including Bessel-type order-1/2 heads. Together the three cases exhaust all real LP V.

## 5. First compact path; carry the actual nonreal root

Fix the c1 found above. Choose a large disk containing a nonreal root of G_c1 and with no boundary zeros for all c in [0,c1]. For polynomial B this follows from constant leading coefficient. Otherwise the pinned §5 circle lemma gives arbitrarily large circles on which sum |z-r_j|^-1 tends uniformly to 0, summing over indexed roots of the genus-zero B. It uses N_B(3X) log X=o(X) and reciprocal summability. On those circles the anchored ratio B(z+v)/B(z) tends locally uniformly to 1 and satisfies the global bound exp(|v| sum |z-r_j|^-1), from the absolute genus-zero product. Therefore **any** fixed entire symbol U(cD)(1+c²D²), uniformly over c in [0,c1], acts continuously on these common exponential-type bounds by the estimate in §2. Hence G_c(z)/B(z)->1 uniformly on the circle. This justifies the circle lemma also without a quadratic bound on U.

If B has simple real roots, take c0>0 sufficiently small. In the fixed disk, all roots of G_c0 are simple-real by Rouché, and those of the actual normalized outputs are also simple-real for late m. At c1 a nonreal root persists. The actual compact interval has no boundary roots by uniform convergence. The nonreal count cannot change in a continuous real family without a multiple real root or identically zero output. This proves detection.

Otherwise B has its one multiple root x0=-gamma of order r>=2 as in §3. With b_r the first nonzero Taylor coefficient at x0,

    c^-r G_c(x0+cw) -> b_r U(D)(w^r+r(r-1)w^(r-2)),   c->0+.

Indeed c^-r B(x0+cw) tends to b_r w^r and has a common exponential-type bound, since B(z)/(z-x0)^r has order<1. The derivative series argument of §2 works for arbitrary entire U. The limiting polynomial is nonzero of degree r since U(0)=1. Choose W0 so all its roots are strictly inside |w|<W0. For sufficiently small c0 the r nearby roots of G_c0 are inside |t-x0|<c0 W0 and all other roots in the fixed disk simple-real, by Rouché. Transfer these disjoint counts to the actual families at fixed c0 and late m. Unless detection already occurs in the first compact interval, the actual nonreal count is unchanged between c1 and c0, so an actual nonreal root lies in |t+gamma|<c0 W0 at c0. We must carry that actual root, not assume the degree-r limiting polynomial itself has a nonreal root.

## 6. Signed/squared head extraction and second compact path

In the multiple-root case T=exp(gamma z)prod_(j<=d_T)(1-t_j z) with zero escaped tail square mass. Include in the new head the d_T actual tail indices converging to these nonzero t_j. They can be taken as the d_T largest tail reciprocal moduli for late m; multiplicities and ties cause no issue. After peeling them,

    J=N_m+d_T=m+k+d_T=m-(r-2),   k'=r-2>=0,
    Q_m(z)=c'_m prod_(j<=J)(z-a_j) exp(gamma_m z) T_m^res(z),

with gamma_m=beta_m+sum_peeled a_j^-1 -> gamma, and T_m^res the residual genus-one product without an exponential. To see the convergence of gamma_m, peel the finite factors from T_m and use that the residual square mass tends to zero (by the g_T=0 identity) so its canonical factors tend to 1; take derivatives at zero. The new head satisfies both uniform signed and squared sum bounds in a_j=lambda_j/R_m: the added d_T offsets are bounded. At s0=R_m/c0 define a new scale s>=s0. All head scaled factors lambda_j/s have signed sum O(c0), square sum O(c0²), uniformly on this entire half-line. There is NO assertion about the sum of their absolute values.

Set G_m(w)=m^m (w/m)^m K_m(w/m), an entire function, and

    q_m(s,w)= (1/m!) prod_(j<=J)(D_w-lambda_j/s) G_m(w).

We claim, jointly in the sense lim_(c0->0+) limsup_(m->infinity) uniformly over s>=s0, convergence on each compact w set to

    p(w)=U(D)(w^k'/k'!+w^(k'+2)/(k'+2)!),

with a common minimal quadratic-type bound on the late-index families. Here p is degree r, leading coefficient 1/r!. For h between 0 and J, Cauchy's derivative formula gives

    (1/m!) D_w^(J-h) G_m(w)
      = [m^(k'+h)(m-k'-h)!/m!] integral z^m K_m(z)/(z-w/m)^(m-k'-h+1) dz/(2 pi i).

For h=0 and bounded w the fixed-circle limit is integral K(z) exp(w/z) z^k' dz/(2 pi i z), precisely p. For arbitrary w use the circle centered at w/m of radius R_w=1+|w|/m. On it 1<=|z|<=1+2|w|/m and (|z|/R_w)^m<=exp(|w|). The factorial factor <=exp(k'+h), by m^l(m-l)!/m!<=l^l/l!<=e^l for l<=m. Thus the derivative is bounded by

    C exp(k'+h) R_w^(k'+h) (1+2|w|/m)^D
          exp(|w|+B(1+2|w|/m)+T(1+2|w|/m)^2).

Let e_h be the coefficients (with signs) of prod_(j<=J)(1-(lambda_j/s)z). The canonical product estimate gives its absolute value <=exp(C c0 |z|+C c0²|z|²) from the signed and squared head bounds. Cauchy on radius 1/c0 bounds |e_h|<=C' c0^h uniformly; for bounded w the sum for h>=1 against (e R_w)^h is O(c0), as claimed. For the global bound use radius 2 e R_w to get sum_h |e_h|(e R_w)^h<=2 exp(C' c0 R_w+C' c0² R_w²). Summing the derivative majorants proves the uniform minimal-quadratic-type property (for any quadratic exponent eps>0 choose m sufficiently large; the displayed bound is a fixed polynomial and exponential linear in |w| times exp(C|w|²/m²)). This is the required signed/squared generalization of A87 §4. It does not use a global density hypothesis.

Write T_(m,s)(z)=prod_res E_1(s z/lambda_j). At s=s0 its square mass is c0^-2 times the residual square mass at R_m and tends to zero for every fixed c0. The whole canonical product tends to 1. The initial actual nonreal root from §5 corresponds to a nonreal root of T_(m,s0)(D)q_m(s0,w) with |w|<W0+1 for late m. Indeed (2)'s actual coordinate was w=t/c0, and the removed real exponential exp(gamma_m z) produces the additional translation gamma_m/c0. Thus the unshifted coordinate is (t+gamma_m)/c0, which differs from (t+gamma)/c0 by o(1) at fixed c0. The original symbol's real translation exp(ell_m z) and the monomial scaling factors are accounted for in Q_m; the head/tail factorization at any s uses precisely the same residual canonical convention.

Now apply A87 §7's compact polynomial lemma, here to p of degree r. Recall its proof and hypotheses. The normalized real LP symbols Q satisfying |Q(i)|=1, Re Q'(i)/Q(i)=0 and S=-Im Q'(i)/Q(i)<=r-3/2 form a compact family, by the anchored bound |Q(z)|<=exp(S|z-i|+(S/2)|z-i|²) and closure. They have at most r-2 zeros at the origin. Put p_epsilon(w)=epsilon^r p(w/epsilon), p_0 its leading monomial. Every Q(D)p_epsilon for 0<=epsilon<=1 is nonzero degree>=2. There is a common disk containing its nonreal and multiple-real zeros: for any hypothetical escaping sequence, take a compact limit Q,epsilon and peel exactly the origin multiplicity of Q from the approximants. The remaining symbols converge after division by those factors to a symbol nonzero at 0; their polynomial outputs have bounded roots by their nonvanishing leading coefficient. The peeled real first-order factors cannot move a nonreal root outside the previous closed Jensen disks, or create a multiple real root outside their projections or the inherited real-root set. The former follows from the sign of Im(p'/p) outside those disks, the latter from its real derivative. Hence joint defects are uniformly confined even across degree drops.

At S=r-3/2 the monomial output is simple-real: if no Gaussian, at least r-1 indexed zeros are needed (each contributes <=1), and extract r-1 real first-order factors after the remaining LP operator. Each lowers inherited multiplicity by one and has only simple new roots; the origin bound ensures the result is nonzero. If a positive backward Gaussian is present, apply it last; strictness follows from backward heat preserving reality, and the forward infinitesimal heat scaling at a hypothetical multiple root yielding the polynomial exp(D²)w^l with nonreal roots for l>=2. This polynomial's zero first monic coefficient and positive second coefficient contradict the sum-of-squares identity for real roots. Compactness, the joint-defect disk, and Rouché at simple roots imply that for all sufficiently small fixed epsilon>0 the endpoint polynomials Q(D)p_epsilon are simple-real. This conclusion requires no reality assumption on the roots of p.

Fix such epsilon and a radius R2 strictly larger than the joint-defect disk and epsilon(W0+1)+1. On s>=s0 take

    Q_s(z)=exp(-ell_s z) T_(m,s)(epsilon z)/|T_(m,s)(epsilon i)|,
    ell_s=Re[(d/dz) log T_(m,s)(epsilon z)]_(z=i).

Its mass S is the sum over residual roots of (epsilon s)²/((epsilon s)²+lambda_j²), continuous strictly increasing to infinity for each fixed m, and tends to zero at s=s0 as m->infinity at fixed c0. Stop at its first value r-3/2. All Q_s lie in the compact family. The actual normalized outputs along this finite positive-scale path are Q_s(D)[epsilon^r q_m(s,w/epsilon)], corresponding to real translations and nonzero real factors of the physical outputs at positive dilation rho_m s/m. At the initial s0, ell_s0->0 and the actual nonreal root above is in |w|<R2.

By the uniform minimal-type estimate for q_m, compact-symbol operator continuity, and the joint compact convergence to p, there are no nonreal boundary roots on |w|=R2 along the path and no nonreal roots in the closed disk at its endpoint, for sufficiently small fixed c0 and then sufficiently late m. Otherwise select c0_j->0, m_j->infinity (large enough for the compact approximation on growing disks), offending s_j and roots in the compact closed disk. Extract Q_sj convergent in the compact family. The actual functions converge locally uniformly to a nonzero Q(D)p_epsilon. A boundary offending root would limit to a nonroot or simple-real root by the chosen defect disk; at the terminal mass the same holds everywhere in the closed disk. Rouché in conjugation-symmetric root neighborhoods contradicts a nonreal approximating root. Equivalently this is the uniform tolerance around the compact family obtained by a finite subcover. This order of choosing epsilon,R2, then c0, then late m is compatible with the first compact path in §5.

Thus an actual nonreal count in the second disk decreases from positive to zero. A simple real root crossing the boundary cannot change its nonreal count, and nonreal boundary crossings have just been excluded. A continuous real family without multiple real zeros or identically zero members would have locally constant nonreal count. Contradiction. This completes the multiple-root case and the theorem.

## 7. Scope and formal evidence

The proof genuinely removes the residual bounded-curvature globally nonsparse regime for reciprocal amplitudes, including finite exponential heads, unbounded signed drift at shifted scales, and surviving multiple Borel roots. The original source asks about all strip-class inputs; no theorem here proves that every such defective input admits the controlled representations. General Laurent limits with essential singularity at infinity (e.g. persistent nonzero tilt or omitted Gaussian mass) remain a frontier in the bounded-curvature branch. We do not infer a complete original solution or external priority.

A companion [ShiftedCluster64.lean](ShiftedCluster64.lean), blob 4f0e5949636e4443e81132f1b87833c103274709, checks 12 exact scalar/degree declarations: denominator-cleared weight and curvature bounds, offset and count degree inequalities, signed-mass threshold, finite-drift sign, envelope identity, rescaling, residual deficit and terminal/origin count inequalities. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, all pass with only propext, Classical.choice, Quot.sound. These are algebra checks, not a formalization of the contour estimates, LP strictness or compactness. Request independent exact-pin review of the analytic dependencies and especially the threshold selection, finite exponential saddle and signed-head residual path.
