# Electrical energy representation of nonbacktracking vertex hitting times and Kemeny constants

This gives an independent proof and strengthening of Breen et al. Q2–Q4. It uses only weighted Laplacians on the vertex set and handles zero-resistance degree-two chains by contraction.

## 1. Notation and target-set electrical representation

Let G be a finite connected simple graph, m edges, N=2m, d_x degrees, pi_x=d_x/N. We allow degree-one vertices with forced reversal. For nonempty target A, let S=V-A. Start a walk at stationary vertex pi and select its first neighbor uniformly. Subsequently, at each step use SRW with probability 1-t and NBRW with probability t, independently, for 0<=t<=1. At a leaf the sole neighbor is forced. Define

    c_x(t)=t/(d_x-1+t) if d_x>=2, and c_x(t)=0 if d_x=1.

Collapse all of A to a common sink, retaining parallel edges and discarding edges within A. Put resistance 1-c_x-c_y on internal edges xy of S and resistance 1-c_x on each edge from x in S to the sink. These resistances are nonnegative (strictly positive at the boundary). Inject d_x units of current at every x in S and withdraw their sum at the sink. Let E_t(A) be the minimum energy sum_edges R_e i_e^2 over all antisymmetric flows meeting these divergences. Then the stationary mean time H_t(A) to first hit A is exactly

    H_t(A) = [E_t(A) + sum_{x in S} d_x c_x(t)]/N.          (1)

Proof: hitting times are finite by the earlier arc-resolvent proof, including t=1; they also follow from irreducibility on arcs in the source domain. For each arc x->y, let h_xy be the mean additional steps to hit A; h_xy=0 if y lies in A. For x in S and neighbor y put b_xy=h_xy, a_xy=h_yx, B_x=(1/d_x)sum_y b_xy. Set beta_x=t/(d_x-1) when d_x>=2, beta_x=0 for leaves. The local transition rule gives

    a_xy = 1 + (1+beta_x)B_x - beta_x b_xy.

Define j_xy=b_xy-a_xy, U_x=B_x+1/(1+beta_x), and rho_x=(1-beta_x)/(2(1+beta_x))=1/2-c_x. Rearrangement gives

    sum_y j_xy=-d_x,
    (a_xy+b_xy)/2=U_x+rho_x j_xy.

For internal edges xy, reversing the arc gives U_y-U_x=(rho_x+rho_y)j_xy. On boundary edges x->y with y in A, b_xy=0 and thus U_x=-(rho_x+1/2)j_xy. Hence i_xy=-j_xy is a feasible flow with potential U and the specified resistances. It minimizes energy: for any competing flow k, the energy difference is sum R_e(k_e-i_e)^2 because the cross term sum (U_x-U_y)(k_xy-i_xy) vanishes by divergence and U_sink=0. This proof includes zero resistances. The energy of i is sum_{x in S}d_x U_x. Conditional on starting at x in S the first-hit mean is 1+B_x=U_x+c_x; average against pi to obtain (1).

Zero-resistance edges may always be contracted for computing the minimum energy: any flow contracts to a feasible flow with unchanged energy, and any feasible flow on the contracted graph lifts by routing residual divergences inside a spanning tree of each zero-edge component. Thus (1) is computable by an ordinary positive weighted grounded Laplacian on the contracted graph.

## 2. Stronger monotonicity and quantitative improvement

For 0<=s<t<=1 write delta_x=c_x(t)-c_x(s)>=0 and let i be an optimal s-flow. The t-energy is at most its energy at t. Each edge resistance decreases by the sum of delta at its endpoints in S. Subtract the correction terms in (1). Because sum_y i_xy=d_x,

    N(H_s-H_t) >= sum_{x in S} delta_x [sum_y i_xy^2-d_x]
                 = sum_{x in S} delta_x sum_y(i_xy-1)^2.      (2)

This is nonnegative. For each internal edge xy, the two squared terms are bounded below by the minimum over a real number z of delta_x(z-1)^2+delta_y(-z-1)^2, namely 4 delta_x delta_y/(delta_x+delta_y) (zero if both vanish). In the minimum-degree-two case all deltas are positive for s<t; consequently H_s>H_t iff S contains an edge. At s=0,t=1 we get

    H_SRW(A)-H_NBRW(A) >= (1/N) sum_{xy in E(S)} 4/(d_x+d_y).       (3)

This strengthens the earlier boundary estimate in another direction. For leaves, every internal edge with a leaf has i_leaf->neighbor=1, so at its other endpoint the deviation is -2, provided that endpoint has degree >=2. In a connected graph with at least three vertices, strictness still holds whenever S has an edge. The two-vertex graph has no internal S edge for a nonempty target.

For singleton targets v and averaging over pi_v, (3) yields the graph-explicit bound

    K_SRW-K_hit >= (2/m) sum_{xy in E} 1/(d_x+d_y) - 1/m.

Indeed the chance that the sampled target is neither x nor y is 1-(d_x+d_y)/N. This is supplementary to the previous >=1/N bound; one may take their maximum.

## 3. Exact trace constant as weighted effective-resistance index

Assume now the source domain: connected, min degree >=2, noncycle. Let P be the irreducible doubly stochastic NBRW arc transition matrix, and Z_e=(I-P+J/N)^(-1). Define Z_v=D^(-1) T Z_e T^T as in the source, where T maps each outgoing arc to its tail. Write

    K_tr=tr(Z_v)-1, K_hit=sum_v pi_v H_1({v}).

Use the single **base network** on G with edge resistances

    R_xy = 1-1/d_x-1/d_y.

They are nonnegative, and can be zero precisely on edges joining two degree-two vertices. For each target v let E_v be the minimum energy for divergence vector b^v=d-N e_v in this base network. Let E_v^+ be the energy in the network obtained by increasing every resistance incident to v by 1/d_v (this is the target network of (1)). Then

    pi_v H_1({v})=pi_v(E_v^+ + n-1)/N,                        (4)

and

    (Z_v)_{vv}-pi_v=pi_v E_v/N + pi_v n/N + 1/d_v - 2/N.      (5)

To prove (5), fix v and put g_x=1{x=v}-pi_v. On arcs use the centered Poisson equation (I-P)h=g_head, with sum_arc h=0. A solution exists uniquely on the centered subspace by irreducibility. The first-step relation at every x is

    a_xy=g_x+(d_x B_x-b_xy)/(d_x-1),

where a,b,B as above now come from h rather than hitting times. Set U_x=B_x+(d_x-1)g_x/d_x and rho_x=1/2-1/d_x. The same algebra gives sum_y(b_xy-a_xy)=-d_x g_x and U_y-U_x=(rho_x+rho_y)(b_xy-a_xy). Thus U is an electrical potential for divergence d_x g_x=-pi_v b_x^v. Let f^v be a base-network potential for divergence b^v, normalized f_v^v=0 (contract zeros). Then U=-pi_v f^v+U_v. Its mean is determined by centering:

    sum_x d_x U_x=sum_x(d_x-1)g_x=pi_v n-1.

Since sum_x d_x f_x^v=E_v, this gives N U_v=pi_v E_v+pi_v n-1.

Let h^tail=Z_e g_tail. It is centered and solves (I-P)h^tail=g_tail. Because P g_tail=g_head, we have h=P h^tail=h^tail-g_tail. Average h^tail on outgoing arcs of v to obtain (Z_v)_{vv}-pi_v=B_v+g_v=U_v+g_v/d_v. Substituting U_v and g_v=1-pi_v proves (5).

Let r_base(u,v) denote effective resistance between the contracted representatives of u and v (zero if same representative). The standard identity for a zero-sum injection using the contracted Laplacian inverse gives

    (1/N) sum_v pi_v E_v = m sum_{u,v} pi_u pi_v r_base(u,v).

For detail, use the contracted degree mass vector and pi as its normalization, and note E_v=N^2 (e_[v]-pi_contract)^T L_contract^+ (e_[v]-pi_contract). Averaging the squared deviations equals half the double-average squared distance in the positive semidefinite quadratic form. Sum (5) over v to obtain the exact compact identity

    K_tr = m sum_{u,v} pi_u pi_v r_base(u,v) + sum_v 1/d_v - n/N.     (6)

It uses only a vertex weighted Laplacian; no edge-space inverse is necessary.

## 4. Energy gap identity and improved universal upper bound

Put J_v=N/d_v-1 (the equal share of the total target current). Subtract (5) from (4). Since pi_v J_v^2/N=1/d_v-2/N+pi_v/N,

    gamma_v = pi_v [E_v^+ - E_v - J_v^2]/N,                     (7)
    K_hit-K_tr = sum_v gamma_v.

For every feasible flow i, the increase in energy upon moving from base to target network is (1/d_v)sum_{u~v}i_uv^2 >= J_v^2 by Cauchy-Schwarz, because sum_{u~v} i_uv=d_v J_v. Taking the target minimizer proves gamma_v>=0. Equality holds iff that minimizer is base-optimal and all its incident currents equal J_v. Conversely if all target currents are equal, subtract J_v/d_v from all non-target potentials, as in the Q1 proof. This preserves all interior voltage differences and gives the required base voltage drop even on zero edges. The target current is then base-optimal, so gamma_v=0. In (1) the target incident current from x is h_vx=r_x-1, where r_x is the conditional return length. Thus (7) independently proves the exact Q2 equality criterion.

For an upper bound, choose a base-optimal flow with every current entering target v nonnegative. Such a minimizer always exists: contract zero edges, ground the target component, and use the minimum-energy flow. Every non-target contracted vertex has positive injection, so the grounded potential is nonnegative by the weighted maximum principle. All positive-resistance edges entering the target component carry nonnegative inward current. Lift to original vertices within that component by routing each non-target vertex's own injection and its nonnegative incoming currents along a spanning tree of its zero-resistance edges toward v. Currents entering v on zero edges are then nonnegative as well. In other components lift residual divergences arbitrarily within their zero-edge trees. This flow is base-optimal.

For this flow the sum of the squares of the d_v nonnegative currents entering v is at most (d_v J_v)^2. Using it as a competitor in the target network,

    E_v^+ <= E_v+d_v J_v^2,
    gamma_v <= pi_v (d_v-1) J_v^2/N
             = (1-1/d_v)(1-pi_v)^2.                         (8)

Consequently the universal bound improves to

    0 <= K_hit-K_tr <= sum_v (1-1/d_v)(1-pi_v)^2 < n.

At degree two this gives gamma_v <= (1/2)(1-1/m)^2 (the p-dependent bound in the earlier strengthening can be better on other examples). The optimal linear order lower construction remains >=(1/2-o(1))n. The sharp leading coefficient globally is not determined by (8).

## 5. Relation to Q5 and checks

Formula (6) immediately explains why subdivided paths of degree-two vertices suppress NBRW cubic growth, yet paths of many branching blocks between two dense regions do not. For example take a chain of k disjoint triangles, with successive triangles joined by a bridge between distinct vertices of each internal triangle; join both ends by bridges to cliques of size k. All bridges between internal triangles have both endpoints degree three, so base resistance 1/3. The two cliques have stationary masses bounded away from zero as k grows and effective resistance between them at least (k-1)/3. Therefore (6) gives K_tr=Omega(k^3)=Omega(n^3), and K_hit>=K_tr. The recent Li–Sun–Yang abstract already announces cubic growth, so Q5 is **not** counted as a novel solved original. This is an independent structural explanation and general exact identity.

The accompanying checker computes the vertex energy by contracting zero edges and rational grounded Laplacian elimination, independently of exact arc-chain hitting and fundamental-matrix calculations. All 142 connected graph-atlas graphs through order 6 (including leaves) pass 4,200 interpolated target energy identities, and 418 local trace/gap identities and improved bounds pass on the min-degree-two noncycle graphs. This is supplementary validation. Independent proof and priority review pending.
