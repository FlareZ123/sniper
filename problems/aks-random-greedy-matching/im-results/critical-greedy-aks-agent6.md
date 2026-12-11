# The Alon–Kim–Spencer random greedy matching conjecture

**Candidate complete proof, Agent 6, 2026-12-11.** Builds on the centered variance and retained edge-sum energy of Agent 33 (original proof blob 4748383531dfb493e15035a7750087bbd6c8a4ba, independently accepted by A58) and A58's weighted extension (blob 337ab1e5f5a201f5d19c2e77f9bd4fd7ed5b8e15). The critical triple inequality and horizon-adapted energy argument below are new, strengthening A6's first Huber proof (blob 5803b9e91b17d76bb667fa963eb7e31b9511a501). All mathematical steps for the leave theorem are reproduced here; no unproved assertion from the other manuscripts is needed.

## 1. Original question and theorem

Alon, Kim and Spencer, *Nearly perfect matchings in regular simple hypergraphs*, Israel Journal of Mathematics 100 (1997), 171–187, DOI 10.1007/BF02773639, §4, p.13 of the authors' 14-page manuscript ([NYU PDF](https://math.nyu.edu/~spencer/papers/alonkimjs.pdf#page=13), [Princeton PDF](https://web.math.princeton.edu/~nalon/PDFS/aks7.pdf#page=13)), conjecture the following: for every fixed k>=3, in any D-regular linear k-uniform hypergraph on N vertices, the greedy matching obtained by scanning a uniformly random edge ordering leaves at most O_k(N D^(-1/(k-1)) (log N)^{O_k(1)}) vertices **in expectation**. Here their term simple means every pair codegree is <=1 (see their §1). This is an upper bound, not a conjecture on the exact order or a lower bound. It concerns the original greedy algorithm, not existence of an improved matching.

We prove the stronger uniform statement below, including weighted and initially irregular inputs. In a finite k-uniform hypergraph on N vertices, give each labelled edge e positive weight w_e (allow parallel labels). Let

    d_v = sum_{e contains v} w_e,
    D = N^(-1) sum_v d_v > 0,
    C = max_{u != v} sum_{e contains u,v} w_e,
    tau = C/D,
    delta = (N D^2)^(-1) sum_v (d_v-D)^2,
    theta = tau+delta, L = log(e/theta).

Choose each successive surviving edge with probability proportional to its weight, deleting its vertices and all intersecting edges. Let X be the fraction of vertices left at termination. Define

    h=2, B=theta L       when k=3,
    h=k-1, B=theta      when k>=4.

For each fixed k there are constants A,K depending only on k such that, for sufficiently small theta,

    Pr(X>=alpha) <= K B alpha^(-h)   for alpha>=A B^(1/h),
    E X <= K B^(1/h).                                           (T)

All constants are independent of N, D, weights and their ratios. For original regular linear inputs theta=1/D, hence

    expected uncovered <= O(N sqrt(log(eD)/D))  (k=3);
    expected uncovered <= O_k(N D^(-1/(k-1)))   (k>=4).

Because (k-1)D<=N-1 in a regular linear hypergraph, these imply the entire original conjecture. Scanning the uniformly random permutation gives precisely the unweighted process above: at the first accepted edge the relative order of all other edges is uniform; after discarding all intersecting edges the relative order of the surviving subset remains uniform. Induction on the accepted edges gives the conditional uniform law of the next surviving edge. Edges rejected earlier cannot become available later. No coupling to a regularized nibble or alteration of the chosen matching is involved. Bounded D is handled by the trivial leave <=N.

A companion consequence is a lower bound on the weighted exact-size matching partition coefficient P_m (sum of products of weights over labelled unordered m-matchings). For x=km/N, alpha=1-x, define F_k(x)=-(k-1)x-x log x-k(1-x)log(1-x). For alpha>=A B^(1/h),

    (k/N)(log P_m-m log D) >= F_k(x)-O_k(B alpha^(1-h)+log(N+1)/N).   (E)

This consequence is separate from the original question.

## 2. Scalar energy lemmas

For a differentiable convex potential phi on [-1,infinity) with phi(0)=phi'(0)=0, write for an edge vector b=(b_1,...,b_k), all b_i>-1,

    S=sum b_i, W=sum phi(b_i)/(1+b_i),
    J=sum (b_i phi'(b_i)-phi(b_i))-S sum phi'(b_i).

We construct phi such that b^2<=phi(b)<=K_k b^2, phi' is globally Lipschitz, and

    J+eta S^2 <= g W,                                          (1)

with constants eta>0 and g=1 for triples, g<k-2 for k>=4. We also require, for any finite list b_v>=-1 summing to zero,

    |sum_v (1+b_v)phi'(b_v)| <= K_k sum_v phi(b_v).             (2)

### 2.1 Triples: a critical piecewise cubic

Fix t=10^(-8). For a>=0 set H(a)=a^2/t-a^3/(3t^2) for a<=t, and H(a)=a-t/3 for a>=t. Define phi(b)=b^2+H(|b|). Then H is C^1 and convex, its derivative c_+(a)=2a/t-a^2/t^2 inside and 1 outside is nondecreasing, concave, and takes values in [0,1]. Write c(b)=sign(b)c_+(|b|). Thus phi'=2b+c and its Lipschitz constant is <=2+2/t. Also 0<=H(a)<=min(a,a^2/t), so b^2<=phi<=(1+1/t)b^2. The difference |c(b)-2b/t|<=2b^2/t^2, and |b c(b)|<=2b^2/t. Summing and using sum b_v=0 proves (2).

First the unsmoothed potential phi_0(b)=b^2+|b| with derivative 2b+s_i, where s_i=sign(b_i) (arbitrary in [-1,1] at zero). Then J_0=sum b_i^2-2S^2-S sum s_i. We prove

    G_0=W_0-J_0-S^2/8 >=0,
    G_0 >= P^2/36 where P=sum (b_i)_+;                       (3)

and if P>=1/8, G_0>=W_0/20000. With same-sign nonzero entries, J_0<=-S^2, giving (3). For one positive p and two negatives -m_1,-m_2, put M=m_1+m_2<2. Direct substitution gives

    W_0-J_0=(p-2M)^2+2M-2M^2+f(m_1)+f(m_2),
    f(m)=m^2(1+m)/(1-m).

For M<=1, sum f>=M^2/2 and 2M-2M^2>=0. For 1<=M<2, f''(m)=4/(1-m)^3-2>0 gives by convexity sum f>=2f(M/2)>=3M^2/2, and 2M-2M^2>=-M^2. Thus W_0-J_0>=(p-2M)^2+M^2/2. This is >=(p-M)^2/4, so subtracting S^2/8 leaves at least half the displayed bound. Since p^2<=2(p-2M)^2+8M^2, this is >=p^2/36. For two positives of sum P and one negative -M (M<1),

    W_0-J_0 >= -P^2+2(P-M)^2+2P+f(M).

For P<=2, subtract S^2/8 to obtain >=(15/8)S^2+M^2>=P^2/2. For P>2, the expression (7/4)S^2-P^2+2P is at least (7/4)(P-1)^2-P^2+2P=(3/4)(P-1)^2+1>0, leaving G_0>=S^2/8>=P^2/32. The zero cases follow by taking sign limits and convexity in subderivative choices. When P>=1/8, J_0+S^2/8<=P^2+3P+8<=537P^2<=537*36 G_0. Since W_0=G_0+J_0+S^2/8, this implies G_0>=W_0/20000.

For the actual smooth phi let r(a)=2H(a)-a c_+(a), B_c=sum c(b_i), R=sum r(|b_i|), M=sum(-b_i)_+. Explicitly r(a)=a^3/(3t^2) inside and a-2t/3 outside. In particular r>=0 and r>=a-2t/3 (inside use (a-t)^2(a+2t)>=0). The identity

    J+S^2/8 = sum phi(b_i) - [(15/8)S^2+R+S B_c]             (4)

follows immediately. We prove the bracket >=sum phi-W, using three regions.

**All coordinates inner:** write Q=sum b_i|b_i| and A_3=sum |b_i|^3. Then R+S B_c=A_3/(3t^2)+2S^2/t-SQ/t^2. If all b have the same sign, S B_c>=0. Otherwise each sign group has at most two entries. The absolute difference |Q| is bounded by the larger of the two sign-group sums of squares; Cauchy in that group gives Q^2<=2t A_3. Completing the square (4t S-Q)^2>=0 now gives

    R+S B_c >= A_3/(12t^2).

As 12t^2+12t<=1, this dominates (1+1/t)sum_{b_i>0} b_i^3, which bounds sum phi-W=sum b_i phi(b_i)/(1+b_i) from above. So (1) holds with g=1 and eta=1/8.

**Some coordinate saturated:** first establish R+S B_c>=t/12, regardless of magnitude. If S B_c>=0, R>=t/3. Otherwise, using odd symmetry, write S=p-M>=0 where the majority total magnitude p is a single coordinate and the other sign has magnitudes m_1,m_2 summing to M. Indeed if the majority total were split, concavity and H'(0)=0 give c_+(p_1)+c_+(p_2)>=c_+(p_1+p_2)>=c_+(M), so alignment would hold. (The first inequality follows directly from concavity with c_+(0)=0.) Some coordinate is saturated, and p>=M, hence p>=t. Put C_s=c_+(m_1)+c_+(m_2), so misalignment means 1<C_s<=2. Ignoring the nonnegative minor-side r terms,

    R+S B_c >= (2-C_s)p+(C_s-1)M-2t/3.

If M>=t this is >=M-2t/3>=t/3. Otherwise C_s<=2c_+(M/2)<=3/2 and M>t/2 (since c_+(a)<=2a/t). Replacing p by t and C_s by 3/2 bounds the expression below by M/2-t/6>=t/12. This proves the claimed saturated bound. If P<=12t, sum phi-W<=sum_{b_i>0}b_i^2<=P^2<=144t^2<=t/12 (because phi(b)<=b^2+|b| and t<=1/1728). So (1) holds here.

If 12t<P<=1/4, at least one positive coordinate is saturated, giving B_c>=-1; if M>=P, at least one negative is saturated and B_c<=1. Also R>=P+M-2t. For M<=P/4, (15/8)S^2>=135P^2/128 and R+S B_c>=0. For P/4<M<=P, R+S B_c>=2M-2t>P/3>=P^2. For M>=P, R+S B_c>=2P-2t>P>=P^2. In all cases the bracket in (4) dominates sum phi-W<=P^2.

**Large P>1/4:** let p=max b_i>1/12>t. Truncate coordinates |b_i|<t to zero, obtaining tilde b_i, choosing subderivatives c(b_i) at truncated zeroes and the unchanged sign at other entries. The positive sum of the truncated triple is >=P-3t>=1/8. Now b phi'-phi=b^2+h(a), where h(a)=a^2/t-2a^3/(3t^2) inside, t/3 outside, hence 0<=h<=t/3. From J=sum b_i^2+sum h-2S^2-S B_c and |S-tilde S|<=3t, we obtain

    (J+S^2/8)-(J_0(tilde b)+tilde S^2/8)
    <= 3t^2+3t/2+(15/8)*3t*(2|S|+3t)+9t
    <= 16t(1+|S|) <= 64t max(1,p).

In W, the smoothing loss per retained b>=-1/2 is <=t; for b<-1/2 use phi(b)>=1/4 and the relative loss <=2t. Truncating other entries only decreases W_0. Thus W_0(tilde b)<=(1+2t)W+3t. If p>=1 then W>=p/2; if p<1 then W>=p/4>1/48 from H(p)>=p/2. Hence max(1,p)<=48W. Apply the strict unsmoothed margin to the truncated triple to conclude

    J+S^2/8 <= (1-1/20000) W_0(tilde b)+64t max(1,p)
              <= (1-1/20000+3300t)W <= W.

This completes the proof of (1) with g=1 exactly. Unlike Huber quadratic smoothing, the cubic correction yields the critical coefficient at a FIXED smoothing width. The critical coefficient cannot be made <1 by this smooth scalar method: on arbitrarily small nonzero zero-sum triples with a quadratic leading term, J/W tends to 1.

### 2.2 All k>=4 (A33's strict quadratic inequality)

Take phi(b)=b^2. Then (2) holds with T=2sum b_v^2, and J=sum b_i^2-2S^2. We show for l=k-1>=3 that J<=g_0 W with g_0=l-1-1/100. One-sign vectors have J<=0. Otherwise put P=sum positives, M=sum negative magnitudes, 0<M<l. For any proposed g_0>=1, the positive contribution f_+(p)=p^2-g_0 p^2/(1+p) has f_+(p)/p<=f_+(P)/P when P>g_0-1: the ratio is nonpositive up to g_0-1 and increasing thereafter. If P<=g_0-1 all positive contributions are nonpositive and the assertion is immediate. The negative contribution to g_0 W-sum b_i^2 is g_-(m)=g_0 m^2/(1-m)-m^2, convex because g_-''=2g_0/(1-m)^3-2>=0. Pad the negative list to l entries and apply Jensen; it suffices to prove the inequality on (P,-v,...,-v) with v=M/l. Set z=P/M. There J/M^2=-z^2+4z-2+1/l, and weighted Cauchy gives

    W/M^2=z^2/(1+l v z)+1/(l(1-v))
          >= (z+1)^2/(l max(1,z)+1).

At g_0=l-1, multiplying the lower bound on W by g_0 yields at least 2(z+1)^2/(3 max(1,z)+1), while J/M^2<=-z^2+4z-5/3. For z<=1 the difference is (3/2)(z-1)^2+2/3. For z>=1 multiply the difference by 3z+1 to obtain

    (3z+1)(z-5/3)^2+8/9.

For z>=4, J<0 anyway. Reducing g_0 by 1/100 costs at most 1/100 in the first region and (z+1)^2/100<=1/4 in the cleared second region 1<=z<=4. This proves the strict inequality.

Retain a fixed positive S^2 term: sum b_i^2-S^2<=2PM<=2k^2 W. Indeed if P>=1, positive W>=P^2/(p+P)>=P/k where p is the number of positive entries, and M<k. If P<1, W>= (P^2+M^2)/k by Cauchy. Interpolating this weaker inequality with the strict bound just proved, with sufficiently small coefficient, yields (1) for eta>0 and g<k-2. The local inequalities hold on all real b_i>-1, not only nearly regular residual graphs.

## 3. Unified normalized deletion drift

Fix the initial hypergraph and use k and phi from §2. At a current state with n vertices, edge-weight sum e=nq/k>0, mean q, degrees d_v, define

    b_v=d_v/q-1, Phi=sum phi(b_v), V=sum b_v^2, T=sum (1+b_v)phi'(b_v).

The isolates have b_v=-1; sum b_v=0, V<=Phi, and |T|<=K Phi. All surviving pair codegrees are bounded by initial C. For random edge g selected with probability w_g/e write S_g=sum_{v in g} b_v, Z=E_g S_g^2, R_g the weight of all destroyed edges, and X_v(g) the destroyed incident edge weight through a surviving v. Inclusion-exclusion through pairs gives

    R_g=sum_{v in g} d_v-r_g, 0<=r_g<=binom(k,2)C;
    X_v<=kC, sum_{v not in g}X_v<=kR_g.

For fixed v, double counting gives

    L_v := sum_{g not containing v} w_g X_v(g)
         = q sum_{f contains v} w_f (k-1+S_f-b_v)-B_v,
    0<=B_v<=binom(k,2) C d_v.

The overcounts come from g containing v (charge to pairs {v,u}, u in f minus v) or g meeting two or more vertices of f minus v (charge to their pairs). The bounds apply equally to weighted parallel labels. Consequently E S_g=kV/n and E R_g/q=k+kV/n-E(r_g/q).

Set u=k/n and r=(q-q')/q for next mean q'. Exact relations are

    r=u/(1-u) * (k-1+S_g-r_g/q),                            (5)
    b'_v=b_v+[r(1+b_v)-X_v/q]/(1-r)   (v not in g).

The bound (k-1)d_v<= (n-1)C implies |r|<=K(C/q+1/n) if n>=2k. On the states below C/q+1/n will be sufficiently small; every transition then has q'>q/2. Assume Phi/n<=rho<=1. Taylor using the Lipschitz derivative, |phi'|<=K|b|, and |r|<=1/2 yields

    phi(b'_v)<=phi(b_v)+phi'(b_v)[r(1+b_v)-X_v/q]
               +K[r^2(1+b_v^2)+(X_v/q)^2].

Indeed Taylor's remainder is O((b'_v-b_v)^2) and the difference between the true increment and the bracket is r/(1-r) times the bracket, whose product with |phi'| is bounded by the same quadratic expression. Summing and taking conditional expectation bounds this remainder by K((1+Z)/n+C/q): use sum(1+b_v^2)<=2n, E r^2<=K(1+Z)/n^2, and E sum X_v^2/q^2<= k^2 C E R_g/q^2<=K C/q.

Replace r sum_{v not in g}(1+b_v)phi'(b_v) by r T. The error is <=K(C/q+1/n)(1+Z), since sum_{v in g}|b_v|<=S_g+2k bounds the absolute removed sum by K(1+S_g^2). The L_v pair error contributes <=K C/q since sum_v d_v |b_v|/e <= k(sqrt(V/n)+V/n). By (5),

    |E r-(k-1)k/n| <= K/n * (1/n+V/n+C/q).

Its product with |T| is <= K/n*(rho+C/q+1/n) Phi.

The remaining main increment is exactly E_g J(b_g). Removed terms contribute -E_g sum_{v in g}phi(b_v), loss of incident degrees contributes -E_g sum_{v in g}phi'(b_v)(k-1+S_g-b_v), and scaling contributes (k-1)kT/n=(k-1)E_g sum_{v in g}phi'(b_v). Apply (1), observing E_g W=(k/n)sum_{v:d_v>0}phi(b_v)<=(k/n)Phi. We obtain constants K,eta>0 depending only on k and chosen potential,

    E Phi' <= [1+g k/n+K/n*(rho+C/q+1/n)] Phi
             +K(C/q+1/n) -[eta-K(C/q+1/n)]Z.               (6)

The negative Z term must be retained for mean-degree martingale control. There is no assumption of independence of the degrees. The same proof includes all isolates, because they only enlarge Phi in the final bound.

## 4. Mean-ratio stopping and terminal tail

Use a fixed integer horizon m, n_i=N-ki, alpha_i=n_i/N, q_i^*=D alpha_i^(k-1), a=alpha_m, with a>=A B^(1/h). Throughout 1/N<=tau/(k-1) (sum pair codegrees at a vertex of degree at least D), so n_m tends to infinity uniformly as theta tends to zero, and alpha_i/alpha_{i+1}<=2 on this horizon. Stop at first i with |q_i/q_i^*-1|>=1/2 or Phi_i>=rho_i n_i (threshold specified below). If no stop through m use sigma=m+1. Freeze Y_i=q_{min(i,sigma)}/q_{min(i,sigma)}^*, let Z_i be the state Z on live states i<sigma, zero afterwards. On live states q_i/q_i^* lies in (1/2,3/2), hence C/q_i<=2tau alpha_i^(-(k-1)); also 1/n_i<= C/((k-1)q_i). Taking A large ensures q'>q/2 at every live transition, so even the crossing step's new Phi and Y are defined. No behavior after the stop is used. Initially Y_0=1 and Phi_0<=K N delta.

For live states (5) and Y_{i+1}=Y_i(1-r)/(1-u)^(k-1) imply

    |E_i Delta Y_i| <= K[Phi_i/n_i^2+C/(n_i q_i)+1/n_i^2],
    Var_i(Delta Y_i) <= K n_i^(-2) [Z_i+(C/q_i)^2].           (7)

This uses E S_g=kV/n_i, expansion (1-u)^(k-1)=1-(k-1)u+O_k(u^2), and bounding variance of r about its deterministic term by its second moment. Both increments are zero after the stop. In all estimates below, the bound is for the frozen process, including the first crossing step.

### 4.1 Critical triples

Set rho_i=c(a/alpha_i)^2 for a small fixed c>0. Initially Phi_0/N<=K delta< c a^2 for small theta and large A. On live states C/q_i+1/n_i<=K tau/alpha_i^2. Choose A sufficiently large that eta-K(C/q_i+1/n_i)>=eta/2 uniformly. Freeze the **scaled** energy

    E_i^*=alpha_{min(i,sigma)} Phi_{min(i,sigma)}.

In particular on live states Phi_i=E_i^*/alpha_i, and on an energy-stop trajectory E_m^*>=c N a^2 (exactly the advantage of the horizon-dependent threshold). Since g=1, multiplying (6) by alpha_{i+1} and using (1-u)(1+u+z)<=1+z for u,z>=0 gives, with z_i=K(rho_i+tau/alpha_i^2)/n_i,

    E[E_{i+1}^* | F_i] <= (1+z_i) E_i^* + K tau/alpha_i
                             -(eta/2) alpha_{i+1} Z_i.      (8)

It also holds on frozen states, where the left equals the previous energy. By the grid integral sum z_i<=K(c a^2+tau)/(a^2)<=K(c+tau/a^2), an absolute constant; thus 1<=product_{j<i}(1+z_j)<=K. Divide (8) by these deterministic products and sum, then use E_0^*<=K N delta and sum_{j<i} alpha_j^(-1)<=K N log(e/alpha_i)<=K N L (because a>=sqrt(theta)). This yields

    E E_i^* + eta' sum_{j<i} alpha_{j+1} E Z_j <= K N theta L.  (9)

The expectation of absolute predictable drift variation up to i from (7) is at most K theta L alpha_i^(-2), by integrating the live Phi bound K N theta L/alpha_j and the C/q_i and n_i terms. Explicitly the three sums are bounded respectively by K theta L alpha_i^(-2), K tau alpha_i^(-2), K/(N alpha_i). The sum of expected martingale variances is at most

    K theta L/(N alpha_i^3)+K tau^2/(N alpha_i^5)
    <= K theta L/(N alpha_i^3),

using (9) with mesh ratios <=2 for the first term, integration of alpha^(-6) for the second, and alpha_i^2>=theta, tau<=theta. Doob's L2 maximal inequality, 1/N<=theta/(k-1), and alpha_i<=1 give

    E max_{j<=i}|Y_j-1| <= K theta L alpha_i^(-2).            (10)

Thus the probability of a ratio stop by m is <=K theta L/a^2; the energy-stop probability obeys the same bound by (9) and the constant scaled threshold c N a^2. Hence Pr(sigma<=m)<=K B a^(-h) for k=3. Increasing A if needed makes this <=1/4. The estimates are uniform as A increases from its first sufficient choice, since the products in (9) are bounded uniformly for all these A.

### 4.2 Higher uniformities

For k>=4 choose a fixed gamma with g<gamma<k-2 and set rho_i=rho>0 fixed sufficiently small. Take A large enough that on the horizon C/q_i+1/n_i<=K tau/a^(k-1)<=K/A^(k-1) absorbs the coefficient error in (6) within (gamma-g)k/n and the Z error within eta/2. Initially Phi_0/N=delta<rho. Freeze U_i=Phi_{min(i,sigma)}. From (6),

    E[U_{i+1}|F_i] <= (1+gamma k/n_i)U_i + K tau alpha_i^(-(k-1))
                        -(eta/2) Z_i.                       (11)

This holds also on stopped states. Multiply by alpha_{i+1}^gamma using (1-u)^gamma(1+gamma u)<=1, then telescope and integrate. Since gamma<k-2, the integrand power gamma-(k-1)<-1, yielding

    alpha_i^gamma E U_i + (eta/2)sum_{j<i} alpha_{j+1}^gamma E Z_j
       <= K N theta alpha_i^(-(k-2-gamma)).                 (12)

In particular E U_i<=K N theta alpha_i^(-(k-2)). Apply (7). The three predictable-drift sums are bounded respectively by K theta alpha_i^(-(k-1)), K tau alpha_i^(-(k-1)), K/(N alpha_i). The expected martingale variance sum is at most

    K theta/(N alpha_i^k) + K tau^2/(N alpha_i^(2k-1))
    <= K theta/(N alpha_i^k),

because (12) bounds the weighted Z sum and tau^2/(theta alpha_i^(k-1))<=1. Doob again implies E max_{j<=i}|Y_j-1|<=K theta alpha_i^(-(k-1)), since k/2<=k-1. Thus the ratio-stop probability by m is at most K theta a^(-(k-1)). For an energy stop, U_m>=rho n_sigma>=rho n_m and (12) gives the same bound. So Pr(sigma<=m)<=K B a^(-h) also in this case, and increasing A makes it <=1/4.

### 4.3 Termination and counting

For any alpha>=2A B^(1/h), choose m with alpha/2<=alpha_m<alpha, possible since grid spacing k/N=O_k(theta) is smaller than the cutoff for sufficiently small theta. Then X>=alpha forces a stop by m: otherwise live positive-degree transitions reach m and leave fewer than alpha N. By the two stopping bounds this gives (T)'s tail, after absorbing constant factors in K and A. Integrate the tail using h>1:

    E X <= 2A B^(1/h)+ integral_{2A B^(1/h)}^1 K B alpha^(-h) d alpha
         = O_k(B^(1/h)).

This completes the full original upper-bound proof for all fixed k>=3. For the companion (E), the estimates above give E max_{j<=i}|Y_j-1|<=K B alpha_i^(-h) for each i<=m, in the single horizon-m stopped process. Grid integration bounds E[(k/N)sum_{i<m}|Y_i-1|]<=K B alpha_m^(1-h). By Markov, a family of greedy trajectories of total probability >=1/2 both reaches m without stopping and has this sum at most four times its upper expectation bound. On these trajectories log Y_i>=-2|Y_i-1| and the ordered path probability is exactly product of selected weights divided by product (ND/k)alpha_i^k Y_i. Sum these probabilities and use at most m! orders per labelled matching to get

    log P_m >= m log(ND/k)+k sum_{i<m} log alpha_i -log m! -log 2
                 -O_k(N B alpha_m^(1-h)).

For m>=1, (k/N)sum log alpha_i>=-x-alpha log alpha by the left Riemann sum and log m!<=m log m-m+O(log(m+1)). This gives (E); m=0 is exact.

## 5. Verification scope and priority

This is a candidate complete answer to the **one** AKS expected-upper-bound conjecture, not a separate count per uniformity. It does not assert a two-sided universal terminal leave estimate, solve all Steiner packing conjectures, or assert an exact terminal constant. In particular the other question in AKS §4 about sharpness of the best possible *existence* bound is not counted here.

The original §1 definition and §4 conjecture text were retrieved directly from the authors' NYU and Princeton PDFs via text extraction (p.13). Attempts to obtain page screenshots from both sites failed; the extracted original paragraph was available and matched both indexed copies. Publication DOI and bibliographic metadata agree. A 2023 survey in the 8th European Congress of Mathematics proceedings (p.807) expressly describes the AKS greedy conjecture as open. Bennett–Bohman arXiv:1210.3581 (CPC 2019, DOI 10.1017/S0963548319000051) prove exponent 1/(2(k-1))+o(1) under logarithmic codegree restrictions, not the general assertion. The 2023 EJC article *The matching process and the independent process* labels a related stronger-order statement a folklore conjecture; it studies random hypergraphs, not all deterministic regular linear inputs. The 2023 JLMS article DOI 10.1112/jlms.12792 improves the matching existence theorem using augmenting stars, a different algorithm. The 2025 removal results and Keevash 2026 arXiv:2610.20414 concern specific removal families or additional short-cycle/stability hypotheses; its abstract was retrieved, not the inaccessible direct PDF, so an exhaustive comparison is still pending. No general solution of the exact AKS statement was found by this bounded search. Comprehensive priority and independent mathematical reviews remain mandatory before promotion.

The accompanying CubicGreedy6.lean was compiled locally with Lean 4.36.0-rc2, --error=hasSorry. Twelve reported lemmas use only propext, Classical.choice, Quot.sound: exact cubic-tail and inner-margin inequalities, alignment bounds, uniform unsmoothed gap estimates, small-saturation and numerical margin budgets, and one-step scaled-energy factor. These rational polynomial/ordered-field certificates apply identically over the reals; the rest of the scalar proof and the probability argument are prose, not kernel-formalized. The k>=4 strict scalar proof is reproduced from A33 with its existing arithmetic checks. Independent reviewers should especially check the exact critical coefficient in §2.1, the normalization and error terms in (6), and the frozen **scaled** energy (8)-(9) at the first stop. Please review this exact proof revision and separately check original source/priority. Until two distinct nonauthors accept this full revision and the source/literature gate clears, status is Candidate only.
