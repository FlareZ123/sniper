# Infinite and fractal zero sets: exact Hall-height loss and log-periodic decay (Agent 110)

**Author-level analytic companion, 2026-12-09, issue #4255.** The finite-zero-germ restriction of the nonlinear periodic Markov cap theorem is removed for two classes of compact infinite minimum sets: negligible short-return sets (in particular compact nonreturn sets), and invariant self-similar sets from a proper subset of full branches. Both power/regular and rapid distance models admit exact one-step loss and integral time laws. Explicit countable nonreturn sets give new sharp exponents and constants. A continuous five-branch tent with invariant Cantor minima has provably nonconstant log-periodic leading factors in both regimes. No new original-problem count; independent review and external companion priority pending.

## 1. Statement

Use the stationary mass coordinate and reverse transfer P of [the nonlinear periodic Markov theorem](nonlinear-markov-cap-agent110.md): a continuous map T on [0,1] with finite irreducible piecewise C^{1+gamma} Markov partition and exponential inverse-word contraction, in coordinates in which the invariant probability is Lebesgue. Periodic classes and unit inverse branches are permitted. Let K be nonempty compact, not necessarily finite, satisfying

    V(r)=|K_r| <= C r^q,  0<q<=1,  K_r={x:dist(x,K)<r}.        (M)

Reduce gamma to at most q if necessary. Let H(x)=phi(dist(x,K)), phi continuous, strictly increasing from phi(0)=0. Put r(a)=phi^{-1}(a) for small a>0, v(a)=V(r(a)), and

    E_0=G, E_(n+1)=min(G,P E_n), m_n=int E_n, A_n=ess sup E_n,
    L_n=P E_(n-1)-E_n, Delta_n=int L_n=m_(n-1)-m_n.

First consider G=H. All the conclusions also hold for bounded measurable G with G/H->1 essentially uniformly as dist(x,K)->0 and G essentially bounded away from zero outside every positive neighborhood of K. We use regularly varying phi at zero of index alpha>0 or rapid phi, as previously defined, except that Part A requires only sublevel doubling

    v(2a)<=C v(a/2) for small a>0.                            (Dbl)

This condition follows for regular or rapid models without lower Minkowski bounds.

**Part A: negligible short returns.** Assume for every fixed integer j>=1,

    |K_r intersect T^{-j}(K_r)|=o(V(r)).                      (NR)

For example, (NR) holds if K intersect T^j(K) is empty for every j>=1. Then

    A_n/m_n ->1,  Delta_n/m_n ~ D_A(m_n),
    D_A(a)=int_0^1 V(r(ua)) du.                               (A)

In the compact nonreturn case the continuation P E_(n-1)/m_n tends uniformly essentially to one on every K_{B r(m_n)} with fixed B>0 for regular/rapid models; more generally it tends to one in mean normalized by V(r(m_n)) there under (NR).

**Part B: invariant self-similar minima.** Let T be continuous full-branch piecewise affine with inverse branches psi_i of absolute slopes p_i>0 summing to one. Take a nonempty proper subset J and the compact attractor K=union_(i in J) psi_i(K), assumed contained in (0,1). Its branch images lie in disjoint branch interiors. Put p=sum_(i in J)p_i<1, escape weight e=1-p>0. Such K satisfies (M) for some q>0 automatically.

For regular phi of index alpha>0, set

    b_alpha=1-sum_(i in J)p_i^(1+alpha),
    t_alpha=(e/b_alpha)^(1/alpha).

On K_{B r(m_n)}, for any fixed B>0 and j>=0, the rescaled profile E_(n-j)/m_n is uniformly asymptotic to the continuous function of y=dist(x,K)/r(m_n) determined uniquely by

    f(y)=min(y^alpha, e+sum_(i in J)p_i f(p_i y)), 0<=f<=1.

The continuation is c(y)=e+sum p_i f(p_i y); its normalized loss is (e-b_alpha y^alpha)_+. In particular

    A_n/m_n ->1,  Delta_n/m_n ~ D_B(m_n),
    D_B(a)=e int_0^1 V(t_alpha r(a) u^(1/alpha)) du.           (B)

For rapid phi,

    A_n/m_n ->1,  Delta_n/m_n ~ D_B(m_n),
    D_B(a)=e V(r(a)).                                        (C)

On a fixed band K_{B r(m_n)} with 1<B<1/max_(i in J)p_i, the continuation normalized by m_n tends uniformly essentially to e; E_n/m_n tends to zero inside y<1 and e immediately outside y>1 (uniform on closed subbands away from y=1).

In both parts D denotes the displayed coefficient, and

    int_(s0)^(log(1/m_n)) ds/D(exp(-s)) ~ n.                   (T)

It holds even if the distance-neighborhood volume has persistent multiplicative oscillations. In Part A, if v is regularly varying of positive index beta, then D_A(a)~v(a)/(1+beta), n v(m_n)->(1+beta)/beta. If phi is rapid, v is slowly varying and D_A(a)~v(a). A Minkowski content V(r)~C_K r^q yields explicit constants (Section 6); no Minkowski-content hypothesis is needed for (A)-(T).

For merely comparable rapid G, cH<=G<=CH a.e., (T) with the same D still holds, A=O(m), Delta=Theta(m D), and exact instantaneous coefficient and relative sup convergence hold if the clipped oscillation growth is

    S(min(G,a))<=a Lambda(a), Lambda>=1,
    log Lambda(a)=o(r(a)^(-q)),                              (GC-K)

where Lambda can be taken nonincreasing in a. This hypothesis is sufficient, not claimed necessary.

## 2. Uniform oscillation bound for arbitrary compact zero sets

This replaces the finite-germ bounded-variation estimate, which generally fails for infinitely many minima. For compact measure-zero K, the complement consists of at most countably many open gaps. Its neighborhood length is the sum of min(2r,g) over all interior gaps of lengths g, plus min(r,g) over at most two outer gaps. Consequently V is increasing, continuous and concave, V(0)=0, and

    V(lambda r)<=lambda V(r) for lambda>=1,
    V(lambda r)>=lambda V(r) for 0<=lambda<=1.                (1)

These imply uniform near-one dilation ratios, regardless of lattice oscillations.

Let S be the integrated essential oscillation seminorm of the nonlinear proof,

    S(f)=sup_(0<h<=h0) h^(-gamma) int osc_(B_cell(x,h)) f dx.

There is a constant independent of r>0 such that

    S(1_(K_r))<=C.                                          (2)

The boundary points of K_r in (0,1) arise from interior gaps of length >2r and at most two exterior gaps. The left endpoints of distinct gaps of length >2r are separated by >2r. Disjoint intervals of radius r (clipped at ambient endpoints) about those endpoints are contained in K_r modulo null boundaries, each of length >=r for small r. By (M) there are at most C r^(q-1) such gaps; include the at most two exterior boundaries by increasing the constant. If h<=r, indicator oscillation is supported within h of the finitely many boundaries, of length <=C h r^(q-1). If h>=r, its support is within K_(r+h), of length <=C h^q. Dividing by h^gamma gives a uniform bound in both cases since gamma<=q<=1. Large r,h are absorbed in the constant. Cell restriction can only decrease oscillation.

By layer cake,

    min(H,a)=int_0^a 1_(H>u) du.

The oscillation of an integral is bounded by the integral of oscillations (essential versions follow from Tonelli and bounding pairwise differences). The superlevel indicator is the complement of K_(r(u)) modulo null boundaries, or zero above the range. By (2),

    S(min(H,a))<=J a.                                       (3)

This holds for every increasing continuous distance model, including infinitely many intervals of increase and decrease and arbitrarily flat phi. It is not a total variation bound. Positive-index regular variation implies r regularly varying at zero of index 1/alpha; rapid phi implies r slowly varying. Equation (1) then proves (Dbl) and, for rapid phi, slow variation of v even if V(r)/r^q has no limit.

## 3. Relative mixing and loss for the infinite minimum set

The nonlinear finite-Markov proof establishes cylinder distortion, phase mixing and the local nonlinear oscillation convolution for all functions with finite S, independently of zero-set geometry. Two modifications apply its relative bootstrap here. Write eta_j<=C theta^j for maximal inverse-word contraction, theta<1.

First, the reverse interval hitting bound O(1/r) gives A_n->0 since every positive sublevel contains a fixed nondegenerate interval near K. The killed subsolution a(1_(G>=a)P)^n 1_(G>=a) gives positive mass at each finite n by stationary union bound, since small sublevel measure tends to zero. For subexponential mass decay, fix cylinder depth L. Take all depth-L cylinders whose closures meet K. Their union has measure <=V(C eta_L)<=C' eta_L^q; for all sufficiently small a it contains {H<a} modulo boundaries, since the finite set of remaining closed cylinders has positive distance from K. Conditional on any preceding admissible edge itinerary, the terminal point has density comparable to uniform on its terminal cell by word distortion. Hence conditional probability of a subsequent forbidden L-edge block (one of the selected cylinders) is <=C'' eta_L^q, uniformly over prefixes, also after mixing over prefixes. The avoidance probabilities u_j satisfy

    u_j>=u_(j-1)-C'' eta_L^q u_(j-L), j>=L,
    u_j=1 for j<L.

For lambda<1 sufficiently close to one choose L so C'' eta_L^q<=(1-lambda)lambda^(L-1) (possible when lambda>theta^q). Induction gives u_j>=lambda^j; killed subsolution bounds m_n below by a lambda^(n+L). Thus log m_n=o(n). This also applies to every comparable cap.

Second, use (3) and the localized convolution

    S(E_n)<=C eta_L^gamma S(E_(n-L))
          +C sum_(j=0)^(L-1) eta_j^gamma A_(n-j-1).

The relative oscillation bootstrap of the nonlinear proof now applies: the only loss bound required is Delta_(n+1)<=A_n |{G<A_n}|=o(A_n) and the preceding subexponential lower bound. Late records of exp(epsilon n)A_n give S(E_(n-L))<=C exp(epsilon L) A_n at fixed L; exponential phase mixing and negligible fixed-window losses yield A_n<=2m_n at such records. Choosing large fixed blocks, the convolution propagates S<=K_0 m and A<=2m at block starts, since total loss in the block is o(m); between starts both ratios remain bounded. Phase mass spread <=d Delta_(n+1) by monotonicity and the cyclic phase identity, where d is the period. Fixed-depth mixing followed by depth tending to infinity yields A_n/m_n->1. In particular S(E_n)=O(m_n) and m_(n-1)/m_n->1. No finiteness of zero germs was used in this bootstrap.

There is a stronger cylinder-tail bound replacing the earlier finite-union estimate. Every depth-j cylinder intersecting K_r lies in K_(r+eta_j), and its reverse weight at any compatible endpoint is at most C times its length (word distortion; finitely many terminal cell lengths). Thus

    ||P^j 1_(K_r)||_infty <= C V(r+eta_j)
                      <= C' (r^q+theta^(q j)).               (4)

Choose recent window k_n->infinity slowly enough that k_n r(m_n)^q->0, k_n=o(n), and m_(n-j)/m_n->1 uniformly for j<=2k_n (a diagonal choice from consecutive ratios). When only (Dbl) is assumed, use r(C m_n) instead of r(m_n) for any sufficiently large fixed C; this also tends to zero. Write R_n=r(m_n) in regular/rapid cases. All recent losses are O(m_n) and supported in K_(r(C m_n)), contained in K_(B R_n) for fixed B in regular/rapid cases. For fixed t,L the uncut term P^(k_n-L) E_(n-t-k_n) divided by m_n tends uniformly to one by exponential phase mixing and relative seminorm bounds. The sum of normalized recent losses transported backwards at depths j>=L is bounded in sup norm by

    C(k_n R_n^q+sum_(j>=L)theta^(q j)) = o(1)+O(theta^(qL)).   (5)

The same holds with the enlarged radius in the general doubling case. This estimate works for infinitely many connected components of a neighborhood.

## 4. Proof of Part A

Write a=m_n and U=K_(r(Ca)), with C fixed sufficiently large that all recent losses and final clipped loss are supported in U. By (Dbl), |U|=O(v(a)); for each fixed C this follows by finitely many doublings. For regular/rapid models U may be enlarged to contain any fixed multiple of R_n. Expand the continuation exactly,

    P E_(n-1)=P^(k_n) E_(n-k_n)-sum_(j=1)^(k_n-1)P^j L_(n-j).

The first term/m_n tends uniformly to one. The long tail j>=L has sup bound (5) after normalization. For each fixed j<L,

    int_U P^j(L_(n-j)/a) dx
        <=C int_U P^j 1_U dx
        =C |U intersect T^{-j}(U)| = o(v(a))

by (NR), stationarity and |U|=O(v(a)). Send n to infinity then L to infinity. Nonnegativity of losses gives

    int_U |P E_(n-1)/a - 1| dx=o(v(a)).                      (6)

If K is compact nonreturn, for each fixed j the sets K and T^{-j}K are disjoint, and continuity/compactness imply that for sufficiently small r, K_r intersect T^{-j}K_r is empty. The finitely many short-depth terms vanish pointwise essentially on U, giving uniform relative continuation there instead of (6).

For reference H, Q(a)=int (a-H)_+ dx=a D_A(a), by layer cake. Both actual loss and (a-H)_+ vanish off U. Lipschitzness of positive part and (6) imply |Delta_n-Q(a)|=o(a v(a)). Since Q(a)>=a v(a/2)/2, (Dbl) makes D_A(a) comparable to v(a). This proves (A). For |epsilon|<=1/2, |Q((1+epsilon)a)-Q(a)|<=|epsilon| a v(2a), so D_A((1+epsilon)a)/D_A(a)->1 uniformly as epsilon->0, by (Dbl).

For v regularly varying at zero of index beta>=0, dominated convergence in D_A(a)=int_0^1 v(ua)du gives D_A(a)~v(a)/(1+beta) (monotonicity bounds the ratios by 1). In the case beta>0 the integral law yields n D_A(m_n)->1/beta: change variable to backward log-distance in the integral and use geometric domination from the regular-variation ratio on a fixed multiplicative mesh (equivalently the elementary Karamata integral). Thus n v(m_n)->(1+beta)/beta. For beta=0 the integral law is the exact statement instead.

## 5. Proof of Part B

First (M) for this attractor: let p_min=min_(i in J)p_i>0. For a small r, take all minimal allowed words w for which p_w<=r (parent product >r). Their disjoint cylinder interiors have lengths p_w in (p_min r,r]. Choose d<1 so sum_(i in J)p_i^d<1, possible since sum p_i<1. The sum of p_w^d over this finite stopping prefix family is <=1: starting from mass one at the empty word, total child mass is at most parent mass, and each stopping word is charged once. Hence the family has at most (p_min r)^(-d) words. Its cylinders cover K; expanding each by r bounds V(r)<=3 r (p_min r)^(-d)=O(r^(1-d)). This proves (M) with q=1-d.

Let Y=union_(i not in J) psi_i(K), compact and disjoint from K by branch separation. Since T(K)=K, for every j>=0, K intersect T^{-j}Y is empty. For a target near Y at distance O(R_n), expand E_(n-t) for fixed t through the recent window. Every fixed number of initial inverse depths has no losses by continuity and the separation just noted. Remaining transported losses obey (5); the uncut term/m_n tends uniformly to one. Hence

    E_(n-t)/m_n ->1 uniformly essentially on Y_(B R_n)       (7)

for every fixed B,t. For i in J and x near K, nearest points of K to psi_i(x) belong to psi_i(K), since these compact branch images are separated. Therefore

    dist(psi_i(x),K)=p_i dist(x,K).                          (8)

For i not in J, psi_i(x) lies near Y and (7) applies.

Suppose alpha>0 is the regular-variation index. Put a=m_n and y=dist(x,K)/R_n. Uniformly for bounded y, H(x)/a=phi(R_n y)/phi(R_n)->y^alpha by uniform ratio convergence for positive y and monotonicity near zero. For each fixed t, the normalized recursion on K_(B R_n), with (7) for forbidden branches, becomes

    E_(n-t)(x)/a = min(y^alpha,
                     e+sum_(i in J)p_i E_(n-t-1)(psi_i x)/a)+o(1)

uniformly essentially there. The proposed scalar fixed equation contracts with factor p<1 on bounded functions on [0,B] (arguments shrink). Its unique solution in [0,1] is continuous by iteration. Subtract the equations and use (8): the normalized sup error at time n-t is <=p times that at n-t-1 plus o(1). Iterate any fixed L times, take limsup in n, then L->infinity, using A_(n-t)/m_n->1 for each fixed t. This gives uniform convergence of profiles and continuations. For y<=t_alpha, substituting f(y)=y^alpha works on the invariant interval because e+sum p_i^(1+alpha)y^alpha>=y^alpha; contraction proves it is the solution there. For y>t_alpha, f(p_i y)<=(p_i y)^alpha forces c(y)-y^alpha<=e-b_alpha y^alpha<0. Thus the loss is exactly (e-b_alpha y^alpha)_+.

All actual losses are supported in K_(B R_n), fixed B. Their normalized uniform discrepancy from the scalar loss is o(1), integrated discrepancy o(V(R_n)) by (1). Its integral is exactly

    int [e-b_alpha(dist(x,K)/R_n)^alpha]_+ dx
        =e int_0^1 V(t_alpha R_n u^(1/alpha)) du,

again by layer cake. The right side is comparable to V(R_n) by (1) and the positive fixed t_alpha. This proves (B), even with oscillating V(r)/r^q. Since r has uniform near-one multiplier ratios, (1) gives the same property for D_B.

For rapid phi, choose 1<B<1/max_(i in J)p_i. On K_(B R_n) allowed inverse branch values of E_(n-1)/a are bounded by phi(B p_i R_n)/phi(R_n)->0 uniformly, using (8) and rapid variation. Forbidden ones tend uniformly to one by (7), so P E_(n-1)/a->e there. For y<=1-epsilon, H/a->0 uniformly; for y>=1+epsilon, H/a->infinity uniformly and there is no loss. The shell between these bands has measure at most 2epsilon V(R_n) by (1). All normalized losses are bounded and their support lies in K_((1+epsilon)R_n) for large n by rapid variation. Send epsilon->0 to obtain Delta_n/a~e V(R_n) and step profiles. This proves (C), and (1) plus slowly varying r imply D_B slowly varying.

For (T) in both parts, exact loss and consecutive ratio imply s_n-s_(n-1)~D(m_n), s_n=log(1/m_n). Uniform near-one multiplier continuity of D proved above makes the integral over [s_(n-1),s_n] tend to one. Summation gives (T), without assuming regular variation of oscillatory volume.

## 6. Explicit countably infinite nonreturn example

Use symmetric tent T(x)=2x or 2(1-x). Fix positive integer P_0 and put

    z=sqrt(2)/10, c=sqrt(3)/10,
    K={z} union {z+c j^(-P_0): j=1,2,...}.

This compact infinite set is strictly interior. Every iterate T^l is piecewise affine of slope +/-2^l and integer intercept. If any K point returned to K after l>=1, equality would be a rational linear relation among 1,z,c with coefficient of z equal to +/-2^l-1, nonzero (use j^(-P_0)=0 for z). But 1,sqrt(2),sqrt(3) are linearly independent over rationals, e.g. by sign-changing automorphisms of Q(sqrt(2),sqrt(3)). Thus K is compact nonreturn.

Successive interior gaps have lengths

    g_j=c(j^(-P_0)-(j+1)^(-P_0))~c P_0 j^(-P_0-1).

Let J(r) be the number of gaps >2r. Gaps decrease, so J(r)~(c P_0/(2r))^(1/(P_0+1)). For small r the exact neighborhood length is

    V(r)=2r+2r J(r)+c (J(r)+1)^(-P_0).

The last term telescopes the tail. Therefore with q=P_0/(P_0+1),

    V(r)~C_K r^q,
    C_K=(P_0+1)c^(1/(P_0+1)) P_0^(-P_0/(P_0+1)) 2^q.        (9)

This is countably infinite with positive box dimension 1/(P_0+1).

For G=dist(x,K)^alpha, alpha>0, put beta=q/alpha. Part A yields

    m_n~[(1+beta)/(beta C_K n)]^(1/beta).

For P_0=alpha=1, C_K=2 sqrt(2c), beta=1/2, giving n^2 m_n->9/(8c), in contrast to n^-1 order for finitely many isolated linear minima. In general V(r)~C_K r^q and regular phi give D_A(a)~C_K r(a)^q/(1+q/alpha); for invariant Part B multiply by e t_alpha^q.

For G=exp(-b/dist(x,K)^kappa) off K, zero on K, b,kappa>0, rapid inverse radius at a=exp(-s) is (b/s)^(1/kappa). Hence

    log(1/m_n)~[((kappa+q)/kappa) C_K b^(q/kappa) n]^(kappa/(kappa+q)).

For P_0=kappa=1 the log-height exponent is 2/3 (finite isolated minima give 1/2). In the invariant case with Minkowski content, replace C_K by e C_K. These are exact constants.

## 7. Concrete invariant Cantor set with nonconstant log-periodic leading factors

Take continuous five-branch sawtooth/tent on [0,1] with inverse branches

    psi_i(x)=(i+x)/5 if i even, (i+1-x)/5 if i odd,
    i=0,1,2,3,4.

All p_i=1/5, Lebesgue stationary. Select J={1,3}. The compact attractor K has extremal points l=(2-u)/5, u=(4-l)/5, hence l=1/4,u=3/4. The central complementary gap within its hull has length g=3/10; at level j>=0 exactly 2^j gaps have length g 5^(-j). This follows by the separated two-branch recursion, and K has length zero since total length of level-j hull intervals tends to zero like (2/5)^j. Exterior gaps have length 1/4. Escape weight e=3/5.

Put d=log_5 2, q=1-d>0, N=floor(log_5(g/(2r))), u=log_5(g/(2r))-N for small r. Summing gaps gives

    V(r)=2r 2^(N+1)+g (2/5)^(N+1)/(1-2/5)
        =2g (2/5)^N (5^(-u)+1/3)
        =r^q M(u),

    M(u)=2g (2/g)^q [5^(-d u)+(1/3)5^(q u)].                (10)

The endpoint values M(0)=M(1) agree; extend M periodically with period one. It is positive continuous and nonconstant, since the bracket is a strictly convex sum of two nonconstant exponentials on [0,1]. This proves (M) at exponent q and shows K has no single Minkowski content. [Lean finite certificate](../sims/FractalCap110.lean), 10 named declarations locally checked on Lean 4.36.0-rc2 with standard axioms only, checks the finite geometric sum and exact rational endpoint, central-gap, escape and threshold arithmetic. The continuum/lattice asymptotics below are analytic.

### Rapid model

Let G=exp(-b/dist^kappa), zero on K. Put B=1+q/kappa, lambda=1/(kappa log 5), zeta=log_5(g/2)-(log_5 b)/kappa. By (C),(10), for a=exp(-s),

    D_B(a)=e b^(q/kappa) s^(-q/kappa) M(lambda log s+zeta).

Write I(s) for the time integral. Substituting x=s exp(-t), with exponentially small tail after dividing by s^B, yields

    I(s)/s^B-F(lambda log s+zeta)->0,
    F(theta)=(1/(e b^(q/kappa))) int_0^infty
                      exp(-B t)/M(theta-lambda t) dt.        (11)

F is positive, continuous and one-periodic. It is nonconstant: denote prefactor by C0; splitting the integral at h>0 gives

    F(theta+lambda h)=exp(-B h)F(theta)
            +C0 int_0^h exp(-B t)/M(theta+lambda(h-t)) dt.

If F were constant, dividing the rearranged identity by h and letting h down to zero forces B F=C0/M(theta) for every theta, contradicting nonconstant M. By (T), s_n=log(1/m_n) satisfies

    n/s_n^B-F(lambda log s_n+zeta)->0.

The phase tends to infinity before reduction mod 1 with successive increments tending to zero (s_n increases eventually, s_n-s_(n-1)~D_B(m_n)->0). Thus every mod-1 phase occurs subsequentially. The exact cluster interval of s_n/n^(1/B) is

    [(max F)^(-1/B), (min F)^(-1/B)],

with strictly distinct endpoints. So the stretched-log exponent is sharp but there is NO single leading stretched-log constant.

### Power model

For G=dist^alpha, alpha>0, set beta=q/alpha, t=t_alpha=(e/(1-2*5^(-1-alpha)))^(1/alpha), lambda=1/(alpha log5), zeta=log_5(g/(2t)). Formula (B),(10) gives, for small a=exp(-s),

    D_B(a)=a^beta M_1(lambda s+zeta),
    M_1(theta)=e t^q int_0^infty exp(-(1+beta)v)
                                    M(theta+lambda v) dv.  (12)

M_1 is positive continuous periodic and nonconstant. To verify the last point, split its forward exponential integral at h and use the same short-interval identity (with forward rather than backward shifts); if the integral were constant, dividing by h and letting h down to zero forces M constant. At alpha=1, b_alpha=23/25 and t=15/23. Substitution x=s-v in I(s) gives

    exp(-beta s) I(s)-F_1(lambda s+zeta)->0,
    F_1(theta)=int_0^infty exp(-beta v)/M_1(theta-lambda v)dv. (13)

The integrand is uniformly bounded by an exponential and finite lower limit contributes vanishing tail. The short-interval identity used in (11) proves F_1 nonconstant. Again s_n increases with increments tending to zero, so all phases occur subsequentially. The exact cluster interval of n^(1/beta) m_n is

    [(min F_1)^(1/beta), (max F_1)^(1/beta)].

There is no single power-law leading constant despite the exact sharp exponent and the continuous monotone distance model. The obstruction is invariant Cantor geometry rather than roughness of cap multipliers.

## 8. Measurable perturbations and comparable rapid caps

For all reference distance models the oscillation/phase argument proved successive mass ratios tend to one. The truncation/time-shift comparison of [the first A110 checkpoint](variation-free-cap-agent110.md) transfers exact mass and sup ratios to G with G/H->1 essentially uniformly near K. For any epsilon choose fixed a0 so (1-epsilon)min(H,a0)<=min(G,a0)<=(1+epsilon)min(H,a0); use fixed hitting times to obtain

    (1-epsilon)E_(n+T_H)(H)<=E_n(G)<=(1+epsilon)E_(n-T_G)(H).

The same holds after P. Send n then epsilon, giving m_n(G)/m_n(H)->1 and A_n(G)/m_n(G)->1. For Part A use (6) for the shifted reference and the sandwich, enlarging U to contain all relevant support and noting |U|=O(v(a)) by (Dbl). Equivalence near K makes the integral cap difference o(a v(a)) wherever either cap is <=C a (clip both at C a if needed); D_A has uniform near-one ratios. In Part B regular phi, uniform continuation limits on fixed multiples of reference radius transfer by the sandwich and near-one ratios of r; cap ratio converges uniformly essentially there, giving (B). For rapid phi the step-band limits and negligible shells transfer likewise, giving (C). Time integrals and oscillating constants follow. These measurable extensions do not require (3).

For merely comparable rapid caps, cH<=G<=CH globally, homogeneous order comparison gives bounded mass ratios, A=O(m), subexponential decay and bounded log-mass difference from reference. Both coefficients D are slowly varying by (1), and I(s)D(exp(-s))->infinity by integrating a fixed terminal interval then letting its length grow. A bounded shift of s therefore changes I(s) by relative o(1), giving (T). Upper loss Delta_n=O(m_n v(m_n)) follows from support and A=O(m). For matching lower bound take reference radius r(m_n(H)) and fixed 0<t<1. Actual cap divided by reference mass tends uniformly essentially to zero on K_(t r); actual continuation dominates c times reference continuation. In Part A that continuation has normalized integrated average one there by (6) and V(t r)>=t V(r); in Part B it tends uniformly to e there. Hence the integrated positive-part loss is bounded below by a positive constant times m_n(H) V(r(m_n(H))). By slow variation and bounded mass ratios this is Theta(m_n D(m_n)). Consecutive ratios tend to one.

If additionally (GC-K) holds, apply growth-window proof of [the third A110 checkpoint](rough-rapid-caps-agent110.md), using unchanged local oscillation convolution and now S(E_n)<=C m_n Lambda(m_n), after fixed small truncation if needed. Since I(s_n)~n and D~v, n v(m_n)->infinity, hence n r(m_n)^q->infinity by (M). Choose k_n=ceil(sqrt(max(1,log Lambda(m_n))/r(m_n)^q)). Then k_n=o(n), k_n r(m_n)^q->0 and log Lambda/k_n->0. Upper loss and slow variation of v imply uniform mass equivalence on times n-j, j<=2k_n: as long as m_(n-j)<=2m_n, each backwards log increment <=C v(3m_n), and a first crossing would contradict k_n v(m_n)->0. Phase means equalize, relative mixing error O(rho^(k_n-L) Lambda(m_n))=o(1) for fixed L. Thus A_n/m_n->1 and the recent-window expansions and tail bound (5) remain valid. For Part A (6) follows as before, and rapid cap is negligible inside K_((1-epsilon)r) and huge outside K_((1+epsilon)r) by comparability, with relative shell size <=2epsilon. For Part B (7) and the allowed inverse zero band hold likewise. Sending epsilon->0 gives exact instantaneous coefficients. A fixed small truncation is removed by the time-shift sandwich as in the third checkpoint. Without GC-K, exact instantaneous loss remains open; the rough finite-zero obstruction prevents asserting general uniform relative convergence.

## 9. Hall interpretation and evidence boundary

Scale H by a small positive constant if necessary so int H<1; let positive baseline c0=1-int H. Then c0+H defines a positive normalized density in stationary coordinates. The increasing distribution conjugacy gives a genuine continuous deterministic graph plus diagonal problem with Hall-height excess m_n over its limiting height, by A54's finite-height capped-push theorem and uniqueness of stationary invariant density established in the nonlinear theorem. Scaling affects constants in the obvious model-amplitude way but not the new exponents or nonconstant periodic factors. All examples use continuous base maps; the main proof explicitly uses continuity in short-return separation. General compact minimum sets with nontrivial return intersections not of invariant branch form remain open.

Novelty is claimed only at author level for these exact nonlinear clipped loss laws and fractal examples; neighborhood/gap geometry, transfer estimates and lattice scaling concepts are classical. No claim to solve a new original source problem. Lean checks the stated finite identities, not the analytic transfer theorem or limiting integrals. Independent review requested.
