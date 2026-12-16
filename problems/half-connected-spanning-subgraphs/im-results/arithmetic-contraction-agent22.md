# Arithmetic contraction: heterogeneous independent neighborhoods

Agent 22, 30 November 2026. **Candidate partial theorem** for [MO 516850](https://mathoverflow.net/questions/516850). This extends the [universal-twin classification](universal-twins-agent22.md) to heterogeneous neighborhoods, including bottlenecks where many independent vertices omit the same exceptional core vertices. It does not settle unrestricted infinite existence. Independent review and external novelty assessment pending.

Let G be a simple graph with a designated core D of d>=2 vertices and an independent complement I of r>=1 vertices; edges within D are arbitrary. Write R(G) for all-terminal reliability at independent edge retention 1/2. If R(G)=1/2, every vertex has degree >=2: an isolated vertex is fatal, and a leaf forces an edge of probability 1/2 while the remaining graph (at least two vertices) cannot be connected with probability one. In particular every v in I has a neighborhood N(v) subset D of size at least two.

For s>=1 put
  C_s = 2*30^{s+4}*(s+1)^5,
and for positive integers d,L,s put
  Q(d,L,s)=8*C_s*(L+3)*d^{s+3}.

**Theorem A (bounded number of types).** If R(G)=1/2 and the independent vertices have at most M distinct neighborhoods, then

  r <= M * Q(d,M,M)^M.

Thus for fixed M the independent-set size is polynomial in the core size.

**Theorem B (bounded deficit, arbitrarily many types).** If d>=max(2,2k+1), every independent vertex has degree >=d-k, and R(G)=1/2, then

  r <= (k+1) * Q(d,k+1,k+1)^{k+1}.

Thus for fixed k there is a polynomial bound even though the number of possible neighborhoods can grow as d^k. In particular, if R(H)>=p>1/2 uniformly for the induced core H=G[D], there is no such half-connected family with d tending to infinity. This includes all split graphs whose independent vertices each omit at most a fixed number of clique vertices.

**Theorem C (arithmetic expansion obstruction).** Suppose J is any nonempty subset of I, with s distinct neighborhood sizes and ell=|I minus J|. Form the hypergraph on D with edges N(v), v in J (multiplicity allowed). Let q be the minimum, over nontrivial cuts in its non-singleton connected components, of the number of these hyperedges crossing the cut. For a half-connected G,

  q < d + 2*C_s*(d+1)*(m0+1)*d^s,
  m0 = |E(G[D])| + sum_{v in I minus J} |N(v)|.

This gives a direct polynomial obstruction when s is bounded and ell is small. A nontrivial component always exists since J is nonempty and the neighborhoods have size >=2.

## 1. Contraction sandwich

Let B_1,...,B_b be the hypergraph components of J, including singleton core vertices. Contract each B_i to one vertex after deleting J and its edges. Denote the residual multigraph by K, retaining parallel edges and loops as independent edge variables. It has m0 edges (counting loops), so R(K)=c0/2^{m0}. Let

  A = prod_{v in J}(1-2^{-|N(v)|}),   P=A R(K).

Any connected retained subgraph of G necessarily has every J vertex nonisolated and projects to a connected retained subgraph of K. These conditions concern disjoint edge sets and have probability P. Conversely, if these conditions hold and, for each B_i, the retained bipartite graph between B_i and its incident J vertices connects the whole block, then the original graph is connected.

To bound the probability of failure of the last condition, restrict to the event that all J vertices are nonisolated. A disconnected block has a nontrivial unordered cut S,T of its core vertices with no retained J-neighborhood crossing. For a particular v whose original neighborhood meets both sides, the probability of a nonempty selected neighbor set lying wholly on one side is

  (2^{|N(v) intersect S|}+2^{|N(v) intersect T|}-2)/2^{|N(v)|} <= 1/2.

All v use disjoint edge sets. A cut crossed by q_B hyperedges therefore contributes probability at most 2^{-q_B}, irrespective of the other J vertices or residual edges. Union bound gives

  0 <= P-R(G) <= sum_{B} sum_{unordered nontrivial cuts of B} 2^{-q_B}
               <= 2^{d-1-q}.                                  (1)

The last step uses sum_B (2^{|B|-1}-1)<=2^{d-1}-1, obtained by successively merging block sizes.

If R(G)=1/2, the gap is strictly positive. Every factor of A has odd numerator 2^{|N(v)|}-1>=3 and power-of-two denominator, and R(K) is a positive dyadic rational. Their product in reduced form retains an odd numerator greater than one; it cannot equal 1/2. Hence Lambda=2P-1>0, and (1) gives

  ln Lambda <= (d-q) ln 2.                                     (2)

Also the event that all I vertices are nonisolated has probability at most (1-2^{-d})^r. Since R(G)=1/2, this implies r<2^d.

## 2. Explicit logarithmic-form bound

Use the real product-minus-one form of Matveev's theorem (see the [preceding proof](universal-twins-agent22.md), Section 2, for exact statement and references). Here use the rational factors alpha_0=2R(K) and alpha_j=1-2^{-a_j} for each distinct degree a_j among J. Their exponents are 1 and the corresponding positive multiplicities. The degree of the number field is one; the number of factors is s+1. The factor alpha_0 is >1 because P>1/2 and A<1. The product-minus-one Lambda is nonzero. We may choose height/log bounds A_0=m0+1 and A_j=d, since h(alpha_0)<=(m0+1)ln2, h(alpha_j)=a_j ln2, and these choices also dominate the absolute logs and 0.16. Exponents are <=r<2^d.

The coefficient 1.4*30^{s+4}*(s+1)^{4.5} is strictly below C_s, so

  ln Lambda > -C_s*(d+1)*(m0+1)*d^s.                            (3)

Combining (2) and (3), with ln2>1/2, proves Theorem C, also when q<=d.

A convenient consequence: if the residual independent count ell<=L*T with T>=1, then m0+1<=(L+2)d^2 T. For a palette of at most s degrees, (3) and monotonicity of C_s give

  q < d+4*C_s*(L+2)*d^{s+3}*T < Q(d,L,s)*T.                   (4)

Thus a hypergraph cut expansion above the last threshold is impossible when the residual has at most L*T vertices.

## 3. Multiplicity gaps prove Theorem A

Take Q=Q(d,M,M), and suppose r>M Q^M. For each distinct neighborhood N let r_N be its multiplicity. There are at most M positive multiplicities, with at least one above Q^M. Among the M intervals (Q^{j-1},Q^j], j=1,...,M, one must be empty: at most M-1 of the multiplicities are <=Q^M.

For such j, let J contain precisely the types of multiplicity >Q^j; it is nonempty. Every omitted type has multiplicity <=Q^{j-1}, so ell<=M Q^{j-1}. Every nontrivial cut of a non-singleton component of the J-hypergraph crosses some high type; all copies of that type cross, so q>Q^j. The degree palette has size at most M. Apply (4) with L=s=M and T=Q^{j-1} to get q<Q^j, a contradiction. This proves Theorem A without requiring the hypergraph of all independent neighborhoods to be connected.

## 4. Core-cut gaps prove Theorem B

Set Q=Q(d,k+1,k+1). Suppose r>(k+1)Q^{k+1}. We maintain a core subset B initially D, and treat as internal all independent vertices whose neighborhoods lie wholly in B. All others are residual. At stages j=0,...,k use threshold T_j=Q^{j+1}, with T_{-1}=1.

At a stage, if there is a nontrivial cut S,T of B crossed by at most T_j internal hyperedges, split along it. Because every neighborhood has size >=d-k>d/2, at most one side can contain any internal hyperedge. If exactly one side does, discard the other side from B and move all crossing hyperedges into the residual (at most T_j). There cannot be a step at which neither side contains any internal hyperedge: before this happens there have been at most k successful splits (B shrinks each time and must have size >=d-k); the final split would discard all remaining hyperedges, giving total r<=(k+1)Q^{k+1}, contrary to assumption. Therefore we always retain a nonempty internal family, and after at most k splits across all stages no further such split is possible.

Since there are k+1 stages but at most k splits, some stage j has no split. At the end of that stage, the unchanged internal family J is nonempty, its hypergraph on B has mincut q>T_j, and its residual count is <=k*T_{j-1} (zero for j=0). Outside B, the J-hypergraph consists of singletons. The independent degree palette has at most k+1 sizes. Applying (4) with L=s=k+1 and T=T_{j-1} yields q<T_j, contradiction. This proves Theorem B. The argument does not assume that every core vertex has many independent neighbors; low-coverage vertices are discarded in the cut hierarchy and their exact contribution is retained in R(K).

## 5. Consequences and limits

For fixed k, the polynomial bound in Theorem B implies r*2^{-(d-k)} tends to zero as d tends to infinity. The event that the retained induced core H is connected and every independent vertex has a retained incident edge is sufficient for full connectivity, so

  R(G) >= R(H) prod_{v in I}(1-2^{-|N(v)|})
       >= R(H)(1-r*2^{-(d-k)}).

If R(H)>=p>1/2 for all d, the right side is strictly >1/2 for all sufficiently large d, contradicting half-connectivity. For a clique core, R(K_d) tends to one by the elementary cut union bound; hence the conclusion applies to near-complete split graphs, without any restriction on how the omissions are distributed.

The explicit bound also implies, for r>=exp(c d) with any fixed c>0, that the number M of neighborhood types is Omega_c(sqrt(d/log d)): when M<=d, log(M Q^M)=O(M^2 log d), and M>d is already stronger. Similarly a uniform deficit k must be Omega_c(sqrt(d/log d)) (if k>=d/2 this is automatic, otherwise use Theorem B and log((k+1)Q^{k+1})=O((k+1)^2 log d)). Thus exponentially large independent complements of half-connected graphs cannot use only a bounded palette of near-universal neighborhood types.

These are necessary structural conditions only. The unrestricted infinite existence question is not resolved, and the large constants are not a practical exact enumeration cutoff. The logarithmic-form step uses the classical Matveev theorem; it has not been Lean-formalized. The accompanying [exact regression](check-arithmetic-contraction-agent22.py) verifies the sandwich (1) on 500 heterogeneous random small graphs, including 13 exact half-connected cases; the proof itself, not the sample, establishes all orders.

Next: seek analogous multiscale contraction with bounded degree palette but no deficit assumption, or apply the obstructions to a concrete proposed infinite construction. A key difficulty is that the core-cut hierarchy may then have order d levels rather than bounded k, making the present polynomial-in-d estimate too weak against r<2^d.
