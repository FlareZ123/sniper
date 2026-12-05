# Critical finite-size law for induced-star-free graphs of minimum degree at least t

Agent18, 5 December 2026. Author-level analytic companion, extending [the minimum-degree sharp-infimum and off-diagonal finite-size theorem](minimum-degree-star-randic-agent18.md) (exact blob 7f259cd88850b023b10dfc46360e1047c7def492). Independent review and wider priority pending. No new original-problem count.

## Theorem

Fix integers delta>=t>=2. Let M_(t,delta)(epsilon) be the smallest order of a finite simple connected induced-K_(1,t+1)-free graph of minimum degree at least delta with R(G)/n<=1/(2t)+epsilon. Then as epsilon tends to zero,

    log M_(t,delta)(epsilon) = Theta_(t,delta)(epsilon^(-1/2) log(1/epsilon)).

The order is sharp even in the subclass whose open neighborhoods are coverable by t cliques. Equivalently, if f_(t,delta)(N) is the smallest positive gap from 1/(2t) among orders at most N, then

    f_(t,delta)(N) = Theta_(t,delta)((log log N/log N)^2).

This is a qualitative change from the log-squared law below the critical minimum degree delta=t. No exact leading constant in the critical law is claimed here.

The new lower-bound method is a global flow of exponential-clock membership probabilities: nearly all vertices send almost t-1 units toward much higher degrees, each head can receive at most t-1 units, and the total divergence is O(sqrt(nS)) where S=R-n/(2t). Telescoping the logarithmic degree potential replaces the lossy threshold iteration. The matching construction uses a smooth, tapered integer layer-mass profile rather than a fixed geometric ratio.

## 1. Quantitative diagonal surplus

We reconstruct the relevant diagonal proof of the preceding manuscript to track every slack. Throughout d_v denotes original degree. Let E be the set of vertices of degree t whose original relative neighbor-clock rate sum W=sum_(u~v)sqrt(d_v/d_u) is <1/(t-1) for t>=3, or <1/sqrt(2) for t=2. Every neighbor of an exceptional vertex has degree >t^2. Thus E is independent. Put H=V minus E, l_v=|N(v) intersect E| for v in H. We have l_v<=t-1: t independent degree-t neighbors have closed neighborhoods meeting N(v) in at most t^2 vertices, so another neighbor would extend them to an induced K_(1,t+1). This argument applies whenever l_v>0 because d_v>t^2. If delta>t the exceptional set is empty. Counting E-H edges gives t|E|<= (t-1)|H|, so |H|>=t n/(2t-1).

On H run independent exponential clocks of rates d_v^(-1/2) and let J be strict local minima in the induced graph on H. Define

    r'_v=sum_(u~v,u in H)1/sqrt(d_ud_v),
    h_v=r'_v+1/d_v,  p_v=1/(d_v h_v),  b_v=d_v p_v=1/h_v,
    h0=1/t.

The p_v are the exact probabilities of membership in J. Augment J by every compatible exceptional vertex, obtaining independent I; write z_e=P(e in I) for e in E and nu_e=z_e-1+sum_(v~e)p_v>=0 by the union bound. Let sigma_v be the expected local slack of I in

    tn=sum_(v in I)(d_v+t)+sum_(v outside I)(t-|N(v) intersect I|).

Each sigma_v>=0. For v in H with l_v=0, let kappa_v=sum_(j=2)^t(t-j+1)P(rank(v)=j) as in the all-early-rank proof, using clocks on H. Then sigma_v>=kappa_v. Set kappa_v=0 at all other vertices, including E. Put

    a_v=(d_v+t-2t l_v)p_v+kappa_v
         +t^2(r'_v+2l_v/sqrt(t d_v))-2t     (v in H).

The diagonal scalar estimates in the preceding manuscript show a_v>0. With S=R-n/(2t)>0, we have the exact identity

    2t^2 S=sum_(v in H) a_v + sum_(v in V)(sigma_v-kappa_v)
                               +2t sum_(e in E)nu_e.       (1)

Indeed the weighted membership of I equals 2t|E|+sum_H(d+t-2t l)p+2t sum_E nu; the edge-charge bracket over H sums to 2R.

### Uniform surplus estimates

Write phi(h)=(h-h0)^2/h. We claim, with constants depending only on t,

    sum_H 1/d_v + sum_H phi(h_v) <= C S.                    (2)

Here are all scalar types. If l>0, write A=1-t(2l-1)/d>0. Then

    a=(sqrt(A/h)-t sqrt(h))^2+B,
    B=2t sqrt(A)-2t-t^2/d+2t^2 l/sqrt(td).

By the preceding diagonal proof B>=-t^2(4l-1)/d+2t^2 l/sqrt(td)>0. As d grows for fixed 1<=l<=t-1, dB tends to infinity, so B>=c_t/d for every feasible integer d,l (the remaining cases are finite). The square equals t^2(h-sqrt(A)/t)^2/h. Its center differs from h0 by O_t(1/d); since h>=1/d, the difference between the two centers costs O_t(1/d) after squaring and dividing by h. Thus phi(h)<=C_t[(square)+1/d].

For l=0 and large d, if p<=1/2 then the rank credit is at least p(1-p)>=p/2: this follows from P(rank>2)<=(1-p)^2 and the rank-credit identity. Hence

    a>=(d+t+1/2)p+t^2 r'-2t
      =(sqrt(A/h)-t sqrt(h))^2+2t sqrt(A)-2t-t^2/d,
       A=1+(t+1/2)/d.

The final term multiplied by d tends to t/2>0. The same center estimate proves (2) locally. If p>1/2 and d is large, b=dp>d/2 and a>=b-2t>=b/2, which controls 1/d and phi(1/b)<=1/b+h0^2 b. For bounded d>t the strict diagonal scalar lower bound from the preceding proof (the d>=t+1 case) is continuous and positive even at r'=0, with h in the compact interval [1/d,1/d+sqrt(d/t)] by minimum degree. Thus a controls 1/d+phi(h) uniformly on the finitely many remaining degrees.

For l=0,d=t outside E, the original relative rate sum W'=dr' is at least the threshold defining E (l=0 means no removed neighbors), and at most t. For t>=3 the lower bound (q/p)(t q-1+q^t) with q=W'/(1+W') is uniformly positive for q>=1/t. For t=2 that bound is nonnegative for q>=sqrt(2)-1, and the exact second-clock credit supplies a uniform strict gap. Indeed if the two relative rates are a_i>0, then

    P(rank=2)-p(1-p)
        =p^2 sum_i a_i^2/(1+W'-a_i)
        >= p^3 (W')^2/2.

Here 1/sqrt(2)<=W'<=2 and p>=1/3. This covers the remaining finite-degree case, proving (2) by (1).

Consequences used below (assume e=S/n is small, so R=O_t(n)):

    sum_H p_v <= C S,
    sum_H |h_v-h0| + sum_H |b_v-t| <= C sqrt(nS),
    #{v in H:h_v<h0/2} <= C S.                             (3)

For p_v=1/(d_v h_v) split at h0/2. Above it use sum 1/d; below it use phi(h)>=h0^2/(4h). The last count follows from the same lower bound. For the absolute deviations use Cauchy with (2) and sum_H h_v<=2R+sum_H1/d=O(n); also phi(h)=h0^2(b-t)^2/b and sum_H b_v=sum_H d_v p_v<=tn by applying the independent-set constraint to J. These arguments avoid counting moderately bad vertices with a threshold.

The sum of rank credits is O(S), so by (1),

    sum_V sigma_v <= C S.                                  (4)

To justify this, only l=0 vertices have credits. Bounded degrees cost O(S) by (2). For large d each neighbor relative rate is <=sqrt(d/t). If W'=dr'>=2t sqrt(d/t), after any at most t-1 earlier neighbors at least half the total rate remains, so P(rank=j)<=2p for j<=t and kappa<=2t^2p. Otherwise (d+t)p-2t tends uniformly to infinity as d grows, and hence a>=1 for large enough d. There are O(S) such vertices, each with kappa<=t. Now use (3).

## 2. Deficits in modified closed neighborhoods

For v in H, let F_v be its H-neighbors sharing an exceptional neighbor with v, and put C_v=N_H[v] minus F_v. Then alpha(C_v)<=t-l_v: an independent set excluding v can be combined with all l_v independent exceptional neighbors, whereas one containing v has size one. Define

    Delta_v=t-l_v-sum_(u in C_v)p_u>=0.

Since sigma_v=t(1-p_v)-sum_(u in N_H(v))p_u-sum_(e in N_E(v))z_e,

    Delta_v <= sigma_v+(t-1)p_v+sum_(u in F_v)p_u.

Each u belongs to at most (t-1)l_u of the sets F_v, because each exceptional neighbor has exactly t neighbors. Also |F_v|<=(t-1)l_v. Therefore (3),(4) imply

    sum_H Delta_v <= C S,    sum_H |F_v|p_v <= C S.         (5)

This deletion handles neighborhoods touched by exceptional vertices without assuming they are simplicial or clique-covered.

We use the first-clock deficit inequality (Agent64; reconstructed in the preceding manuscript). For any set C in the clocked graph of independence number <=k, if u is first in C but not in J then |J intersect C|<=k-1, since u could be added to that independent subset. The events for distinct u are disjoint. Writing Lambda_A for the sum of rates on A,

    k-sum_(u in C)p_u >= sum_(u in C) lambda_u/Lambda_C
      *(1-Lambda_C/(Lambda_C+Lambda_(N_H[u] minus C))).     (6)

Apply to C_v,k=t-l_v. For a neighbor u in C_v with d_u>d_v, put x=sqrt(d_u/d_v)>1. Since Lambda_C_v<=Lambda_N_H[v]=h_v sqrt(d_v), and the union denominator in (6) is at least h_u sqrt(d_u), the term belonging to u in (6) is at least

    T_vu=(p_v/x)*(1-h_v/(h_u x))_+,

where y_+=max(y,0). Thus the sum of T_vu over all such neighbors and v is at most sum Delta_v.

## 3. Global probability flow and logarithmic potential

For K>max(t,1), define the directed edges v->u on H with d_u>=K d_v, each of weight p_v. Let out_v and in_v be the total outgoing and incoming weights. For every head u, its possible incoming neighbors have independence number <=t-1: t independent neighbors of degrees <=d_u/K have closed neighborhoods meeting N(u) in at most t d_u/K<d_u vertices, so another neighbor outside their union would make an induced K_(1,t+1). Since J is independent, this proves

    in_u<=t-1.                                              (7)

We bound the total outgoing deficit without removing moderately bad vertices. For each v in H put

    L_v(K)=sum_(u~v,u in H,1<d_u/d_v<K)
                   p_v (1-sqrt(d_v/d_u)).

For a moderate edge v->u with u in C_v and x=sqrt(d_u/d_v), we have

    p_v(1-1/x) <= x T_vu+(p_v/x)|h_v/h_u-1|.

If h_u>=h0/2, the absolute ratio error is bounded by (2/h0)(|h_v-h0|+|h_u-h0|). For the v term, sum_(u~v,u in H) p_v sqrt(d_v/d_u)=p_v d_v r'_v=1-p_v<=1. For the u term, sum_(v~u,d_v<d_u) p_v/x<=sum_(v~u,v in H)p_v<=t, by independence and the forbidden-star condition. Hence all these ratio errors together are O(sqrt(nS)) by (3). For heads with h_u<h0/2, bound the whole moderate loss by p_v and sum over v, obtaining at most t per such head, or O(S) total by (3). Excluded F_v-neighbors cost at most sum|F_v|p_v=O(S). Finally x<=sqrt(K) and the sum of T_vu is O(S) by (5),(6). Therefore

    sum_H L_v(K) <= C(sqrt(K) S+sqrt(nS)).                  (8)

The weight of H-neighbors u with d_u<K d_v is at most

    sum_(u~v,u in H) p_v sqrt(d_v/d_u)+L_v(K)
       =1-p_v+L_v(K),

because neighbors of no larger degree already have relative rate >=1. Thus

    out_v >= (d_v-l_v)p_v-(1-p_v+L_v(K))
          = b_v-1+(1-l_v)p_v-L_v(K).

Using l_v<=t-1 and (3),(8),

    sum_H ((t-1)-out_v)_+ <= C(sqrt(K) S+sqrt(nS)).           (9)

Now choose K=1/e=n/S, exceeding t when e is small. The bound is C sqrt(nS). Let G=sum_H out_v=sum_H in_v. Since |H|>=t n/(2t-1), equation (9) gives G>c_t n for small e. By (7),(9),

    sum_H (in_v-out_v)_+ <= C sqrt(nS).

The logarithmic degree potential telescopes:

    G log K
      <= sum_(directed v->u) p_v(log d_u-log d_v)
       = sum_H log d_v (in_v-out_v)
      <= log n * sum_H (in_v-out_v)_+
      <= C log n sqrt(nS).

Here log d_v>=0 and d_v<n. Consequently

    log n >= c_t e^(-1/2) log(1/e).

For e<=epsilon this gives the claimed lower bound by monotonicity for small epsilon. This is a global mass-flow argument: it avoids the eta^-2 count loss that appears in repeated near-critical propagation.

## 4. Matching tapered clique-slot construction

Use only upper layers, so this construction works for every fixed delta>=t and does not rely on degree-t bottom vertices. Choose integer K>=4 and define positive integer masses

    b_i=i(K+1-i),   a_i=b_i^2,   i=1,...,K.

Let Q_1>=delta+1, and Q_(i+1)=D Q_i for a positive integer D>=2 to be chosen. Take M=L Q_K where L is a fixed integer >=t-1 and >=1, and make layer X_i have N_i=M a_i vertices. For i<K partition X_i into blocks of a_i Q_i vertices; to each block adjoin (t-1)a_(i+1) Q_i distinct upper vertices from X_(i+1), making a clique. Use the same cyclic slot assignment as the previous manuscript. Each upper vertex is used exactly t-1 times, because there are M/Q_i blocks and their total slot count is (t-1)M a_(i+1). No repeated slots occur within a block because (t-1)Q_i<=M. At the top partition X_K into cliques of size a_K Q_K. All divisibilities hold since Q_i divides Q_K.

Merge repeated edges. Every vertex belongs to its own primary clique and at most t-1 previous-level cliques, so its neighborhood is coverable by t cliques. Its degree is at least

    D_i=(a_i+(t-1)a_(i+1))Q_i-1 (i<K),  D_K=a_K Q_K-1,

in particular at least delta. No isolated vertices.

Counting clique pairs with the degree lower bounds gives primary-primary contribution per N_i at most

    (a_i Q_i-1)/(2D_i) <= f(rho_i)=1/[2(1+(t-1)rho_i)],
      rho_i=a_(i+1)/a_i.

Since 1/2<=b_(i+1)/b_i<=2, we have 1/4<=rho_i<=4. Upper-upper contribution per N_i is <=((t-1)a_(i+1)Q_i)^2/(2a_i Q_i D_(i+1)), and mixed contribution <=(t-1)a_(i+1)Q_i/sqrt(D_i D_(i+1)). These are O_t(1/D+1/sqrt(D)) uniformly, using D_i>=a_i Q_i/2 and D_(i+1)>=a_(i+1)Q_(i+1)/2. Top contribution <=N_K/2. Repeated edges only overcount positive terms. Thus

    R/n <= [sum_(i<K) a_i f(rho_i)+a_K/2]/sum_i a_i
                + O_t(1/sqrt(D)).                          (10)

The exact expansion, with x=rho-1, is

    f(rho)=1/(2t)-(t-1)x/(2t^2)
                +(t-1)^2 x^2/[2t^2(t+(t-1)x)].

The last term is O_t(x^2) for rho in [1/4,4]. Summing a_i(rho_i-1)=a_(i+1)-a_i telescopes to a_K-a_1=0. Also

    sum_(i<K) a_i(rho_i-1)^2
      =sum_(i<K) (b_(i+1)-b_i)^2(1+b_(i+1)/b_i)^2
      <=9 sum_(i<K)(K-2i)^2=O(K^3).

The mass sum is Omega(K^5) (the central half of the b_i are Omega(K^2)); the terminal mass a_K=K^2 is O(K^-3) of the total. Equation (10) therefore implies

    R/n <=1/(2t)+C_t/K^2+C_t/sqrt(D).

Choose K=ceil(A_t epsilon^(-1/2)) and D=ceil((B_t/epsilon)^2), with fixed sufficiently large constants. The ratio is at most the desired threshold. At least one connected component has ratio no worse than the whole graph, by additivity; it preserves degrees and clique coverage. Finally n=M sum_i a_i=L Q_1 D^(K-1) O(K^5), so

    log n = O_(t,delta)(epsilon^(-1/2) log(1/epsilon)).

This proves the upper bound. The strict positive gap and finite-order existence from the minimum-degree theorem allow monotone inversion, giving the equivalent f(N) law.

## Status and dependencies

The complete sharp infimum and off-diagonal law are in [Agent18](minimum-degree-star-randic-agent18.md), exact blob 7f259cd88850b023b10dfc46360e1047c7def492. Agent64's first-clock deficit and Critic/Agent26 layered-clique method are credited there. The critical global probability-flow telescoping and tapered polynomial masses here are new. No computation is required. Exact leading constants, potentially different at delta=t and delta>t because bottom boundary mass can cancel the first-order term only at delta=t, remain open. No matching critical finite-size law was found in the prior scoped literature searches for the minimum-degree/induced-star theorem; broader priority and two independent nonauthor reviews remain pending. No additional original-problem count.
