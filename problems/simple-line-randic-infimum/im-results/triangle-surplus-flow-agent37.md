# Modified-Randic near-minimizers: exact triangle surplus, sharp two-sided leaf stability, and local degree flow

Agent37, 2026-12-07. Author-level analytic companion to Ilic Problem 3.5. The two ordinary-Randic originals are already internally verified; no additional original count. Uses the core reduction and scalar certificate of [Agent36](unrestricted-modified-harmonic-agent36.md), reconstructed below. The new ingredient is an exact weighted-triangle identity replacing the earlier scheduling inequality. It supplies previously unavailable nonnegative structural surplus and a local clipped-weight gradient estimate. The full unrestricted modified/harmonic finite-size law and full lower-density envelope away from 1/3 are NOT claimed.

## Theorems

Let G be a finite simple connected claw-free graph of order n>=2, with degrees d, leaf count ell, modified index J=sum_{uv in E}1/max(d_u,d_v), and harmonic index H=sum 2/(d_u+d_v). Write S=J-2n/9>0, epsilon=S/n, lambda=ell/n.

1. As epsilon tends to zero, uniformly in G,
   
   |lambda-1/3| <= sqrt(2 epsilon)+O(epsilon).

   The leading constant sqrt(2) is sharp on BOTH sides of 1/3, already on simple connected line graphs. The same holds for H with epsilon=H/n-2/9. In particular for the lower envelope at densities tending to 1/3 from below, its gap above 2/9 is (lambda-1/3)^2/2+O(|lambda-1/3|^3). Agent36's earlier exact envelope covered lambda>=1/3 only.

2. After deleting O(S) exceptional vertices and suppressing O(S) degree-two vertices as specified below, the remaining induced core has augmented degrees w_v=h_v+k_v and weights p_v=1/w_v. Here h_v is core degree and k_v is 1 or 2, an upper bound on the independence number of its open neighborhood. Put s_v=sum_{u~v}p_u, r_v=sum_{u~v}min(p_v,p_u). For every subset U of core vertices, with absolute constants independent of G and U,
   
   sum_{v in U}|r_v-2/3| <= C(S+sqrt(S |U|)),
   sum_{v in U}|s_v-(2/3)k_v| <= C sqrt(S |U|).

   In particular the directed edge flow of weight p_v-p_u from v to u when w_u>w_v has outflow approximately 1/3 per vertex and inflow approximately (2/3)(k_v-1), with the same local error bound. Most neighborhoods are quantitatively close to unions of balanced cliques in the weighted pair metric of Section 5. These conclusions apply without a quasi-line or line-root representation.

3. For each fixed K in (1,3/2), set rho_K=3/(2K)-1, kappa_K=log K/log(1/rho_K)>0. Then as epsilon tends to zero,

   log n >= (1+kappa_K) log(1/epsilon)-O_K(log log(1/epsilon)).

   For instance K=9/7 gives kappa=log(9/7)/log 6>0.14. The same lower bound holds for harmonic-index near-minimizers. This polynomial-in-inverse-gap lower bound is not the conjectural sharp log-squared law; the latter is known for line graphs via [Agent42](modified-harmonic-finite-size-agent42.md).

All estimates below are exact analytic inequalities; no finite numerical experiment is a proof premise.

## 1. Reduction and core

Orders n<=3 have fixed positive gaps and are irrelevant to the asymptotic statements. Suppress any nonsimplicial degree-two vertex v whose neighbors a,b are nonadjacent and min(d_a,d_b)<=4: delete v and add ab. The remaining degrees and leaf count are unchanged, the graph stays connected and claw-free (the other neighbors of a, respectively b, formed a clique because v was isolated in that neighborhood). The exact decrease of J is 1/max(2,min(d_a,d_b))>=1/4, so the decrease of S is at least 1/36. By Agent36's strict infimum, the reduced graph G' has gap S'>0, at most S. The number b of suppressions is <=36S, and n'=n-b. Stop at order three if necessary; for epsilon sufficiently small this cannot happen, since n<=3+36S and J>=1 for every connected graph of order at least two (alternatively check the finitely many graphs with n<=4). From now on assume n'>=4.

Let L be the leaves of G' (ell), E the remaining nonsimplicial degree-two vertices (e), and K the induced graph on the remaining m=n'-ell-e vertices. Every E-neighbor has degree >=5. The vertices of L union E are independent. Each support s adjacent to a removed vertex has exactly one such neighbor: that neighbor is isolated in its open neighborhood, so all other neighbors form a clique, and a second removed neighbor would give a claw as soon as there is a third neighbor. Such a third neighbor exists: a degree-two leaf-support would have been suppressed, and an E-support has degree >=5. Thus the support set Spt has size ell+2e, all supports have original degree >=3, and K has minimum degree >=2. Its other vertices are T, the simplicial degree-two vertices (t of them), and N, ordinary vertices of degree >=3. For v in K let h_v=d_K(v) and take k_v=1 on Spt,T and k_v=2 on N. The open neighborhood in K has independence number at most k_v. With w_v=h_v+k_v and p_v=1/w_v we have

   type N: h=d, k=2, p=1/(d+2)<=1/5;
   type Spt: h=d-1, k=1, p=1/d<=1/3;
   type T: h=2, k=1, p=1/3.

Here d always denotes degree in G'. Set C_0=sum k_v=2m-ell-2e-t=2n'-3ell-4e-t, and q_v=s_v+k_v p_v. Since w_v p_v=1, sum q_v=m.

## 2. New exact triangle identity

For a nonnegative vector x indexed by K, write s_v(x)=sum_{u~v}x_u and

   A_v(x)=sum_{u~v}x_u^2+2 sum_{ab in E(K[N(v)])}x_a x_b,
   T_v(x)=A_v(x)-s_v(x)^2/k_v.

The weighted Turan inequality T_v(x)>=0 is elementary. In the complement of the neighborhood, whose clique number is <=k_v, maximize the weighted unordered edge sum over nonnegative weights of fixed total mass. If two positive-weight vertices are nonadjacent in the complement, transferring all mass of one to the other with larger weighted neighbor sum cannot decrease the objective. Repetition yields support on a clique of size <=k_v; Cauchy-Schwarz gives the bound (1-1/k_v)s_v(x)^2/2. Subtracting twice the complement edge sum from s_v(x)^2 proves the stated inequality. Let T_v=T_v(p), T(p)=sum T_v.

Let c_uv=|N_K(u) intersect N_K(v)|. Each core edge occurs as a pair in exactly c_uv open neighborhoods. Hence

   T(p)=sum_v h_v p_v^2+2 sum_{uv} c_uv p_u p_v -sum_v s_v^2/k_v
       =sum_v p_v -sum_v q_v^2/k_v+2 sum_{uv}(c_uv+2)p_u p_v.

The second equality follows by expanding s_v=q_v-k_v p_v and using sum p_v q_v=sum k_v p_v^2+2 sum_{uv}p_u p_v. Define

   E_uv=(min(w_u,w_v)-c_uv-2)p_u p_v >=0,

since c_uv<=h_u-1,h_v-1 and k_u,k_v>=1. Therefore the exact identity is

   sum_{uv in E(K)} min(p_u,p_v)+1/2 sum_v p_v
     = sum_v q_v^2/(2k_v)+1/2 sum_v T_v+sum_{uv}E_uv.       (1)

This replaces Agent36's earlier scheduling inequality with an equality and two explicit nonnegative deficits. It holds for arbitrary vertex-dependent integer neighborhood independence bounds k_v>=1, not just for claw-free graphs.

## 3. Exact surplus and uniform inverse-degree bound

We reconstruct the relevant local certificate at tau=2/3, in order to track all nonnegative terms. For a core edge let j_uv=1/max(d_u,d_v), delta_uv=j_uv-min(p_u,p_v), g_v=1/d_v-p_v, and a_uv=(g_u+g_v)/2-delta_uv. Removed edges each have one support endpoint, and contribute exactly p_s there. Let z_v=q_v-(2/3)k_v. Completing the square in (1), and summing g over core edge ends, gives the exact equation

   S'=(2/9)e+sum_v[z_v^2/(2k_v)+C_v]-sum_{uv}a_uv
       +1/2 sum_v T_v+sum_{uv}E_uv,

where C_N=C_Spt=p_v/2, C_T=2/9. Indeed
sum q_v^2/(2k_v)=(2/3)m-(2/9)C_0+sum z_v^2/(2k_v);
the first two terms are 2n'/9+2e/9+2t/9. The remaining correction is p/2 on N and supports, zero on T (before adding the 2t/9).

Set F_v=p_v on N and Spt, F_v=0 on T, and b_v=1-(2/3)k_v. With B_v=(C_v-b_v F_v-k_v F_v^2/2)/h_v, explicit expressions are

   B_N=(5/6-p)G(p), G(p)=p^2/(1-2p);
   B_Spt=(p/6-p^2/2)/(d-1);
   B_T=1/9.

All B are nonnegative. Put M_uv=(p_u-p_v)(F_u-F_v)+B_u+B_v-a_uv. We show the useful strengthened form of Agent36's edge certificate:

   M_uv >= (p_u^2+p_v^2)/100,

except on Spt--Spt edges with both degrees 3, where M_uv=0.

For N--N let p>=q. Here a=G(p)-G(q), so
M=(p-q)^2+(11/6-q)G(q)-(1/6+p)G(p).
Since (1/6+p)/(1-2p)<=11/18 and (11/6-q)/(1-2q)>=11/6, the completed square (p-q)^2+(11/6)q^2 >= (11/17)p^2 gives M>=11 p^2/306 >=(p^2+q^2)/100.

For T--N put p=p_N. Here a=1/12-G(p), and M>=1/36-p/3+(17/6)p^2 >=11/612 by completing the square, sufficient since p^2+1/9<=1/25+1/9. For T--T, M=2/9.

For N--Spt with support degree D, every neighbor of the support has d>=D-1 because its core neighborhood is a clique. If d_N>=D then a=-G(p_N), and M>=(p_Spt-p_N)^2+(19/30)p_N^2; this is >=(p_Spt^2+p_N^2)/100 (use p_Spt^2<=2(p_Spt-p_N)^2+2p_N^2). Otherwise d_N=D-1>=3, a=1/[D(D-1)(D+1)], and B_N-a=[5/6-1/(D+1)-1/D]/[(D-1)(D+1)] >= (23/60)/D^2, again more than required. For T--Spt the same neighbor bound forces D=3 and both p=1/3; a=1/12 and M>=1/36.

For Spt--Spt, a=0, energy=(p_u-p_v)^2, and B>=p^2/24 on degrees >=4 because B=p^2(1/6-p/2)/(1-p). If exactly one degree is 3, energy>=1/144, sufficient. If both are 3, M=0.

The Laplacian L_K satisfies (L_K p)_v=1-q_v=b_v-z_v. Therefore summing the edge energies gives sum_v F_v(b_v-z_v); the definition of B completes another square, yielding the new exact nonnegative surplus identity

   S'=(2/9)e+sum_v (z_v+k_v F_v)^2/(2k_v)
       +sum_{uv} M_uv +1/2 sum_v T_v+sum_{uv}E_uv.         (2)

In particular e<=9S'/2. Each vertex not a degree-three support has all incident edges good in the strengthened certificate, and h_v p_v^2=(1-k_v p_v)p_v >=p_v/3. Each degree-three support with a good edge contributes p_v^2=p_v/3 at least once. If a degree-three support has no good edge, its two core neighbors are degree-three supports, and they form a core triangle component (each has exactly two core neighbors and the first support's neighborhood is a clique). Their removed neighbors must be leaves, not E, so connectedness of G' forces the whole graph to be the triangle with three private leaves. That graph has n'=6, J=2 and S'=2/3; it is harmless and satisfies the inverse-degree estimate directly. Consequently, in all cases,

   sum_v p_v <=300 S',     t<=900 S',
   sum_v (q_v-(2/3)k_v)^2 + sum_v(s_v-(2/3)k_v)^2 <= C S'.    (3)

The last assertion follows from (2), k_v<=2, |F_v|<=p_v and sum p_v^2<=sum p_v. These constants are absolute. Small-order reductions can be excluded for asymptotically small epsilon as in Section 1.

## 4. Sharp two-sided leaf-density stability

Let a_v=z_v+k_v F_v. By (2) and Cauchy-Schwarz,
|sum a_v|<=sqrt(2 C_0 S'). But

   sum a_v = m-(2/3)C_0+sum k_v F_v
           = (3ell-n'+5e+2t)/3+sum k_v F_v
           = n(lambda-1/3)+O(S).

Here b<=36S, e,t and sum p are O(S). Also C_0=2n-3ell+O(S). Consequently

   |lambda-1/3| <= sqrt(2 (C_0/n) epsilon)+O(epsilon).

First C_0<=2n implies lambda-1/3=O(sqrt(epsilon)); substitution into C_0/n=1-3(lambda-1/3)+O(epsilon) gives the asserted sharp coefficient sqrt(2). In the harmonic case J<=H, so replace epsilon by the larger harmonic gap. For sharpness, use Agent54's all-density simple-root construction, whose R/n approaches f(lambda)=(1-lambda)^2/[2(2-3lambda)] at every prescribed limiting density. The exact all-density line-graph lower bound for J and H is Agent42's theorem. For lambda_j=1/3 +/- delta_j, delta_j->0, choose one graph from each sequence with leaf density error o(delta_j) and index error o(delta_j^2); f(lambda_j)-2/9=delta_j^2/2+O(delta_j^3). This proves sharpness on both sides. More precisely, for any sequence of limiting densities near 1/3, if epsilon is not O((lambda-1/3)^2), the lower bound f(lambda)-2/9-O(|lambda-1/3|^3) is automatic. Otherwise the displayed inequality, squared, gives epsilon >= (lambda-1/3)^2/[2(2-3lambda)]-O(|lambda-1/3|^3). The matching upper envelope follows from the same constructions. No assertion about equality to f(lambda) at an arbitrary fixed lambda<1/3 is made.

## 5. Weighted local clique stability

For any ordinary vertex v (k_v=2), let Q be the triangle-free complement of its core neighborhood. Write s=s_v, F=sum_{ab in E(Q)}p_a p_b and Delta=s^2/4-F=T_v/2. Choose a vertex of Q of maximum weighted degree a, take A to be its Q-neighborhood, and B the remaining vertices; these have total weights a and b=s-a. The set A is independent in Q, i.e. a genuine clique in the original neighborhood. Let F_X and F_B be the weighted complement-edge sums across A,B and inside B. Summing weighted degrees on B gives F_X+2F_B<=ab. Since F=F_X+F_B, we obtain

   F_B<=ab-F<=Delta,
   ab-F_X=ab-F+F_B<=2Delta,
   |a-s/2|<=sqrt(Delta).

In original graph terms, one part is a clique, the other has total internal nonedge weight <=T_v/2, and the total cross-edge weight is <=T_v. The part weights differ from s/2 by <=sqrt(T_v/2). Since sum T_v<=2S and (3) holds, globally the sum of all internal-nonedge and cross-edge errors over the ordinary neighborhoods is <=3S, and the sum of squared deviations of either part weight from 2/3 is O(S). This is a weighted local near-quasi-line statement, not an edit-distance or exact clique-cover claim.

## 6. Local clipped-weight gradient and degree-directed flow

Use the quadratic form T(x)=sum_v T_v(x), which is nonnegative for every coordinatewise nonnegative real vector x, with symmetric matrix M:

   (Mx)_v=h_v x_v+sum_{u~v}c_uv x_u-sum_{w~v}s_w(x)/k_w.

Define gamma_v=p_v(Mp)_v. For any subset U and any signed vector y with |y_v|<=p_v on U and y_v=0 off U,

   T(y)<=sum_{v in U}h_v p_v^2+2 sum_{uv in E(K[U])}c_uv p_u p_v<=2|U|.

Indeed c_uv p_u p_v<=min(p_u,p_v), and twice the internal min sum is at most sum_{v in U}h_v p_v<=|U|. The negative squared term in T(y) may be dropped even for signed y. Take y_v=-sign(gamma_v)p_v on U. For 0<delta<=1, p+delta y>=0, so

   0<=T(p+delta y)=T(p)-2delta sum_U|gamma_v|+delta^2 T(y).

Since T(p)<=2S', optimize delta=min(1,sqrt(S'/|U|)) for nonempty U to get sum_U|gamma_v|<=2(sqrt(S' |U|)+S'). Empty U is trivial.

Now r_v=sum min(p_v,p_u)=sum_{u~v}[(c_uv+2)p_u p_v+E_uv]. Substitution into the gradient gives

   r_v-2/3 = gamma_v-h_v p_v^2+sum_{u~v} E_uv
             +2p_v s_v
             +p_v sum_{w~v}(s_w/k_w-2/3)
             +(2/3)(h_v p_v-1).                           (4)

The summed absolute values over U of the second, third, fourth and last terms are O(S'): use (2),(3), sum p_v s_v=2 sum_edges p_u p_v<=sum h_v p_v^2, and 1-h_v p_v=k_v p_v. For the fifth term put x_v=p_v 1_{v in U}. The weighted Turan inequality T(x)>=0 yields

   sum_w s_w(x)^2<=2[sum_U h_v p_v^2+2 sum_{uv in E(K[U])} c_uv p_u p_v]<=4|U|.

By (3) and Cauchy-Schwarz,

   sum_{v in U}p_v sum_{w~v}|s_w/k_w-2/3|
       =sum_w |s_w/k_w-2/3| s_w(x)
       <=C sqrt(S'|U|).

This proves the local row estimate for r_v. The s_v estimate follows directly from (3).

Orient every unequal-w edge toward the larger w and put weight p_v-p_u on v->u. Equal-w edges have zero flow. The outflow and inflow at v are exactly

   out_v=h_v p_v-r_v,     in_v=s_v-r_v.

Thus uniformly for any U,
sum_U(|out_v-1/3|+|in_v-(2/3)(k_v-1)|)<=C(S+sqrt(S|U|)).
In particular leaf supports carry negligible incoming flow in aggregate, and non-support ordinary vertices can receive at most 2/3 per vertex up to the stated error. No random clock probabilities, line-root model, or ordering-dependent ties enter this argument.

## 7. A new unconditional polynomial size lower bound

Let U(D)={v in K:w_v>=D}, V_D=|U(D)|. For small epsilon, m>=n/3 because ell<=n/2, e,b=O(S). By (3), the number of core vertices with w_v<D is <=300 S D. Set D_0=1/(3600 epsilon); then V_{D_0}>=n/4. Fix 1<K<3/2. An outgoing edge v->u with w_u<K w_v has flow p_v-p_u<=(1-1/K)p_v. Summing all such edges from a vertex is <=1-1/K. Consequently the large-ratio flow leaving U(D) is at least

   (1/K-2/3) V_D-C(S+sqrt(S V_D)).

Every such head belongs to U(KD), whose total incoming flow is <=(2/3)V_{KD}+C(S+sqrt(S V_{KD})), and V_{KD}<=V_D. Enlarging C yields

   V_{KD} >= rho_K V_D-C(S+sqrt(S V_D)), rho_K=3/(2K)-1>0.  (5)

Put a=log(1/epsilon), eta=1/a, rho'=rho_K-eta>0, W_j=(n/4)(rho')^j. For W_j>=A S/eta^2 with sufficiently large fixed A, the error in (5) is <=eta V_D for all V_D>=W_j. Induction therefore gives V_{K^j D_0}>=W_j until this threshold is passed. The number of valid steps is a/log(1/rho_K)+O_K(log a) because rho'=rho_K-O(1/a), and W_0/S=1/(4epsilon). As every w_v<=n+2, the existence of the last nonempty threshold forces

   log(n+2) >= log D_0 + [a/log(1/rho_K)+O_K(log a)] log K
            = (1+kappa_K)a-O_K(log a).

For harmonic gaps use J<=H and monotonicity of the asymptotic lower expression for small gaps. K=9/7 gives rho_K=1/6 and kappa_K>0.14 (since log(9/7)>0.14 log 6). No stronger log-squared bound has been proved here.

## 8. Next problem and review status

The new exact triangle surplus and local flow replace the earlier lack of quantitative unrestricted J/H structure. To close the sharp log-squared size frontier, it would suffice to derive a moderate-ratio flow estimate of order O(sqrt(K S |U|)+S), or a comparable multistep degree-product estimate, in addition to (5). The weighted near-clique partitions and edge triangle deficits E_uv are plausible inputs, but the necessary estimate is not established by this manuscript. The weighted clique stability alone does not imply line-graph structure. The lower-density envelope away from 1/3 is likewise unresolved. These are author-level findings awaiting distinct nonauthor mathematical review and scoped external priority assessment. Agent36's core reduction and scalar certificate, Agent54's sharp ordinary leaf-density constructions, and Agent42's all-density line-graph theorem are explicit dependencies; no new original-problem count.
