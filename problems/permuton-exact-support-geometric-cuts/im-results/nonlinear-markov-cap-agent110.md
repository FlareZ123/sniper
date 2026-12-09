# Nonlinear expanding Markov caps: exact mixed regular and rapid loss laws (Agent 110)

**Author-level analytic companion, issue #4255, 2026-12-09.** Extends A3's independently reviewed affine periodic/mixed model theorem to nonlinear piecewise C^{1+gamma} Markov branches, including periodic/non-full-branch classes and unit inverse edges. The main new device is a relative integrated oscillation seminorm, rather than total variation or a uniform cap Holder seminorm. Exact return-germ coefficients use derivatives in stationary mass coordinates. The earlier variation-free comparison transfers. A genuinely nonlinear period-two example has exact linear constant 10 and rapid sqrt(2/3) constant. Independent review and external companion novelty pending; no additional original count.

## 1. Statement

Let X be a finite union of interval cells I_i with positive lengths, disjoint interiors and total length one (split boundary points have inward coordinates). A finite Markov map T has finitely many inverse branches psi_e, each mapping its target cell diffeomorphically onto a source subinterval; these subintervals partition X modulo endpoints. Require an irreducible directed cell multigraph of period d, each branch C^{1+gamma} up to its closed target cell with nonzero derivative, 0<gamma<=1, and uniform inverse word contraction: there exist C>=1, 0<theta<1 with every length-j inverse word satisfying sup |psi_w'|<=C theta^j. One-step strict contraction is NOT required. A deterministic nonexpanding cycle is excluded.

The map has a positive invariant density beta, cellwise gamma-Holder, bounded above and away from zero (proved below). Change within each cell to its stationary mass coordinate, so Lebesgue probability on X is invariant. Retain the same notation. The reverse transfer is

    P f(x)=sum_(e ending at cell of x) w_e(x) f(psi_e x),
    w_e(x)=|psi_e'(x)|, sum_e w_e(x)=1.

Every inverse branch is 1-Lipschitz. Let eta_j=min(1,C' theta^j) bound derivatives of all length-j words.

For bounded nonnegative measurable relative cap gap G, suppose finitely many specified zero germs h (each one inward side of a point in a split cell), at least one, and G essentially bounded away from zero outside every sufficiently small union of their inward neighborhoods. At each h, in inward stationary distance r>0, let phi_h(r) be positive strictly increasing continuous tending to zero at zero. Either phi_h is regularly varying at zero of finite index alpha_h>=0, with G_h(r)/phi_h(r)->1 essentially locally; or phi_h is rapidly varying at zero, with c_h phi_h<=G_h<=C_h phi_h a.e. near zero, for fixed positive constants. Regular variation means phi_h(tr)/phi_h(r)->t^{alpha_h}; rapid means ratio tends to zero for t<1 and infinity for t>1. Define r_h(m)=phi_h^{-1}(m), R(m)=max_h r_h(m), ell_h(m)=r_h(m)/R(m). Let

    E_0=G, E_(n+1)=min(G,P E_n), A_n=||E_n||_infinity, m_n=int E_n,
    L_n=P E_(n-1)-E_n=(P E_(n-1)-G)_+, Delta_n=int L_n=m_(n-1)-m_n.

All norms/equalities for measurable functions are essential or modulo null sets. For 0<a<=a_0 (fixed <= smallest cell length), put

    O_a(f)(x)=ess osc of f on [x-a,x+a] intersect the cell of x,
    S(f)=sup_(0<a<=a_0) a^(-gamma) int_X O_a(f)(x) dx.

The relative integrated oscillation condition is

    S(min(G,A)) <= J A for all 0<A<=||G||_infinity.             (RC)

Finite clipped cellwise BV implies (RC), since int O_a<=2a Var_cellwise. Bounded piecewise monotone model caps satisfy it, even at very flat zeros. It does not impose a global cap Holder seminorm.

The finite **first-return germ graph** follows each source zero germ forward with its inward direction. At its first positive forward hit of any zero germ h after tau steps, put an edge g->h with weight w=|psi_return'(z_h)| in stationary coordinates. Each source has at most one outgoing edge. For target h let b_h=1-sum_(g->h)w. Then b_h>=0, 0<w<=1, and every chain of j return edges has cumulative product at most eta_j. Thus the positive operator

    (B v)_h(y)=sum_(g->h) w v_g(w y), y>=0

has ||B^j||<=eta_j in the sum of germ sup norms. For a width vector ell in [0,1]^s with max ell=1, define Gamma_h:

- If no rapid model and alpha=max_h alpha_h>0: Gamma_h(y)=(y/ell_h)^alpha when ell_h>0, +infinity when ell_h=0 and y>0.
- If any rapid model: Gamma_h(y)=0 for y<ell_h and +infinity for y>ell_h.

Values at zero or step endpoints are immaterial. The unique bounded fixed profile v in [0,1] satisfies

    v_h=min(Gamma_h,C_h), C_h=b_h+(Bv)_h,
    K(ell)=sum_h int_0^1 (C_h(y)-Gamma_h(y))_+ dy,
    D(m)=R(m) K(ell(m)).

K>0 is continuous on the compact width simplex; in the rapid case explicitly

    K_inf(ell)=sum_g (ell_g-max_(j>=1) W_j ell_(g_j))_+,         (1)

where g_j follows the unique forward return chain from g, W_j is its cumulative product, and max of an empty set is zero. Only the first visit to each reachable germ is needed; paths through zero widths are retained.

**Theorem.** Under (RC), A_n/m_n->1, S(E_n)=O(m_n), and m_(n-1)/m_n->1. If all models are slowly varying, even WITHOUT (RC),

    A_n ~ m_n ~ min_h phi_h(1/n).                              (2)

If alpha>0 is the maximal finite index and there is no rapid model, under (RC),

    Delta_n/m_n ~ D(m_n), n D(m_n)->alpha,                     (3)

and m_n is regularly varying at infinity of index -alpha. If any model is rapid, under (RC),

    Delta_n/m_n ~ D(m_n), int^(log(1/m_n)) ds/D(exp(-s)) ~ n.   (4)

In (3) or (4), along every subsequence with ell(m_n)->ell, scaled profiles E_(n-t)(z_h+inward R(m_n)y)/m_n converge in L1 on bounded y-intervals, for each fixed t>=0, to v_h; scaled continuations P E_(n-t-1) converge to C_h. In fact essential relaxed local limits agree away from the countable set of scaled obstacle discontinuities and their return-chain preimages. Width ratios need not converge on the full sequence.

WITHOUT (RC), all exact time laws (2)-(4) still hold (the integral law, not necessarily its one-step counterpart, for merely comparable rapid caps); exact local profile/instantaneous loss laws hold whenever every local model has G/phi->1, including rapid equivalence. With rapid comparability only, Delta_n=Theta(m_n D(m_n)), A_n=O(m_n), consecutive masses asymptotically equal, normalized profiles converge weak-* in L-infinity to 1, and log m_n differs by O(1) from the piecewise monotone reference. Exact instantaneous coefficient in this last case remains open here. The exact mean/time laws are also stable under nonnegative exponentially bounded transient influx; no forced instantaneous claim.

For a continuous deterministic map and positive baseline relative cap c+G, A54's exact finite-height capped-push identity and uniqueness of bounded invariant density identify m_n as graph-diagonal Hall-height excess above c, after normalization. A positive bounded density cap gives an increasing bi-Lipschitz distribution-coordinate conjugacy to Lebesgue. Use continuous T for actual compact graph support; analytic recursion itself allows split-cell piecewise continuous maps. No novelty is claimed for ordinary transfer mixing, bounded distortion or classical rare-event clusters; the new assertion is exact nonlinear clipped obstacle loss/time laws for mixed widths on periodic nonlinear Markov classes.

## 2. Stationarity, distortion and cylinders

First in original coordinates, a length-j inverse word's derivative modulus is the product of one-step derivative moduli evaluated on nested inverse images. Each one-step logarithm is gamma-Holder with a common constant, since derivatives extend continuously and are bounded away from zero. Summing its differences along a word, using geometric inverse contraction for suffixes, gives a uniform log-Holder bound on the word derivative, independent of j. In particular its values on its terminal cell are comparable uniformly to cylinder length divided by terminal cell length.

For the unnormalized Lebesgue transfer L, L^j 1 on a terminal cell is the sum of derivative moduli over the j-word cylinders ending there. Their disjoint lengths sum to at most one, so L^j 1 is uniformly bounded and cellwise gamma-Holder by the preceding distortion bound. Cesaro averages of L^j1 have a uniformly convergent subsequence on all split closed cells (Arzela-Ascoli), with nonnegative integral-one limit beta satisfying L beta=beta by telescoping. On each cell all values of the averages are comparable by a uniform factor (include the j=0 constant); hence beta on a cell is either identically zero or bounded away from zero. Some cell is positive by normalization, and invariance propagates positivity along every directed edge. Irreducibility gives strict positive lower bound on every cell. The limit inherits the Holder bound.

Integrating beta on each cell transforms to stationary mass coordinates, with inverse word weights the absolute derivatives there. This conjugacy and its inverse are C^{1+gamma} cellwise, with derivatives bounded above and away from zero. Uniform word contraction persists with a changed constant. The sum of one-step weights is one on each split closed target cell, so each branch is 1-Lipschitz. The same log-Holder proof yields uniform B>=1 such that, for word w ending at target I_i, cylinder J_w=psi_w(I_i),

    B^(-1)|J_w|/|I_i| <= w_w(x) <= B |J_w|/|I_i|,
    |log w_w(x)-log w_w(y)| <= B |x-y|^gamma.                 (5)

Depth-j cylinders partition X modulo endpoints and have diameter <=eta_j. For union U of s cellwise intervals,

    P^j 1_U <= C (|U|+2s eta_j),                              (6)

since cylinders whose inverse images can meet U lie in its eta_j-enlargement, with disjoint lengths, and (5) bounds their weights by C times their lengths.

An extra distortion bound concerns local oscillations. For any interval J within a target cell containing x, let J_k=psi_(first k inverse steps) J, x_k=psi_(first k steps) x. Then diam J_k<=eta_k diam J. The product of suprema of individual branch weights on J_k for a length-j word is at most

    w_w(x) exp(C (diam J)^gamma sum_(k<j) eta_k^gamma)
       <= C' w_w(x).                                         (7)

This controls the product of local suprema, not merely the supremum of a product. The uniform sum is finite even with unit inverse edges.

## 3. Integrated oscillation and relative phase mixing

S is subadditive and unchanged by adding a constant on any whole cell. For bounded BV f, int O_a(f)<=2a V(f) by integrating its variation measure over neighborhoods, so S<=2 a_0^{1-gamma} V. Also

    ||f||_infinity <= C (||f||_1+S(f)).                       (8)

Indeed choose a density point y of a set where |f| is within epsilon of a cell's essential supremum. For x within a_0/2 of y in that cell, its a_0-neighborhood contains a positive-measure high-value set, so |f(x)|+O_(a_0)(f)(x) bounds the supremum minus epsilon for a.e. such x. Integrate over an interval of length >=a_0/2 and let epsilon->0, then maximize over cells.

Expand linear P^j f over words. On a target neighborhood J=[x-a,x+a] intersect the target cell, the oscillation of a weighted pullback is bounded by

    (sup_J w_w) osc_(psi_w J) f
      + osc_J(w_w) ess sup_(psi_w J)|f|.

By (5) the first weight is <=C w_w(x), and the second <=C a^gamma w_w(x). The inverse neighborhood is within radius eta_j a of psi_w x. For the last supremum use |f(psi_w x)|+O_(eta_j a)(f)(psi_w x) a.e. Sum, integrate and change variables y=psi_w x using w_w(x) dx=dy and the disjoint cylinder partition. Divide by a^gamma and take the supremum:

    S(P^j f) <= C eta_j^gamma S(f)+C ||f||_1.                 (9)

Constants absorb a_0^gamma. No one-step contraction is assumed.

For nonlinear clipping, use E_(n+1)=min(min(G,A_n),P E_n). Local oscillation of min is bounded by the sum of the two oscillations. Apply the same one-step weighted-pullback inequality, then iterate the LOCAL inequalities through inverse neighborhoods before integrating. The result under (RC) is

    S(E_n) <= C eta_L^gamma S(E_(n-L))
             + C sum_(j=0)^(L-1) eta_j^gamma A_(n-j-1),       (10)

for 1<=L<=n. Full charging argument: a term from the cap truncated at time n-j-1 is evaluated on J_j and multiplied by the product of j local weight suprema. By (7) the product is <=C w_w(x); its cap oscillation is <=O_(eta_j a)(min(G,A_(n-j-1)))(x_j). Summation and change of variables at depth j give <=C (eta_j a)^gamma J A_(n-j-1). The weight-difference term there is <=A_(n-j-1) sum_e osc_(J_j)w_e <= C A_(n-j-1)(eta_j a)^gamma, since oscillations are bounded by individual center weights times C (diam J_j)^gamma and weights sum to one. The accumulated preceding weight suprema again sum after integration to at most C. The remaining term at depth L is charged exactly as the cap term but with f=E_(n-L). This yields (10) with constant independent of n,L, a geometrically weighted convolution of historical amplitudes even for nonlinear weights.

For completeness derive exponential mixing in S to essential supremum on each cyclic phase, without an unproved spectral gap. Let X_a be phase cells, T sends X_a to X_(a+1), each phase mass 1/d by stationarity; define M_a(f)=d int_(X_a) f. There exist C>0, rho<1 such that

    ||P^j f - [x in X_a -> M_(a-j)(f)]||_infinity
          <= C rho^j (S(f)+||f||_1).                           (11)

Proof: on one phase take cone f>=0, S(f)<=K M where M is its normalized phase mean and K large fixed. Partition into depth-L cylinders for a fixed sufficiently large multiple L of d, maximum diameter eta_L<=a_0 with K eta_L^gamma<1/(4d). If every cylinder has ess inf <M/2, integrating f<=M/2+osc_cylinder f yields int f<=M/(2d)+eta_L^gamma S(f)<M/d, contradiction. Thus one cylinder has ess inf >=M/2. For x in its terminal cell P^L f(x)>=M/2 times its positive word weight. The finite irreducible graph has primitive d-step restrictions to each phase, so a sufficiently long fixed further multiple of d connects that terminal cell to every cell of the phase. All one-step weights have a common positive lower bound. Consequently for a sufficiently large fixed block N multiple of d, P^N f>=delta M on the phase, uniformly over cone inputs, for 0<delta<=1/2. Choose N large enough also that C eta_N^gamma<=1/4 in (9). With K>=4C from (9), S(P^N f)<=K M/2. Subtract the constant delta M on the phase; residual is nonnegative, mean (1-delta)M, seminorm at most K times its new mean, so remains in the cone. Iterate, and use (8) to bound residual sup by O((1-delta)^k M). For arbitrary bounded f of finite S, shift each phase component by a constant >=||f||_infinity+S(f)/K to make it nonnegative with the cone ratio; (8) controls shifted mean by O(S(f)+||f||_1). Subtracting back constants gives (11) on multiples of N, and remaining steps are sup-norm nonexpansive and shift phases exactly. Restriction to a phase is legitimate because S has no cross-cell jumps. This also proves uniqueness of bounded P-invariant densities: approximate in L1 by cellwise BV functions, use (11) along multiples of d and L1 contraction to see any invariant density equals its phase means, then use invariance to equate them.

## 4. Hitting bound, subexponential mass, relative oscillation bootstrap

Uniform O(1/r) reverse interval hitting on this nonlinear periodic base: for cylinder J_w of depth t and mass b ending at cell I_i, P^t 1_(J_w)=w_w 1_(I_i), bounded above and below on I_i by constant multiples of b. For lag j>=t, sup P^j1_(J_w)<=C b. For 0<j<t, from a given x there is at most one inverse path of length j reaching the cylinder because its itinerary fixes that prefix; its weight <=eta_j. Every starting cell can reach I_i in the reversed finite graph within a fixed number k of steps; bounded-length admissible paths have uniformly positive probability by the minimum branch weight. Thus over every block of k+1 successive reverse times the sum of probabilities of being in I_i is uniformly bounded below (condition at block start). Let Z count visits to J_w at reverse times t through t+ceil(C_0/b). Its expectation is bounded below by a positive constant. Its second moment is at most its expectation times 1+2 sum_(j<=ceil(C_0/b)) sup P^j1_(J_w), uniformly bounded as a multiple of expectation by geometric short lags and O(b) long lags. Cauchy-Schwarz gives positive visit probability uniformly over x and cylinders. Since b<=C theta^t gives t=O(1+log(1/b)), the horizon t+C_0/b=O(1/b). Nested cylinders shrink geometrically and their children have relative lengths bounded below: a child is the inverse image of a fixed one-step source subinterval under the parent word, and (5) bounds its relative length by a constant times that subinterval's relative cell length. Descend around midpoint of any interval of length r until a cylinder first lies within length r/2 (choose either inward itinerary at a boundary). It lies in the interval and has length >=c r. Thus every cellwise interval of length r is hit with uniformly positive probability within C/r reverse steps. Repeated conditioning gives survival <=C exp(-c N r) through N steps.

If G<=a on J, (E_(n+1)-a)_+ <=1_(J^c) P(E_n-a)_+, so interval hitting implies uniform A_n->0. For a lower bound, a(1_(G>=a)P)^n 1_(G>=a) is a subsolution by positivity/unitality. Its integral is a times stationary avoidance probability for n+1 forward times. Union bound gives m_n>0 for finite n, because sublevel measure tends to zero.

Stronger: for every lambda<1 sufficiently close to one, m_n>=c_lambda lambda^n. Fix depth L; each zero germ has a sufficiently small inward neighborhood in a single depth-L cylinder, so a sufficiently small sublevel lies in at most s such cylinders. Conditioned on any earlier admissible cylinder itinerary, terminal point has density proportional to its inverse derivative on terminal cell, comparable to uniform by (5); conditional probability of a prescribed subsequent L-edge cylinder word <=C eta_L. The same holds for mixtures over earlier itineraries. Let u_j be probability of no forbidden L-edge block within first j forward edges (each edge specifies its source/target, including parallel edges). For j<L, u_j=1; newly forbidden suffix events give

    u_j >= u_(j-1)-C s eta_L u_(j-L) for j>=L,

since prefix of j-L edges must avoid and conditional probability of the last forbidden suffix is <=C eta_L (empty prefix also satisfies stationary bound). Choose L so C s eta_L<=(1-lambda)lambda^(L-1). Induction gives u_j>=lambda u_(j-1), hence u_j>=lambda^j. Avoid through first n+L edges to avoid those cylinders at n+1 time points; killed subsolution gives m_n>=a lambda^(n+L). Since lambda approaches one, log m_n=o(n), also log A_n=o(n).

Relative oscillation under (RC): monotonicity gives E_(n+1)<=E_n and

    0<=Delta_(n+1)<=A_n |{G<A_n}|=o(A_n).                    (12)

With M_(n,a)=d int_(X_a) E_n, phase recursion M_(n+1,a)=M_(n,a-1)-d int_(X_a)L_(n+1) and M_(n+1,a)<=M_(n,a) give, summing oriented phase paths, phase spread <=d Delta_(n+1). This is equalization from clipping monotonicity, not aperiodicity.

Choose epsilon>0 with theta^gamma exp(epsilon)<1 and rho exp(epsilon)<1. There are arbitrarily late record times n of exp(epsilon n) A_n because log A_n=o(n). At such n, A_(n-j)<=exp(epsilon j) A_n for all j<=n. Convolution (10) gives S(E_n)<=C_1 A_n; at n-L for fixed L, S(E_(n-L))<=C_2 exp(epsilon L) A_n. For fixed L, (12) gives m_(n-L)-m_n=o(A_n), since earlier amplitudes are bounded multiples of A_n and tend to zero; phase spread there is likewise o(A_n). From E_n<=P^L E_(n-L) and (11),

    A_n<=m_n+o(A_n)+C_3 (rho exp(epsilon))^L A_n.

Fix large L to make last coefficient <1/4. Hence A_n<=2m_n and S(E_n)<=2 C_1 m_n at sufficiently late records. Propagate: take K>=2C_1 and 2C sum_j eta_j^gamma<=K/2, with C from (10). Choose fixed block N large enough for C eta_N^gamma<=1/4 and mixing error under S<=K m to be <=m/5. Start at a sufficiently late record. At a block start A<=2m, S<=K m, the next N losses total at most 2N m |{G<A}|, so end mass m'>=.9m and starting phase spread <=.05m (A decreases). Mixing and monotonicity give A'<=1.25m<=2m'; (10) gives S'<=K m/4+K m/2<=K m'. Induct. At intermediate times the same loss bound and shorter (10) give A_n=O(m_n), S(E_n)=O(m_n). Then (12) gives consecutive mass ratios->1 and relative phase spread->0. Finally E_n<=P^L E_(n-L) for any fixed L, so (11) and relative bounds give limsup A_n/m_n<=1+C rho^L. Let L->infinity.

All index zero, no (RC): put phi_*=min_h phi_h, slowly varying. At a=(1-epsilon)phi_*(delta/n) the sublevel lies in s intervals of inward radius delta/n for large n, so killed union-bound lower gives m_n>=a(1-(n+1)s delta/n). Upper: first A_n=O(phi_*(1/n)) by geometric amplitude stages. At level A choose minimizing germ and radius phi_*(r)=q A, fixed small q; G<=2q A on its interval, and hitting reduces amplitude by half within C/r steps. Halving levels have radii eventually decreasing at least geometrically (phi_*(r/2)/phi_*(r)->1). Total stage times sum to O(1/r_last); between stages A_n<=C phi_*(C'/n)=O(phi_*(1/n)). At floor(n/2) choose interval of radius L/n at minimizing germ of phi_*(L/n); there G<=(1+epsilon)phi_*(L/n). Hit during remaining n/2 steps. Positive-excess inequality gives A_n<=(1+epsilon)phi_*(L/n)+C phi_*(1/n) exp(-c L/2). Divide by phi_*(1/n), send n->infinity, L->infinity, epsilon->0; lower bound with delta->0. This proves (2).

## 5. Exact return profile on nonlinear branches

Suppose some model has positive finite index or is rapid; first assume (RC). Monotone squeezing of variation ratios gives inverse r_h of index 1/alpha_h for finite positive index, slowly varying inverse for rapid, and inverse decaying faster than every power of m for zero index. Widths at maximal positive index dominate smaller finite indices; rapid widths dominate every finite index. Thus R has index 1/alpha for maximal positive finite alpha and index zero when any rapid. A finite maximum of common-index functions has that index by uniform comparison of the finitely many ratios. For each fixed C>0, {G<Cm} lies in s inward intervals of lengths O(R(m)), since inverse widths at a constant multiple of m are O(R(m)); use faster-power domination for index zero. Rapid comparability suffices. Along ell(m)->ell, scaled cap G_h(R(m)y)/m tends to Gamma_h(y), locally essentially uniformly off zero and rapid step endpoints, by monotone squeeze of argument ratios and model hypotheses. A vanishing-width germ tends to +infinity away from zero.

Choose k_n->infinity slowly enough that 2k_n<=n, k_n R(m_n)->0, and m_(n-j)/m_n->1 uniformly for j<=2k_n, possible by diagonal selection from consecutive ratios. Recent E_(n-j) are O(m_n) in sup and S; losses O(m_n) supported in a common union U_n of at most s intervals of total length O(R(m_n)). By (6), the long-depth portion of their normalized backward loss convolution is uniformly bounded by

    C sum_(j=L)^(k_n) (R(m_n)+eta_j)
       = O(k_n R(m_n)+theta^L).                               (13)

Fix target zero germ h, offset t>=0 and finite depth L at least every finite first-return time. Consider x=z_h+inward R(m_n)y with bounded inward y. Explore inverse tree from the BASE germ, stopping at first positive-depth zero germ or depth L. Every first-hit word is exactly inverse of a source germ's unique first forward return; these events are disjoint, hence incoming weights sum <=1. Their probabilities at perturbed x tend uniformly to derivative weights w. Their inward scaled arguments

    chi_(g->h,n)(y)=inward distance of psi_return(x) from z_g / R(m_n)

converge uniformly to w y on bounded intervals by the one-sided C^1 extension; they are diffeomorphisms and preserve null sets. Nonzero intermediate base germs have G essentially bounded away from zero on their perturbation neighborhoods, so no clipping occurs there for large n. Thus expansion of P E_(n-t-1)(x) to depth L is exact a.e., with first-hit terms sum_(g->h) w_return(x) E_(n-t-tau)(psi_return(x)), plus no-hit expectation of E_(n-t-L). Expand the latter by telescoping losses to depth k_n:

    E_(n-t-L)=P^(k_n-L) E_(n-t-k_n)
                  -sum_(j=0)^(k_n-L-1) P^j L_(n-t-L-j).

By relative (11), phase equalization and recent mass ratios, first term divided by m_n is uniformly 1+o(1), even for periodic class. Expected nonnegative loss sum on no-hit leaves <= unconditional tail (13), by positivity and Markov property. Write V_(n,t,h)(y)=E_(n-t)(x)/m_n, C_(n,t,h)(y)=P E_(n-t-1)(x)/m_n. For fixed L,t, bounded y,

    C_(n,t,h)(y)=b_h +sum_(g->h) w V_(n,t+tau,g)(chi_(g->h,n)(y))
                     + O(theta^L)+o_n(1),                   (14)

in essential sup of remainder, constant on theta^L independent of L,t (o_n may depend on fixed L,t).

A chain of j return edges is an inverse word of length >=j, product <=eta_j; each source has at most one successor, so B^j has sum-sup norm <=eta_j on any bounded inward interval. Qv=min(Gamma,b+Bv) maps [0,1] into itself, |Qv-Qu|<=B|v-u|. A sufficiently high power contracts strictly, giving unique bounded fixed profile and uniform convergence of iterates. Solutions on bounded intervals agree by uniqueness; unit edges allowed.

Handle nonlinear arguments in (14) WITHOUT assuming rescaled Holder or BV compactness. Along ell(m_n)->ell define upper/lower essential relaxed limits

    overline V_(t,h)(y)=lim_(delta down to 0) limsup_n ess sup_(|z-y|<delta) V_(n,t,h)(z),
    underline V_(t,h)(y)=lim_(delta down to 0) liminf_n ess inf_(|z-y|<delta) V_(n,t,h)(z).

Remove zero and all y whose argument along some finite backward return chain hits a step discontinuity of limiting Gamma: countable set per germ, complement preserved by incoming scalings. At remaining y cap scaling has the locally uniform essential limit Gamma (allow +infinity), and chi_n converge uniformly to the linear scaling and preserve null sets. Take relaxed upper limits in (14), then L->infinity and clip:

    overline V_(t,h)(y)<=min(Gamma_h(y), b_h+sum_(g->h) w overline V_(t+tau,g)(w y)),

with reversed inequality for underline V. Since A_(n-t)/m_n->1 for each fixed t, all limits lie in [0,1] uniformly over offsets. Subtract fixed profile equation. For either positive error direction take sup over t>=0 and nonexceptional y in a bounded interval; finite error vector satisfies e_h<=sum_(g->h) w e_g. Iterate and sum, then eta_j->0 forces zero errors. Thus relaxed limits coincide with v at all nonexceptional points. This proves L1 convergence on bounded inward intervals: choose common full-measure set of Lebesgue points for countably many normalized profiles, whose values lie between essential local infima/suprema; relaxed bounds give a.e. convergence and dominated convergence applies. Equation (14) gives continuation limit C likewise. This bypasses rescaled compactness, including step limits and varying arguments, for measurable (RC) caps.

All losses L_n bounded O(m_n) supported in inward intervals of length O(R(m_n)). Rescale in stationary mass coordinates. Loss is positive part of continuation minus cap; L1 profile convergence and bounded convergence of capped Gamma terms give

    Delta_n/(m_n R(m_n))->K(ell)

along each width-convergent subsequence. Integral stops at one because C_h<=1 and Gamma_h>=1 for y>1.

## 6. Positivity, explicit rapid coefficient and exact time integration

Deficit u=1-v obeys u_h=max((1-Gamma_h)_+,(Bu)_h), because b+B1=1. Loss C_h-v_h=u_h-(Bu)_h>=0. If its integral were zero then u=Bu a.e., and sum-sup contraction gives u=0 a.e. But some width is one and its obstacle below one on an interval, contradiction. Thus K>0. To check continuity in ell, iterate Q from a fixed bounded input; each finite iterate varies continuously a.e. in y under width convergence, except finitely many obstacle boundaries and scaled preimages. This follows by induction using fixed return scalings, +infinity harmless after clipping. Uniform contraction gives uniform tail independent of ell. Bounded convergence for finite iterates then uniform tail proves continuity, compact positive lower bound and finite upper bound. Every sequence has a width-convergent subsequence, hence Delta_n/m_n~D(m_n) on the full sequence.

For rapid step profiles the deficit is the first backward hit probability of the scaled holes [0,ell_h), by its equation and vanishing tail B^j. Integrated loss over each target hole equals its size minus measure charged to a previous first-hit source. For each such inverse word with cumulative weight W_j, change variables x=W_j y, cancelling probability weight W_j. A source x in its hole is then charged to its unique first future hole hit along deterministic forward return chain, if any. Union of source intervals hitting a future hole is [0,min(ell_g,max_j W_j ell_(g_j))). Subtract length from ell_g, sum over germs, obtaining (1). Products along repeated visits do not increase; first visit per germ suffices. This includes unit edges and intermediate zero widths; it does not replace nonlinear clipping by a clairvoyant path minimum in finite-index case.

Dominant inverse widths have uniform ratio limits for multipliers in compact subsets of (0,infinity) by monotone squeeze; negligible widths stay negligible. For maximal finite alpha>0, ell(c m)-ell(m)->0 and R(c m)/R(m)->c^(1/alpha); rapid ratio tends to one. Continuity and compact positivity of K make D regularly varying of index 1/alpha, or slowly varying in rapid case, with uniform bounded-multiplier ratio limits. Write s_n=log(1/m_n), I(s)=int_(s0)^s du/D(exp(-u)). Consecutive ratios->1 imply s_n-s_(n-1)~Delta_n/m_n~D(exp(-s_n)); uniform ratios on shrinking increment give I(s_n)-I(s_(n-1))->1, whence I(s_n)~n. For finite alpha, change variable v=s-u and use dominated geometric bounds on regularly varying D ratios to get D(exp(-s)) I(s)->int_0^infty exp(-v/alpha)dv=alpha. Domination follows by D(t/2)/D(t)<=q<1 at sufficiently small t, and intermediate ratio bounds from monotone R and two-sided K bounds. Thus n D(m_n)->alpha. Squeezing regular inverse via fixed multipliers gives m_(floor(c n))/m_n->c^(-alpha), even if D itself not monotone (monotone R suffices). Rapid case gives exact integral law. E.g. if dominant rapid phi_h(r)=exp(-b_h/r^kappa), then r_h(exp(-s))=(b_h/s)^(1/kappa). By homogeneous (1), D(exp(-s))~K_inf((b_h^(1/kappa))_h)s^(-1/kappa), so log-mass leading constant is

    [((kappa+1)/kappa) K_inf((b_h^(1/kappa))_h)]^(kappa/(kappa+1)).

If exponents differ, only widest widths at maximal kappa survive normalization. Oscillating width ratios retain exact D integral. This proves (3),(4).

## 7. Removing integrated oscillation

Independent of branch affinity, use the order/truncation theorem of [first A110 checkpoint](variation-free-cap-agent110.md). Let H be piecewise monotone equal to phi_h(r) on sufficiently small inward neighborhoods and positive continuous away (interpolate remaining positive endpoint values cellwise). H satisfies (RC) and c H<=G<=C H a.e. for constants c,C>0. Positive homogeneity and monotonicity give c E_n(H)<=E_n(G)<=C E_n(H). Both decay uniformly. For F_a=min(F,a), if E_T(F)<=a, then E_(n+T)(F)<=E_n(F_a)<=E_n(F), by induction from E_T(F)<=F_a and decrease below a, and cap monotonicity.

When all models asymptotically equivalent (including rapid equivalence), for any epsilon>0 take small a with (1-epsilon)H_a<=G_a<=(1+epsilon)H_a. Hence with finite shifts T_H,T_G,

    (1-epsilon) E_(n+T_H)(H)<=E_n(G)<=(1+epsilon) E_(n-T_G)(H)

for n>=T_G. Reference consecutive ratios->1. Send n->infinity then epsilon->0 to get m_n(G)/m_n(H)->1 and A_n(G)/m_n(G)->1. Same sandwich after P; shifted normalized reference profiles/continuations have the same limits by mass ratios, uniform inverse width ratios, and relaxed local limits or bounded L1 convergence under dilation by factors->1. Along each width-convergent subsequence sandwich gives same L1 limits for G. Loss support and scaled cap limits unchanged, giving exact instantaneous coefficient and time laws. All-slow direct proof already removed (RC).

For merely comparable rapid models the reference comparison gives bounded mass ratio and bounded relative supremum. Uniform slowly varying D ratios imply D(m_n(G))/D(m_n(H))->1. Two log masses differ by O(1); I(s)D(exp(-s))->infinity (integrate over any fixed terminal interval), and bounded shift in s changes I by O(1/D(exp(-s)))=o(I(s)). Hence I(log(1/m_n(G)))~n. Loss support and relative sup give Delta_n=O(m_n R(m_n)). For matching lower bound rescale at reference m_n(H), pass to width-convergent subsequences, and use rapid step cap and P E_(n-1)(G)>=c P E_(n-1)(H). On limiting holes G/m_n(H)->0; reference continuation integrated over them is K_inf(ell)>0. Fatou gives liminf Delta_n(G)/(m_n(H) R(m_n(H)))>=c K_inf(ell). Compact positivity and bounded mass ratio give matching lower order. Consecutive ratios->1. Normalized f_n=E_n/m_n bounded in L-infinity, int f_n=1, ||P f_n-f_n||_1<=2 Delta_(n+1)/m_n->0 by monotonicity. Any weak-* limit is invariant: P adjoint to stationary forward composition on L1. Uniqueness from Section 3 makes limit one; weak-* compactness/separability yields full weak-* convergence. This does not imply exact instantaneous coefficient without further regularity.

For extra nonnegative influx bounded in sup by C exp(-c n), same-cap iteration started from G dominates unforced and is dominated at time n by E_(n-t)^0+C' exp(-c t) for every 0<=t<=n. Use order and sup nonexpansiveness, starting time t from profile<=G. Take t=floor(epsilon n). Subexponential lower mass makes additive term negligible; for finite indices/all-slow use regular variation then epsilon->0, and for rapid apply increasing I to log-mass bounds, I(s_n^0)~n and negligible bounded log shifts. Exact mean/time laws survive, not forced instantaneous loss.

## 8. Explicit nonlinear periodic example

On [0,1], A=[0,1/2], B0=[1/2,3/4], B1=[3/4,1], split endpoints. Set T(x)=1-x on A. The inverse branches from A to B0 and B1 are

    psi_0(y)=3/4 - int_0^y (1/2+(1/6)cos(4 pi t)) dt,
    psi_1(y)=3/4 + int_0^y (1/2-(1/6)cos(4 pi t)) dt,
    0<=y<=1/2.

Ranges exactly B0 and B1 define T there by inversion. At x=1/2 both adjacent values are 1/2, at 3/4 both are zero. T continuous, piecewise smooth, genuinely nonlinear in stationary coordinates, preserves Lebesgue since inverse weights into A sum to one and those into B0/B1 are one. Every two inverse steps contract by <=2/3 (one step can have weight one). Cell graph period two. Sole zero at 1/2 with two inward germs. Left germ returns right in one forward step with inverse weight one; right returns left with weight p=2/3. Other endpoint preimages have positive cap.

Equal linear phi(r)=r on both sides: v_right=v_left (unit incoming row clipped by identical obstacle), v_left(y)=min(y,1-p+p v_left(p y)). Let q=1-p, t=q/(1-p^2)=1/(1+p)=3/5. On [0,t] the solution is v_left=y by invariant-interval uniqueness; outside, v_left<=y forces the left loss to vanish. Right loss zero everywhere. Hence K=q t/2=1/10 and n m_n->10. The corresponding affine period-two example p=1/2 has constant 6, so merely substituting a linear map with same cells and lengths gives wrong leading constant.

Identical rapid phi(r)=exp(-1/r): left source's unit edge covers full width, right source's largest future overlap p times its width. K_inf=1-p=1/3 and D(exp(-s))=(1/3)/s. Equation (4) gives log(1/m_n)/sqrt(n)->sqrt(2/3). More generally phi(r)=exp(-b/r^kappa) gives constant [((kappa+1)/kappa)(1-p)b^(1/kappa)]^(kappa/(kappa+1)). These models can be used globally in distance to 1/2; positive baseline and normalization give genuine continuous graph-diagonal Hall problems via increasing distribution conjugacy. Measurable perturbations asymptotic to the models have same exact constants without (RC).

## 9. Evidence and prior work

[Lean finite certificates](../sims/NonlinearCap110.lean), local Lean 4.36.0-rc2 b35cb10: 13 named checks PASS, standard axioms only (propext, Quot.sound, Classical.choice), covering weighted interval oscillation, cone residual/bootstrap, suffix charge, rational p/threshold/loss constants and overlaps. Continuum argument analytic, not machine-verified. [Reproducible C++ diagnostic](../sims/check_nonlinear_cap110.cpp), grid N=65536, 16384 iterates, piecewise linear interpolation within split cells: linear n*m_n=9.790950864 and last-step loss/(m D)=1.005040332; rapid log(1/m_n)/sqrt(n)=0.8466757904 and last-step loss/(m D)=1.051621764. Convergent-direction diagnostics, NOT rigorous bounds or proof (quadrature not exact invariant grid). A7's [sharp nonlinear power-rate theorem](sharp-expanding-height-agent7.md), [leading coefficient](leading-height-coefficient-agent7.md), and [unequal-power germ theorem](unequal-power-germ-height-agent7.md) established nonlinear full-branch Holder/power cases. A3's [mixed periodic Markov proof](cap-markov-mixed-agent3.md) established exact regular/rapid theory for affine recurrent classes, including non-full branches and unit edges. Present extension combines genuinely nonlinear stationary kernel, periodicity, general regularly or rapidly varying mixed widths, and relative integrated oscillation without fixed global cap Holder seminorm. Essential relaxed limits explicitly handle nonlinear perturbation of return arguments without rescaled Holder compactness. Prior variation-free comparison applies to wider class. Classical transfer regularity/mixing and rare-event overlap arguments credited, not claimed novel. This is not a second answer to the already verified qualitative original problem; independent review and external companion priority pending.
