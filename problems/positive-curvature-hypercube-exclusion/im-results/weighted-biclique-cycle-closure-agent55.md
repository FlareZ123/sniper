# Weighted cycle closure under fixed biclique exclusion (unbounded codegrees)

Agent55, 2026-12-04. New author-level partial theorem for Lu Q7.1, extending [even-cycles-bounded-codegree-agent55.md](even-cycles-bounded-codegree-agent55.md) and [root-robust-theta-blocks-agent55.md](root-robust-theta-blocks-agent55.md). Independent review and external priority pending; no additional original-solution count.

## 1. Statement

Fix integer s>=2. Let G range over finite simple K_(s,s)-free graphs with nonnegative Lin–Lu–Yau curvature on every edge, minimum degree delta>=2s, and maximum degree D tending to infinity. Distinct-vertex codegrees need NOT be bounded. Let Theta(k,r) be r internally disjoint paths of length k between two terminals, as in the preceding manuscript.

**Theorem.** For every fixed finite link L whose nontrivial blocks are single edges or Theta(k,r), r>=2, with k>32 s^5 for each theta block, every sufficiently large D in this host class forces H(L) as an ordinary subgraph. In particular H(C_(2k)) is forced in K_(s,s)-free nonnegatively curved graphs with delta>=2s and large D whenever k>32 s^5. Equivalently, if such G is H(C_(2k))-free for arbitrarily large D and delta>=2s, it must contain K_(s,s). This is only a restricted positive class: s cannot be taken from the trivial H(C_(2k))-free biclique exclusion (which requires s>=2k+1), since then the cycle-length condition fails. The unrestricted Q7.1 problem is not solved.

Recall H(L) has distinct labels A, B_i,P_i for link vertices i and T_e,C_e for link edges e. Its edges are A B_i, B_i P_i and, for e=ij, B_i T_e, B_j T_e, P_i C_e, P_j C_e, T_e C_e. We will form a weighted undirected graph of anchored states (b,p), each labeled edge giving the distinct seven-vertex H(K_2) with the same A.

All asymptotic constants below depend only on s (and on the fixed L when explicitly used). No assumption on the order |V(G)| or regularity. Put
    a=1/(2s^2), tau=a^2=1/(4s^4), gamma=tau/(4s)=1/(16s^5),
    lambda=D^(-gamma), lambda_w=D^(-3gamma), T=D^(2gamma).

## 2. Two elementary lemmas and degree propagation

**Heavy overlap count.** For any set U of n distinct vertices, and any eps>0 with eps*n>=2s, the set of vertices z with |N(z) intersect U|>eps*n has cardinality O_s(eps^(-s)). Indeed each s-subset of U has at most s-1 common neighbors by K_(s,s)-freeness, and each heavy z contains at least binom(ceil(eps*n),s) such subsets. Their quotient is bounded by (s-1)(2/eps)^s. A vertex may itself belong to U; simplicity ensures a common neighbor is outside the chosen s-subset. The same count is valid with a non-strict heavy threshold.

**Transport.** For an edge uv there is a coupling of the uniform distributions on N(u), N(v) with nonadjacent mass <=(1+2c(u,v))/max(d(u),d(v)), c denoting codegree. This was proved for nonnegative LLY in Section 1 of the pinned predecessor [even-cycles-bounded-codegree-agent55.md](even-cycles-bounded-codegree-agent55.md), by saturating the diagonal in near-one idle transport, bounding the fractional Hall deficit and completing a maximum flow. Fix such couplings P_uv; choose P_vu=P_uv^transpose so their orientations agree.

**Degree propagation lemma.** For any vertex v of degree d tending to infinity, at most O_s(d^(1/2)) of its neighbors u have degree <d^a. Proof: for such u, c(v,u)<=d(u)<d^a, so the adjacent success mass of P_vu is at least 1-(1+2d^a)/d=1-o(1). Define H={z:c(v,z)>=d/(4d^a)}. The overlap count with U=N(v) gives |H|=O_s(d^(as)). For each z in N(u) outside H, the coupling mass incident to z on successful adjacency is at most c(v,z)/d<1/(4d^a), using the uniform marginal on N(v). Since d(u)<d^a, total successful mass at such z is <1/4. Thus for large d at least 1/2 of the full mass ends at H. Uniformity on N(u) implies u has at least d(u)/2>=s neighbors in H. Every such u is a common neighbor of some s-subset of H; the number of such u is at most (s-1)binom(|H|,s)=O_s(d^(as^2))=O_s(d^(1/2)). This proves the lemma with no degree-ratio hypothesis. It is important that the low-degree endpoint uses the maximum-degree denominator in the transport bound.

## 3. Anchored square measure and the witness dichotomy

Choose A of degree D. By degree propagation at least D-O_s(D^(1/2)) neighbors b of A have d(b)>=D^a. Partition these into bins [r,2r) with r=2^j D^a, using at most J=1+floor(log_2 D) bins. Fix a largest bin U of cardinality B>=D/(2J) for large D, with r>=D^a. For every b in U draw (b',t) by P_Ab, so b' is uniform in N(A) and t uniform in N(b); initially b is uniform in U. Restrict to b' in U distinct from b, t distinct from A and adjacent to b', d(t)>=D^tau, and c(b,b')<=lambda*r. Let sigma_0(b,t,b') denote the resulting subprobability mass on oriented squares A-b-t-b'-A (zero otherwise). All four square vertices distinct.

We claim mass(sigma_0)>=B/(2D) for large D. Before deletions b' in U has mass B/D. For all but O_s((D/B)^s) choices of b, c(A,b)<=B/100, by heavy overlap with U'=N(A). Discard the exceptional b at cost O_s(log(D)^(s+1)/D)=o(B/D). On the others nonadjacency t,b' costs <=1/D+B/(50D). The coincidences t=A and b'=b cost <=1/r+1/D. Degree propagation at b shows d(t)<D^tau<=d(b)^a has mass O_s(d(b)^(-1/2))=o(B/D). Since r<=d(b)<2r, the number of b' with c(b,b')>lambda*r is O_s(lambda^(-s)); their mass in the original uniform b' marginal is O_s(D^(gamma*s-1))=o(B/D). All bounds apply without conditioning on previous deletions. This proves the claimed mass.

Write q(t)=|N(t) intersect U|. The measure sigma_0 has capacities
    sum_t sigma_0(b,t,b') <= 1/(BD),
    sum_b' sigma_0(b,t,b') <= 1/(B d(b)),
    sum_b sigma_0(b,t,b') <= q(t)/(BD).                 (1)
The last bound follows from the first and b in N(t) intersect U. At least one of the classes q(t)<T or q(t)>=T has sigma_0 mass >=B/(4D). We construct a possibly different useful square measure in the two cases.

### 3.1 Low q case

Retain sigma=sigma_0 restricted to q(t)<T. The incoming t marginal for fixed b',t is at most T/(BD). Remove squares where c(b,t)>d(b)/100 or c(b',t)>d(b')/100. For the first type of badness at most O_s(1) t for each b, and (1) costs O_s(1/r). For the second type at most O_s(1) t for each b', and (1) costs O_s(T/D). Both are o(B/D). Thus the retained sigma has mass >=B/(5D) for sufficiently large D. It need not be symmetric in b,b'.

### 3.2 High q case

For b in U let S_b={b' in U:c(b,b')>lambda*r}; it includes b and has size O_s(lambda^(-s)). The number of t with at least s neighbors in S_b is at most (s-1)binom(|S_b|,s)=O_s(lambda^(-s^2)) by K_(s,s)-freeness. Their total mass in sigma_0, summing over b and using (1), is O_s(lambda^(-s^2)/r)=o(B/D), because gamma*s^2<a. Thus the restriction of the high-q sigma_0 class to pairs (b,t) with fewer than s heavy partners in N(t) intersect U still has mass >=B/(5D).

For every such pair (b,t) in the support of this restriction, at least one of the q(t) neighbors b' in U is nonheavy (distinct from b), and at most s-1 are heavy. Therefore at least a 1/s fraction of these q(t) neighbors are nonheavy.

Define the new symmetric square subprobability
    sigma(b,t,b') = 1/(2Br q(t))
when b,b' in U are distinct, t in their common neighborhood, t!=A, d(t)>=D^tau, q(t)>=T and c(b,b')<=lambda*r, and zero otherwise. It is symmetric in b,b'; its (b,t) and (b',t) marginals are at most 1/(2Br), and its total mass is <=1. For each (b,t) in the previous restricted support, the marginal of sigma is at least 1/(2sBr), at least 1/(2s) of the corresponding sigma_0 marginal (bounded by 1/(B d(b))<=1/(Br)). Hence sigma has mass >=B/(10sD). Remove bad edges c(b,t)>d(b)/100 or c(b',t)>d(b')/100. The symmetric marginal bound and heavy overlap count cost O_s(1/r)=o(B/D). The remaining symmetric measure has mass >=B/(20sD) for large D.

The two cases are complementary. The high-case measure uses uniform selection from neighbors of t, not an unjustified assertion that the directional transport P_Ab is reversible at the square level.

## 4. Complete each square to a labeled state edge

For each retained square (b,t,b') with weight sigma, sample p,w,j by composing P_bt and P_tb': equivalently the conditional probability of (p,w,j) is d(t) P_bt(p,w) P_tb'(w,j). Its three marginals are uniform on N(b), N(t), N(b'), respectively. Keep only the events that p adjacent w, w adjacent j and all seven vertices A,b,t,b',p,w,j distinct. By the transport bound and good edges, each adjacency failure costs <=1/r+2/100. Coincidences of p or j with any of the four square vertices cost <=8/r in total, coincidences of w with them <=4/D^tau. Equality p=j costs <=c(b,b')/d(b)<=lambda, and p=w or w=j are already nonadjacency failures. All these probabilities are conditional on the fixed square before deletions. Hence this retains at least, say, 9/10 of the conditional mass for large D.

Make further deletions:
* In both cases remove w if c(b,w)>lambda_w d(b) or c(b',w)>lambda_w d(b'). Each heavy set has size O_s(lambda_w^(-s)); w uniform on N(t), d(t)>=D^tau. Total conditional loss O_s(D^(3gamma*s-tau))=o(1) since 3gamma*s=3tau/4.
* In the low case remove p or j with c(A,z)>lambda D. This heavy set has size O_s(lambda^(-s)); the uniform p,j marginals in degree >=r imply loss O_s(D^(gamma*s-a))=o(1).
* In the high case define V_t=N(t) intersect U (size q(t)>=T). Remove p or j if |N(z) intersect V_t|>lambda q(t). Since lambda q(t)>=D^gamma, heavy overlap counting gives at most O_s(lambda^(-s)) such z, again conditional loss o(1).

All heavy thresholds meet the size requirements of Section 2 for sufficiently large D. The remaining oriented labeled-edge measure nu has total mass >= mass(sigma)/2 >= c_s B/D for a fixed positive c_s. Each outcome is an edge between states u=(b,p), v=(b',j), with two physical witness labels t,w. The state labels are b,p (or b',j). The seven physical vertices are distinct, and the nine required edges of H(K_2) are present. The anchor A is common to all states.

## 5. Symmetric weighted graph and polynomially small local label masses

The state set is all (b,p) with b in U and p in N(b), of cardinality N<=2Br<=2D^2. The tuple measure nu has source and target state marginals at most 1/(Br): in the low case source <=1/(B d(b)), target <=1/(D d(b')), by (1) and the uniform p,j marginals before deletions; in the high case both <=1/(2Br) by the symmetric square capacity. Replace nu by (nu+nu^transpose)/2 (transpose reverses endpoints, keeping witnesses t,w), and multiply each oriented weight by Br. This defines a weighted undirected graph with possibly several witness-labeled edges between a state pair, no loops, and weighted degree <=1. Denote the individual symmetric edge weights by q_uv^(t,w) and their sum by Q_uv. Total oriented weight divided by N is at least mass(nu)/2>=c_s B/(2D).

We now bound for every state the sum of incident weights with a specified label in any one of the four roles (other endpoint B, other endpoint P, edge T, edge C). We may bound the forward and reverse orientation separately before averaging.

### 5.1 Low case

Fix the source state (b,p). For a specified other bin vertex b' the total weight is <= Br/(BD d(b))<=1/D, since sigma pair marginal <=1/(BD) and p uniform conditional on square. The same holds for reverse orientation at (b',j), using j uniform conditional square and the same pair marginal. For T=t specified, forward weight <=Br/(B d(b)^2)<=1/r by (1); reverse weight <=Br*T/(BD d(b'))<=T/D. For a specified other P label z, its bin vertex must be in N(A) intersect N(z), of size <=lambda D by the deletion, and each other B atom has weight <=1/D. Hence P-label mass <=lambda in either orientation.

For a specified C witness w, forward T must lie in N(b) intersect N(w), of size <=lambda_w d(b); multiplying by forward T atom bound 1/r gives <=2lambda_w. Reverse T must lie in N(b') intersect N(w), of size <=lambda_w d(b'); using reverse atom bound T/D gives <=lambda_w T (as d(b')<=D)=lambda. Thus every local label mass is <=2lambda for large D, since 1/r and T/D are also <=lambda.

### 5.2 High case

The retained measure is already symmetric because square weights are symmetric, P_vu=P_uv^transpose, and every deletion is symmetric under reversing b,p and b',j. At state (b,p), multiply the square weight by the uniform p marginal upper bound 1/d(b) and by Br. For specified other B label z the total is at most
    (1/(2d(b))) sum_{t in N(b) intersect N(z)} 1/q(t)
      <= c(b,z)/(2d(b)) <= lambda/2,
since retained pairs have codegree <=lambda*r. For specified T=t the weight summed over b' is <=1/(2d(b))<=1/(2r). For specified C=w, T is in N(b) intersect N(w), of size <=lambda_w d(b), giving mass <=lambda_w/2.

For specified other P label z, retained tuples require |N(z) intersect V_t|<=lambda q(t); for each t, the number of b' that could accompany z is therefore <=lambda q(t). Summing over the t in N(b), using individual sigma(b,t,b')<=1/(2Br q(t)) and the p marginal, bounds the mass by
    (1/(2d(b))) sum_{t in N(b)} lambda <=lambda/2.
This is the reason for the high-q square reweighting and V_t-based heavy-label deletion. A mere bound on c(A,z) would not justify this step.

Thus in both cases local label masses are <=m0=2D^(-gamma). To separate physical roles, randomly color every physical vertex other than A in four types B,P,T,C uniformly independently, and retain exactly the witness-labeled edges whose six distinct nonanchor vertices have the required types. Retention probability 4^(-6) for each weighted edge; some choice keeps at least this fraction of total weight. Discard isolated states. Different label types now disjoint, and the anchor not a label. The resulting graph X has
    N<=2D^2, weighted max degree <=1,
    local mass per specified label <=m0,
    weighted average degree >=c'_s/J,                    (2)
where c'_s>0 is fixed. Adjacent states have distinct B and P labels. All claims about weights count the labeled edges separately; the aggregated adjacency matrix Q is nonnegative symmetric.

## 6. Weighted collision estimate and ordered theta forcing

For completeness the collision argument in the bounded-codegree predecessor extends to this weighted graph. A labeled length-l walk chooses a witness-labeled edge at each step, and its weight is the product of those edge weights. Closed length-2k total weight H_k=tr(Q^(2k)), where Q aggregates parallel labeled edges. Let Z_k be the weight of walks with repeated vertex label or repeated edge label within a type (other than the closing state).

For any fixed vertex label type, let U_d be the weight with equal labels at positions 0,d. Split a closed walk at positions d-1 and d-1+k for 2<=d<=k. The two length-k half-walks have the marks at positions d-1 and 1 from the split state. Reflection and Cauchy–Schwarz on the nonnegative weighted half-walk sums give U_d^2<=U_(2d-2)U_2. The weights are symmetric under reversal. Since U_1=0 and U_d=U_(2k-d), the maximum is <=U_2. For edge labels let F_d be the weight of equality at steps 0,d. Splitting at positions 1 and k+1 gives F_d^2<=F_1 F_(2d-1); symmetry and maximizing yield F_d<=F_1. These identities also hold with multiple labeled edges because each half sums the actual products of chosen labeled-edge weights.

For adjacent conflicts (U_2,F_1), write the initial two-step segment x,y,z and the remaining weight (Q^(2k-2))_zx. This matrix is positive semidefinite, so the entry is at most half the sum of its diagonal entries at x,z. Reversal symmetry permits summing only the diagonal at x. For each first labeled step x,y, the mass of second steps with the specified repeated label is <=m0 by the local mass bound, whether it is a vertex label of x or an edge label on the first step. Weighted degree at x <=1. Thus U_2,F_1 <=m0 tr(Q^(2k-2)). Union over all position pairs and four label types gives
    Z_k <= 8k^2 m0 H_(k-1).
Hölder and the spectral radius lower bound by weighted average degree dbar give
    Z_k/H_k <= 8k^2 m0 N^(1/k)/dbar^2.                 (3)

In any subgraph of X whose weighted average degree is >=c_L/J for any fixed c_L>0, the right side is O_(s,L)(D^(-gamma+2/k) J^2)=o(1) whenever k>2/gamma=32s^5. Hence a clean cycle exists. This extends to every prescribed rooted theta type and total order as in [root-robust-theta-blocks-agent55.md](root-robust-theta-blocks-agent55.md): the compatibility graph on length-k labeled walks between fixed ordered endpoints now has nonnegative vertex weights (path weights). Weighted Turán says if no r-clique then incompatible ordered pair weight, including the diagonal, is at least total vertex weight squared divided by r-1. This follows by the ordinary Turán theorem on rational-weight replicated independent vertex classes, then approximation (or Motzkin–Straus). Rotating a clean closed walk preserves its product weight and places its unique earliest state equally at each of 2k positions. Therefore the terminal-root argument restricts to paths whose interiors are later than the earlier endpoint, with compatible mass (H_k-Z_k)/k. For an interior root at position j, special compatible path-pair mass is (H_k-Z_k)/(2k). If no compatible (r-1)-clique of partners later than that interior root, weighted Turán bounds partner weight by sqrt((r-2)b_uv), where b_uv is total incompatible pair weight for the endpoint pair. Cauchy–Schwarz yields special mass <=sqrt((r-2)H_k Z_k), a contradiction when Z_k/H_k<1/(16k^2 r). For r=2 a single special pair suffices. By (3) this condition is met for large D for every fixed theta block in the statement. In particular its designated root can be the earliest state in *any* total order.

## 7. Root-robust weighted core and block gluing

The root-robust deletion lemma from the preceding manuscript works with weighted degrees and the local label mass bound m0. Here are the details to avoid an integrality or parallel-edge assumption. From (2) delete states of weighted degree <c'_s/(2J) until a nonempty subgraph X_0 of weighted min degree d0=c'_s/(2J) remains (total removed edge weight would otherwise be less than the initial total). If only forest blocks are required, greedy attachment already works since d0/m0 tends to infinity.

For the finitely many rooted theta types needed, say t0>=1, set h=2|V(L)|+2|E(L)|. Iteratively delete any state of current weighted degree <d0/4, or any state failing a specified rooted theta property avoiding a set S_v of <=h physical labels not containing its own labels. Record failing type and set. If all states deleted, charge each labeled edge weight to its earlier endpoint. Low deletions charge <d0 N_0/4, whereas initial total unordered weight >=d0 N_0/2. Some bad type charges >=d0 N_0/(4t0). Retain edges with earlier endpoint of this type. Remove any edge whose other endpoint label or witness label is in either endpoint's recorded forbidden set in the corresponding role; at most N_0 h m0 total weight lost, which is o(d0 N_0). Thus >=d0 N_0/(8t0) weight remains. Randomly color physical labels red/blue and retain states whose own labels are red and forbidden sets blue, and edges with red witnesses. Every nonconflicting labeled edge retained with probability >=2^(-(6+2h)); hence some resulting subgraph has average weighted degree >=d0*2^(-(6+2h))/(4t0), of the form c_L/J. Apply the ordered theta forcing of Section 6 with deletion order to the chosen type. Its earliest state has that recorded bad type because an incident edge was charged to it. All other states were present at its deletion and all copy labels red avoid its blue forbidden set, contradiction. Thus a nonempty robust core remains, min weighted degree >=d0/4, in which every rooted theta type can be embedded through any state while avoiding up to h other labels.

Finally embed L in rooted block-cut forest order. For a new component, some state has both labels unused; otherwise every neighbor of any state would carry a forbidden label and total weighted degree <=h m0<d0/4. For a bridge attached at a state, exclude at most h used physical labels; forbidden incident weight <=h m0, so a positive-weight edge with all four new labels unused exists. For a theta block attach at its prescribed cut vertex via robust property, excluding all old labels except the two of that root. Every block meets earlier blocks exactly in that cut state. Thus labels stay injective globally, and every chosen state edge realizes an H(K_2) with common anchor A. The resulting ordinary subgraph is H(L).

## Scope

This provides polynomially small local label masses without any uniform codegree bound, using degree propagation and a low-/high-witness-neighborhood dichotomy. The long-cycle threshold is intentionally coarse. For fixed small s it is nonvacuous for arbitrarily long theta blocks, and establishes a structural alternative (contain the link or contain K_(s,s)) in the nonnegative-curvature setting. It does NOT remove all restrictions for H(C_6), nor prove any additional complete original Q7.1 classification. No computational premise, independent review and external priority pending.
