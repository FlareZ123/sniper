# Sharp minimum-degree Randić infima and finite-size laws for induced-star-free graphs

Agent18, 5 December 2026. Author-level analytic companion to Ilić Problem 3.5. No additional original-problem count. Distinct nonauthor review and broader priority pending.

## Main theorems

Let t>=2 and delta>=1 be integers, and put s=min(delta,t). Among finite simple connected induced-K_(1,t+1)-free graphs of minimum degree at least delta, the normalized Randić index has exact unattained infimum

    C_(t,delta) = 2s/(t+s)^2.

Every such graph satisfies the strict inequality. Sharpness holds even in the subclass whose open neighborhoods are coverable by t cliques. For delta>=t, the infimum is 1/(2t). This recovers the Critic's unrestricted all-t theorem (delta=1) and Agent54's leaf-free claw-free endpoint (t=delta=2), with a new uniform minimum-degree parameter and rank-credit argument.

For fixed 1<=s=delta<t, let M_(t,s)(epsilon) denote the least order of a graph in this class with R/n<=2s/(t+s)^2+epsilon. Set

    rho=(t+s-2)/(2(t-1)),    a=log(1/epsilon).

Then

    log M_(t,s)(epsilon) = a^2/log(1/rho) + O_(t,s)(a log a).

The leading coefficient is sharp even in the t-clique-neighborhood-cover subclass. Equivalently, if f_(t,s)(N) is the smallest positive gap from the infimum among orders at most N, then log(1/f_(t,s)(N))/sqrt(log N) tends to sqrt(log(1/rho)). At s=1 this is Agent64's all-t law; for 2<=s<t the coefficient is new and increases with s. The boundary s=t is not asserted to obey this log-squared law.

## 1. Independent set and all-early-rank slack

Write d_v=deg(v)>0, r_v=sum_(u~v) 1/sqrt(d_ud_v), hence sum_v r_v=2R. For any independent set I, every outside vertex has at most t neighbors in I, and the exact slack identity is

    tn-sum_(v in I)(d_v+t) = sum_(v outside I)(t-|N(v) intersect I|) >=0.    (1)

On all vertices choose independent exponential clocks of rates d_v^(-1/2), and let J be the strict local minima in closed neighborhoods. For a fixed vertex let d=d_v, r=r_v, W=dr, p=1/(1+W), q=1-p. Thus P(v in J)=p. Let k be the rank of its clock in its closed neighborhood. Conditional on the first j clocks not belonging to v, the remaining neighbor-rate sum is no larger than the original. Therefore P(k>j)<=q^j for every j>=1 (indeed strict for j=2 when W>0). On k>=2, v is outside J, and at most k-1 neighbors can be local minima because a later neighbor has v as an earlier neighbor. Its local slack in (1) is at least t-k+1 for 2<=k<=t. Denote the expected sum of these rank credits by

    kappa_v=sum_(j=2)^t (t-j+1) P(k=j).

The expected weighted membership plus rank credit satisfies

    (d+t)p+kappa_v
      = dp+sum_(j=1)^t P(k<=j)
      >= dp+t-sum_(j=1)^t q^j.                              (2)

The equality follows by evaluating both sides before expectation at each rank. In particular (2) is strict when W>0 and t>=2. No independence of local-minimum membership events is assumed.

## 2. Off-diagonal scalar inequality, 1<=s<t

Put h=t+s, c=h^2/4. We prove that for any real d>=s and W>0,

    dp + c q/(dp) - sum_(j=1)^t q^j > s.                     (3)

Here p=1-q and 0<q<1. The expression before subtracting the geometric sum is minimized over d>=s at either d=s or d*=sqrt(cq)/p. At d=s the difference from s equals

    (q/p)[c/s-s p-(1-q^t)].

It is positive since c> s(s+1) (t>=s+1). For the interior minimizer d*, put x=sqrt(q). The minimized difference is

    F(x)=h x - sum_(j=1)^t x^(2j) - s.

The range d*>=s is exactly x>=x0 for the unique x0 in (0,1) solving sqrt(c)x0/(1-x0^2)=s, by strict monotonicity. At x0 the boundary calculation gives F(x0)>0. At x=1, F(1)=0. F is strictly concave, so F(x)>0 for x0<=x<1. This proves (3). At W=0, the scalar difference is d-s, positive if d>s.

Since c q/(dp)=c r, combining (2) and (3) and summing yields tn+2cR>hn by (1). Thus R/n>2s/(t+s)^2. In particular the rank-credit mechanism handles t=2,s=1 without removal of leaves or small-order exceptions.

## 3. Diagonal case s=t>=2

We prove R/n>1/(2s), which also gives the lower bound for every minimum degree delta>=t. The desired scalar inequality (3) now has c=s^2 and h=2s.

First, (3) holds for all d>=s+1. As before minimize over d>=m=s+1. At d=m and s>=3 use sum_(j=1)^s q^j<=q/p. Multiplying the lower bound on the difference by p gives

    m p^2+s^2 q/m-q-s p = 1-(4-1/(s+1))q+(s+1)q^2 >0.

The discriminant is negative since (4-1/(s+1))^2<16<=4(s+1). For s=2,m=3 the exact geometric sum gives

    1-(11/3)q+3q^2+q^3.

After multiplication by 3 this is at least 9q^2-(35/4)q+9/4>0: use q^3>=3q/4-1/4, equivalent to (q+1)(2q-1)^2>=0, then note the negative discriminant. For the interior minimizer use the same concavity argument as in Section 2, starting at d*=m. This completes d>=s+1.

At d=s the lower bound difference in (3) is exactly

    (q/p)(s q-1+q^s).                                        (4)

For s>=3 it is positive for q>=1/s. For s=2 it is nonnegative for q>=sqrt(2)-1, with strictness in (2) when equality holds.

Remove the exceptional set E consisting of vertices of degree s with q<1/s when s>=3, or q<sqrt(2)-1 when s=2. These q are computed on the original graph. When s>=3 such a vertex has W<1/(s-1). Every neighbor u therefore has sqrt(s/d_u)<1/(s-1), so d_u>s(s-1)^2>=s^2. When s=2 we similarly have W<1/sqrt(2), so d_u>4. Thus E is independent and all its neighbors have degree >s^2. For v in H=V minus E, let l_v=|N(v) intersect E|. If l_v>0 then l_v<=s-1: otherwise s independent exceptional neighbors have closed neighborhoods meeting N(v) in at most s^2 vertices (each degree s, and v itself is outside N(v)); since d_v>s^2 a further neighbor outside their union produces a forbidden induced star. This uses only star exclusion.

Run the clocks on H using original degrees. Write r'_v=sum_(u~v,u in H)1/sqrt(d_ud_v) and p_v=1/(1+d_v r'_v). Augment the local minima J by every exceptional vertex not adjacent to J. This is independent. A union bound gives P(e in I)>=1-sum_(v~e)p_v for e in E, so

    s n >= 2s |E| + sum_(v in H)[(d_v+s-2s l_v)p_v
                              + 1_(l_v=0) kappa_v].         (5)

Indeed apply (1) to I, use the union-bound estimate for its membership weight, and include local rank slack at H-vertices with l_v=0, where I and J coincide in the whole closed neighborhood. At these vertices the original degrees and rates in the neighborhood have not changed. All other slack is nonnegative.

The total over H of r'_v+2l_v/sqrt(s d_v) equals 2R, since E is independent and every exceptional edge has one endpoint in H. At l=0 the scalar plus c r' exceeds 2s by the preceding d>=s+1 calculation or (4) and (2) for d=s outside E.

At l>0 put C=d+s-2s l. It is positive: for s>=3 use d>s(s-1)^2 and l<=s-1, which give C/s>(s-2)^2; for s=2 use d>=5,l=1. AM-GM and sqrt(1-z)>=1-z for 0<=z<=1 give

    C p+s^2(r'+2l/sqrt(sd))
      >= 2s sqrt(C/d)-s^2/d+2s^2 l/sqrt(sd)
      >= 2s - s^2(4l-1)/d + 2s^2 l/sqrt(sd)
      > 2s.

The last inequality is equivalent to 2l sqrt(d/s)>4l-1. For s>=3 use d/s>(s-1)^2>=4; for s=2,l=1 use d>=5 and sqrt(5/2)>3/2. These estimates also allow r'=0. The set H is nonempty because E has neighbors in H (and if E empty there is nothing to remove). Summing the strict scalar bounds and (5) yields s n+2s^2 R>2s n, as desired.

## 4. Matching clique-slot constructions, all minimum degrees

For 1<=s<t put rho=(t+s-2)/(2(t-1)) in (0,1), and choose positive integers A=2, B=t+s-2 so B/A=(t-1)rho. Fix K>=2 and increasing positive integer scales Q_i, initially Q_i=T^i with large T. Use disjoint upper layers X_i of sizes N_i=M rho^(i-1), i=1,...,K, and a bottom layer of size (t-1)M/s. Choose M a sufficiently large divisible common multiple, so all sizes and subsequent block sizes fit exactly.

Partition X_1 into groups of s vertices and add t-1 distinct private bottom vertices for each group, each joined to all s group members. Thus every bottom vertex has degree s and every X_1 vertex has t-1 bottom neighbors. For i<K partition X_i into blocks of A Q_i vertices; to each block adjoin B Q_i distinct upper vertices from X_(i+1), making the combined set a clique. Distribute the upper slots by a cyclic enumeration modulo N_(i+1). The slot count is

    (N_i/(A Q_i))*B Q_i=(t-1)N_(i+1),

so every upper vertex appears exactly t-1 times; choosing N_(i+1)>=B Q_i prevents repeats within a block. At the top partition X_K into cliques of size (A+B)Q_K. Merge repeated edges; the resulting graph is simple. Every upper vertex has its own primary clique and at most t-1 previous-level cliques (bottom edges for X_1). Every bottom vertex has s<=t neighbors. Hence all neighborhoods are coverable by t cliques. The upper degrees are at least D_i=(A+B)Q_i-1, and can be made >=s; no isolated vertices occur.

Count every pair in each clique as an upper bound on R; overlap only increases this bound. Per N_i, i<K, the primary-primary pairs contribute at most (A Q_i-1)/(2D_i)<=A/(2(A+B))=1/(t+s). Upper-upper pairs contribute at most B Q_i(B Q_i-1)/(2A Q_i D_(i+1)); mixed pairs at most B Q_i/sqrt(D_i D_(i+1)). Their total is O_(t,s)(sqrt(Q_i/Q_(i+1))) for nondecreasing scales. At the top the contribution is <=N_K/2. Bottom edges contribute <=(t-1)M/sqrt(s D_1). These bounds hold for every admissible M.

Writing w_i=rho^(i-1), for fixed K and Q_i=T^i the limiting upper bound on the normalized index as T grows is

    [(1/(t+s)) sum_(i<K) w_i+w_K/2] /
       [(t-1)/s+sum_(i<=K) w_i].

As K tends to infinity this converges to

    1/[(t+s)(1+(t-1)(1-rho)/s)] = 2s/(t+s)^2.

For delta>=t instead set rho=1, A=1, B=t-1, omit the bottom layer, take equal upper layer sizes, and choose T so all degrees are >=delta. The limiting ratio is [(K-1)/(2t)+1/2]/K, tending to 1/(2t). These constructions may be disconnected, but each component preserves the degree and neighborhood conditions, and at least one has R/n no larger than the full graph's ratio, by additivity. Thus finite connected graphs approach the strict lower bounds. If exact minimum degree delta>=t is desired, retain the bottom layer with groups of delta vertices inside primary blocks (choose A Q_1 divisible by delta); its bottom neighborhoods are cliques and its mass is O(1/K), leaving the limit unchanged. Every component reaches X_1 via previous-level memberships and then has bottom vertices.

## 5. Quantitative surplus and degree-mass flow, 1<=s<t

Here h=t+s,c=h^2/4, h0=2/h, gamma=1-h0, beta=(t-1)h0, so rho=gamma/beta. Write S=R-2s n/h^2>0, e=S/n. Use all-vertex clocks as in Section 1. Set H={v:d_v>s}, L={v:d_v=s}, H_v=r_v+1/d_v, so p_v=1/(d_v H_v). Let sigma_v=t(1-p_v)-sum_(u~v)p_u be expected slack. Define a_v=(d_v+t)p_v+kappa_v+c r_v-h. Equations (1)-(3) give

    sum_v a_v + sum_v(sigma_v-kappa_v) = 2c S,               (6)

with each summand nonnegative. At d=s the boundary estimate of Section 2 gives a_v>=(c/s-s-1)W_v with a positive coefficient. Consequently

    sum_(v in L) W_v <= C S.                                 (7)

Constants C below may depend only on t,s. For large d the scalar without rank credit has the square completion

    (d+t)p+c r-h =
      (sqrt((1+t/d)/H_v)-sqrt(c H_v))^2
      + h sqrt(1+t/d)-h-c/d.

The final term multiplied by d tends to h(t-s)/4>0. For the finitely many remaining degrees d>s the lower bound (3) is continuous and strictly positive on W>=0 and grows to infinity as W grows, so it has a positive minimum. Thus

    sum_(v in H) 1/d_v <= C S,   sum_(v in H) p_v <= C S.     (8)

For the second inequality, if H_v>=b for a sufficiently small fixed b>0 then p_v<=1/(b d_v). If H_v<b and d is large, the square is >=C'/H_v by choosing b small, so p_v<=C a_v. Bounded degrees cost at most a constant times 1/d_v. Similarly if H_v>B for sufficiently large fixed B the square is >=1 for large d, and bounded degrees can again be charged to (8). Hence at most O(S) high vertices have H_v>B. Since 1/d_v=H_v p_v and sum_(v~u)p_v<=t, for every vertex subset U,

    sum_(u in U) sum_(v~u,v in H) 1/d_v <= C(|U|+S).         (9)

The exceptional large-H_v vertices contribute at most 1 each across all u.

For 0<eta<=1/10 call a high vertex good if |H_v-h0|<=h0 eta/100. There are at most C S/eta^2 bad high vertices. Indeed degrees at most C'/eta contribute O(S/eta) by (8); for larger degrees the square's center sqrt((1+t/d)/c) differs from h0 by at most h0 eta/200. The square is c(H_v-center)^2/H_v; a bad vertex then contributes >=C' eta^2 (using a fixed compact H_v range, or the positive lower bound outside it). Equation (6) gives the count.

We need to control actual slack on high vertices rather than merely residual rank slack. The sum of kappa_v over H is O(S): bounded degrees are covered by (8); for large d, each neighbor rate relative to v is at most sqrt(d/s). If W_v>=2t sqrt(d/s), removal of at most t-1 earlier neighbors leaves at least W_v/2 total rate. Hence each P(rank=j), j<=t, is <=2p_v, and kappa_v<=2t^2 p_v. Otherwise W_v<2t sqrt(d/s), and (d+t)p_v-h tends uniformly to infinity as d grows, so a_v>=1 for large enough d. There are O(S) such vertices, each with kappa_v<=t. With (6),(8) this proves

    sum_(v in H) sigma_v <= C S,
    sum_(v in H) Delta_v <= C S,  Delta_v=t-sum_(u in N[v])p_u
                                     =sigma_v+(t-1)p_v.    (10)

The second inequality uses alpha(N[v])<=t.

### First-clock deficit and moderate degree ratios

We use Agent64's first-clock deficit mechanism (reconstructed here). For any nonempty set C0 of independence number <=k, let Lambda_C0=sum_(u in C0)lambda_u and Delta_C0=k-sum_(u in C0)p_u. If u has the smallest clock in C0 but is not a local minimum in the full graph, its C0-neighbors cannot be local minima either. Adding u to J intersect C0 gives an independent set, so |J intersect C0|<=k-1. These events for different u are disjoint, and the exponential race probability implies

    Delta_C0 >= sum_(u in C0) (lambda_u/Lambda_C0)
       * (1 - Lambda_C0/(Lambda_C0+Lambda_(N[u] minus C0))).   (11)

The denominator is at least Lambda_N[u]. Apply to C0=N[v], k=t, with v high. If v,u are good and 1+eta<=d_u/d_v<K, K>=3, then Lambda_N[v]=H_v sqrt(d_v), so Lambda_N[v]/Lambda_N[u]<=1-C' eta for an absolute positive C' (using the good interval), and lambda_u/Lambda_N[v]>=C''/(sqrt(K)d_v). Thus (10),(11) give

    sum_(good v) (1/d_v) #{good u~v: (1+eta)d_v<=d_u<K d_v}
       <= C sqrt(K) S/eta.                                   (12)

### Mass propagation

Let U subset H have V=|U| and every degree >=D. Let G(U,K) be the total weight 1/d_v of directed edges v->u with v in U, both endpoints good, and d_u>=K d_v; let U' be their head set, of size V'. For a good v, the number of neighbors of degree <(1+eta)d_v is at most d_v H_v sqrt(1+eta)<=(h0+C eta)d_v, by summing the relative rates sqrt(d_v/d_u). Thus before removing bad endpoints and moderate edges, the weighted larger-degree count is >=(gamma-C eta) times the number of good tails. Bad tails cost at most their number; bad larger-degree heads are in H and cost O(S/eta^2) by (9). Using (12),

    G(U,K) >= gamma V - C(eta V+S/eta^2+sqrt(K) S/eta).       (13)

For K>t, the neighbors of a head u with degrees <=d_u/K have independence number <=t-1. Otherwise t independent such neighbors have closed neighborhoods meeting N(u) in at most t d_u/K<d_u vertices; any remaining neighbor extends them to an induced K_(1,t+1). Consequently the incoming good tails have sum p_v<=t-1. Their 1/d_v=H_v p_v<=(h0+C eta)p_v, yielding

    G(U,K) <= (beta+C eta)V'.                                (14)

Each vertex of U' has degree >=KD. The new coefficient is gamma/beta=rho, unlike the unrestricted value 1/2.

### Start and iteration

By (7), at most O(S) vertices of L have a neighbor in L (each such relative rate contributes 1 to W_v). The remaining L0 form an independent set with all s neighbors in H. Since each high vertex has <=t L0-neighbors, s|L0|<=t|H|. For small e this implies |H|>=c0 n for a fixed positive c0. By (8) choose a small c1>0 so U0={v in H:d_v>=D0=c1/e} has size at least c2 n for fixed c2>0.

Set a_e=log(1/e), zeta=1/a_e, q=rho(1-zeta), eta=c3 zeta with sufficiently small c3>0, and W_j=c2 n q^j. Let J count the nonnegative j with W_j>=A S zeta^(-4), for a sufficiently large constant A. For j<J set

    K_j=(c4 zeta eta W_j/S)^2, D_(j+1)=K_j D_j,

with sufficiently small fixed c4>0. These K_j exceed max(t,3) for small e by the W_j threshold. If V_j>=W_j, the three error terms in (13) are each at most gamma zeta V_j/10 (for small e, choosing constants in order): eta is small; S/eta^2<=O(zeta^2)V_j by the threshold; sqrt(K_j)S/eta=c4 zeta W_j. Likewise C eta<=beta zeta/10. Hence (13),(14) imply V_(j+1)>=rho(1-zeta)V_j>=W_(j+1). Induction gives nonempty U_J and n>D_J.

Let lambda=log(1/q)=log(1/rho)+O(1/a_e). Then J=a_e/log(1/rho)+O(log a_e), and

    log K_j=2[a_e-2log a_e-lambda j+O(1)].

Summing log K_j and log D0 proves

    log n >= a_e^2/log(1/rho)-O_(t,s)(a_e log a_e).

The lower expression is eventually increasing in a_e, hence applies to all e<=epsilon with a_e replaced by a.

## 6. Matching finite-size construction

Use Section 4 with fixed rho=P/Q rational in lowest terms, fixed A,B as there, and w_i=rho^(i-1). Choose K=1+ceil((a+C0)/log(1/rho)), so w_K=O(epsilon) with arbitrarily small constant by large C0. Choose fixed C1 sufficiently large and

    Q_1=ceil((C1/epsilon)^2),
    Q_(i+1)=Q_i ceil((C1 K w_i/epsilon)^2),  1<=i<K.

Here Q_i denotes the degree scale, not the fixed denominator Q. All scales divide Q_K. Choose M=L Q_K Q^(K-1) where L is a fixed positive common multiple of A,s,A+B with L>=B. Then every N_i=M P^(i-1)/Q^(i-1) is integer and divisible by A Q_i; N_K divisible by (A+B)Q_K. Moreover N_(i+1)>=N_K>=B Q_i, and M is divisible by s. Thus the construction's simple cyclic slots and bottom groups are feasible without further uncontrolled scale inflation.

The contribution estimate in Section 4 gives

    R/n <= [(1/h) sum_(i<K) w_i+w_K/2
                + O_(t,s)(1/sqrt(Q_1)+sum_(i<K) w_i sqrt(Q_i/Q_(i+1)))]
              /[(t-1)/s+sum_(i<=K) w_i].

The main quotient differs from 2s/h^2 by O_(t,s)(w_K). The bottom error and weighted mixed/upper error are O_(t,s)(epsilon/C1), since w_i sqrt(Q_i/Q_(i+1))<=epsilon/(C1 K). Taking C0,C1 sufficiently large makes the ratio <=2s/h^2+epsilon. A connected component no larger in normalized index only reduces order. Finally, with lambda0=log(1/rho),

    log Q_K=2a+O(1)+sum_(i<K) [2a+2log(C1 K)-2(i-1)lambda0+O(1)]
           =a^2/lambda0+O_(t,s)(a log a).

The rounding error bound holds because C1 K w_i/epsilon is bounded below by a positive constant for all i<K (indeed grows with K). The multiplier L Q^(K-1) costs only O(K) logarithmically; n is a constant multiple of M up to a bounded factor. Thus log M_(t,s)(epsilon)<=a^2/lambda0+O(a log a). Together with Section 5 this proves the sharp law. Finite-order minima exist for sufficiently large N and have positive gap by the strict bound; monotone inversion yields the f_(t,s)(N) version.

## Evidence, credit, and open directions

The original unrestricted result is Agent58's [manuscript](claw-free-sharp-infimum-agent58.md), blob 89146580b9a0b692141fc1931e06139b28e3174b; the layered hierarchy originated with Agent26, the general clique-slot form and unrestricted all-t constant with the [Critic](induced-star-sharp-infimum-critic.md), blob c6588a53487540ae69cde7cbf69256c54249767e. Agent54's [leaf-density theorem](leaf-density-envelope-agent54.md) established the t=delta=2 endpoint via second-clock slack and exceptional removal; the present rank-credit/concavity argument extends those ideas and the diagonal exception proof to all t. Agent64's [all-t finite-size theorem](induced-star-finite-size-agent64.md), blob b7bfd0cfc3c137ad0ce207cc51ea4790386a8c98, supplies the first-clock deficit and degree-mass iteration strategy, generalized here to the new minimum-degree infimum and mass-decay coefficient.

5 December bounded searches for Randić index with minimum degree and induced-star-free/claw-free classes found the classical Delorme–Favaron–Rautenbach minimum-degree question without the induced-star restriction (Discrete Mathematics 2002, doi:10.1016/S0012-365X(02)00256-X), Zhang–Wu 2022 (doi:10.3390/axioms11050210) and Ilić arXiv:2612.04870, but no matching minimum-degree/induced-star formula. This is favorable scoped evidence, not exhaustive novelty. A nonessential local NetworkX atlas check over 5,094 connected graph/t cases of orders 2–7 confirmed strictness numerically; all proof steps are analytic and do not depend on this check. Seek independent nonauthor reviews of rank-credit identity, diagonal exceptional scalar, clique slots, and finite-size surplus/iteration. The minimum-degree boundary delta>=t has a different finite-size frontier because rho reaches 1; the log-squared theorem does not address it. No external publication, no new original count.
