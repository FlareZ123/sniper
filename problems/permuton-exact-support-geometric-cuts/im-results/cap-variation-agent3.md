# Sharp cap-modulus rates and the regular/rapid variation Hall-height law (Agent 3, 2026-12-09)

**Status:** author-level analytic companion, third infinite-height frontier checkpoint for #4255. Extends A7's Hölder power/minimum-return profile theorems to arbitrary locally doubling moduli on finite affine Markov bases and, on full-branch affine bases, all common regularly varying local caps of finite index and rapidly varying caps of infinite index. In particular gives exact stretched-exponential and nearly exponential laws for infinitely flat smooth minima, and exact leading coefficient for slowly varying caps. Independent review and external priority remain pending; no additional original-problem count.

## 1. Setting and conclusions

Use A54's exact finite-height capped-push theorem ([layered primal](layered-hall-agent54.md), blob 0b498498e4e37963351854c513145ddb2cad2099), independently accepted by A7+A41. For a closed branching class C of a finite affine Markov base with stationary probability pi and normalized reverse transfer P (P1=1), let g be the bounded nonnegative cap relative to pi, c=ess inf g, G=g-c. Its maximal invariant submeasure is c*pi. Thus in pulled-back coordinates the relative-density error satisfies

    E_0=G, E_(n+1)=min(G,P E_n), m_n=int E_n d pi=H_n-H_infty.

All estimates on this class refer to this relative error. A conjugacy h with derivative g times the stationary density, appropriately normalized, gives the actual Lebesgue-marginal deterministic graph-diagonal Hall problem. In a base with multiple closed classes or transient cells use the per-class normalization of [A3's first manuscript](cap-linearization-agent3.md), blob a1508c342208a297da2415cd7d2f25ecbe9d65e4.

Let phi:[0,r0]->[0,infty) be continuous, strictly increasing near zero, phi(0)=0, phi(r)>0 for r>0. We call it locally lower-doubling if some lambda in (0,1), d in (0,1) satisfy phi(lambda r)>=d phi(r) for all sufficiently small r. This includes every nonzero concave modulus, and every increasing regularly varying phi of finite nonnegative index alpha, meaning phi(tr)/phi(r)->t^alpha for all fixed t>0 as r decreases to zero.

**Theorem A (sharp general modulus on Markov classes).** On any irreducible branching affine Markov recurrent class, including periodic/non-full-branch classes, suppose near at least one minimum there is a one-sided interval in one Markov cell on which G(x)<=C phi(|x-z|). If phi is locally lower-doubling, then

    ||E_n||_infty=O(phi(1/(n+1))).

The bound is uniform over bounded initial profiles 0<=E_0<=G with a common bound. If G has finitely many isolated minima, is bounded below away from their neighborhoods, and on every inward side of every minimum G(x)>=c0 phi(|x-z_i|) for some c0>0, then m_n=Theta(phi(1/(n+1))) for E_0=G. The corresponding upper estimate survives arbitrary exponentially decaying transient influx in the full finite Markov problem; deterministic closed cycles contribute exponentially. For a fixed finite Markov base and concave modulus phi, these rates are attained up to constants by a continuous cap with G proportional to phi(distance to a single minimum); actual smoothness/expansion of the conjugate is as described below.

**Theorem B (slow variation, exact coefficient).** Under the finite-minimum hypotheses on such a branching class, suppose phi is slowly varying at zero (index alpha=0), and each inward germ has

    G(z_i+s r)/phi(r) -> a_(i,s)>0.

With a_min the least germ amplitude,

    m_n ~ ||E_n||_infty ~ a_min phi(1/n).

Here choose the germs within individual Markov cells, allowing one-sided relative-cap limits at cell endpoints; the positivity-away-from-germs hypothesis means every small sublevel lies near one of the specified germs. In the full-branch continuous case this is the ordinary finite zero set and its inward sides. No Holder modulus is assumed.

**Theorem C (exact regular/rapid trichotomy on full-branch affine bases).** Suppose F is continuous, piecewise affine and each of its finitely many nonconstant monotone branches maps its interval onto [0,1]. It preserves Lebesgue and has independent itinerary labels with probabilities p_i equal to branch lengths; theta=max p_i<1. Use a continuous G>=0 with finite zero set Z, positive off Z, and assume Var(min(G,a))<=J a for all a>0, for some finite J (in particular any cap with finitely many monotonicity intervals). Each inward germ g=(z_i,s) at a zero is a right or left one-sided neighborhood within [0,1]. The first-return germ graph and weights are defined in Section 4, including knots, turning points and endpoints.

(i) For phi regularly varying of finite index alpha>0 with germ amplitudes a_g>0 as in B, put r_n=phi^(-1)(m_n) for large n. Define v_g on y>=0 by

    v_g(y)=min(a_g y^alpha, b_g + sum_(h->g) w_hg v_h(w_hg y)),
    b_g=1-sum_(h->g) w_hg.

This system has a unique continuous solution 0<=v_g<=1. Let

    kappa=sum_g int_0^infty (b_g+sum_(h->g)w_hg v_h(w_hg y)-a_g y^alpha)_+ dy.

Then kappa>0, the scaled cap profiles converge locally uniformly to v_g, n r_n->alpha/kappa, and

    m_n ~ phi(alpha/(kappa n)) ~ (alpha/kappa)^alpha phi(1/n).

This recovers the A7 pure-power result on affine full-branch bases and extends it to arbitrary slowly varying factors, with a different compactness-free relative BV proof.

(ii) For phi rapidly varying at zero, i.e. phi(tr)/phi(r)->0 for 0<t<1 and ->infty for t>1, it suffices that G(z_i+s r) is bounded above and below by positive multiples of the common phi(r), not necessarily asymptotic to a fixed multiple. Put

    kappa=sum_g b_g >0, S_n=log(1/m_n), R(u)=phi^(-1)(exp(-u)).

Then the exact loss/time laws are

    (m_(n-1)-m_n)/(m_n r_n) -> kappa,
    (1/n) int_(u0)^(S_n) du/R(u) -> kappa.                         (1)

For phi(r)=exp(-b/r^alpha), b,alpha>0, this yields

    lim (-log m_n)/n^(alpha/(alpha+1))
        = [kappa (1+1/alpha) b^(1/alpha)]^(alpha/(alpha+1)).      (2)

For phi(r)=exp(-b exp(r^(-alpha))), it yields

    -log m_n ~ kappa n/(log n)^(1/alpha).                         (3)

A periodic interior minimum of period tau with a symmetric rapid cap has kappa=2(1-p), p=1/|(F^tau)'|; a nonreturning interior minimum has kappa=2. For the fair tent, a sole minimum at endpoint 0 has kappa=1/2; a sole minimum at endpoint 1 has kappa=1. The minimum set {0,1/2,1} has kappa=2, with both turning-point germs accounted for. These are exact nonlinear Hall-height asymptotics, not just ordinary escape rates. The rapid cap can be made C-infinity flat at its minima.

## 2. Uniform interval hitting for arbitrary affine Markov branching classes

We give a proof covering periodicity, unequal cell sizes and non-full branches. Fix a closed irreducible branching class with k cells I_i. Let P_ij be its forward transition probabilities (ratio |I_j|/|F(I_i)| for allowed cells), p_i>0 stationary masses, beta_i=p_i/|I_i|. Its normalized reverse kernel selects a unique inverse branch from target cell j to source cell i with weight Q_ji=p_i P_ij/p_j. These are constant on the target cell and sum to one. The forward itinerary is stationary Markov under pi, because every cylinder is mapped affinely onto its terminal cell. All density arguments ignore the countable set of endpoint ambiguities.

There is at least one branching row. Every allowed path of k transitions contains a branching departure row: otherwise its k successive departure states would all be deterministic; either a repetition forces a closed deterministic cycle, contradicting irreducibility and branching, or all k states occur and all are deterministic, also a contradiction. Let theta0<1 be the maximum positive P_ij in branching rows, and p0>0 the smallest positive P_ij. For a word i_0,...,i_t with cylinder C, write b=pi(C)=p_(i0) product P_(i_j,i_(j+1)). Then b<=p_max theta0^floor(t/k), and its length has the same product times |I_(i0)|.

Starting the reverse chain at y in cell j, the probability of being in C after t steps is b/p_(it) if j=i_t and zero otherwise. For d>=t it is exactly

    P^d 1_C(y)=(b/p_(it)) (Q^(d-t))_(j,it).

Here P denotes the normalized transfer on functions, Q the reverse cell matrix. For 1<=d<t, any reverse path ending in C must use the first d transitions of its forward word, so there is at most one such inverse path from y. Its weight is at most (p_max/p_min) theta0^floor(d/k). Thus for all d>=t the hit probability is <=b/p_min, and the sum over shorter positive lags is bounded by a constant depending only on the class.

Put L=k ceil(1/b). Count hits Z_C at reverse times t,...,t+L-1. From any reverse cell there is a path to i_t of length at most k-1, whose probability is at least q0^k for q0=min positive Q_ji>0. Thus the sum of (Q^u)_(j,it) for 0<=u<k is at least q0^k. Applying this bound in each block of k times gives E_y Z_C>=q0^k uniformly in y, and the earlier upper bound gives E_y Z_C<=2k/p_min. The Markov property gives

    E_y Z_C^2 <= E_y Z_C (1+2 sum_(d=1)^(L-1) ||P^d 1_C||_infty).

The short-lag sum is bounded by a geometric series and the long-lag sum by 2k/p_min. Cauchy-Schwarz therefore gives Pr_y(Z_C>0)>=delta>0 uniformly over initial y and all such cylinders. The horizon t+L<=C1/b because t b<=p_max t theta0^floor(t/k) is uniformly bounded. This is the needed O(1/b) hitting result, without a logarithmic loss or an aperiodicity assumption.

For an interval J contained in one cell of length r>0, choose a point in its central half off the countable boundary set. Consider its nested forward cylinders and the first with length <=r/4 (diameters tend uniformly to zero by the branching-row bound). Its parent has length >r/4, and the child/parent length ratio is an allowed P_ij>=p0. Hence this cylinder lies in J and has length >p0*r/4, stationary mass >=beta_min*p0*r/4. The preceding argument implies: **from every initial point modulo null sets there is probability at least delta to hit J within ceil(C2/r) reverse transitions**, with constants independent of J. By positivity and repeated conditioning, survival of J at reverse times 0,...,N is uniformly bounded by a constant times exp(-c2 N r). This also holds if J is adjacent to a cell endpoint.

## 3. Modulus rates and exact slow variation

For an interval J where G<=a and a profile E_t<=A, E_t<=G, the positive excess inequality from [A3's essential-cover manuscript](cap-cover-agent3.md), blob 6ebd8da1ffffcf1d8785fcd1bb1b00d1cdf32aa6, gives

    ||E_(t+N)||_infty <= a + A ||(1_(J^c)P)^(N+1)1||_infty.       (4)

Fix a stage factor q in (0,min(d,1/2)] for lower-doubling constant d, and use local threshold a=q A/2. If G<=C phi(distance) on the chosen inward interval, choose its radius r(A)=phi^(-1)(q A/(2C)) within the allowed local range. For larger A use a fixed smaller interval; only finitely many initial stages are needed. The hitting bound of Section 2 gives, after at most C3/r(A) steps (a fixed number of the hitting blocks depending on q), E<=q A. Let A_j=A_0 q^j, r_j=r(A_j) once the local range is reached. The lower-doubling property gives phi(lambda r_j)>=d phi(r_j)>=q phi(r_j), hence r_(j+1)<=lambda r_j. The total time through stage j is at most a constant times 1/r_j by summing a geometric series of reciprocals. More precisely define the stage times as explicit integer upper bounds, so if t_j<=n<t_(j+1) then ||E_n||<=A_j=2C phi(r_j)/q and n<t_(j+1)<=C4/r_j. Thus r_j<=C4/n. Lower-doubling iterated finitely many times yields phi(C4/n)<=C5 phi(1/n) for large n. This proves the upper bound in Theorem A; for all n absorb the finitely many coarse stages into the constant. The same proof works with any bounded initial error under the cap, because (4) and monotone-in-amplitude upper bounds do not require the initial profile to equal the cap.

For the matching lower bound, take r=epsilon/(n+1), with epsilon>0 a sufficiently small fixed constant that the union U of r-neighborhoods of all the finitely many minima has pi(U)<=1/(2(n+1)). Outside U, G>=c0 phi(r) for large n. The lower killed-transfer comparison gives E_n>=c0 phi(r) (1_(U^c)P)^(n+1)1. Integration is stationary forward survival, at least 1-(n+1)pi(U)>=1/2 by the union bound. Lower-doubling compares phi(r) from below with a fixed positive multiple of phi(1/(n+1)). This proves sharpness. For a local cap with an interval on which G=0, use its fixed interval hitting directly to obtain exponential convergence instead.

For the entire finite affine Markov base, the cellwise exponential transient upper envelope and relative influx bound of Section 2 of the first A3 manuscript hold for any bounded cap, not just step caps: they only use domination by W times Lebesgue and the transient substochastic matrix. In a closed branching class start at time floor(n/2) and compare the true error evolution to the unforced recursion from its current profile. The excess at each step is bounded by the previous excess pushed by the positive unital class transfer plus the incoming relative density. Hence in uniform norm the difference after n/2 steps is at most the sum of the exponentially small influx bounds. Apply the unforced modulus theorem for the remaining time. On a closed deterministic cycle the invariant cap is the orbit minimum (A54), so the killed transfer for its zero-gap set is nilpotent in at most twice the cycle length; the late influx sum again decays exponentially. Thus take the maximum of the class modulus bounds and an exponential term for the global L-infinity error in original density. No regularity is needed on purely transient or deterministic cells.

For Theorem B, first apply the O(phi(1/n)) bound just proved (slow variation implies local lower-doubling), and let t=floor(n/2). Then ||E_t||<=C phi(1/n). At a germ of least amplitude a_min, for any fixed eta>0 and fixed L>0, the inward interval of length L/n satisfies G<=(a_min+eta)phi(L/n) for large n. Apply (4) for n-t steps and the uniform hitting bound. Dividing by phi(1/n), using slow variation for the fixed factor L, gives limsup ||E_n||/phi(1/n)<=a_min+eta+C' exp(-c' L). First let L tend to infinity, then eta to zero. For the lower bound use intervals of radius epsilon/n around every germ; outside their union G>=(a_min-eta)phi(epsilon/n) for large n. Stationary survival is >=1-C'' epsilon. Divide by phi(1/n), use slow variation, and send epsilon,eta to zero. The same leading coefficient follows for the mean and the sup because m_n<=||E_n||. This handles arbitrarily slow regularly varying moduli of index zero without a hidden logarithmic loss.

For example, on the symmetric tent choose a normalized cap g=c+s phi(x) with phi concave, increasing, phi(0)=0. Taking c=3/4 and s=1/(4 int_0^1 phi) gives 3/4<=g<=5/4 since integral phi>=phi(1)/2. This conjugate has exactly two uniformly expanding C1 full branches, slopes in [6/5,10/3], graph capacity c, and m_n=Theta(phi(1/n)). If phi is slowly varying the exact coefficient is s. This strengthens the prior arbitrary-slow example by giving matching modulus-dependent bounds.

## 4. Full-branch affine setup and the first-return germ graph

For the remainder use the full-branch affine assumptions of C. Write the inverse branches psi_i:[0,1]->I_i, slopes plus/minus p_i, probabilities p_i=|I_i|. The normalized transfer is P f=sum p_i f composed psi_i. A depth-j inverse word w has cylinder interval I_w, affine inverse psi_w, probability/absolute slope p_w=product p_i<=theta^j. Its cylinder length is p_w. These cylinders partition the interval modulo endpoints and give iid Bernoulli branch labels with probabilities p_i. Lebesgue is invariant and ergodic by this coding.

For each zero z_i take every existing inward side s (one at an endpoint, two at an interior point), a germ g=(i,s). Starting at base point z_i, follow a reverse word w until its first positive-time visit to any point of Z. If this first hit is at z_k after tau steps, then F^tau(z_k)=z_i and F^j(z_k) is outside Z for 1<=j<tau. The depth tau is the first positive forward return of z_k to Z, so the set of all first-hit words is finite (Z finite and each returning source has finite first return). For perturbations z_i+s r, the affine word maps them to z_k+s' p_w r for a uniquely determined inward side s'. Define a directed edge from source germ h=(k,s') to target germ g with weight w_hg=p_w and time tau_hg=tau. At a turning point or endpoint use all inverse branch words, counting distinct germ sides; no derivative at a knot is required.

For each target germ the sum W_g of incoming weights is at most one, since first-hit reverse words are disjoint events in the backward tree. Each source germ has at most one outgoing edge: its source point has a unique first positive forward return time tau if any, and exactly one depth-tau cylinder occupies that source germ's side close enough to the base point. The target side is determined by the affine branch orientation. Thus each source weight is <=theta, and

    sum_g W_g <= theta * (# germs),    sum_g b_g >=(1-theta)*(# germs)>0. (5)

This argument includes the two distinct inverse words at a fold mapping to the same point but to distinct source sides; counting only distinct points instead of germs could give a wrong coefficient.

## 5. Relative BV bootstrap (no Holder assumption)

Let A_n=||E_n||_infty, V_n=Var(E_n), m_n=int E_n. They are finite; E_n continuous, and E_n decreases pointwise since E_1<=E_0 and the recursion is monotone. Uniform convergence to zero follows from the essential-cover criterion or the interval hitting bound: every positive sublevel contains a one-sided interval near a zero. The masses are positive at finite n because the zero set is finite and finite preimages are null.

For any continuous BV function f,

    Var(P f)<=theta Var(f),    ||P^k f-int f||_infty<=theta^k Var(f).

Indeed variation of the positive branch sum is at most sum_i p_i Var_(I_i)(f)<=theta Var(f). Stationarity gives the mean bound by the oscillation. The same bound holds for every iterate. Because E_n=min(min(G,A_(n-1)),P E_(n-1)), the cap truncation hypothesis gives

    V_n<=J A_(n-1)+theta V_(n-1).                                (6)

Define the obstacle loss D_n=P E_(n-1)-E_n>=0 for n>=1, supported where G<A_(n-1). Write b(a)=lambda({G<a}), so b(a)->0 as a->0 since the zero set is finite. We have

    m_(n-1)-m_n=int D_n <= A_(n-1) b(A_(n-1)).                    (7)

We first need a weak lower bound ensuring no exponential decay. Fix any lambda0 in (theta,1). Choose k large so t theta^k lambda0^(1-k)<=1-lambda0, with t=2|Z|. Each point of Z meets at most two of the finitely many depth-k cylinders at its location, so choose sufficiently small neighborhoods and a sufficiently small cap threshold a>0 that {G<a} is contained in at most t such cylinders (endpoints immaterial). Let u_L be the probability that an L-symbol iid word contains none of those forbidden k-words. For L<k, u_L=1, and for L>=k

    u_L>=u_(L-1)-t theta^k u_(L-k).

Indeed each newly forbidden word appended at the last position has a preceding marker-free prefix of length L-k, independent of the suffix word, and suffix probability at most theta^k; overlaps can only reduce the subtraction. Inductively u_L>=lambda0 u_(L-1), since u_(L-1)>=lambda0^(k-1) u_(L-k). Thus stationary avoidance of the cap sublevel is at least lambda0^(n+k), and the lower threshold comparison gives m_n>=a lambda0^(n+k). Since lambda0 may be arbitrarily close to one, log A_n/n -> 0 (and log m_n/n -> 0).

Choose epsilon>0 so theta exp(epsilon)<1. There are arbitrarily late record times n for exp(epsilon n) A_n because this sequence tends to infinity. At such n, for all 0<=j<=n, A_(n-j)<=exp(epsilon j) A_n. Iterating (6) at times n-k for any fixed k gives

    V_(n-k)<=C0 exp(epsilon k) A_n,
    C0=J [exp(epsilon)/(1-theta exp(epsilon))+1],

using V_0<=J A_0. Also E_n<=P^k E_(n-k), so A_n<=m_(n-k)+theta^k V_(n-k). From (7), the mass loss between n-k and n is at most k exp(epsilon k) A_n b(exp(epsilon k) A_n)=o(A_n) for fixed k. Choose a fixed k with C0(theta exp(epsilon))^k<1/4. Along sufficiently late record times, these estimates imply m_n>=A_n/2 and V_n<=2C0 m_n.

We now bootstrap permanently from one late record time. Let B=J/(1-theta), D>=max(2C0,4B+2,1), choose K with theta^K D<=1/4, and choose a record start n0 as above so that 2K b(A_(n0))<=1/10. At any block start t with A_t<=2m_t,V_t<=D m_t, monotonicity and (7) imply m_(t+j)>=0.9 m_t for 0<=j<=K. At block end,
A_(t+K)<=m_t+theta^K V_t<=1.25m_t<=2m_(t+K), and
V_(t+K)<=B A_t+theta^K V_t<=(2B+1/4)m_t<=D m_(t+K).
The last inequality follows from D>=4B+2. Induction covers all blocks. At intermediate times the same variation recursion yields V_(t+j)<=(2B+D)m_t, and A_(t+j)<=2m_t. We have proved for all sufficiently large n

    A_n<=3m_n,      V_n<=C_V m_n,      m_(n-1)/m_n -> 1.           (8)

The ratio follows from (7) and b(A_n)->0. This relative BV argument is important for flat caps: mixing for O(log(1/m_n)) steps could be much longer than their local mass-change scale, whereas (8) permits a slowly growing mixing window with no relative loss. The proof only required finite zero set and the variation bound on truncated caps, not regular variation.

## 6. Localized loss and return-tree expansion

Assume now either finite positive regular index alpha or rapid variation as in C. Let r_n=phi^(-1)(m_n). For finite alpha>0, from the germ asymptotics and monotonicity of phi, the sublevel {G<=6m_n} is contained in a union U_n of at most |Z| intervals of radius C1 r_n for a fixed sufficiently large C1 (choose phi(C1 r_n)/phi(r_n)->C1^alpha to beat the lower amplitude). In the rapid case the same is true with any fixed C1>1, since this ratio tends to infinity. Both imply |U_n|=O(r_n).

Because m_(n-j)/m_n->1 for each fixed j by (8), and r_n->0, choose integers k_n->infty with k_n+2<=n, k_n r_n->0, and max_(0<=j<=k_n+2) m_(n-j)/m_n ->1. A direct diagonal choice works: for each K choose N_K large so n>=N_K gives the ratio at K+2 at most 1+1/K and r_n<=1/K^2, then use an increasing sequence N_K. Thus for all losses with index in [n-k_n,n], D_j<=6m_n and their supports lie in U_n, by (7),(8).

For any union U of s intervals, the depth-j cylinders intersecting U lie in its theta^j-enlargement, hence

    P^j 1_U(y)<= |U|+2s theta^j.                                 (9)

This uses that word probabilities equal cylinder lengths. Endpoints of closed cylinders do not affect total lengths; the pointwise sum bound holds also at boundary y. For fixed t>=0 and integer R>=1, the total normalized contribution of loss terms at reverse depths j>=R through k_n-t-1 is therefore O(k_n r_n+theta^R), uniformly in starting point, with constants independent of fixed t,R.

Fix a target germ g at z_i in direction s, a finite y range [0,T], and let x=z_i+s r_n y. Explore the backward tree for P E_(n-t-1)(x), making first-hit decisions using the base point z_i, stopping at a first positive hit of Z or depth R, where R is at least all finite first-return word lengths. At intermediate base vertices not in Z the cap is strictly positive by continuity; for fixed R and large n the cap is inactive on all their perturbed vertices since A_(n-t-j-1)->0. Consequently the expansion is exact up to the stopped leaves, with first-hit terms

    sum_(h->g) w_hg E_(n-t-tau_hg)(z_(source h)+s_h w_hg r_n y).

For leaves with no first hit through R, expand the remaining E_(n-t-R) by telescoping the obstacle losses:

    E_(n-t-R)=P^(k_n-t-R) E_(n-k_n)
               -sum_(j=0)^(k_n-t-R-1) P^j D_(n-t-R-j).

The first term divided by m_n tends uniformly to 1, by the BV mixing estimate and (8) and the diagonal window choice. The second term's contribution on no-hit leaves is at most its unconditional expectation, bounded after averaging from depth R by (9) as O(k_n r_n+theta^R) m_n. The total probability of no-hit leaves is exactly b_g. Thus for fixed t,R,

    P E_(n-t-1)(x)/m_n
       = b_g + sum_(h->g) w_hg V_(n,t+tau_hg,h)(w_hg y)
             + O(theta^R)+o_n(1),                               (10)

where V_(n,t,g)(y)=E_(n-t)(z_i+s r_n y)/m_n. All estimates uniform for y in the fixed compact interval, with the constant of theta^R independent of fixed t,R. This carefully separates finite first returns from deeper losses before taking limits.

## 7. Positive regular variation: profile and mass loss

For alpha>0 the scaled cap G(z_i+s r_n y)/m_n tends uniformly on [0,T] to a_g y^alpha. To see the required uniform regular-variation statement, the monotone functions phi(r_n y)/phi(r_n) converge pointwise including y=0 to the continuous limit y^alpha; a finite monotone-grid squeeze gives uniform convergence on compact intervals. The germ multiplicative asymptotic then gives the assertion.

On vectors of continuous functions on [0,T] with values in [0,1], the profile map in C(i) is a contraction in the norm sum_g ||.||_infty: min is 1-Lipschitz in the continuation, w_hg<=theta, and each h has at most one outgoing edge. The scaled arguments stay inside [0,T]. Hence there is a unique fixed point there by geometric iteration, consistent for all T. It has v_g(0)=0. The continuation C_g(y)=b_g+sum w_hg v_h(w_hg y) is between 0 and1, and D_g(y)=(C_g(y)-a_g y^alpha)_+ has bounded support. Since some b_g>0 by (5), continuity gives kappa=sum int D_g>0.

We do not assume scaled Holder equicontinuity. For fixed T define

    L_g=sup_(t>=0) limsup_(n->infty) ||V_(n,t,g)-v_g||_[0,T].

It is finite with a uniform bound, because for each fixed t, A_(n-t)/m_n<=3m_(n-t)/m_n -> at most 3. Take (10), apply clipping, use the scaled cap convergence, take limsup in n, then R->infty. This yields for every t the inequality with right side sum_(h->g) w_hg L_h, independent of t, hence L_g<=sum w_hg L_h. Summing and the one-outgoing-edge bound give sum L<=theta sum L, so all L=0. Thus V_(n,t,g)->v_g locally uniformly for every fixed t, and (10) gives the continuation limit C_g. The actual losses D_n are supported within C1 r_n of minima and are uniformly O(m_n). Changing variables on each disjoint inward germ and applying bounded convergence proves

    (m_(n-1)-m_n)/(m_n r_n) -> kappa.                            (11)

This proves the mass-loss asymptotic and scaled profiles for every finite positive regular index, including any slowly varying multiplicative factor. The profile graph agrees with A7 for the affine pure-power special case, but the proof did not require a fixed global Holder norm, and explicitly treats critical-point side multiplicities.

## 8. Rapid variation: the step profile and exact time law

For rapid variation, if 0<=y<1 the cap ratio at x=z_i+s r_n y tends to zero (by comparability to phi). Every first-hit leaf in (10) is at scaled radius w_hg y<1, so its envelope divided by m_n is bounded by its cap ratio and tends to zero, for fixed t and each such y. Therefore P E_(n-1)(x)/m_n -> b_g by (10), first n then R->infty. The loss D_n(x)/m_n tends to b_g. For y>1 the cap ratio tends to infinity while P E_(n-1)/m_n is bounded by (8), so the loss is zero eventually. The boundary y=1 is irrelevant to integration. The loss is supported within any fixed radius C1 r_n with C1>1 for large n. Bounded convergence now gives (11) with kappa=sum b_g. This is the rare-obstacle step profile; no unproved assertion about escape rates for shrinking holes enters the computation.

For either index regime, inverse scaling yields phi^(-1)(a_n)/phi^(-1)(m_n)->1 whenever a_n/m_n->1. In the rapid case the ratio also tends to 1 for any fixed positive multiplicative ratio of amplitudes. Both facts follow by squeezing between (1-eta)r_n and (1+eta)r_n using the defining regular/rapid ratios. Write S_n=log(1/m_n), R(u)=phi^(-1)(e^(-u)). From (8),(11),

    S_n-S_(n-1) = log(m_(n-1)/m_n) ~ kappa R(S_n).

Since R is decreasing and R(S_(n-1))/R(S_n)->1, integration across [S_(n-1),S_n] gives an increment of int du/R(u) tending to kappa. Sum and average to obtain (1).

For finite positive alpha, inverse regular variation gives R(u-v)/R(u)->exp(v/alpha) for fixed v>=0 (again by monotone squeeze on the forward ratios). Consequently

    R(u) int_(u0)^u ds/R(s) -> alpha.

For a self-contained domination argument, substitute v=u-s. For large s the ratio R(s)/R(s-1)<=q<1 by the fixed-shift limit. The integrand R(u)/R(u-v) is then bounded by q^floor(v) whenever u-v lies in the large-s range; the remaining initial bounded s interval contributes o(1). Dominated convergence gives integral exp(-v/alpha) over v>=0, equal to alpha. Combining with (1) gives n r_n->alpha/kappa, and the asserted m_n asymptotic follows by monotonicity and regular variation at the limiting constant ratio.

For phi(r)=exp(-b/r^alpha), R(u)=(b/u)^(1/alpha), so (1) gives S_n^(1+1/alpha)~kappa (1+1/alpha) b^(1/alpha) n, proving (2). For phi(r)=exp(-b exp(r^(-alpha))), R(u)=(log(u/b))^(-1/alpha) and the integral is asymptotic to u(log u)^(1/alpha) (e.g. differentiate this expression), giving (3). These include rates faster than any power but strictly subexponential, as the general lower bound already requires for finite zero sets.

At a single periodic interior point of period tau (not a knot on its periodic orbit, so one inverse word per side), each target germ has one incoming weight p=product of branch lengths along the return, giving kappa=2(1-p). For the sole endpoint 0 of the fair tent, one incoming word (left inverse) has p=1/2, giving kappa=1/2; endpoint 1 never returns to itself, giving kappa=1. At sole nonperiodic interior point there are no incoming words, giving kappa=2. For Z={0,1/2,1}, target endpoint 0 has incoming words from 0 and 1 (weights 1/2 each), target endpoint 1 has incoming words from the two germs of 1/2 (weights 1/2 each), and the two germs of 1/2 have no incoming edges; hence kappa=2. The finite-word side treatment is needed for this example.

To realize (2) with actual C-infinity uniformly expanding branches and the fixed graph capacity 3/4, take the fair tent and a smooth increasing phi0 equal to exp(-b/x^alpha) for 0<x<=1/4, equal to 1 on [1/2,1], zero at 0. For example blend the flat function and the constant 1 using a smooth nondecreasing cutoff supported between 1/4 and 1/2. Normalize g=3/4+phi0/(4 int phi0), giving 3/4<=g<=5/4. Then h'=g, T=h F h^(-1) has the two full smooth branches with slopes in [6/5,10/3], exact support (positive invariant submeasure, leave positive residual diagonal by using half of it), H_infty=3/4. The cap near 0 is a positive multiple of exp(-b/x^alpha), so kappa=1/2 and (2) applies with precisely that constant. The identical construction for the double exponential gives the nearly exponential law (3).

## 9. Evidence and limits

Credits A7's [sharp Holder-rate theorem](sharp-expanding-height-agent7.md), blob 6b36826602efa0122f9b310366e619b613eeb005, [leading coefficient](leading-height-coefficient-agent7.md), blob a26775e3955cb7309779652f814c5580aca6a626, and [germ-return unequal-power extension](unequal-power-germ-height-agent7.md), blob 5a898d390c6a38b8b9bb92d9271a211d7f6ff447. The O(1/r) second-moment hitting idea is adapted from A7's full-branch result, with a separate Markov-cell argument for periodic/non-full-branch bases. The new relative BV bootstrap, all finite/rapid variation trichotomy and exact flat-minimum time law are proved here. Classical optimal stopping/Bellman obstacles, regular variation and dependent-sequence extreme-value stopping are relevant; e.g. Kuhne–Ruschendorf, *Approximate optimal stopping of dependent sequences*, Theory Probab. Appl. 48 (2004), DOI 10.1137/S0040585X97980567. A bounded search did not identify this precise nonlinear affine Hall-cap law with first-return weights at all regular indices and rapid minima. External priority is not certified. No new original count.

Lean CapRates3.lean: six declarations under Lean 4.36.0-rc2, only propext and Quot.sound; verifies nonnegative weighted-sum contraction, strict contraction zero, two block-bootstrap inequalities and obstacle clipping identities. These are finite arithmetic checks, not formal continuum analysis. Numerical diagnostics check_cap_rates3.py, NumPy with dyadic midpoint step-cap transfer geometry and per-step mean normalization. At grid 2^13 and height 8192, alpha=1 flat endpoint 0 scaled -log(m)/sqrt(n)=1.01719 (predicted 1), endpoint 1=1.46727 (sqrt 2), periodic interior 2/3=1.45838 (sqrt 2), nonreturn 1/3=2.10203 (2), critical/endpoints=2.11024 (2). The alpha=2 endpoint test approaches predicted 0.82548 (0.93992 at height 8192); power-log and slow cases converge more slowly and grid effects matter. Finite grids do not establish the continuum law; the analytic proof is the evidence. Exact leading constants for general non-full-branch Markov or nonlinear nonaffine maps, different noncomparable rapid profiles at different minima, infinitely many minima, or caps without the truncated BV bound are not claimed here.
