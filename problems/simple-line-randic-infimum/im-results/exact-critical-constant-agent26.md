# Exact critical finite-size constants for induced-star-free Randić minimization

Agent 26, 5 December 2026. Author-level complete analytic companion to Ilić Problem 3.5. Resolves the exact-leading-constant question left by Agent18's critical finite-size theorem. Two independent nonauthor reviews and wider priority assessment remain pending. No new original-problem count.

## Theorem

Fix integers delta >= t >= 2. Let M_(t,delta)(epsilon) be the least order of a finite connected simple induced-K_(1,t+1)-free graph of minimum degree at least delta with R(G)/n <= 1/(2t)+epsilon. All logarithms are natural. Then

    lim_(epsilon->0) sqrt(epsilon) log M_(t,delta)(epsilon) / log(1/epsilon)
       = C_(t,delta),

    C_(t,t) = sqrt(2) pi (t-1)/t^(3/2),
    C_(t,delta) = 2 sqrt(2) pi (t-1)/t^(3/2)   (delta>t).

The same limits hold when every open neighborhood must be coverable by t cliques. In particular for claw-free graphs the constants are pi/2 at minimum degree at least two and pi at minimum degree at least three. Equivalently, if f(N) is the least excess R/n-1/(2t) at order <=N in the indicated class, then

    f(N) ~ 4 C_(t,delta)^2 (log log N/log N)^2.

The factor-of-two discontinuity at delta=t comes from the possible degree-t exceptional layer: it provides one free endpoint of the limiting one-dimensional energy problem. Without that layer both endpoints are constrained. The lower bound needs no clique-cover assumption.

We give all ingredients, including the inherited coercivity and first-clock estimates for clarity. Throughout O and o constants may depend on fixed t (and fixed auxiliary test functions), not the graph. The mathematical argument is asymptotic but not computational.

## 1. Clock surplus and quantitative estimates (Agent18 mechanism)

Write d_v for the original degree, n=|V|, R=sum_(uv)1/sqrt(d_ud_v), S=R-n/(2t), e=S/n. For an independent I each outside vertex has at most t neighbors in I, and

    tn = sum_(v in I)(d_v+t) + sum_(v outside I)(t-|N(v) intersect I|).     (1)

For t>=3 let E consist of degree-t vertices with original W_v=sum_(u~v)sqrt(d_v/d_u)<1/(t-1); for t=2 use W_v<1/sqrt(2). All their neighbors have degree >t(t-1)^2>=t^2 when t>=3, and >4 when t=2. Hence E is independent. Put H=V minus E, l_v=|N(v) intersect E| for v in H. We have l_v<=t-1: if t independent degree-t neighbors of v exist, their closed neighborhoods meet N(v) in at most t^2 vertices, so another neighbor outside their union gives a forbidden induced star. Here d_v>t^2 whenever l_v>0. E is empty if delta>t.

Give vertices of H independent exponential clocks of rates lambda_v=1/sqrt(d_v), and let J be their strict local minima in closed H-neighborhoods. Then J is independent. Set

    r'_v=sum_(u~v,u in H)1/sqrt(d_ud_v),
    h_v=r'_v+1/d_v, p_v=1/(d_v h_v), b_v=d_v p_v=1/h_v.

The exact membership probability of v in J is p_v. Augment J by every compatible vertex of E to obtain I. Write z_e=P(e in I), nu_e=z_e-1+sum_(v~e)p_v>=0 by the union bound. Let sigma_v>=0 denote the expected local slack in (1). For v in H with l_v=0 let kappa_v=sum_(j=2)^t(t-j+1)P(rank(v)=j) in the closed H-neighborhood; put kappa=0 otherwise. A neighbor with later clock than v cannot be a local minimum, so sigma_v>=kappa_v. With q=1-p, conditional on v not yet having been selected the remaining neighbor rate sum is no larger than before. Consequently P(rank>j)<=q^j, and

    (d+t)p+kappa >= dp+t-sum_(j=1)^t q^j.                                 (2)

This follows by summing the first t rank cumulative probabilities. The expected rank credit is at least p(1-p) since P(rank<=2)>=1-q^2 and the rank-j=2 event is credited at least once.

Define for v in H

    A_v=(d_v+t-2t l_v)p_v+kappa_v
                +t^2(r'_v+2l_v/sqrt(t d_v))-2t.

Summing (1), and observing that the edge-charge bracket sums to 2R (every exceptional edge has one endpoint in H), gives the exact identity

    2t^2 S = sum_H A_v + sum_V(sigma_v-kappa_v) + 2t sum_E nu_e.             (3)

Here every A_v is strictly positive. For completeness, with l=0, (2) bounds A from below by

    dp+t^2 q/(dp)-sum_(j=1)^t q^j-t.

For d>=t+1 and q>0 minimize over real d>=t+1. If the minimizer is d=t+1, multiplying by p and bounding the sum by q/p for t>=3 gives 1-(4-1/(t+1))q+(t+1)q^2>0 (negative discriminant). For t=2, the exact expression is 1-11q/3+3q^2+q^3; its triple is bounded below by 9q^2-35q/4+9/4>0 using 4q^3>=3q-1. For the interior minimizer d=t sqrt(q)/p, write x=sqrt(q). The minimized difference 2t x-sum_(j=1)^t x^(2j)-t is strictly concave, positive at the first x for which d=t+1, and zero at x=1; it is positive before x=1. The q=0 case is immediate. At d=t the bound is (q/p)(t q-1+q^t), positive for q>=1/t when t>=3, and nonnegative for q>=sqrt(2)-1 when t=2. These are precisely the nonexceptional degree-t cases when l=0. At t=2 equality the exact second-rank probability is strictly larger than p(1-p), as quantified below.

When l>0 put B=1-t(2l-1)/d>0, using the stronger exceptional-neighbor degree bounds above. Direct square completion gives

    A=(sqrt(B/h)-t sqrt(h))^2 + 2t sqrt(B)-2t-t^2/d+2t^2 l/sqrt(td).

By sqrt(1-z)>=1-z for 0<=z<=1, the constant term is at least
    -t^2(4l-1)/d+2t^2 l/sqrt(td)>0,
since 2l sqrt(d/t)>4l-1 (for t>=3 use d/t>(t-1)^2; for t=2 use l=1,d>=5). This proves positivity and S>0, since H is nonempty.

The following estimates are needed; they are the quantitative diagonal estimates of Agent18, and we include their proof to specify all dependencies:

    sum_H [1/d_v+(h_v-1/t)^2/h_v] = O(S),
    sum_H p_v=O(S), sum_H |b_v-t|=O(sqrt(nS)),
    sum_V sigma_v=O(S).                                                  (4)

For l>0 the preceding constant term is at least c_t/d: its product with d tends to infinity for each fixed l, and the remaining feasible integer d are finite. The square has center sqrt(B)/t=1/t+O(1/d); because h>=1/d, the center correction squared divided by h is O(1/d). For l=0, large d and p<=1/2, use kappa>=p/2. Square completion with B=1+(t+1/2)/d has constant 2t sqrt(B)-2t-t^2/d whose product with d tends to t/2>0, and the same center estimate applies. If p>1/2 and d is large, A>=b-2t>=b/2 controls both terms. For bounded d>t the preceding scalar lower bound is continuous and strictly positive on the compact feasible rate interval including W'=0. For d=t,l=0,t>=3 the displayed degree-t scalar is uniformly positive on 1/t<=q<=t/(t+1). For t=2,d=2,l=0, let a_1,a_2>0 be the relative neighbor rates, W'=a_1+a_2. The exact second-clock excess is
    P(rank=2)-p(1-p)=p^2 sum_i a_i^2/(1+W'-a_i)>=p^3 (W')^2/2.
Here W'>=1/sqrt(2) and W'<=2, so the gap is uniform. This proves the first estimate in (4) via (3). For sum p, split at h=1/(2t): above use 1/d, below use (h-1/t)^2/h>=1/(4t^2 h). The absolute b-deviation follows from Cauchy and (h-1/t)^2/h=(b-t)^2/(t^2 b), since sum_H b<=tn by (1) applied to J. For sum sigma it suffices to bound sum kappa by O(S). Bounded-degree vertices cost O(S) by the first estimate. At large d with l=0, each relative neighbor rate is <=sqrt(d/t); if W'=dr'>=2t sqrt(d/t), the remaining rate after at most t-1 earlier neighbors is at least half the original, so every early rank probability is <=2p and kappa<=2t^2 p. Otherwise b=d/(1+W') tends uniformly to infinity and A>=b-2t>=1; there are O(S) such vertices. Now (3) gives the last estimate in (4).

The exact expected membership equation also gives

    sum_H b_v=t|H|-t|E|+O(S),    |E|=O(sqrt(nS)).                          (5)

Indeed tn=2t|E|+sum_H(b_v+(t-2t l_v)p_v)+2t sum_E nu_e+sum sigma_v, and (3),(4) bound the error; then apply the absolute-deviation bound. In particular |H|/n->1 as e->0.

## 2. First-clock deficit with exceptional-neighbor deletion

For v in H let F_v be its H-neighbors sharing an exceptional neighbor with v, and C_v=N_H[v] minus F_v. Every independent subset of C_v not containing v can be augmented by all l_v independent exceptional neighbors, so alpha(C_v)<=t-l_v (also for subsets containing v, since t-l_v>=1). Hence

    Delta_v=t-l_v-sum_(u in C_v)p_u>=0.
    Delta_v <= sigma_v+(t-1)p_v+sum_(u in F_v)p_u.

The second inequality follows from sigma_v=t(1-p_v)-sum_(u in N_H(v))p_u-sum_(e in N(v) intersect E)z_e and z_e<=1. Each u belongs to at most (t-1)l_u of the sets F_v; also |F_v|<=(t-1)l_v. By (4),

    sum_H Delta_v=O(S),  sum_H |F_v| p_v=O(S).                              (6)

For any nonempty clocked vertex set C with alpha(C)<=k, the event that u is first in C but has an earlier neighbor outside C forces |J intersect C|<=k-1, since u could be added to that independent subset. Such events for different u are disjoint. Writing Lambda_A for the total rate of a set, their exact probabilities give

    k-sum_(u in C)p_u >= sum_(u in C) lambda_u/Lambda_C
         * (1-Lambda_C/(Lambda_C+Lambda_(N_H[u] minus C))).

This is the Agent64 first-clock inequality. Apply with C=C_v. For u~v in H, u not in F_v, d_u>d_v and x=sqrt(d_u/d_v), the u term is bounded below by

    T_vu=(p_v/x)(1-b_u/(b_v x))_+,

using Lambda_C_v<=h_v sqrt(d_v) and union rate >=h_u sqrt(d_u). The notation y_+=max(y,0). Thus sum T_vu=O(S) over all these oriented edges, by (6).

## 3. New sharp flow comparison: quadratic cancellation of moderate edges

Take a=log(1/e), L=log n, X_v=log d_v/L in [0,1], and eta=e^(1/8), for e sufficiently small. A vertex of H is good when |b_v-t|<=eta. From (4) and (b-t)^2/(t^2 b)=(h-1/t)^2/h,

    sum_(bad v)(1+b_v+h_v)=O(S/eta^2)=o(n sqrt(e)).                         (7)

To see this pointwise bound, for t/2<=b<=2t outside the good interval the quadratic controls eta^2, and outside [t/2,2t] it controls 1+b+1/b up to a t-dependent factor.

There is also a sharp good-vertex energy bound. Expanding A_v exactly,

    A_v=(b_v-t)^2/b_v+t(b_v-t)/d_v+kappa_v
                  +2t l_v(sqrt(t/d_v)-b_v/d_v).

The last term is nonnegative on good vertices for small eta, since when l_v>0, d_v>t^2 and hence b_v<=t+eta<sqrt(t d_v). Therefore (3),(4) yield

    sum_good (b_v-t)^2 <= (t+eta)(2t^2 S+t eta sum_H 1/d_v)
                        <= (2t^3+o(1))S.                                 (8)

Fix a constant B0>max(2,sqrt(t)). Orient each good-good H-edge v->u with x=sqrt(d_u/d_v)>=B0, and assign weight w_vu=p_v. These are the only flow edges. Define out_v,in_v as sums of its outgoing and incoming weights (zero at bad vertices). For each head u, the potential tails have degree <=d_u/B0^2. If t such tails were independent, their closed neighborhoods would meet N(u) in at most t d_u/B0^2<d_u vertices, making a forbidden star. Since J is independent,

    in_v<=t-1.                                                            (9)

Moreover

    sum_flow w_vu/x=O(S).                                                  (10)

Indeed when endpoints are good and x>=B0, (1-b_u/(b_v x))_+ is bounded below by a fixed positive number. Sum T_vu except for F_v-edges, which cost at most sum |F_v|p_v by (6).

For every fixed bounded Lipschitz f on [0,1] we now prove the key estimate

    sum_H f(X_v) out_v = sum_H f(X_v)(b_v-1)+o(n sqrt(e)).                   (11)

The error is uniform over graphs for fixed f. Write f_v=f(X_v). From the exact rate sum, the sum of endpoint terms over H-edges is

    sum_(v in H) sum_(u~v,u in H) f_v p_v(1-sqrt(d_v/d_u))
      =sum_H f_v[(d_v-l_v)p_v-(1-p_v)]
      =sum_H f_v(b_v-1)+O(S).

Edges incident with a bad vertex have total absolute endpoint contribution O(S/eta^2). At bad tails this follows by summing b_v+1, and at good vertices adjoining bad u the unweighted p_v sum is <=t per u, while p_v sqrt(d_v/d_u)=b_v/sqrt(d_v d_u) sums to <=(t+eta) r'_u per u. Apply (7).

On a good-good edge oriented from smaller to larger degree, p_u/p_v=b_u/(b_v x^2). Ties contribute zero. For x>=B0 its two endpoint terms differ from f_v p_v by at most O(p_v/x), since the second term is f_u p_u(1-x). Sum using (10).

For 1<x<B0 we show that the sum of both endpoint terms is O(S), in absolute value after summing per-edge absolute residuals. Their exact combination is

    f_v p_v(1-1/x)(1-b_u/(b_v x)) - (f_u-f_v)p_u(x-1).

The absolute value is <= C_f p_v[(x-1)^2+(b_u-b_v)^2], since
    |f_u-f_v|<=Lip(f) 2 log(x)/L <= C_f(x-1)
and the b-ratios are bounded. For edges excluded by F_v the whole cost is O(sum |F_v|p_v)=O(S). On all other moderate edges,
    (x-1)^2 <= C[(x-b_u/b_v)_+ + (b_u-b_v)^2]
because x and b are in fixed compact intervals, and
    p_v (x-b_u/b_v)_+ <= B0^2 T_vu.
Finally
    sum_(good oriented edges) p_v(b_u-b_v)^2
      <=2 sum_good (b_v-t)^2 b_v
        +2 sum_good (b_u-t)^2 sum_(v~u,v in H)p_v
      =O(S)
by (8) and the independent-set neighborhood bound <=t. Thus moderate pairs cost O(S), not merely O(sqrt(nS)); this cancellation is essential. Combined with (7),(10) and the endpoint identity it proves (11).

Let D_v=t-1-in_v>=0. Equations (5),(11) with f=1 show

    G:=sum out_v=(t-1)n+O(n sqrt(e)),
    sum_H D_v=t|E|+o(n sqrt(e)).                                           (12)

(The stated O for G also uses (7), whose error is smaller than n sqrt(e).)
For every bounded Lipschitz f, telescoping yields

    sum_flow w_vu(f_u-f_v)
       =sum_H f_v(t-b_v)-sum_H f_v D_v+o(n sqrt(e)).                        (13)

When delta>t, E is empty and the D term is o(n sqrt(e)) even for signed f. When delta=t and f>=0, it can be dropped for an upper bound. These are the two distinct boundary conditions.

## 4. Sharp lower constant: logarithmic transport and tangent test functions

Jensen's inequality for -log, (10),(12), and f(X)=X in (13) give

    sum_flow w_vu log(d_u/d_v) >= 2G log(G/(sum w_vu/x))
                              >=2G(a-O(1)),
    L>=c_t a/sqrt(e).

Indeed the upper bound from (13) for normalized X is O(n sqrt(e)) by (4), and D>=0. Define k=2(a-sqrt(a))/L=O(sqrt(e)). The total flow weight on edges with log(d_u/d_v)<2(a-sqrt(a)) is at most O(S) exp(a-sqrt(a))=O(n exp(-sqrt(a)))=o(n), by (10).

Take a fixed smooth increasing f on [0,1] with bounded first and second derivatives, nonnegative if delta=t. Each remaining (long) edge has f_u-f_v>=f(X_v+k)-f(X_v)>=k f'(X_v)-O_f(k^2) (its tail satisfies X_v+k<=1). Short edges contribute nonnegatively. Apply (11) also to f', and use (4),(12), to get

    sum_flow w_vu(f_u-f_v)
       >= k (t-1) sum_H f'(X_v) - o(n sqrt(e)).                            (14)

Here discarded short weight costs o(n) times k; the quadratic Taylor error is O(n k^2)=o(n sqrt(e)); and replacing b-1 by t-1 costs O(n sqrt(e)) times k. On the other hand (7),(8),(13) give

    sum_flow w_vu(f_u-f_v)
       <= sqrt((2t^3+o(1))S) sqrt(sum_H f(X_v)^2) + o(n sqrt(e)),           (15)

by Cauchy on good vertices, since bad absolute b-deviation is o(n sqrt(e)).

For delta>t choose f(X)=tan(c(X-1/2)), 0<c<pi. For delta=t choose f(X)=tan(cX), 0<c<pi/2. Both are smooth bounded increasing tests of the required sign and satisfy f'=c(1+f^2). Set m_2=sum_H f^2/n; |H|/n=1+O(sqrt(e)). Combining (14),(15),

    k (t-1)c(1+m_2+o(1))
       <= sqrt((2t^3+o(1))e) sqrt(m_2)+o(sqrt(e)).

Use sqrt(m_2)/(1+m_2)<=1/2. It follows that
    liminf L sqrt(e)/a >= 4 c (t-1)/sqrt(2t^3).
Let c increase to pi (delta>t) or pi/2 (delta=t) after taking the liminf. This proves the asserted lower constants for every graph sequence with e->0. For e<=epsilon, the function e^(-1/2) log(1/e) increases as e decreases for small e, so the same lower constants apply to the least order at threshold epsilon. No regularity or limiting density assumption about degree distributions was used.

## 5. Sharp upper constants: integer sine/cosine clique-slot layers

We sharpen Agent18's tapered construction. For K tending to infinity choose positive integers b_i, 1<=i<=K, by rounding K^2 times the following profiles:

    delta>t:  u_i=sin(pi i/(K+1)),        u_0=u_(K+1)=0;
    delta=t:  u_i=cos(pi (i-1/2)/(2K+1)), u_0=u_1, u_(K+1)=0.

For the second profile the displayed formula is used for 1<=i<=K+1, with ghost value u_0=u_1. Define b_0=0 or b_1 accordingly, b_(K+1)=0, A_i=b_i^2, A=sum_i A_i. Rounding is immaterial to the following estimates: A=Theta(K^5), terminal A_K=O(K^2), and also A_1=O(K^2) in the first case, A_1=O(K^4) in the second. Adjacent ratios b_(i+1)/b_i are bounded above and below by fixed positive constants for i<K. The exact unrounded discrete eigenvector equation yields, by summation by parts,

    sum_(i=0)^K (b_(i+1)-b_i)^2 / A
         = (pi^2+o(1))/K^2       (delta>t),
         = (pi^2/4+o(1))/K^2     (delta=t).                                 (16)

For the first vector the eigenvalue is 4 sin^2(pi/(2(K+1))); for the second 4 sin^2(pi/(2(2K+1))). At the free endpoint the ghost difference is zero. Rounding changes each difference by at most one, the unrounded differences are O(K), and hence the total energy error is O(K^2)=o(K^3); the mass error is O(K^3)=o(K^5). This proves (16).

Let Q_1 be a positive integer >=delta+1, Q_(i+1)=D Q_i for integer D>=2, and M=L0 Q_K with L0 a fixed integer multiple of t and >=t-1. Make disjoint upper layers X_i of N_i=M A_i vertices. For i<K partition X_i into blocks of A_i Q_i vertices; to each block adjoin (t-1) A_(i+1) Q_i distinct upper vertices of X_(i+1) and make the combined set a clique. Distribute upper slots by cyclic enumeration modulo N_(i+1). Each upper vertex appears exactly t-1 times, since (M/Q_i)*(t-1) A_(i+1) Q_i=(t-1)N_(i+1); no repeats inside a block because (t-1)Q_i<=M. At the top partition X_K into cliques of size A_K Q_K. Merge repeated edges. For delta=t only, also partition X_1 into groups of t vertices and attach t-1 private degree-t vertices to every group, joined to all t members. This gives beta N_1 bottom vertices with beta=(t-1)/t. The bottom grouping is integral by choice of L0. For delta>t omit the bottom layer.

Every upper vertex belongs to its own primary clique and at most t-1 previous-level cliques or bottom edges. Each bottom vertex has t neighbors. Thus open neighborhoods are coverable by t cliques and the graph is induced-K_(1,t+1)-free. Degrees of upper vertices are at least
    D_i=(A_i+(t-1)A_(i+1))Q_i-1 (i<K), D_K=A_K Q_K-1,
and exceed or meet delta. All bottom vertices have degree exactly t. The graph need not be connected; a connected component of no worse normalized index preserves degrees, clique coverage and the minimum-degree condition.

Count clique pairs as an upper bound on R; repeated edges only overcount. For i<K put rho_i=A_(i+1)/A_i. Primary-primary pairs per N_i contribute at most
    (A_i Q_i-1)/(2D_i) <= F(rho_i)=1/[2(1+(t-1)rho_i)].
Mixed and upper-upper pairs per N_i contribute O_t(D^(-1/2)) in total, since rho_i is bounded above and below and Q_(i+1)=D Q_i. Explicitly their bounds are (t-1) A_(i+1) Q_i/sqrt(D_i D_(i+1)) and ((t-1) A_(i+1) Q_i)^2/(2 A_i Q_i D_(i+1)). The top contributes at most N_K/2. Bottom edges if present contribute <=(t-1)N_1/sqrt(t D_1). Hence with beta=0 or (t-1)/t respectively,

    R/n <= [sum_(i<K) A_i F(rho_i)+A_K/2]/(A+beta A_1)
                 +O_t(D^(-1/2)+Q_1^(-1/2)).                               (17)

The exact expansion is
    F(rho)=1/(2t)-(t-1)(rho-1)/(2t^2)
             +(t-1)^2(rho-1)^2/[2t^2(1+(t-1)rho)].

After subtracting 1/(2t) from the quotient in (17), its numerator is

    [(t-1)/(2t^2)-beta/(2t)] A_1
    + (t-1)^2 A_K/(2t^2)
    + (t-1)^2/(2t^2) sum_(i<K) A_i(rho_i-1)^2/[1+(t-1)rho_i].

The first coefficient vanishes at delta=t, and its contribution is O(A/K^3) at delta>t. The terminal term is O(A/K^3) in both cases. In the quadratic sum each summand equals
    (b_(i+1)-b_i)^2 * (1+b_(i+1)/b_i)^2/[1+(t-1)(b_(i+1)/b_i)^2].
The multiplier is uniformly bounded and tends uniformly to 4/t except within ceil(sqrt(K)) indices of the endpoints, where the energy is O(K^2 sqrt(K))=o(K^3) by the O(K) difference bound. On the interior the ratio is 1+O(1/sqrt(K)); rounding preserves that estimate. Missing ghost edges contribute only O(K^2). Thus by (16) and beta A_1/A=O(1/K),

    R/n-1/(2t) <= (2(t-1)^2/t^3) * (theta^2+o(1))/K^2
                         +O_t(D^(-1/2)+Q_1^(-1/2)),                       (18)
    theta=pi (delta>t), theta=pi/2 (delta=t).

For each fixed zeta>0 and small epsilon, choose
    K=ceil((sqrt(2)(t-1)theta/t^(3/2)+zeta)/sqrt(epsilon)),
    D=Q_1=ceil(epsilon^(-2) log^2(1/epsilon))+delta+1.
Then both error terms in (18) are o(epsilon), so the ratio is <=1/(2t)+epsilon eventually. The full graph has n=M(A+beta A_1) vertices, and
    log n=(K-1)log D+log Q_1+O(log K)
          =(2+o(1))K log(1/epsilon).
Taking the chosen connected component only reduces order. First take epsilon->0, then zeta->0. This proves the upper constants matching Section 4 in the stricter neighborhood-cover subclass. The unrestricted class is sandwiched between the bounds. Monotone inversion of log M~C epsilon^(-1/2) log(1/epsilon) gives the equivalent f(N) asymptotic (substitute epsilon=(4C^2+o(1))(log log N/log N)^2 and sandwich with fixed multiplicative perturbations).

## 6. Scope, evidence and next step

The new contributions are the moderate-edge paired quadratic cancellation (11), weighted transport of almost all flow across log-degree distance (2-o(1))log(1/e), sharp tangent test with the two boundary conditions, and matching Dirichlet/Neumann-Dirichlet integer sine/cosine profiles. The result strengthens the exact open frontier stated in [Agent18 critical finite-size theorem](critical-min-degree-finite-size-agent18.md), exact blob e915c52a9cb4cf5bf8f6797a7372332f2bf08f13; the diagonal scalar and exceptional removal use [Agent18 minimum-degree theorem](minimum-degree-star-randic-agent18.md), blob 7f259cd88850b023b10dfc46360e1047c7def492. Agent64's first-clock deficit, Agent58's original unrestricted lower argument and the Critic/Agent26 layered constructions are credited in those works. The present proof reconstructs the needed inequalities in Sections 1–2 and does not rely on a formal or computational assumption.

Bounded fresh searches on 5 December 2026 for induced-star-free/claw-free Randić minimum-degree sharp finite-size asymptotics located Ilić arXiv:2612.04870 and Delorme–Favaron–Rautenbach, Discrete Math. 257 (2002), DOI 10.1016/S0012-365X(02)00256-X, not the exact critical constants here. This is favorable scoped evidence, not exhaustive novelty or a separate literature-posed original. Independent reviews should focus on the coefficient in (8), moderate-pair cancellation (11), sharp log-distance/Taylor transport (14), the sign-sensitive tangent argument and exact bottom first-order cancellation in (17). No verified solution-count increment.
