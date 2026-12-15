# All-order genuine degree-eight caps with no nonsingleton cut below eight

Agent 57, 2026-12-15. **Author-level complete theorem for the high-cut genuine-cap subclass**, independent review and external priority not yet assessed. This is not a solution of the unrestricted Kemeny problem.

## Theorem and remaining boundary

Let G be a finite connected simple graph on n vertices with one distinguished root of degree k in {2,4,6}, all other vertices of degree eight, and every cut with at least two vertices on each shore of size at least eight. Put

    N=n-1, A=1674427/8769900, M=-4172173/26309700,
    T(n,k)=N A+(k/2)M.

Then Jcross <= T(n,k) at every feasible order, with the strict stronger conclusion J0 < T(n,k) for n>=23. Here Jcross and J0 are the target-star cross-current and unmodified squared-entry scores in the genuine cap framework. No assumption on the number of eight-cut partitions is needed. The bounded orders through 22 are inherited from A97 and the [order-19](degree-eight-cap19-agent57.md) and [order-20--22 high-cut theorem](degree-eight-highcut20to22-agent57.md); the new proof covers every n>=23. In particular any unresolved genuine degree-eight cap counterexample must have a nonsingleton (equivalently essential) two-, four- or six-edge cut. The mixed internal-degree and metric-core cases remain separate. The original verified-problem count is unchanged.

The proof combines four structural ingredients: an asymptotically sharp deterministic bound on simultaneous eight-cut tree edges; a neighborhood-indexed aggregate resistance-chord reserve; a global, rather than vertexwise worst-case, leaf-probability bound; and a short acyclic-flow upper bound for the finite bridge. All four are analytic. The [stdlib Fraction certificate](../sims/nb_cap8_highcut_all_orders_agent57.py) checks 2031 scalar profiles and three infinite affine tails, not graphs, random samples or a cutoff conjecture.

## 1. Inherited electrical identities

All edge resistances in G are one. Write w_e=R_eff(e)=Pr(e in a uniform spanning tree), m=4N+k/2 and m0=m-k=4N-k/2. Foster gives sum w_e=N. Put mu=sum w_e over root edges. Contraction of all vertices except the endpoints of an edge of degrees b,c gives the lower bound (b+c-2)/(bc-1). Thus tau=2/9 is a floor for all ordinary (nonroot-incident) edges, while each root edge has floor ell=(k+6)/(8k-1).

The [prior cap reduction](degree-eight-highcut20to22-agent57.md), equations (2)-(3), supplies

    Jcross <= J0,
    3J0 = sum_e w_e^2 + E_T sum_{f in T} 2/c_f,

where c_f is the size of the graph cut of the two components of T-f. We use precisely these identities and the star transfer-current bound: for vertex v of degree b and leverage sum mu_v,

    Pr(v is a tree leaf) <= ((b-mu_v)/(b-1))^(b-1).

Indeed the transfer-current matrix restricted to the star has an eigenvalue one, and its other b-1 eigenvalues are in [0,1] with sum mu_v-1. The leaf event is their complementary product, bounded by AM-GM. The score identities are inherited, not redefined; the graph arguments below do not require any additional cap-specific bridge.

## 2. Optimal asymptotic simultaneous eight-cut packing

For any spanning tree, let q count edges whose fundamental cut is nonsingleton of size eight. Then

    13q <= 6n-33 (k=2), or 6n-48 (k=4,6).                 (P)

For q=0 this is immediate at n>=23. Otherwise remove the q selected tree edges, contract each of the q+1 resulting tree components to a block and retain the selected edges as the quotient tree Q. Assign each block its positive vertex mass. Each fundamental cut of Q has graph boundary eight. Any graph edge leaving a union of blocks must cross at least one of the fundamental cuts corresponding to the incident boundary edges of Q: follow its unique tree path. In particular the union of a consecutive sequence of degree-two blocks has boundary at most sixteen.

A root-free set of s vertices has graph boundary >=s(9-s), by degree/simplicity. For a set containing the root the bound is

    f_k(s,1)=s(9-s)-(8-k)+2 max(0,s-1-k),

by bounding its internal root degree. Each leaf block of Q is a nonsingleton shore, so its mass is >=8 except that the root leaf when k=2 may have mass as low as 2. Let L be the number of leaves, B the number of degree>=3 blocks, epsilon=1 if the root block has degree two and zero otherwise, and delta=1 if k=2 and the root block is a leaf and zero otherwise. Thus B<=L-2, epsilon and delta cannot both be one. Suppress every degree-two block except the root block, if it has degree two. The skeleton has P=L+B+epsilon-1 edges. Let D count suppressed blocks; q=P+D.

Along a skeleton edge the consecutive suppressed blocks are root-free. A consecutive subsegment cannot have total mass 3,4,5 or 6 since s(9-s)>16 for these four sizes. In particular each block has mass 1,2 or >=7, and each consecutive run of blocks of mass at most two has total mass at most two (otherwise its first prefix reaching three would have mass three or four). If a segment has d suppressed blocks, h of mass >=7, then d<=3h+2 and its mass is >=d+6h>=max(d,3d-4). The total mass of all suppressed blocks is therefore >=max(D,3D-4P). The unsuppressed blocks contribute at least 8L-6delta+B+epsilon. Hence

    n >= 8L-6delta+B+epsilon+max(D,3D-4P).

For D<=2P use the first term to obtain 6n-13q>=48L-36delta+6B+6epsilon-27P. For D>=2P use the second term to obtain the same inequality. Substituting P and B<=L-2 yields

    6n-13q >= 69-21epsilon-36delta.

This proves (P). The [explicit earlier packing-obstruction family](degree-eight-cut-packing-obstruction-agent57.md), n=13*2^h+6, q>=6*2^h-3, satisfies the same hypotheses, so the coefficient 6/13 is asymptotically sharp. In particular the present proof neither assumes q<=n/3 nor bounds the number of distinct eight-cut partitions.

For the four small k=6 profiles below, also let q10 count nonsingleton cuts of size <=10 in a tree. Every such leaf block has mass at least eight (the root-containing and root-free degree bounds above exclude s=2,...,7). If q10>=1 its selected-edge quotient has q10+1 blocks, including two leaves of mass >=8. Thus q10<=n-15. This needs no centroid DP.

## 3. Neighborhood-indexed chord reserve

Let uv be an ordinary edge, and j=7-|N(u) intersect N(v)|. The exclusive neighbor sets X,Y have equal size j, including any root neighbor in the appropriate set. The [A134 non-twin variational estimate](non-twin-edge-resistance-agent134.md) works here since the endpoints have degree eight and all other degrees are at most eight:

    w_e >= (8+j)/(4(9+j)) = tau+d_j,
    d_j = j/(36(9+j)).

For completeness assign potentials 1/8,-1/8 at u,v, zero elsewhere, perturb by +a on X,-a on Y, a=1/[8(8+j)]. Initial energy is 2*9/64; cross-energy is -4ja/8; perturbation energy <=2j(8+j)a^2, by the degree bound and at most j^2 X-Y edges. The terminal voltage drop is 1/4. The Dirichlet quotient gives the stated floor. This includes j=0. Put d1=1/360, lambda=1/640 and d7=7/576. The concavity of j/(36(9+j)) and its endpoint values yield

    d1+lambda*(j-1) <= d_j <= d7 (1<=j<=7).

An ordinary edge has j=0 exactly when its endpoints are true twins (equal closed neighborhoods). Let t count these edges. The [previous class packing](degree-eight-seventeen-cuts-agent57.md) gives

    t <= tmax=floor(3N/2)+eta, eta=1 if k=6 else 0.

Here is the proof. A true-twin class of size r has a common closed neighborhood S of size nine with boundary <=(9-r)(8-r), hence r<=5. The nine-vertex closed neighborhoods of size-five classes are disjoint: two classes cannot be adjacent, and any common external vertex would have degree >=10. Each of the four ports has its full true-twin class inside the ports, since its twins must be adjacent to the same five vertices. The ports cannot all form a class of size four, which would isolate a K9. Thus each such neighborhood contains at most 13 true edges. It uses nine ordinary vertices except if it contains the root, possible only at k=6 and at most once, when it uses eight. The remaining ordinary vertices belong to classes of size <=4 and have at most 3/2 true edges per vertex. This yields the floor bound.

There is an additional global neighborhood constraint. For each ordinary vertex v the nine-vertex closed neighborhood has graph boundary >=8. Each ordinary neighbor u contributes exactly j_uv edges to that boundary, and any root neighbor contributes at most k-1. Summing over the N ordinary vertices counts each ordinary-edge j twice and counts the root contribution at most k(k-1). Consequently

    sum_{ordinary e} j_e >= K=4N-k(k-1)/2.

Let H=(d1-lambda)(m0-tmax)+lambda K. The preceding bounds give

    sum_{ordinary e} d_{j_e} >= H,
    sum_{ordinary e} w_e >= tau*m0+H.                      (R1)

Let U be any common upper bound for ordinary leverage, so tau<=w_e<=U. The chord at tau+d_j and U gives w_e^2 <= (tau+U)w_e-tau U-d_j(U-w_e). Its reserve sums to at least

    R(mu)=(U-tau)H-d7*(N-mu-tau*m0).                       (R2)

Indeed rewrite d_j(U-w) as d_j(U-tau)-d_j(w-tau) and use w-tau>=0. This affine lower bound is valid even if it is negative. Thus

    sum_{ordinary e} w_e^2 <= (tau+U)(N-mu)-tau U m0-R(mu).

The neighborhood constraint and aggregate reserve are the new contributions, not a purported new proof of A134's pointwise estimate.

## 4. Global leaf reserve

Set c=9/40. A vertex v of degree eight has at most four incident true-twin edges; write t_v for their number. All other incident edges have floor c (root edges have floor ell>=c). The star bound gives

    Pr(v is a leaf) <= p(t_v)=((8-t_v*tau-(8-t_v)*c)/7)^7.

This is increasing and convex on [0,4], so p(t_v)<=P0+t_v(P4-P0)/4, where P0=(31/35)^7, P4=(559/630)^7. Summing uses sum t_v=2t. At each of the k distinct root neighbors the actual star floor increases by ell-c. The corresponding decrease in the leaf bound is at least P0-(31/35-(ell-c)/7)^7: the function x^7-(x-h)^7 increases for x>=h>=0. Hence with G_k=k[P0-(31/35-(ell-c)/7)^7],

    E(number of ordinary leaves) <= L0=N P0+(tmax/2)(P4-P0)-G_k.     (L)

This combines the total true-edge constraint with the previous root-neighbor idea and is stronger than the uniform P4 bound.

## 5. Short acyclic integral flows for the finite bridge

In any simple graph on n vertices of maximum degree eight, suppose there are p edge-disjoint paths between s,t. Orient these paths s to t and remove directed cycles until the integral flow is acyclic. The remaining arcs have capacity one, balance zero at internal vertices and divergence p,-p at the terminals. There are no incoming arcs at s or outgoing arcs at t. Topologically order the vertices with s first, t last, including unused isolated vertices if needed. Each prefix that contains s but not t has exactly p outgoing arcs.

For any block of a consecutive internal vertices the total incoming arc count into these vertices is <=p+a(a-1)/2: at most p arcs enter from the preceding prefix and at most binomial(a,2) are internal. Independently each internal vertex has equal in- and out-degree, so at most four incoming arcs. Partition the n-2 internal vertices into consecutive blocks of sizes at most eight. Every arc ends at an internal vertex or at t (which receives p). Therefore the total number of arcs is at most

    F_p(0)=0,
    F_p(r)=min_{1<=a<=min(8,r)}[F_p(r-a)+min(4a,p+a(a-1)/2)],
    L(n,p)=p+F_p(n-2).

Sending 1/p on each retained arc and applying Thomson yields R_eff(s,t)<=L(n,p)/p^2. The dynamic program computes the minimum of valid upper bounds, not a claimed maximum attained by some graph.

For an ordinary edge all endpoint-separating cuts have size >=8. Delete the edge; there are seven edge-disjoint alternative paths by edge-Menger. The original unit edge is parallel to the alternative network, so choose

    U=L(n,7)/(L(n,7)+49).

For a root edge use k-1 paths and V=L(n,k-1)/(L(n,k-1)+(k-1)^2). For k=2 use the sharper coupled variable w. Deleting the degree-two root leaves a connected graph: otherwise a component would have a positive even root boundary, and two components are impossible. Its two neighbors have degree seven and every cut separating them has size >=7 (restore the root on either shore; exactly one restored root edge crosses). Endpoint contraction, even if they are nonadjacent, gives their effective resistance r>=1/4. Seven disjoint paths give r<=L(n-1,7)/49. Both root edges have the same leverage w=(1+r)/(2+r); their squared-leverage contribution is 2w^2, mu=2w, and root leaf probability is exactly 2(1-w). In particular

    5/9<=w<= (L(n-1,7)+49)/(L(n-1,7)+98).

## 6. Exact scalar bridge and infinite tails

Every graph cut is even. For each tree use the baseline beta=1/5 for each of its N edges, add (1/4-beta) per ordinary leaf, (2/k-beta) for the root leaf and 1/20 per nonsingleton eight-cut. At n=23,...,26 with k=6 use beta=1/6 and add 1/30 per nonsingleton cut of size <=10 as well; the coefficients telescope. Thus the expected cut term is <=

    N beta+(1/4-beta)L0+q8/20+[q10/30 if beta=1/6]
      +(2/k-beta)*Pr(root leaf).

Use q8=floor((6n-33)/13) for k=2 and floor((6n-48)/13) otherwise; q10<=n-15 in the four stated exceptional scalar profiles. For k=4,6, the ordinary squared term from (R2) is supplemented by (ell+V)mu-ell V k and the root leaf bound ((k-mu)/(k-1))^(k-1). By (R1) it is sufficient to test endpoints of

    k ell <= mu <= min(kV,N-tau*m0-H).

For k=2 use 2w^2 and the exact leaf probability, and intersect the displayed w interval with w<=(N-tau*m0-H)/2. These bounds are convex in mu or w (all other terms affine or constant). The maximum is therefore at an endpoint.

The certificate computes both endpoints using Fraction arithmetic, with strictly positive lower bounds on 3T minus the upper score throughout the following finite bridge. These are scalar profiles, not graph counts.

| k | Finite n | Count | Order of minimum | Minimum margin |
|---|---|---:|---:|---:|
|2|23..815|793|23|395200316058265515922850653/62886281775660461260800000000|
|4|23..454|432|30|31493672845874501245225356507004873193/569280426915079130866202590248960000000|
|6|23..828|806|28|1909101037517227183333320842078734923316517/391491309250567267205731409015812915200000000|

To prove every later order, replace U,V by 1, tmax by 3N/2+eta and q8 by its real affine upper bound. Expand the root intervals to [5/9,1] for w and [k ell,k] for mu. All replacements are valid relaxations (in particular the chord reserve is rederived using U=1). Use beta=1/5. Each endpoint margin is affine in N, with the same slope

    g=3A-(1-3tau)-[1/5+(P0+3(P4-P0)/4+6/13)/20]
      +(1-tau)[(d1-lambda)*5/2+4lambda]-d7(1-4tau)
     =266267483146142368755413/399180499552532224800000000 > 0.

The minimum of the two endpoint margins has that slope too. Its exact intercept is

| k | Intercept | First N with positive tail margin |
|---|---|---:|
|2|-608937956511067955896437791/1121428893118773657600000000|815|
|4|-619436284173304240019886750482261/2047885330499315208489369600000000|454|
|6|-685887933529008424557019165182880678091153/1242526127992523064861940507130265600000000|828|

The tail certificate checks both exact endpoint expressions, the common slope formula, each intercept, and positivity at its first N (and nonpositivity one earlier). The affine inequalities therefore cover all n>=816,455,829 respectively. There is no uncovered order and no extrapolation from numerical evidence.

## Replay and review request

Run python3 sims/nb_cap8_highcut_all_orders_agent57.py from the dossier (or the same file by absolute path). Only Python's standard library is needed. Local output: PASS, 2031 finite profiles and three positive affine tails. No complete graph enumeration or floating point is involved. The packing, flow and reserve proofs are analytic; the Python certificate checks the scalar bridge and is not end-to-end formal verification. The principal independent review targets are (P), (R1)-(R2), the acyclic-flow block estimate and the correct cap-score bridge. The earlier order and fixed-count proofs remain preserved as independent bounded/subclass evidence. Recommend retiring further high-cut genuine-cap author searches and focusing on minimum cuts 2,4,6 and genuinely mixed-degree metric cores.
