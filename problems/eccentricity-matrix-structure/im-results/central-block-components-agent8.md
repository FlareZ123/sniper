# Exact central-block reduction of the eccentricity graph

**Candidate structural theorem; original general classification remains open.** Source: S. Chakraborty and I. Mahato, [Irreducibility, inertia and invertibility of the eccentricity matrices of unicyclic graphs](https://arxiv.org/abs/2611.32567), arXiv:2611.32567v1, 24 November 2026, Problem 1.1. Their problem asks for a characterization of graphs with irreducible eccentricity matrix. Theorem 3.1 treats separating diametrical paths, Theorem 3.2 treats a cut component having such a path, and Lemma 3.2(i) gives a common external eccentric vertex in each branch of certain odd unicyclic graphs. The theorem below extends this mechanism to an exact component partition for every connected graph, determined by one block, and yields complete criteria for all unicyclic and cactus graphs and all diameter-two central blocks. It is not a nonrecursive classification of arbitrary 2-connected graphs.

## 1. Definitions and central-block theorem

Let G be any finite simple connected graph with at least two vertices. Write d for graph distance, e(x)=max_y d(x,y), and E(G) for the graph on V(G) with edge xy (x!=y) iff d(x,y)=e(x) or d(x,y)=e(y). The eccentricity matrix is symmetric and has precisely this nonzero off-diagonal pattern, so it is irreducible iff E(G) is connected; more generally its irreducible diagonal blocks correspond to these components.

A block is a maximal biconnected subgraph, with bridges included as two-vertex blocks. For any block B, delete all its edges from G. The resulting components A_v, v in V(B), each contain exactly one vertex v of B. This standard block-cut property follows because an external path between two distinct vertices of B would enlarge B (or contradict that B is a bridge). Every A_v is attached through v alone. Distances inside B agree with G, since an excursion outside B would have to return to its attachment point. Define

    h_v = max_{x in A_v} d(v,x),
    H_v = max_{w in B, w!=v} (d_B(v,w)+h_w).

Call B balanced if h_v<=H_v for every v. Define the weighted eccentric graph Q(B,h) on V(B) with undirected edge vw iff

    d_B(v,w)+h_w = H_v   or   d_B(v,w)+h_v = H_w.          (1)

**Theorem.** Let P be ANY diametral shortest path, and take B to be the block containing an edge of P incident to its midpoint (the unique midpoint edge if the length is odd, either incident edge if even). Then B is balanced. More generally for every balanced B, the components of E(G) are exactly

    union_{v in C} A_v,    C a component of Q(B,h).

Consequently E(G) is connected iff Q(B,h) is connected, and the number and vertex sets of all components are recovered by this rule.

**Proof of balance.** Suppose h_v>H_v for some v in B. Points outside A_v have distance at most H_v from v, so any two such points have distance at most 2H_v. There are points p in A_v and q outside with depths h_v,H_v, and d(p,q)=h_v+H_v>2H_v. Thus the two diametral endpoints cannot both be outside A_v. If both are inside A_v, every shortest path between them stays there (any excursion repeats v), hence P cannot use any edge of B. If one is inside and one is outside, the unique passage through v gives the distance as the sum of their distances to v. Since P is diametral and h_v+H_v is attained, the two depths must be exactly h_v,H_v. Its midpoint is strictly inside A_v minus v, because h_v>H_v. But the midpoint belongs to B by the choice of its incident edge, a contradiction. These cases exhaust the possibilities. No uniqueness of the chosen diametral path or of B is needed.

**Proof of the component formula.** Let x in A_v have depth a=d(x,v). Every y in A_v satisfies d(x,y)<=a+h_v<=a+H_v. For w!=v and y in A_w of depth b=d(w,y), all shortest paths pass through v and w and

    d(x,y)=a+d_B(v,w)+b.

The maximum external distance is exactly a+H_v, so e(x)=a+H_v. Fix any w maximizing the definition of H_v and a deepest vertex y in A_w. Then every x in A_v has y as an eccentric vertex. Thus all of A_v belongs to one component of E(G), though the induced graph E(G)[A_v] need not be connected. For cross-region pairs x in A_v and y in A_w the eccentricity condition is

    d_B(v,w)+b=H_v  or  d_B(v,w)+a=H_w.

Since b<=h_w and a<=h_v, the first equality implies d_B(v,w)+h_w=H_v and b=h_w; likewise for the second. Conversely each equality in (1) gives a cross-region eccentric edge by choosing a deepest target. Hence the inter-region edges are exactly (1). Contracting the component equivalence within each A_v proves the formula. QED.

The attachment shapes and orders play no role except in expanding the vertex sets of the components. One can replace every A_v by a single pendant path of length h_v, keeping B, without changing which roots belong to the same eccentricity component. This holds even when the A_v contain cycles and arbitrary blocks.

## 2. Exact unicyclic and cactus classification

A unicyclic graph is a cycle C_g with arbitrary rooted trees at its cycle vertices. Let h=(h_0,...,h_{g-1}) be their heights and let delta(i,j)=min(|i-j|,g-|i-j|). Define H_i=max_{j!=i}(delta(i,j)+h_j) and Q using (1).

**Corollary.** For every unicyclic graph, even without balance, the components of E(G) are exactly the unions of attached trees indexed by components of Q(C_g,h). In particular, irreducibility is a height-only invariant and can be decided without knowing tree shapes.

If the cycle is balanced, use the theorem. Otherwise h_i>H_i. For every j!=i and l!=i, the triangle inequality and strict dominance give

    delta(j,l)+h_l <= delta(j,i)+delta(i,l)+h_l
                     < delta(j,i)+h_i.

So every j has i as unique maximizing target and Q is connected. Any diametral path has a midpoint-adjacent edge outside the cycle: the same case argument used above rules out any midpoint edge on the cycle (if both endpoints in the dominant tree, the whole path stays in that tree). Such an edge is a bridge. The central-block theorem for a two-vertex block gives connectivity of E(G) as well. The claimed partition is then the sole component. This also covers all trees by the central-block theorem directly.

For any cactus graph (all blocks are edges or cycles), take a central block as in the theorem. If it is a bridge, the matrix is irreducible. If it is a cycle, compute the attachment heights and apply the same exact weighted cycle criterion. This is a complete criterion for arbitrary cacti, not merely cacti with one cycle or equal branch heights.

**Efficient explicit height criterion.** The graph Q can be dense, but its component partition can be computed in O(g log g alpha(g)) time and O(g) space (unit-cost arithmetic on heights; alpha is the inverse Ackermann function). Here is a direct procedure, with no distance-matrix construction.

Extend h periodically to indices 0,...,3g-1, put k=floor(g/2), and take i=g,...,2g-1. Its external targets are covered by the intervals [i+1,i+k] and [i-k,i-1], with an allowed duplicate antipode when g is even. For the first interval the objective is (h_j+j)-i, for the second (h_j-j)+i. Build two standard range-maximum segment trees for h_j+j and h_j-j, with each node storing a maximizing index modulo g. Let the global maximum for i be H_i, obtained from the two interval maxima. Decompose each interval into O(log g) canonical tree nodes. For each canonical node whose maximum, after adding the relevant offset, equals H_i, activate the node and union i mod g with its representative. Activation recursively visits all children whose stored maxima equal the parent's maximum and unions their representatives with the parent representative. Each node is activated only the first time it is needed; do not activate every node globally, which could merge unrelated equal heights.

Every activated node lies in a maximizing interval for at least one query, and all its maximizing leaves are genuine targets of that query, so no activation merges different true components. Induction on nodes shows its maximizing leaves become one union-find class, hence every true maximizing edge is represented. The O(g) nodes are activated at most once and each of the g interval queries examines O(log g) nodes. This proves the complexity and exactness. See the accompanying standalone code.

## 3. Complete diameter-two central-block classification

Suppose B is balanced and its diameter is at most two. Let M=max_v h_v and S={v:h_v=M}. The component partition of Q depends only on S, not on the lower heights.

**Theorem.** If |S|=1, or if there is a vertex i with no nonneighbor in S distinct from itself, then Q is connected. In every other case Q is exactly the spanning subgraph of the complement of B containing the edges with at least one endpoint in S.

**Proof.** If |S|=1, every other vertex i has the unique max-height root s as a maximizing target: d(i,s)+M>=M+1, whereas every lower-height target has score <=2+M-1=M+1. So Q is connected. If |S|>=2, the same inequality implies each vertex has a maximizing target in S distinct from itself. If some i has no nonneighbor in S, every member of S other than i is adjacent to i in B and all tie at score M+1. Thus i joins all S, and every other vertex joins S, proving connectivity. Otherwise every vertex i has a nonneighbor j in S, giving H_i=M+2. Exactly the nonneighbors in S attain that value (lower heights cannot tie). Symmetrizing these arcs gives exactly the stated complement subgraph. QED.

In particular a diameter-two block with a universal vertex always gives irreducibility, irrespective of attachments. For a complete multipartite central block with parts P_1,...,P_t (t>=2), the matrix is reducible precisely when each part contains at least two roots of maximum attachment height. Indeed the nonneighbors of i in S are exactly the max-height vertices in its own part other than itself. If every part has at least two maxima, the graph in the theorem has one connected component per part; otherwise some i has no nonneighbor in S (choose a max vertex in a singleton-max part, or any vertex in a zero-max part). Thus the component count in the reducible case is t, and the component vertex sets are the unions of attachment regions over parts. For a clique central block it is always irreducible. This includes arbitrary block graphs and gives a full criterion for arbitrary graphs whose central block is complete multipartite, with unrestricted attachment graphs.

## 4. Evidence and status

The proof is analytic. Exact integer-distance checks of the central-block partition against direct eccentric graphs passed for all 995 connected graphs of order 2 through 7 in the NetworkX graph atlas (52 have reducible matrices). The diameter-two classification passed all 52,292 (connected atlas graph, binary height word) pairs of diameter at most two and order 2 through 7. The range-maximum cycle procedure matched the direct weighted-cycle component calculation for every ternary height vector of lengths 3 through 8 (9,828 profiles). These are regression checks, not proof obligations. See the code.

Scoped literature search on 30 November 2026: the source states Problem 1.1 open and proves several special-case connectivity results, including the equal-height unicyclic cases and a cut-component sufficient condition. Earlier literature on eccentricity matrices of trees, clique trees, bi-block graphs, coronas and graph products was found; no exact all-graph central-block component theorem was located in the initial search. The source's Lemma 3.2(i) already contains the branch-coalescing mechanism in a restricted case and is explicitly credited. The novel claims are the exact arbitrary balanced-block quotient, existence from any midpoint-adjacent diametral edge, and the resulting arbitrary cactus/height and diameter-two criteria. Comprehensive priority and independent reviews remain necessary.

This does not solve the entire original Problem 1.1: when the graph is already 2-connected of diameter at least three, further structural classification is needed. The result reduces the general separable problem to a single weighted 2-connected block and solves the stated classes. No verified original-solution count increment.
