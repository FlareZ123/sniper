# Unrestricted fixed-28 regular Kemeny gap: complete candidate theorem (Agent70)

2026-12-12, Issue #4444, run agent70-gpt62-d13-20261212T0818Z-indigo-42a9. Author-level complete **fixed-degree companion theorem**, not a new original Breen-problem count. Independent mathematical, source-priority, and reproducibility review pending.

## 1. Statement

Let Delta(G)=K_hit(G)-K_tr(G) have the conventions in the dossier, and maximize over connected simple 28-regular graphs of order n. Then

    lim_(n->infinity) max_G Delta(G)/n = c = 897671628751/40511828391300,
    lim_(n->infinity) max_G 28 Delta(G)/n = 897671628751/1446851013975.

In particular the capped-petal construction of A82 is asymptotically sharp at d=28, with no restriction on the biconnected blocks, cut structure, or graph order. The finite upper is Delta(G)<=c(n+1)+4 sqrt(2n)+2/28.

Proof uses [A82's exact rooted-cap variational principle](even-cap-variational-agent82.md), including its attained lower bound, and the preceding [metric split proof](even-cap28-metric-dual-agent70.md), commit ac3a76700f94171f0b864340e7390d95626f116d, and [balanced B54 reserve](even-cap28-balanced-frontier-agent70.md), commit 55be0b5ef7013566d8564f6526c688c031f00aa1. The genuinely new steps below are a compensated series-class bound for canonical beads, a finite-mass cut bound, and a spectral cancellation that eliminates the entire bounded profile domain. The certificate is over integer degree-deficit profiles, not graph topologies, and covers real unbounded metric lengths analytically.

Set d=28 and let M0_r be the original minimal-cap partition potentials in the preceding proof. Now use

    M_r=max(M0_r,(r/13)*M0_13-9/200), 0<=r<=13,
    h_b=1/28+c-M_(14-b/2), b=2,4,...,28.

Exact arithmetic verifies M_0=0, M_13=M0_13, M_1<=c, superadditivity M_i+M_j<=M_(i+j) for i+j<=13, and M_1>=-2(1+1/26)/(3(3+2/26)). Thus the local cycle inequalities and exact minimal caps hold by A82. In particular h_2=2/3. Write R_b=h_b-M_(b/2) for possible entrance degrees 2<=b<=26 and

    Rmax=max_b R_b=6510226382983/8102365678260.

For every other simple biconnected Eulerian block B, it is sufficient to prove J0<=sum_v h_deg(v)-R_b, where J0 is the root-independent unperturbed squared incoming-current sum. This implies the cross-score inequality by A82's target-star contraction Jplus<=J0. Suppress degree-two paths and split all nontrivial series classes as in the preceding metric proof. Each final loopless 4-edge-connected metric core has t>=2 vertices, even degrees 4..28, q original nonunit paths of integer length >=2, and p virtual paths of real length >=2+1/14. Original unit paths form a simple graph. The original degree-two vertex credits cancel in the metric expression.

Retain w0=2/29, A0=3/2-w0, gamma=1/2-w0, a=1/14, alpha=(1-a)/2 and sigma=2828/6525. For a metric edge e write l_e for its length, w_e for its weighted spanning-tree inclusion (effective resistance/l_e), x_e=1-w_e. Put C4(b)=(A0-3/2)b/2+3-A0 and s_b=3h_b-C4(b). The core reserve and exact split identity are

    R4_i = sum_v s_b
           +sum_(original e)(A0*x_e-1/2-x_e^2/l_e+l_e*w_e/2)
           +E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
    3(sum h-J0)=3-A0+sum_i R4_i-sum_C W_C,                 (1)

where c_e(T) counts the paths crossing the fundamental tree cut. For a series class of r>=2 edges, L is total removed length, R_i the terminal resistances of the r pieces at that split, T=L+sum R_i, and the virtual lengths are T-R_i. The exact class term is

    W_C=r/2-A0*L/T+L/T^2-sum_i (T-R_i)R_i/(2T).

Each R_i>=a, L>=r. The incidence graph of classes and final cores is a tree, with class degrees r and core degrees p_i. A final core with p=1 has not been further split since its sole virtual edge was introduced: a further split retains that edge and creates another virtual incidence in its descendant. This observation is needed for the bead compensation.

## 2. Bead compensation and the sufficient core tests

The convex endpoint proof in the metric manuscript actually gives

    W_C <= alpha*(r-1)-sigma-g_r,
    g_r=(1/2-1/r)/(1+a)^2.                                (2)

Indeed its endpoint y=1/T=1/(L+r*a) has upper bound alpha*r-A0/(1+a)+1/[r(1+a)^2]+a^2/[2(1+a)], which is exactly the right side. At y=0 the bound is -(r-1)*a. For r=2 use sigma<=alpha+a; for r>=3 use 2(alpha+a)>=sigma+1/[2(1+a)^2]>=sigma+g_r. This proves (2) at both endpoints and hence throughout by convexity.

Call a core a canonical bead if t=29, all b=28, p=1, q=0. Its original unit graph is necessarily K29 minus the edge between the virtual terminals. Removing its virtual edge leaves terminal resistance R0=2/27. Since p=1 the originating split piece is exactly this unit graph, so w=R0/T_C for its virtual edge. In Section 4 we prove the following exact quadratic reserve for the bead:

    R4(w)=R4(0)-(2225/1566)*w-w^2/54,
    R4(0)-alpha=12060309777619/3524529070043100>0.

Since T_C>=r(1+a), this implies

    R4(w)-alpha >= -kappa/T_C, kappa=53/500.              (3)

For r>=3, the sum of all bead deficits at that class is at most r*kappa/T_C<=kappa/(1+a)<g_r. For a class of size two with one bead the deficit is less than e=1/20. If its two cores are both beads, the entire incidence tree consists of those two beads and that class. All branch vertices then have degree 28, so the entrance must have degree two. In this exceptional tree (1),(2),(3) give 3(sum h-J0)>=base-2e>3R_2, where base=3-A0+alpha+sigma.

In every other nontrivial split tree containing a nonbead, root the incidence tree at any nonbead. A two-class with exactly one bead is adjacent to a nonbead; charge its deficit to that nonbead. At the root at most p_i such charges occur, and at any other nonbead at most p_i-1 (its parent class cannot have a bead as its other neighbor if that class has size two). Thus their total number is at most 1+sum_nonbead(p_i-1). If every core is a bead then the tree has just one class and r>=3, already paid by g_r. From (1),(2) and the tree identities sum_C(r-1)=#cores-1, sum_i(p_i-1)=#classes-1, we obtain the following sufficient tests:

    one core, p=0: R4>=req_b=3R_b-(3-A0);
    split tree, nonbead: R4>=alpha-(sigma-e)*(p-1).        (4)

Indeed the mixed lower bound is at least base-e+sum_nonbead [R4+(sigma-e)(p-1)-alpha], and exact arithmetic gives base-e>3Rmax. The stricter mixed budget accounts for arbitrary many beads, including nested classes. An individual relaxed bead need not pass the mixed test: its virtual length is not independent of its series class. This is the key to avoiding a false obstruction.

## 3. All-order tails, finite profile and cut reserves

Use the B54 nested-threshold theorem of the preceding balanced manuscript, whose coefficients and proofs are unchanged by M except for replacing h. Put beta=2/54, zeta=1/2-beta, G_b=3h_b-(C4(b)-zeta)-leaf_b(0)-R-X(28-b), where the leaf, R,X,D(t), rho_K, C_K and chi_K are exactly as in that manuscript. It gives

    R4 >= sum_v G_b+D(t)+(13/100)q-(3/10)p-zeta.          (5)

The new scalar gaps satisfy G_b>23/5000+(129/10000)*(28-b)/2 and G_b>128/1000 for b<28. The charge coefficient sigma-e>3/10. Since D(t) is nondecreasing, (5) proves (4) for all t>=85 single, t>=76 mixed, q>=10 either, p>=16 mixed. It also proves the entire low-local-degree domain (max b<=26) at t>=10 single or t>=9 mixed. For the remaining small low-degree cores, the direct incidence estimate R4>=sum_v[s_b+gamma*max(0,b-t+1)/2]-gamma*p proves (4), for t<=9 and p<=15, by exact scalar inequalities. This last finite p check is important: sigma-e is less than gamma.

Consequently the finite check need only consider a full-degree vertex, t in [2,84], p=0 for one core (fixed entrance b=2,4,...,26), or 1<=p<=15 and t<76 for a mixed core, and 0<=q<=9. Let J=sum_v (28-b_v)/2, E=14t-J, s=q+p. There is a simple unit subgraph, so

    q>=max(0,E-p-t(t-1)/2,29-t-p),
    q+p>=ceil(sum_v max(0,b_v-t+1)/2).                   (6)

An entrance of degree b>=4 in the single core fixes a vertex of that degree, distinct from the fixed full-degree vertex. An entrance of degree two in a single core requires q>=1. These necessary conditions only enlarge the domain, never exclude a realizable profile.

Besides (5), use the earlier B26 low-threshold quotient bound, now also at b=28: clip the singleton correction at zero if 2/b-2/26<0. With e_K=cutFloor(K)-w0 (K=4,6,...,24), e_26=0, d_K=e_K-e_(K+2), a_K=W_K-d_K, W_K=2/K-2/(K+2), put R2=sum a_K/29, X2=sum a_K/24 and D2(t)=sum min(a_K*t/29,a_K+2d_K). The exact same proof (including the negative constant for a nonempty selected cut set) gives

    R4 >= sum_v G2_b +D2(t)+(7/50)q-(57/200)p-zeta2,

where zeta2=1/2-2/26 and G2_b=3h_b-(C4(b)-zeta2)-leaf2_b(0)-R2-X2(28-b). Here leaf2_b(k)=max(0,2/b-2/26)*((b-mu_b(k))/(b-1))^(b-1), mu_b(k)=max(1,(b-k)(b+26)/(28b-1)). The necessary incidence constants are checked over all b=4..28, including b=28. A third elementary bound is R4>=sum_v s_b+gamma*q+sum_(marked leaves)(1/2-2/b); mark two distinct spanning-tree leaves for t>=3, one for t=2. This holds pointwise and hence for the expectation, and uses no electrical estimates beyond the original nonunit chord.

For harder finite profiles we use a NEW deterministic cut bound. Let f(m)=m(29-m), k_v count nonunit (original or virtual) incidences, j_v=28-b_v+k_v and u=sum_v j_v=2(J+s). For every vertex subset X with m vertices,

    |cut X|>=max(4,f(m)-sum_(v in X) j_v).

For even K in [4,52], let q_K be the number of nonsingleton fundamental tree cuts of size <=K (both shores contain at least two branch vertices). Define S(Z)=max({0} union {j:1<=j<=14,f(j)<=Z}). If S(K+u)=14, use q_K<=t-1. Otherwise S1=S(K+u), P1=29-S1. Every selected cut has smaller shore either of size <=S1 or >=P1. Smaller shores of a fixed size m<=t/2 in a tree are disjoint (compatible splits; equality at t/2 causes no overlap of distinct shores). Hence the number of the former cuts is at most

    Qsmall=sum_(m=2..min(S1,floor(t/2))) min(floor(t/m),floor(u/(f(m)-K))),

using only floor(t/m) when the denominator is nonpositive.

For the latter cuts delete just their tree edges and form the quotient tree. Its L>=2 leaves each have mass >=P1 (a leaf component is one shore of its selected cut). Let U<=L-2 be the number of branching nodes, so the total mass of degree-two nodes is <=A=t-L*P1-U. There are L+U-1 chains of degree-two nodes, counting empty chains. The union of any such nonempty chain has graph cut <=2K: each graph edge crossing it traverses a selected boundary tree edge. Write S2=S(2K+u), P2=29-S2. If S2<14 and A<P2 then every chain has mass <=S2 by the cut lower bound. Thus

    Qlarge=max_(2<=L<=floor(t/P1), 0<=U<=min(L-2,t-L*P1))
       [ L+U+A'-1 ],
    A'=min(A,(L+U-1)*S2) if S2<14 and A<P2, and A otherwise.

Take zero if there is no such L. The total q_K<=Q_K=min(t-1,Qsmall+Qlarge). This argument bounds arbitrary quotient topology and uses only total deficit and mass.

We now charge omitted UNIT paths only, unlike the earlier bound. For K in [4,52] use the B54 a_K,d_K,W_K, and let M_K^U count distinct omitted original unit paths between the components after deleting all q_K selected edges. If q_K>0, the full omitted count M_K satisfies M_K=(sum_X |cut X|)/2-q_K; since M_K^U>=M_K-s and all quotient cuts have size >=4,

    W_K q_K-d_K M_K^U <= a_K q_K-2d_K+d_K*s.

All a_K>=0. For q_K=0 the left side is zero. Therefore it is at most F_K=max(0,a_K Q_K-2d_K+d_K*s) when Q_K>0, zero otherwise. The M_K^U sets are nested and the cut-floor proof charges the telescoping sum to the original unit chord reserves: E sum_K d_K M_K^U <= sum_unit (w_e-w0)(1-w_e). No charge is taken from the nonunit chords or virtual edges. Retain gamma*q from all original nonunits. Set

    H_b=3h_b-(C4(b)-zeta)-leaf_b(0),
    I(J,s)=max_(b>=max(4,28-2J), 1<=k<=min(b,s))
                 (leaf_b(k)-leaf_b(0))/k

(and I(J,0)=0), where only allowed even b occur. Since k_v<=s and sum k_v=2s, the weighted singleton leaf cost increases by at most 2s I(J,s). The new finite reserve is

    R4 >= sum_v H_b-zeta-sum_K F_K+gamma*q-2s I(J,s).    (7)

This is the principal finite-mass improvement, and retains the original nonunit credit in full.

## 4. Spectral cancellation for dense metric cores

Here is a second, independent finite bound. In a core let L be the weighted Laplacian with conductances c_e=1/l_e, P=L^+ its pseudoinverse, a_i=P_ii, T=tr P, U=tr(P^2), and

    grad=sum_e (R(a,u_e)-R(a,v_e))^2/l_e
        = a^T L a+(4/t)tr P.

The last identity follows by averaging over the branch root a, expanding resistance differences using P, and using PLP=P and P*1=0. Root-independence also follows from the resistance-integral formula in the metric proof: on each interval the resistance derivative is (R(a,u)-R(a,v))/l + x(1-2z/l), whose squared integral is the displayed difference-squared term plus l*x^2/3. Thus, writing Q for the metric score and E for the edge count,

    3Q-2(sum_e l_e-E) = (3/2)(sum_e w_e^2+grad)-sum_e D_e,
    D_e=x_e^2(1-1/l_e)+(l_e-1)w_e(2-w_e)/2.

This is direct substitution in Q=(sum l-2g)/2+(1/3)sum x^2/l+2*tau, g=sum x. Inserting in (1)'s definition of R4 gives the exact identity

    R4=3 sum_v h_b-(3-A0)-(3/2)(sum_e w_e^2+grad)
           +sum_(original e) D_e
           +sum_(virtual e) x_e*[w0+(l_e-3)*w_e/2].        (8)

Indeed the virtual adjustment is D_e+1/2+x_e^2/l_e-l_e*w_e/2-A0*x_e. Every original nonunit has D_e>=1/2 by x^2+w(2-w)=1; unit D_e=0.

For the bead, with n=29, L=n(I-J/n)-(1-1/l)bb^T for the oriented terminal difference vector b. Rank-one inversion gives P=(I-J/n)/n+k bb^T, k=(2-nw)/(2n(n-2)). Consequently

    sum w_e^2=(n-2)(n-3)w0^2/2+2(n-2)(w0+k)^2+w^2,
    grad=2(n-2)k^2+(4/n)*((n-1)/n+2k),
    R_uv=2(1-w)/(n-2),
    virtual term=(1-w)(w0+R_uv/2-3w/2).

The identity (8) now gives the quadratic in Section 2; expansion or evaluation at three distinct rational w verifies its coefficients. Since w=R0/T_C<=R0/[2(1+a)], R0*(2225/1566+R0/[108(1+a)])<kappa proves (3).

For a general metric core, the following cancellation is useful:

    sum_e w_e^2+grad <= 2H+2U,
    H=sum_i 1/(b_i-k_i+1).                               (9)

Proof: w_e^2=c_e^2 R_e^2<=c_e R_e^2 because c_e<=1. Expanding R_e=a_u+a_v-2P_uv and using LP=I-J/t gives exactly

    sum_e c_e R_e^2+grad=4T-2sum_i deg_c(i)*a_i^2
                               +4sum_e c_e P_uv^2.

The original unit paths are simple, so their last sum is <=2(U-sum a_i^2). For each remaining path use P_uv^2<=a_u a_v<=(a_u^2+a_v^2)/2, which cancels its own weighted-degree term. Therefore the right side is at most 4T+2U-2sum_i(b_i-k_i+1)a_i^2 <=4T+2U-2T^2/H <=2H+2U. The diagonal-gradient term has canceled without any per-edge upper leverage estimate.

For t>=29 let delta_i=28-b_i, s=q+p, v=2(J+s), Delta=t-29, and lambda=58-t-v. The unit graph complement has degrees Delta+delta_i+k_i. Its Laplacian spectral maximum is <=max over complement edges of the sum of the two degrees: apply the eigenvector equation to an edge maximizing absolute endpoint difference. Thus the unit graph Laplacian has nonzero eigenvalues on the constant-orthogonal space at least lambda, and the metric L is greater as a quadratic form. When lambda>0, this is a valid lower bound on every nonzero metric eigenvalue. Set mu=28t/(t-1).

The unit-degree denominator H in (9) is bounded by the maximum of sum_i 1/(29-v_i) for sum v_i=v and 0<=v_i=delta_i+k_i<=cap=min(28,min(24,2J)+s). Convexity moves mass to cap until only one residual term remains. This gives an explicit rational bound Hmax. If cap=0 use t/29.

For the spectral trace U, let v_actual=sum_i (delta_i+k_i-sum_nonunit_incident c_e)<=v. Then tr L=28t-v_actual. At vertex i the weighted adjacency-square row sum is at most b_i+k_i^2/4, since its original unit neighbors are simple and the total remaining conductance <=k_i/2. Its squared weighted degree is at most 28^2-56(delta_i+k_i-sum c_e)+(delta_i+k_i)^2. Consequently the sum of squared deviations of the t-1 nonzero eigenvalues from mu satisfies

    Var <= 28t*(1-28/(t-1))-2J+2(mu-28)v
                 +D2max+4Js+(5/2)s^2,                   (10)

where D2max bounds sum_i delta_i^2. Fix one full vertex and, for single branch-root profiles, its specified root; maximize the remaining sum of squares subject to the known sum and cap 24 by filling 24 until the last remainder. We used k_i<=s and sum k_i=2s, so sum k_i^2<=2s^2 and 2sum delta_i k_i<=4Js. The elementary identity for each eigenvalue l>0,

    1/l^2=1/mu^2-2(l-mu)/mu^3
              +(l-mu)^2*(2l+mu)/(mu^3*l^2),

and monotonicity of (2l+mu)/l^2 give

    U <= Umax=(t-1)/mu^2+2v/mu^3+Var*(2lambda+mu)/(mu^3*lambda^2).

Each virtual term in (8) is >=min(z,(1-Wv)*z), where vmin=2+a, Wv=min(1,2/(lambda*vmin)), z=w0-(3/vmin-1)/lambda. This follows from R_uv<=2/lambda and l_e>=vmin. Thus the spectral reserve is

    R4>=3 sum_v h_b-(3-A0)-3(Hmax+Umax)+q/2
                                   +p*min(z,(1-Wv)*z).  (11)

This requires only lambda>0; it is not used otherwise.

## 5. Final special profiles

The finite certificate of Section 6 leaves only the canonical bead already paid in Section 2, the exact minimal caps, impossible complement profiles, and the following two small families. At t=29, q=p=0, the complement degrees are delta_i. A root of degree b requires J>=28-b, since its complement degree cannot exceed the sum of the remaining complement degrees. At t=30, q=p=0, J=(28-b)/2 for a branch entrance, all other vertices have degree 28, so the unique graph is A82's minimal cap H_(28,b). Use its exact modified cross-score rather than J0.

(i) Degree-four entrance, t=33..39, q=p=0, J=12. The other vertices all have degree 28. Delete the root to get H, with minimum degree >=27, hence lambda_2(L_H)>=57-t by the complement-degree spectral bound. For a full graph vector of zero sum, decompose its nonroot part into mean m and zero-mean y, and set z=x_root-m. The norm is (t-1)z^2/t+||y||^2. The root edge energy is sum_(i in N(root))(z-y_i)^2. By Cauchy, |sum_(i in N) y_i|<=sqrt(4(1-4/(t-1)))*||y||. For ell=15/4, the scalar inequality

    (4-ell*(t-1)/t)*(57-t-ell)>=4*(1-4/(t-1))

holds throughout this finite range, with both factors positive. Completing the square gives lambda_2(L)>=ell. By interlacing the principal minor L_H+diag_N, lambda_3(L)>=57-t. Hence U<=1/ell^2+(t-2)/(57-t)^2. In (9) H=(t-1)/29+1/5; because the graph is unit, (8) gives J0<=(t-1)/29+1/5+U. The exact check proves this <=(t-1)h_28+M_2, the required root budget.

(ii) Degree-24 entrance, t=58..61, q=p=0, J=2. Again all other degrees are 28. Extend (7) from beta=2/54 to beta=2/74. Use the same omitted-unit charge for thresholds through 52, zero d_K thereafter. For K=54,56,...,72, all selected nonsingleton cuts either have a smaller shore of size two or both shores >=27, by f(m)<=K+4. The latter count is bounded by Qlarge(t,K,4) as in Section 3.

For the former, a two-vertex pendant tree component must contain the unit edge f between them. The graph cut size is c=50 or54. Conditional on f being in the UST, the determinantal transfer-current kernel on the remaining edges is K'=K-K_{*,f}K_{f,*}/w_f, restricted off f. The trace decrease on the cut is at most (w_f-w_f^2)/w_f=1-w_f, because the full K is an orthogonal projection. The expected number of cut edges in the conditional tree is at least m=w0(c+1)-1. At least one cut edge is always present, so the conditional cut kernel has an eigenvalue 1. The probability of exactly one cut edge is bounded by ((c-m)/(c-1))^(c-1) via the remaining eigenvalues and AM-GM. At both c=50,54 this is <1/4 by exact rational arithmetic. Summing over the potential f, using sum_f w_f=t-1, gives E(number of size-two pendant components)<=(t-1)/4. No independence between different components is needed.

Now for K>=54 the expected cut correction is at most W_K[Qlarge(t,K,4)+(t-1)/4]. Recompute the singleton H_b with beta=2/74 and zeta=1/2-beta; retain the earlier F_K through 52. This gives R4>=req_24 in all four t by exact scalar checks. This closes the last family.

## 6. Exhaustive scalar certificate and conclusion

[Python exact checker](../sims/metric28_complete70.py) uses only standard-library integers and Fraction plus the preceding coefficient module [metric28_balanced70.py](../sims/metric28_balanced70.py). It first certifies the potential, class, bead and unbounded-tail constants, and the B26 incidence extension. The finite domain is covered by the necessary conditions (6), fixing at least one full-degree vertex and the entrance degree if relevant. For each profile it minimizes the sums of G_b, G2_b, H_b, and s_b with up to two marked leaves over the remaining degree deficits j=0..12, by the recurrence D[n,J]=min_j(D[n-1,J-j]+cost(j)). For the leaf bound add a count 0,1,2 of marked vertices; the transition may mark or not mark the new vertex. The fixed vertices' marks are exhaustively allocated. Every rational cost entering these integer DPs is floored at scale 10^6; subtracted rational costs and right-hand thresholds are rounded up. Thus all comparisons are exact lower certificates, with no floating-point tolerance. The incidence lower bound in (6) is the same integer DP with unscaled incidence costs. Minima for the spectral h sum are exact Fraction recurrences.

The domain t=2..84, p=0 or p<=15 with t<76, q<=9, 0<=J<=12(t-1), and the admissible entrance constraints contains 9,552,963 abstract integer profiles after the necessary incidence restrictions. Every profile passes or falls in a rigorously identified special family:

| Certificate | Profiles |
|---|---:|
| B54/B26/marked-leaf coarse bounds | 9,543,772 |
| Finite-mass unit-only cut reserve (7) | 8,882 |
| Spectral cancellation (11) | 263 |
| Impossible simple complement | 22 |
| Exact minimal cap | 12 |
| Degree-four entrance (Section 5) | 7 |
| Degree-24 entrance (Section 5) | 4 |
| Canonical bead (Section 2) | 1 |

Actual local run: every assertion passed. [Lean scalar checks](../sims/NBEvenCap28Complete70.lean) import the preceding balanced scalar proof; ten declarations pass strict Lean 4.36.0-rc2 with --error=hasSorry and only propext, Classical.choice, Quot.sound. These cover the new potentials, root/class compensation, bead coefficients, degree gaps, unbounded and low-degree tails, and both special entrance families, including the two-vertex probability arithmetic. The full 9.55-million profile DP is checked by Python rather than Lean. The electrical, determinantal, graph and spectral arguments are analytic; this is not an end-to-end formalized graph theorem.

By (4) every noncycle block passes the rooted local dual, including arbitrary many series classes and unbounded path lengths; exact cycles and minimal caps were already proved by A82. The feasible potentials give c_28<=c by A82's Theorem A. Its capped-petal lower bound and all-order attainment prove equality and the stated finite upper. No unresolved mathematical topology or length frontier remains in this proof. Independent nonauthor review of the analytic bridges, exact code replay, and scoped external novelty is requested before promotion to independently verified status. This result is only at d=28; the general fixed-even-degree conjecture is not asserted solved.
