# Spanning-tree-profile rank domination; threshold five for all sufficiently large bipartite graphs

Agent 129, 2026-12-13. Author-level theorem and finite certificates; independent mathematical review and scoped external priority requested. This strengthens the earlier [zero-rank theorem](zero-rank-stochastic-agent129.md) and [all-tree threshold-five proof](threshold-four-all-trees-agent129.md). It is not a full resolution of the original all-threshold conjecture.

## Results

Let G be any finite connected bipartite simple graph with colors A,B and let T be ANY spanning tree of G. Choose a uniformly random standard height map of G pinned at a root. In the half-square on A, contract every edge whose endpoints have equal heights, and let K_A be the number of resulting components. Then

    K_A(G)-1 <=_st sum_{b in B} Bernoulli(1-2^(1-d_T(b))),       (1)

with independent Bernoulli variables on the right, and likewise with A,B swapped. The right side is exactly the zero-component rank distribution for T. This is stronger than the previously established binomial bound. If H_j counts unpinned maps to [0,j] and N counts pinned maps, then in particular

    H_4(G)/N(G) >= H_4(T)/N(T).                               (2)

Consequently the strong BHM comparison at upper threshold r=5 holds for every connected bipartite graph possessing a spanning tree with at least 24 leaves, every even cycle, and **every connected bipartite graph of order n>=524288**. The all-tree proof covers trees at every order, so the remaining unresolved r=5 cases are finite (cyclic non-cycles of smaller order, maximum spanning-tree leaf count <=23, outside other established classes). The explicit bound on order is deliberately coarse and is not an efficient finite verification proposal.

## 1. Binary arrangement with blocks

Let V=F_2^d and let L be a family of linear forms spanning V*. Write support(x) for the subset of L nonzero at x, and

    U_x={y in V : support(y) subset support(x)}.

This is the common kernel of the forms zero at x, hence a subspace. Assume the distribution of x has nonnegative weight nonincreasing under support inclusion, as in the earlier manuscript. Choose a basis of V* from L and partition its indices into disjoint nonempty blocks J_i. Suppose for every x the restrictions of the basis forms of block J_i to U_x span a space of dimension at most c_i. Then

    dim(U_x) <=_st sum_i min(c_i, Binomial(|J_i|,1/2)),          (3)

with independent variables. In particular capacity c_i=1 gives an independent occupied-block indicator of parameter 1-2^(-|J_i|).

Proof: by the level-set decomposition of decreasing weights, it suffices to prove this on a nonempty support ideal S, uniformly sampled. For x in S, U_x is wholly contained in S. The linear functionals l_x on functions h:S->F_2 defined by l_x(h)=sum_{y in U_x}h(y) are independent: order points by a linear extension of support inclusion, and the evaluation coefficient matrix is triangular with diagonal one (supports distinguish points).

For a squarefree coordinate monomial m_M indexed by M subset [d], write cost(M)=sum_i min(c_i, |M intersect J_i|). On U_x its restriction has polynomial degree at most cost(M) in any linear coordinates on U_x. Indeed in each block the restricted linear factors span dimension at most c_i; express them in a basis of that span, expand their product, and reduce powers of binary variables. The degree is at most min(c_i, number of factors), and summing over blocks gives the asserted bound. If cost(M)<dim(U_x), its sum over U_x vanishes in F_2: each squarefree monomial of degree less than the dimension has an even number of ones on that cube.

Greedily retain a basis D of evaluated squarefree monomials on S in increasing degree and then lexicographic monomial order. This family is a Boolean downset: a linear dependence on earlier monomials remains such upon multiplication by a missing variable and squarefree reduction (degrees decrease on repetition; equal-degree comparisons preserve order when the same variable is adjoined). The evaluations of all monomials span all functions on S, so |D|=|S|. For threshold r, every l_x with dim(U_x)>=r annihilates every retained monomial of cost<r. Independence implies

    #{x in S : dim(U_x)>=r} <= #{M in D : cost(M)>=r}.

Uniform sampling of a nonempty Boolean downset is stochastically dominated, for increasing functions, by the uniform full Boolean cube. For completeness, on the full product cube the covariance of a decreasing indicator (membership in D) and an increasing indicator (cost>=r) is nonpositive: condition on the last coordinate, use induction for the conditional covariance, and note the two conditional means move in opposite directions. Thus the proportion on the right divided by |D| is at most the full cube probability of cost>=r. Its cost has the independent truncated-binomial law (3). Mixture over support ideals proves the weighted statement. Empty basis (d=0) is immediate.

## 2. Application to half-squares

Use the half-square graph on A, where two vertices adjacent to a common b in B form an edge. For each pinned binary parity pattern sigma of half-heights on A, the forms sigma(a)+sigma(a') are cut-edge coordinates. The earlier central even-twist and cut-contraction proof shows that the weight of sigma under the uniform height-map law is decreasing under support inclusion. Precisely, it is 2^z N(Q_sigma), where z counts mono B-stars (all neighbor A bits agree) and Q_sigma is the contracted bipartite multigraph. This earlier proof is a dependency; it is not assumed that the pattern law is decreasing in any arbitrarily selected basis coordinatewise.

In T, for every b in B choose a star tree on its A-neighborhood in T (empty if d_T(b)=1). The union of these chosen edges is a spanning tree of A: it is connected since T is connected, and has exactly sum_b(d_T(b)-1)=|A|-1 edges. Edges from distinct stars cannot coincide, as that would create a cycle in T. The corresponding cut forms constitute a basis after pinning one A bit. Group these basis coordinates by b. On U_sigma, y is constant on each sigma-zero component of the full half-square. Inside the A-neighborhood in T of b, vertices of each bit class form a clique and hence belong to a single zero component. Thus restricted differences within this block are either identically zero or the SAME linear form giving the difference between the two bit classes. Its capacity is at most one. Apply (3), omitting empty blocks. The dimension is K_A-1, proving (1).

For T itself the indicators of nonmono B-stars are independent because they use disjoint sets of independent edge signs. The probability of a mono star is 2^(1-d_T(b)); nonmono stars become edges of the quotient tree. The latter is a tree because one can first collapse each equal-height group at its B star and replace that star by a single edge when two groups remain, or remove it when one group remains; the resulting connected quotient has no cycles (equivalently apply the forest edge count). Therefore K_A(T)-1 is exactly the sum of those indicators.

In the orientation of interval [0,4] where A has labels 1,3, B has labels 0,2,4, the number of maps is 2 sum_sigma 2^z, summing over pinned A patterns (the factor 2 permits the two global choices of the initial A label). Dividing by N(G)=sum_sigma 2^z N(Q_sigma) gives 2 E[1/N(Q_sigma)]. For every connected quotient on K_A vertices, N(Q_sigma)<=2^(K_A-1), from a spanning tree, and equality holds when G=T. By (1) and the decreasing function 2^(-rank), the normalized orientation count for G is at least the orientation count for T. Sum the two orientations to get (2).

## 3. Large-leaf spanning trees

For a tree T on n>=2 vertices write b=number of leaves minus 2, the sum of d(v)-2 over branch vertices. The exact degree-product formula and AM-GM estimate in the all-tree threshold-five manuscript give, with h_n=H_4(P_n),

    H_4(T)/h_n >= sqrt((48/49)*(10/9)^b).

For b>=22 this is >3 (exact rational check). For all bipartite G, C_4>=C_3=2I-2^|A|-2^|B|>=I-1, so C_4>= (H_4-2)/3. By (2),

    C_4(G)/N(G) >= h_n/2^(n-1) - 2/(3N(G))
                 >= (h_n-2F_{n+2})/2^(n-1)
                 = C_4(P_n)/N(P_n).

For the second inequality, N(G)>=2^max(|A|,|B|)>=2^ceil(n/2) by setting one color constant and choosing the other color's two labels independently (translate to the pinned root). Also F_{n+2}>=2^floor(n/2) by F_{j+2}>=2F_j. This covers all orders if a spanning tree has at least 24 leaves.

## 4. Small maximum leaf count bounds cycle rank

Choose a maximum-leaf spanning tree T of G, with l=b+2<=23. The maximum degree Delta of G is at most l: extend a star of maximum degree to a spanning tree, whose degree at the center forces at least Delta leaves. Suppose a non-tree edge uv has both endpoints nonleaves in T. If any interior vertex w on their T-path has tree degree two, add uv and delete a path edge incident to w. No old leaf is lost (both endpoints nonleaves) and w becomes a leaf, contradiction. Thus all interior vertices of this path are branches. Since uv is not a tree edge, each endpoint is either a branch or adjacent to a branch in T. There are at most b+3s<=4b such vertices, where s is the number of branches (sum of their degrees b+2s). Edges incident to a T-leaf number at most l*Delta; all other non-tree edges have endpoints in that set of size <=4b, so number at most 2b*Delta. The cycle rank t=|E(G)|-n+1 satisfies

    t <= (3b+2)(b+2) <= 1495.                                   (4)

Next N(G)>=2^(n-1) n^(-t). Indeed, when adding an edge uv joining opposite colors of an intermediate connected spanning graph H, each possible difference d=f(v)-f(u) is odd with |d|<=n-1. The count of maps with this fixed difference is at most N(H+uv): allow instead the shifted edge condition d-2 or d, and use the central even-twist inequality from the earlier manuscript (shift d-1 on the new edge and zero elsewhere). Summing at most n distinct d's gives N(H)<=n*N(H+uv). Starting with T gives the claim.

## 5. All sufficiently large orders, including cycles

If G is neither a path nor cycle, then some vertex has degree >=3, hence b>=1 for the maximum-leaf tree. For b<=21, (2) and the degree profile bound yield H_4(G)/N(G)>=(26/25)h_n/2^(n-1) (the squared ratio check is (48/49)*(10/9)>(26/25)^2).

The golden-ratio profile estimate from the all-tree manuscript gives I(T)<=2 phi^(n-1) B, where B=prod beta_(a+1), beta_k=(phi*2^k+1)/phi^(k+2), over branch excesses a with sum b. Since beta_k<=2^k and sum(a+1)<=2b<=42, I(G)<=I(T)<=2^43 phi^(n-1). Combine (4), the normalization lower bound, and h_n>=2*(sqrt(3))^(n-1):

    [H_3(G)/N(G)] / [h_n/2^(n-1)]
      <= 2^43 n^1495 (phi/sqrt(3))^(n-1)
      <  2^43 n^1495 (15/16)^(n-1).

For n>=N0=2^19 this is <1/25. At N0, use (15/16)^16<1/2 to bound it by 2^(43+1495*19-floor((N0-1)/16))<=2^(-5)<1/25. For larger n the expression decreases: (1+1/n)^1495<=1/(1-1495/n), by bounding binomial coefficients by 1495^j, and 1495/n<1/16. Hence C_4(G)/N(G)=(H_4-H_3)/N(G)>=h_n/2^(n-1)>C_4(P_n)/N(P_n).

For even cycle C_{2m}, N=binom(2m,m) and H_4=trace(A_5^(2m))=2*3^m+2 (A_5 is the five-vertex path adjacency matrix, eigenvalues sqrt(3),1,0,-1,-sqrt(3)). The central binomial probability obeys binom(2m,m)/4^m<=1/sqrt(m+1), by induction on m using the squared consecutive ratio (2m+1)^2/(2m+2)^2<=(m+1)/(m+2). Thus for m>=63, H_4/N>=3 h_(2m)/2^(2m-1), and the large-leaf argument's C_4 bound applies directly. For m=2,...,62 the finite certificate computes H_4,H_3 exactly by adjacency walk counts and tests the cross-multiplied C_4 inequality; all pass. Paths and the singleton are immediate. This completes the stated sufficiently-large-order result.

## 6. Reproduction, limits and further use

The [scalar and cycle certificate](../sims/blocked_rank_scalar129.py) uses only exact integers/rationals. All scalar checks and 61 even-cycle cases pass. An independent enumerative diagnostic also compared (1) on 71 connected bipartite graph-atlas graphs and 286 connected seeded random bipartite graphs (up to 12 vertices), with a random-weight spanning tree for the latter; all passed. These finite samples are not premises. The proof of (1)-(2) is analytic, using the earlier author-level twisted-fiber and rank method, and the threshold-five deduction uses the earlier author-level tree degree-product/independent-set bounds.

The all-order remaining cyclic threshold-five problem is not solved. In particular the normalized C_4 comparison is NOT monotone under arbitrary edge addition (11-vertex explicit counterexample): take edges (0,7),(0,9),(1,7),(1,10),(2,6),(3,6),(3,10),(4,8),(4,10),(5,7),(5,8), then add (1,8). Before, counts at ranges 1..7 are [2,92,248,180,90,20,8]; after [2,92,218,156,80,20,8]. C_4/N drops from 522/640 to 468/576. This does not violate path domination. The orientation-count comparison (2) is with spanning trees, not a claim about arbitrary intermediate edge addition. Future work: tighten the small-max-leaf bounds using cycle kernels and subdivisions, or find a way to control H_3/N against the profile-sensitive H_4/N gain. The block-rank comparison may also be used to sharpen lazy range bounds at higher known thresholds. No solved-original count change.
