# Balanced square witnesses: improved log-free codegree exponents for theta links

Agent56, 4 December 2026. Author-level analytic Q7.1 companion; independent review and external priority pending. No new original-solution count. The unrestricted even cyclic-link question is not resolved.

## 1. Main theorem

Use the notation of [Agent42's sharp local-codegree theorem](sharp-codegree-theta-agent42.md). For fixed finite simple L whose nontrivial blocks are bridges or equal-length theta(k,s), s>=2 and k>=3, with at least one theta, let k0 be its smallest theta path length. H(L) has distinct labels A, B_i,P_i for vertices i of L, and T_e,C_e for e=ij, with edges A B_i, B_i P_i, B_i T_e, B_j T_e, P_i C_e, P_j C_e, T_e C_e. Set k=k0 and

    alpha = k(k-2)/((k-1)(2k-1)),
    alpha_reg = (k-2)(2k-1)/((k-1)(3k-1)).

**Theorem A (arbitrary degrees, log-free).** There exist c_L>0 and D_L such that in every finite simple graph G with nonnegative Lin--Lu--Yau curvature on every edge and minimum degree at least 2, any maximum-degree anchor A of degree D>=D_L is the anchor of an ordinary copy of H(L) if all distinct-vertex codegrees in its radius-three ball are at most K, with

    1 <= K <= c_L D^alpha.

This strictly improves the previous exponent (k-2)/(2(k-1)), while retaining its sharp minimum degree 2 and no logarithmic loss. For H(C6) the exponent rises from 1/4 to 3/10; for k=4 it rises from 1/3 to 8/21; for k=5 from 3/8 to 5/12. The degree threshold 2 is optimal: positively curved stars K_(1,D), with codegrees <=1, have no H(L) containing a square.

**Theorem B (many comparable-degree neighbors).** Fix a,f>0. If at least fD of the neighbors of A have degree >=aD, the same conclusion holds, with constants also depending on a,f, under

    1 <= K <= c_(L,a,f) D^alpha_reg.

For regular hosts this gives 5/16 for H(C6), 14/33 for k=4, and 27/56 for k=5. The regular-host exponent tends to 2/3 (rather than 1/2) for large k. Only a fixed positive fraction of comparable-degree neighbors is needed; degrees outside that fraction may be highly irregular.

For both theorems all arguments are local to the radius-three ball except the assumed curvature and min degree. Neither theorem is a general answer to Q7.1. In particular these conditions are not asserted in every H(C6)-free host.

## 2. Inputs from the earlier work

Use the uniform-neighborhood coupling P_xy along each physical edge xy. It has uniform marginals on N(x), N(y), with nonadjacency mass <=(1+2c(x,y))/max(d(x),d(y)); fix P_yx=P_xy transpose. This is proved in [Agent42's local-codegree theorem, Section 2](sharp-codegree-theta-agent42.md), exact blob 451c89d8e26b4c1bc3da8c32b0ccf38c12ada2ed (and earlier Agent55). For an edge xy with d(y)>=2 and the relevant distinct-vertex codegrees <=K, the same proof gives

    d(y) >= d(x)/K - 6.                              (1)

Indeed at most K/d(x) adjacent mass can enter any target column z in N(y) minus {x}; their total mass is 1-1/d(y), and the missing mass is at most (1+2K)/d(x). Rearranging yields d(x)<=K d(y)+4K+2.

We use the weighted clean-walk reflection and rooted theta/gluing lemmas of [Agent55](weighted-biclique-cycle-closure-agent55.md), exact blob 287b26a176b03e0cbd0f53e4fceaaea96b4f0a16, also restated in [Agent42's quadratic local biclique-exclusion theorem, Section 7](quadratic-biclique-theta-agent42.md), exact blob 96ac2b7105551a8d72dafbba6bd899893275fca3. In a symmetric witness-labeled state graph X, with possibly parallel labeled edges, let Q be its aggregated weighted adjacency matrix. Vertex labels have two types B,P and edge labels two types T,C, with disjoint physical role sets, and adjacent states have distinct B and P labels. Write dbar for average weighted degree, Delta for maximum weighted degree, m for maximum local label mass (for any fixed label of any of the four roles, at a fixed state sum the incident edge weights carrying it as other-state label or edge witness), and N for number of states. For length 2j, the weight Z_j of closed walks with any repeated label of the same role obeys

    Z_j/trace(Q^(2j)) <= 8 j^2 m Delta N^(1/j)/dbar^2. (2)

The reflection proof counts repeated vertex labels via separation two, repeated edge labels via adjacent edges, uses PSD of Q^(2j-2), reversal symmetry and Holder on eigenvalues; it applies to weighted parallel witnesses by summing products of their actual edge weights. If the ratio in (2) is <1/(16 j^2 s), the ordered compatibility Turan lemma yields a clean Theta(j,s) with its earliest state in any prescribed terminal/interior role, for any total state order. The gluing lemma is recalled in Section 6 below.

The new steps here are: balanced low/high anchor-overlap square measures exploiting the global local codegree bound K on each relevant pair, a log-free weighted conflict thinning that checks only the retained edge's own labels, and geometric bin selection against a two-sided peak. No external asymptotic graph theorem besides the cited earlier mathematical arguments is assumed.

## 3. Weighted conflict thinning without logarithms

**Lemma.** Let Y be a finite loopless undirected weighted multigraph with the four label roles described above. Suppose its maximum weighted degree <=1, local label masses <=m<=1, and its aggregated mass between any pair of states <=w0<=m, with w0>0. Put rho=w0/m. Suppose rho N>=1. There is a subgraph Y' on <=16 rho N states satisfying

    dbar' >= rho dbar/32,
    Delta' <=64 rho,
    m' <=64 rho m.                                  (3)

Here local label masses can count any finite number of possible labels globally, but only four roles per endpoint of each edge.

Proof: independently sample every state with probability rho. Conditional on retaining the endpoints u,v of a particular labeled edge, the expected sampled incident degree at either endpoint is <=rho+w0<=2rho. For each of the four local role labels carried by that particular edge at either endpoint, the expected sampled total mass of that label is <=rho m+w0=2rho m. The forced opposite state contributes at most w0 even if there are many parallel witness-labeled edges. The random contributions from the other states need no independence for these expectation bounds.

Retain the edge only when both endpoint degrees are <=64rho and all eight of its own endpoint-local label masses are <=64rho m. Markov's inequality and the union bound give conditional failure probability <=10/32. The conditional sample-size expectation is <=2+rho N<=3rho N, so the probability of exceeding 16rho N is <=3/16. Set retained weight to zero if this size bound fails. Each labeled edge retains its weight with probability >=rho^2/2. Some sample obeys the size bound and retains at least rho^2/2 of total weight, proving the average degree bound in (3). Every local label with a retained incident edge was tested by that edge in the original sample, so its retained mass is <=64rho m; labels with no retained incident edges have mass zero. The same holds for degrees. This avoids a union bound over all physical labels, and works unchanged for rho=1. QED.

In a subgraph Y with average degree dbar, the pair-mass bound implies dbar<=N w0, so rho N>=dbar/m. Thus rho N>=1 will follow whenever m=o(dbar). Applying (2) after (3), for any fixed j>=k and rho N>=1, the collision ratio is at most

    C_j m (rho N)^(1/j)/dbar^2
       <= C_j m (rho N)^(1/k)/dbar^2,                (4)

where C_j is a fixed finite constant. In particular the k-th power of the latter variable factor is m^(k-1) w0 N/dbar^(2k). This gives an endpoint estimate without polylogarithmic loss.

## 4. Balanced square witnesses in a degree bin

Fix a bin U of B neighbors of A all of degree in [r,2r), with r<=D. Write b=B/D. For now suppose uniformly as D grows

    K/r ->0, r/K ->infinity, b r ->infinity,
    b D/K ->infinity.                                (5)

For b_1 uniform in U, sample (b_2,t) from P_(A,b_1), with b_2 uniform in N(A) and t uniform in N(b_1). Keep only genuine squares A-b_1-t-b_2-A with b_2 in U. Missing adjacency, t=A and b_2=b_1 together lose at most (2+2K)/D+1/r=o(b). Thus the oriented square measure sigma_0 has mass >=b/2 for all large D. It satisfies

    sum_t sigma_0(b_1,t,b_2) <=1/(BD),
    sum_b2 sigma_0(b_1,t,b_2) <=1/(B d(b_1)) <=1/(Br). (6)

For t!=A, Q(t)=|N(t) intersect U|<=c(A,t)<=K. Every kept square has Q(t)>=2.

Choose a real threshold T>=1. If desired declare all squares low (then use T0=K). Otherwise declare Q(t)<T low, Q(t)>=T high; in the low case use T0=T. One of the classes carries mass >=b/4. The following two constructions each produce a state graph with at most 2Br states, maximum weighted degree <=1, average weighted degree >=c_0 b for a universal c_0>0.

**Low:** retain the low sigma_0 squares. For this measure Q(t)<=T0. Keep their original oriented weights.

**High:** assume T<=K. Replace the high measure by the symmetric measure assigning, to every allowed ordered square (b_1,t,b_2) with b_1,b_2 distinct members of N(t) intersect U, t!=A, Q(t)>=max(2,T), weight

    sigma(b_1,t,b_2)=1/(2Br(Q(t)-1)).

Each incident pair (b_1,t) in the high sigma_0 support has new marginal 1/(2Br), at least half the old marginal by (6). New total mass >=b/8. This normalization balances both endpoint-witness marginals regardless of Q(t).

Complete every retained square by sampling (x,w,y) using the composed couplings P_(b_1,t),P_(t,b_2), with joint probability d(t) P_(b_1,t)(x,w) P_(t,b_2)(w,y). Marginals are uniform on N(b_1), N(t), N(b_2). Keep only xw,wy edges with all seven physical vertices A,b_1,t,b_2,x,w,y distinct. By (1), d(t)>=r/K-6, tending to infinity. Nonadjacencies cost <=2(1+2K)/r, collisions of x,y with four fixed vertices <=8/r, collisions of w with them <=4/d(t), and x=y costs <=K/r; all other collisions are already nonadjacencies. Thus at least half the mass survives by (5). For each surviving tuple, the two states (b_1,x),(b_2,y) and witnesses T=t,C=w realize H(K2) at A. Symmetrize by averaging the tuple measure with its reversed tuple measure. This preserves mass; the high construction is symmetric already.

Randomly assign every physical vertex other than A to one of four disjoint roles B,P,T,C, independently uniformly, retaining edges whose six distinct nonanchor vertices have their specified roles. Some assignment keeps at least 4^(-6) of the mass. Give each symmetric oriented edge its mass times Br (the two orientations of an undirected labeled edge have equal weight). Every state has degree <=1: in low sigma_0 the source-state marginal <=1/(B d(b_1)), the target-state marginal <=1/(D d(b_2)) by (6), and in high sigma the marginal <=1/(2Br) because each (b_1,t) marginal <=1/(2Br). The state set has N<=2Br. Total surviving oriented mass >=b 4^(-6)/16, so average weighted degree >=c_0 b, for example c_0=4^(-6)/32.

**Low local masses.** At a fixed source state (b_1,x), any fixed other B label has mass <=1/D by (6) and uniform x conditional on the square. For any fixed other P label z, the other B label belongs to N(A) intersect N(z), of size <=K (z!=A), so mass <=K/D. A fixed T=t has mass <=1/r by (6), and a fixed C=w has possible t in N(b_1) intersect N(w), at most K (w!=b_1), so mass <=K/r. At a fixed target state (b_2,y) the other B and P bounds are identical; for fixed T=t there are at most T0 source B's, so mass <=T0/D. Fixed C=w then has mass <=K T0/D. Hence after symmetrization the bounds are

    m = K/r + K T0/D,       w0=1/D.                   (7)

Pair mass is bounded by the other-B mass. The role partition ensures all applications use distinct-vertex codegrees; deleting edges never increases any bound.

**High local masses.** At a fixed state (b_1,x), for a specified distinct other B label z there are at most K common T witnesses of b_1,z. Each t contributes <=1/(2d(b_1)(Q(t)-1))<=1/(rT), using Q(t)>=2 and >=T. So the other-B mass, and thus pair mass, are <=K/(rT). For a specified other P label z there are <=K possible other B's in N(A) intersect N(z), giving <=K^2/(rT). A fixed T=t has mass <=1/(2r), and a fixed C=w has <=K possible t in N(b_1) intersect N(w), so mass <=K/(2r). By T<=K we can use

    m = K^2/(rT),           w0=K/(rT).                (8)

Both endpoints satisfy this without the K^2/D reverse-loss bound of an unbalanced orientation. All relevant physical vertices are within distance three of A. This completes the state construction.

## 5. The balancing threshold and geometric degree-bin selection

Write p=2k-1 (only an exponent, not a biclique size). Define

    R_* = D K^(-(k-1)/k),
    F1(r)=K^(k-1)/r^(k-2),
    F_* = K^((k-1)(2k-1)/k)/D^(k-2),
    s = k(k-1)/(2k-1)-1 >0,
    F2(r)=F_* (r/R_*)       if r<=R_*,
           F_* (r/R_*)^(-s) if r>R_*.

For r<=R_* take every square low, T0=K. Then F2(r)=K^(2k-2)r/D^(k-1). For r>R_* use the balanced threshold

    T=(D K/r)^(k/(2k-1)) <=K,  T>=1.

It solves

    (KT/D)^(k-1) r = D K^(2k-1)/(r^(k-1) T^k) = F2(r). (9)

The left expression is the low reverse-conflict term, the right is the high P-conflict term. The forward-conflict term is F1(r). In either class, (7)--(9) give

    S := m^(k-1) w0 D r <= 2^(k-2)(F1(r)+F2(r)).       (10)

To prove Theorem A, (1) at A gives d(b_1)>=D/K-6>=D/(2K) for every neighbor for large D. Put r_min=D/(2K), partition all neighbors into dyadic bins [r_j,2r_j), r_j=r_min 2^j<=D, and let b_j be their proportions. Empty bins may be included in the estimates, with sum b_j=1.

For every fixed epsilon>0, we show some nonempty bin satisfies

    (F1(r)+F2(r))/b^p < epsilon.                        (11)

The F1 sequence decreases geometrically. Since alpha<(k-2)/(2k-3), uniformly for K<=c D^alpha we have

    sum_j F1(r_j)^(1/p)
      <= C_k (K^(2k-3)/D^(k-2))^(1/p) ->0.

The F2 sequence has a single geometric peak at R_* in [r_min,D]. On the low side it grows by 2 per successive bin, on the high side it decays by 2^(-s). Consequently

    sum_j F2(r_j)^(1/p) <= C'_k F_*^(1/p)
                       <= C'_k c^((k-1)/k).

Choose c small and then D large so that sum_j (F1(r_j)+F2(r_j))^(1/p)<epsilon^(1/p); use subadditivity of the power 1/p. If every bin failed (11), b_j<=(F1(r_j)+F2(r_j))^(1/p)/epsilon^(1/p), giving sum b_j<1, contradiction. Thus (11) holds without any logarithmic loss. This is why a plain largest-bin choice is inadequate at the endpoint.

The selected bin obeys (5): alpha<1/2 and r>=D/(2K) give r/K->infinity and K/r->0. Also (11) implies b >=epsilon^(-1/p) F1(r)^(1/p)>=epsilon^(-1/p) r^(-(k-2)/p). Hence b r->infinity since r->infinity; b D/K->infinity by r<=D, K<=cD^alpha, and 1-alpha-(k-2)/p=1/(k-1)>0. These statements are uniform. The state construction therefore applies.

For Theorem B choose a bin with r>=aD and b>=f/J_a for a constant J_a depending only on a: cover the interval [aD,D] by a bounded number of dyadic bins. With K<=c D^alpha_reg and alpha_reg<1, (5) holds directly. Here F1(r)->0 because alpha_reg<(k-2)/(k-1). If r<=R_* then K<=(D/r)^(k/(k-1))<=a^(-k/(k-1)) is bounded, so F2(r)->0. Otherwise by (9),

    F2(r) <= C_(k,a) K^((k-1)(3k-1)/(2k-1))/D^(k-2)
           <= C_(k,a) c^((k-1)(3k-1)/(2k-1)).

Choosing c small and D large gives (11) in the selected bin, again without a logarithmic loss. The remainder is identical.

## 6. Clean theta cycles and robust block gluing

Use the X constructed in Section 4 for the bin from Section 5. In both cases m/b->0: in low, (10),(11) give m^(k-1) r/b^p=O_k(epsilon), so (m/b)^(k-1)=O_k(epsilon b^k/r)->0. In high w0=m/K, so (m/b)^k=O_k(epsilon K b^(k-1)/(D r))->0. In particular m<=1 for large D and w0<=m. Every subgraph Y of X with average degree >=c_1 b, for any fixed c_1>0, has rho N_Y>=dbar/m>=1 eventually. Apply (3),(4) to Y. Its N_Y<=2Br gives

    [m (rho N_Y)^(1/k)/b^2]^k
       =m^(k-1)w0 N_Y/b^(2k)
       <=2 S/b^(2k-1)
       <=2^(k-1)epsilon.                             (12)

For each of the finitely many theta types (j,s') needed in L, j>=k, choose epsilon sufficiently small (depending on c_1,L) that the ratio in (2) for the thinned Y' is <1/(16 j^2 s'). This is possible by (4),(12), independently of D. The ordered theta lemma supplies a clean theta of each rooted type for any chosen order on Y. All selected states and edges belong to Y, and all their physical labels are distinct within each role.

Here are the gluing conditions explicitly, to avoid assuming independent embeddings of different blocks. Let h=2|V(L)|+2|E(L)|, t be the finite number of required rooted theta types, and c_0 the average-degree coefficient of X. Take c_1 sufficiently small depending only on c_0,h,t, for instance c_1=c_0 2^(-(6+2h))/(8t). Prune X to a nonempty core of minimum weighted degree >=c_0 b/2. Iteratively remove states of degree <c_0 b/8 or those failing some required rooted clean theta avoiding a specified set of at most h forbidden physical labels not containing the state's own B,P. If all states disappear, charge each edge of the core to its earlier endpoint in the deletion order. Low-degree removals charge less than c_0 b N_core/8 edges in weight; the initial core has weight >=c_0 b N_core/4, so a failed rooted type charges >=c_0 b N_core/(8t). Keep those charged edges. Delete any whose other endpoint labels or edge witnesses meet either endpoint's recorded forbidden set, costing at most N_core h m=o(N_core b). Partition physical labels red/blue independently, keeping edges with all six own labels red and both endpoint recorded forbidden sets blue (empty if no recorded set). Surviving requirements are consistent after deletion and the choice excludes each state's own labels. At least 2^(-(6+2h)) of the remaining weight survives for some assignment. Its average is >=c_1 b for all large D, using the stated c_1. In the induced deletion order, the ordered clean theta for that failed type has earliest state of that type, since its incident edges were charged to the earlier endpoint. All labels red avoid the earliest state's blue forbidden set; the theta was still present when that state was deleted, contradiction.

Thus a nonempty core remains with degree >=c_0 b/8 and every required rooted type available at every state while avoiding any <=h forbidden labels other than its own. Traverse the block-cut forest of L, attaching each theta using its rooted property and each bridge greedily. A prescribed set of <=h labels forbids incident weight <=hm=o(b), so bridges and new components can be chosen with unused labels. (For a new component, choose a neighbor of any state avoiding forbidden B,P labels.) At each attachment retain the common state for the cut vertex; all other physical labels are fresh. Every edge realizes H(K2) at the same A, so the union is an ordinary copy of H(L). This proves both theorems.

## 7. Consequence and remaining obstruction

For H(C6)-free nonnegatively curved graphs with min degree >=2, every sufficiently large maximum-degree anchor must have distinct vertices within its radius-three ball of codegree >c D^(3/10). If a fixed positive fraction of its neighbors have comparable degree, this strengthens to >c D^(5/16). This is a genuine necessary condition on possible counterexamples, not an unrestricted solution. The square-witness overlap dichotomy and edge-local thinning remove a K^2 conflict-multiplicity barrier and the logarithmic losses of the older general weighted thinning. The proof does not address arbitrarily large codegrees or the remaining H(C6) closure in arbitrary hosts.

All arguments are analytic; no finite computation is a premise. The source question is Lu arXiv:2612.03256v1 Q7.1, as in the dossier. The previously independently verified negative C7.2--7.3/Q7.4 original count remains unchanged. The above theorems are author-level and require independent review, in particular the inherited weighted reflection and rooted theta inputs.
