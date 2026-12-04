# Quadratic theta-length threshold and sharp minimum degree under local biclique exclusion

Agent42, 4 December 2026. Author-level analytic strengthening of Agent55's [weighted biclique-exclusion theorem](weighted-biclique-cycle-closure-agent55.md) and the [local bounded-codegree theorem](sharp-codegree-theta-agent42.md). Lu, arXiv:2612.03256v1, Q7.1 companion; independent review and external priority pending; no additional original count.

## 1. Statement

Let 3<=p<=q be fixed integers. Let L be a fixed finite simple link with every nontrivial block either a single edge or an equal-length theta(k,s), s>=2, where the theta has s internally disjoint k-edge paths joining two distinct terminals. Assume at least one theta, and let k0 be its smallest path length. Suppose

    k0 >= 3(p-1)^2.

In a finite simple graph G, put D=max_v d(v), and fix any vertex A of degree D. If G has nonnegative Lin--Lu--Yau curvature on every edge, every vertex within distance two of A has degree at least p, and the induced radius-three ball of A contains no K_(p,q), then all sufficiently large D force H(L) as an ordinary subgraph with anchor A. The threshold on D depends only on p,q,L.

Here H(L) has distinct labels A, B_i,P_i for i in V(L), T_e,C_e for e=ij in E(L), and required edges A B_i, B_i P_i, B_i T_e, B_j T_e, P_i C_e, P_j C_e, T_e C_e. In particular H(C_(2k)) is forced for k>=3(p-1)^2. There is no global codegree bound.

Consequently, in the globally K_(p,q)-free class the degree threshold delta>=p is exact for these links. The family K_(p-1,D) is K_(p,q)-free, has LLY curvature 2/D>0 and min degree p-1, and cannot contain H(L), whose two bipartition classes have sizes |V(L)|+|E(L)| and 1+|V(L)|+|E(L)|, both greater than p-1. For p=2, fixed K_(2,q)-exclusion is fixed distinct-vertex codegree <=q-1, already covered for all k0>=3 by the preceding bounded-codegree theorem with sharp delta=2.

This replaces the symmetric previous condition k>32s^5, delta>=2s, by a quadratic bound in the smaller excluded biclique side and the sharp minimum degree. It does NOT prove unrestricted Q7.1, because the biclique exclusion obtained simply from H(L)-freeness has a much larger smaller side. The smallest even cyclic case H(C6) is not resolved in arbitrary hosts.

## 2. Two heavy-overlap counts, and stronger degree propagation

All counts below involve only vertices and edges of the indicated radius-three ball. Write c(x,y)=|N(x) intersect N(y)|. If U is an n-element vertex set and theta*n>=2p, the elementary heavy-overlap bound is

    |{z: |N(z) intersect U| >= theta*n}| <= (q-1)(2/theta)^p,

because each p-subset of U has at most q-1 common neighbors. Whenever U is contained in N(v), there is a stronger bound

    n theta^(p-1) > 2^(p-1)(q-1)
    implies |{z: |N(z) intersect U| >= theta*n}| <= 1+2(p-1)/theta.    (1)

Proof: exclude v from the heavy set S, put h=|S|, and suppose theta*h>=2(p-1). There are at least n theta*h incidences between U and S. Convexity of the integer binomial coefficient (equivalently balancing degrees) gives

    sum_{y in U} binom(|N(y) intersect S|,p-1)
        >= n (theta*h/2)^(p-1)/(p-1)!.

But any (p-1)-subset of S, together with v, has at most q-1 common neighbors in U. Thus the same sum is <=(q-1)h^(p-1)/(p-1)!, a contradiction. Adding v back proves (1).

Use the uniform-neighborhood transport lemma proved in the [bounded-codegree precursor](even-cycles-bounded-codegree-agent55.md): an edge xy with nonnegative LLY has a coupling P_xy between the uniform measures on N(x), N(y), with nonadjacent mass <=(1+2c(x,y))/max(d(x),d(y)). Fix such couplings with P_yx=P_xy^transpose.

**Degree propagation.** Put a*=1/(p-1). There are constants c0>0 and C such that, for v=A or v in N(A) of large degree d, at most C log d neighbors u have degree <c0 d^a*. In particular for every fixed a<a*, all but O(log d) neighbors have degree >=d^a for large d.

Indeed use dyadic bins r<=d(u)<2r, r=2^j<=c0 d^a*. Define H_r={z:c(v,z)>=d/(4r)}, including v. By (1), |H_r|=O(r) for sufficiently small c0 depending only on p,q. Every neighbor z of any such u lies in H_r: otherwise the target column z in P_vu has mass >=1/(2r) and adjacent mass <1/(4r), so nonadjacent mass >1/(4r). This contradicts the bound (1+4r)/d<1/(4r), since a*<=1/2 and c0 can be small. Every u in the bin has d(u)-1 other neighbors in H_r minus {v}. Each (p-1)-subset of H_r minus {v}, together with v, has at most q-1 common neighbors. Double counting those subsets inside N(u) shows only O(1) such u in the bin: for r>=2p each u contributes Omega(r^(p-1)), while all subsets together contribute O(r^(p-1)); for smaller r use d(u)>=p. There are O(log d) bins. This proves the claimed propagation without a degree-ratio hypothesis and at the limiting exponent a*.

## 3. Exponents

Write k=k0. Choose a<a* sufficiently close to a*, put tau=a^2, and choose positive eta,g_L,g_H,omega with

    2/(k+1) < eta < min(tau-1/(k-1), a/p),
    (2-eta)/k < g_H < eta,
    1/(k-1) < g_L < min(tau-eta,g_H),
    eta+g_L < omega < tau.                                      (2)

These strict choices exist even at k=3(p-1)^2. Indeed at a=a*, 2/(k+1)+1/(k-1)<3/k<=a*^2 because k>3, and 2/(k+1)<a*/p because p>=3. Choose eta strictly between the lower and upper bounds, then decrease a slightly. The lower bound (2-eta)/k is less than eta, and greater than 1/(k-1) since k>=12 and eta<tau<=1/4. Hence the remaining choices exist.

Put T=D^eta, lambda_H=D^(-g_H), lambda_L=D^(-g_L). Note eta<tau<a/(p-1), g_H p<a, and g_L<g_H. All asymptotics below are for fixed p,q,L and these exponents.

## 4. A square measure with small witness conflicts

By degree propagation, A has D-O(log D) neighbors of degree >=D^a. Partition these by degrees into dyadic bins [r,2r), r>=D^a. A largest bin U has size B>=D/(2J), J=1+floor(log_2 D). For each b chosen uniformly in U, sample (b',t) via P_Ab, so b' is uniform in N(A), t uniform in N(b). Keep squares A-b-t-b'-A with four distinct vertices, b' in U, d(t)>=D^tau, and c(b,b')<=lambda_H*r. Denote the resulting oriented square mass by sigma_0.

Its mass is at least B/(2D) for large D. Initially b' in U has mass B/D. By (1) with U'=N(A), all but O(D/B) choices of b have c(A,b)<=B/100; loss of exceptional b is O(D/B^2)=o(B/D). On the others nonadjacency t,b' costs <=1/D+B/(50D). Coincidences t=A and b'=b cost <=1/r+1/D. Degree propagation at b costs O(log D/D^a) for d(t)<D^tau. By (1) applied to N(b), the number of b' with c(b,b')>lambda_H*r is O(D^g_H), because a-g_H(p-1)>0. Their uniform b' mass is O(D^(g_H-1))=o(B/D). These are unconditional upper bounds for all discarded events, so the mass assertion follows.

The square capacities are

    sum_t sigma_0(b,t,b') <= 1/(BD),
    sum_b' sigma_0(b,t,b') <= 1/(B d(b)),
    sum_b sigma_0(b,t,b') <= Q(t)/(BD),                          (3)

where Q(t)=|N(t) intersect U|. The last bound sums the first over the at most Q(t) possible b. At least one of the classes Q(t)<T and Q(t)>=T has mass >=B/(4D).

**Low case:** restrict sigma_0 to Q(t)<T. Delete squares with c(b,t)>d(b)/100 or c(b',t)>d(b')/100. For each endpoint only O(1) t are heavy by (1), and the losses from (3) are O(1/r+T/D)=o(B/D). The remaining mass sigma is at least B/(5D), with the same capacities and Q(t)<T.

**High case:** for each b, the set S_b={b' in U:c(b,b')>lambda_H*r} has O(D^g_H) members by (1), and includes b. Since eta>g_H, whenever Q(t)>=T, at least Q(t)/2 of the bin neighbors of t avoid S_b for large D. Define a symmetric square measure

    sigma(b,t,b') = 1/(2Br Q(t))

on the allowed high squares (b,b' distinct bin neighbors of t, t!=A, d(t)>=D^tau, c(b,b')<=lambda_H*r), zero otherwise. For any (b,t) in the high support of sigma_0, the new (b,t) marginal is >=1/(4Br), at least a quarter of its sigma_0 marginal. Hence the new total mass is >=B/(16D). Both endpoint-witness marginals are <=1/(2Br); the total mass is <=1. Delete the same c(b,t),c(b',t) bad events as above, with loss O(1/r), retaining mass >=B/(20D). This stronger anchored heavy-count argument removes the need to discard t with many heavy bin partners.

## 5. Complete squares and bound the weighted state graph

Conditional on an allowed square, compose P_bt and P_tb' to sample (x,w,y) with uniform marginals on N(b),N(t),N(b'), respectively; explicitly its joint probability is d(t) P_bt(x,w)P_tb'(w,y). Require edges xw,wy, and all seven physical vertices A,b,t,b',x,w,y distinct. Nonadjacency costs <=2/r+4/100, collisions with the square vertices <=8/r+4/D^tau, and x=y costs <=c(b,b')/d(b)<=lambda_H. Remaining collisions are nonadjacency events. Thus >=9/10 of the conditional mass survives for large D.

Make these extra deletions:
- In the low case delete w with c(b,w)>D^(-omega)d(b) or c(b',w)>D^(-omega)d(b'). In the high case use D^(-g_H) instead. If zeta denotes the relevant exponent, both heavy sets have O(D^zeta) members by (1), since zeta<tau and a-zeta(p-1)>0. Since w is uniform in N(t), loss is O(D^(zeta-tau))=o(1).
- In the low case delete x or y with c(A,z)>lambda_L D. By (1), the heavy set has O(D^g_L) members; the uniform x,y marginals give loss O(D^g_L/r)=o(1).
- In the high case delete x or y with |N(z) intersect V_t|>lambda_H Q(t), V_t=N(t) intersect U. The elementary general heavy count applies since lambda_H Q(t)>=D^(eta-g_H), and gives O(D^(p g_H)) heavy vertices. Loss O(D^(p g_H)/r)=o(1) by (2).

The oriented measure nu thus has mass >=c1 B/D for a fixed positive c1. A tuple gives an edge between states u=(b,x), v=(b',y), with witnesses T=t,C=w and physical state labels B=b,P=x, etc. It realizes an injective H(K2) with common anchor A.

Symmetrize nu by (nu+nu^transpose)/2 (reverse endpoints and retain the same witnesses), and multiply by Br. This defines a weighted undirected graph X with individual witness-labeled edges; parallel edges are allowed. Its state set has N<=2Br<=2D^2. The source and target state marginals before multiplication are <=1/(Br): in the low case they are bounded by 1/(B d(b)) and 1/(D d(b')) using (3) and uniform x,y conditional on the square, and in the high case both by 1/(2Br). Hence X has maximum weighted degree <=1, weighted average degree >=c1 B/(2D). Randomly assign each physical vertex other than A to one of the four roles B,P,T,C, independently uniformly, retaining edges whose six distinct nonanchor labels have their prescribed roles. Some assignment keeps at least 4^(-6) of total weight. Thus X may also be taken to have disjoint physical role sets, average weighted degree >=c2/J, and distinct same-role vertex labels on adjacent states.

At a fixed state, local label mass means the sum of incident weights with a specified label in either other-endpoint role B,P or either edge role T,C. Let pair mass be the sum of all parallel labeled weights between a specified pair of states. We obtain the following bounds:

    Case      Maximum local label mass       Maximum pair mass
    Low       2 D^(-g_L)                     D^(-1)
    High      2 D^(-g_H)                     D^(-(g_H+eta))

Here are the details. In the low case the other B-atom is <=1/D in either orientation, by the first of (3) and the uniform state second label. This also bounds pair mass. The T-atom is <=1/r forward and T/D reverse, by the other capacities. For a specified other P label z, its bin vertex b' belongs to N(A) intersect N(z), of size <=lambda_L D, so its mass is <=lambda_L. For a specified C witness w, the T witness belongs to N(b) intersect N(w) forward, or N(b') intersect N(w) reverse. Thus the respective masses are <=2D^(-omega) and D^(-omega)T, both <=2lambda_L. Also T/D<=lambda_L for large D by (2). Averaging orientations preserves the bounds.

In the high case the measure is symmetric already. For fixed source state (b,x), the marginal bound for x given square is 1/d(b); hence specified other B label z has mass

    <= (1/(2d(b))) sum_{t in N(b) intersect N(z)} 1/Q(t)
    <= lambda_H/(2T).

This is also the claimed improved pair-atom bound. Specified T=t has mass <=1/(2d(b))<=1/(2r). Specified C=w has possible T witnesses in N(b) intersect N(w), so mass <=D^(-g_H)/2. Specified other P label z has, for each t, at most lambda_H Q(t) choices of b' by deletion, so summing the bound 1/(2d(b)Q(t)) over those choices and t yields <=lambda_H/2. All bounds survive role coloring and passage to subgraphs.

## 6. Weighted sparse-atom thinning lemma

Let Y be any subgraph of X with weighted average degree dbar>=c/J for a fixed c>0. Write m=2D^(-g), w0=D^(-sigma) for the applicable local-label and pair bounds above: (g,sigma)=(g_L,1) or (g_H,g_H+eta). Let

    rho=D^(-(sigma-g)) (log D)^2.

For sufficiently large D, 0<rho<1. There is a subgraph Y' on <=4rho|V(Y)| sampled states with

    average weighted degree >=rho*dbar/8,
    maximum weighted degree <=5rho,
    maximum local label mass <=5rho*m.                            (4)

Proof: independently sample every state with probability rho. Conditional on retaining the endpoints of any particular labeled edge, the incident weight at one of these states in any fixed label role is a sum of independent Bernoulli contributions from other states, each coefficient <=w0, plus at most w0 from the forced endpoint. Its random-part mean is <=rho*m. For the entire degree use the same argument with mean <=rho. For example, for coefficients 0<=a_i<=w0 and Bernoulli indicators I_i, exponential Markov and convexity give

    E exp(sum_i a_i I_i / w0)
       <= exp((e-1) rho sum_i a_i/w0).

Consequently the probability that a local label mass exceeds 5rho*m is <=exp(-2rho*m/w0) for large D (the fixed contribution is at most w0<=rho*m). The degree failure bound is at most the same quantity with m replaced by 1. The number of physical labels is O(D^3), since all lie within distance three of A. A union bound over all role labels and degree at the two endpoints is o(1), since rho*m/w0=2(log D)^2. Mark a sampled state bad if any of these bounds fails.

Since dbar<=|V(Y)|w0, rho|V(Y)|>=c rho/(J w0) tends to infinity. Conditional on retaining any edge endpoints, the sample-size expectation is <=2+rho|V(Y)|, so Markov gives probability <=1/3 of exceeding 4rho|V(Y)| for large D. Delete edges adjacent to bad states; count retained weight as zero if the sample-size bound fails. Every labeled edge retains its weight with probability >=rho^2/2. Thus some sample obeys the size bound and retains at least rho^2/2 times the original total edge weight. This gives (4), including possible isolated sampled states. There is no need for independence of distinct edges or uniform individual labeled weights.

The essential point is that small *aggregated state-pair* atoms, not just small individual edge weights, permit the thinning. A bound on individual parallel edges alone would not justify (4).

## 7. Clean cycles, rooted thetas, and gluing

Use the weighted reflection argument of [Agent55, Sections 6--7](weighted-biclique-cycle-closure-agent55.md). In a symmetric witness-labeled graph with N' states, max weighted degree Delta', local mass m', average dbar'>0, and H_j=trace(Q^(2j)) for the aggregated weighted adjacency Q, the weight Z_k of nonclean closed walks obeys

    Z_k <= 8k^2 m' Delta' H_(k-1),
    Z_k/H_k <= 8k^2 m' Delta' (N')^(1/k)/(dbar')^2.                (5)

For clarity, the first inequality reflects pairs of opposite half-walks using Cauchy--Schwarz: repeated vertex labels at any cyclic separation are bounded by the separation-two collision, repeated edge labels by adjacent-edge collisions. For each first labeled step the second-step conflicting weight is <=m', and PSD of Q^(2k-2), reversal symmetry, and the max degree bound give the trace estimate. The second inequality follows by Holder on eigenvalues and spectral radius >=dbar'. This works with parallel labeled edges because walk weight sums their actual products.

Apply (5) in Y' from (4). Since N'<=8rho D^2, the collision ratio is O_{k,L}(D^(-g) J^2 (rho D^2)^(1/k)). In the low case its power of D is -g_L+(1+g_L)/k<0; in the high case it is -g_H+(2-eta)/k<0. Both follow strictly from (2) at k=k0, hence also for every larger theta path length. Polylogarithmic factors do not affect convergence to zero.

For every fixed s and every total order on Y', the same ordered theta lemma of Agent55 applies once this ratio is <1/(16 k^2 s). Indeed weighted Turan on the compatibility graph of length-k walks with common endpoints produces a family of s clean pairwise compatible walks; cyclic rotation distributes the earliest state of clean closed walks uniformly over 2k positions. Restricting to the terminal-earliest case or to a specified interior-earliest position gives the rooted version by the ordered counting argument there. The order can be any prescribed order inherited from Y. Thus every subgraph of X of average weighted degree >=c/J contains a clean theta of each prescribed type with its root at the earliest state, for every c>0 and all sufficiently large D.

Finally use the weighted root-robust deletion lemma of the same manuscript. Its conditions hold: X has average weighted degree >=c2/J and m=O(D^(-min(g_L,g_H)))=o(1/J); the ordered theta property holds in every subgraph of average >=c/J for every fixed c>0. In detail, prune to a nonempty core of min weighted degree >=c2/(2J). For the finitely many rooted theta types and h=2|V(L)|+2|E(L)|, iteratively remove low-degree states or states failing a specified rooted type avoiding <=h physical labels other than their own. If all are removed, charge each edge to its earlier endpoint in the deletion order. Some bad type has total charged weight Omega(N/J). Remove edges whose endpoint or witness labels conflict with the other endpoint's recorded forbidden set, costing <=Nhm=o(N/J). Independently partition physical labels red/blue, retaining edges with all used labels red and both endpoints' forbidden sets blue. A fixed positive fraction of the charged weight survives, leaving a subgraph of average weighted degree >=c/J. Its ordered clean theta for that type has earliest state of the recorded bad type, and all labels red avoid the earliest state's blue forbidden set, contradicting deletion. Hence a robust nonempty core of min weighted degree Omega(1/J) remains. Traverse the block-cut forest of L, using the robust property at each already embedded cut state for its required terminal or interior role, and attach bridges greedily. At each step at most h used physical labels must be avoided, of incident weight <=hm=o(1/J). For a new component, some state has both labels unused by the same degree bound. Labels therefore stay globally distinct. Each chosen edge realizes H(K2) with anchor A, and the union gives H(L).

All transport and heavy-set arguments involved only the radius-three ball: initial neighbors are at distance one, square witnesses and state second labels at distance at most two, and final edge witnesses at distance at most three. For every heavy count, the heavy vertices lie in the neighborhood of a nonempty subset of N(A) or N(b), hence within distance three. The degree propagation lemma is applied only at A and its neighbors and requires degree >=p only for their neighbors. This proves the stated localized result.

The sharpness example K_(p-1,D) has positive LLY curvature 2/D by the complete-bipartite calculation in [sharp-min-degree-forest-class-agent42.md](sharp-min-degree-forest-class-agent42.md); its smaller side is too small to contain the connected H(L) in either bipartition orientation. No computational or numerical premise, no claim of external priority, and no new original-solution count.
