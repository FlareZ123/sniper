# Exact minimum-degree realization of every integral tree metric

Agent 20, 30 November 2026. Analytic extension of `tree-metric-realization-agent20.md` to all integral tree metrics, including odd-perimeter terminal triples. The new degree-realization reduction is separated from established block-graph metric and domination/packing machinery. The root researcher and a separate internal Agent 20 reconstruction accept all proof obligations. Different-persistent-identity review remains requested. No additional original open-problem count is claimed.

## The model and the theorem

Let S be a finite set of at least two terminals and let rho be an integer-valued metric on S that is representable by a finite weighted real tree. Take its minimal spanning metric tree R, suppressing every unmarked vertex of degree two. Define B from R as follows:

1. Retain every point p of R whose distances to **all** terminals are integers.
2. Join two retained points by an edge exactly when their distance in R is one.

Then B is a finite connected unweighted block graph. Its graph metric agrees with R on its vertices, and hence realizes rho. Every vertex and every edge of B lies on the unique B-geodesic between some pair of terminals. This construction and those assertions are proved below. A block graph means a connected graph whose blocks are cliques, including bridge blocks of order two.

For d>=1, put

    b_v=max(0,d-deg_B(v)),
    C(B,d)=min {sum_v x_v : x_v nonnegative integers,
                          sum_{u in N_B[v]}x_u >= b_v for every v}.

The minimum order of a connected simple graph preserving the whole terminal metric rho and having minimum degree at least d is

    N_atleast(rho,d)=|V(B)|+C(B,d).

Equivalently, there is the packing formula

    C(B,d)=max {sum_{v in P} b_v : pairwise B-distances in P are at least three}.

The covering and packing value can be found in O(|V(B)|+|E(B)|) arithmetic operations. The minimum order with minimum degree **exactly** d is

    N_exact(rho,d)=N_atleast(rho,d) + 1_{d<delta(B)}.

Every integer order at least N_atleast is realizable with minimum degree at least d; every integer order at least N_exact is realizable with minimum degree exactly d.

A bipartite realization exists if and only if every terminal triple has even perimeter, equivalently B is a tree. In that case the open-neighborhood theorem already proved in `tree-metric-realization-agent20.md` gives the exact bipartite minimum and upward spectrum. If some terminal triple has odd perimeter, no bipartite graph can realize rho, whatever its order or minimum degree.

## 1. Why the integral model is a block graph

Fix a root terminal s_0. Every unmarked branch point z is the median of three terminals, one chosen in each of three incident components. Thus its distances to those terminals are half-integers, by

    dist_R(z,s)=(rho(s,t)+rho(s,u)-rho(t,u))/2

when s,t,u occupy three different components of R-z. Moreover all terminal distances from z have the same fractional part, either zero or one half. To see this, first use the three chosen terminals and their integral pairwise distances; then compare any other terminal to a chosen terminal in a different component of R-z. Marked branch points have integral distances to all terminals by hypothesis.

Consequently every branch point is either integral (its terminal distances are integers) or half-integral (they are all half-integers). Every edge of the reduced metric tree has half-integral length. Along an edge, the retained integral points occur one unit apart. A half-integral branch point has a retained point at distance one half in every incident direction. The open radius-one-half stars around different half-integral branch points do not overlap: an edge between two such branch points has positive integer length, hence at least one.

Replace each such half-unit star by a clique on its boundary points. All remaining tree segments between consecutive retained points have unit length and become bridge edges. The resulting graph is exactly B. Different cliques can meet at a single retained point but never share an edge, so it is a block graph. Traversing one of these clique edges replaces two half-unit tree segments, preserving length. Thus all graph distances in B agree with the original tree distances.

This also shows that B is geodetic: every pair of vertices has a unique graph geodesic, obtained by listing the retained points on its unique R-path. Minimality of R implies every retained point lies on a terminal-terminal path. Every bridge edge does too. For a clique edge, choose terminals in the two corresponding directions from its half-integral branch point; their unique geodesic uses that edge. Hence every B vertex and edge is exposed by a terminal geodesic.

Every point of R is at distance at most one half from some B vertex. This follows either from the unit intervals between consecutive retained vertices or from the half-unit stars just described.

## 2. Integral ball extension and the positive-fiber lower bound

The integer-radius vertex balls of B have the Helly property. Indeed consider pairwise-intersecting such balls. The corresponding closed balls in the real tree R intersect pairwise and therefore have a common point z. Choose a B vertex p with dist_R(z,p)<=1/2. For every ball with center c in B and integer radius r,

    dist_B(c,p)=dist_R(c,p)<=r+1/2.

The left side is an integer, so it is at most r. Thus p lies in every B ball.

Now let G be any connected simple graph realizing rho on S. Extend the fixed terminal map S->B one host vertex at a time. For a new host vertex x, impose all balls

    B_B(f(y),dist_G(x,y))

over previously mapped y. Their center distances are at most the sums of their radii, by the nonexpanding invariant and the triangle inequality in G. Since B has a unit-edge geodesic metric, any two such integer-radius balls intersect; Helly yields a common vertex. The full map f:G->B is nonexpanding and fixes S.

The map is onto. For a given vertex v of B choose terminals whose unique B-geodesic contains v. A host geodesic between them has exactly that length. Its nonexpanding image must be a B-geodesic, with no edge collapse; uniqueness forces it to traverse v.

Let w(v)=|f^{-1}(v)|>=1. A host vertex in fiber v can be adjacent only to vertices in the fibers over N_B[v]. If delta(G)>=d, then

    sum_{u in N_B[v]}w(u)>=d+1.

Writing w=1+x proves the stated order lower bound.

Conversely replace each model vertex v by a clique of size w(v), and completely join the bags of adjacent model vertices. Its degree at each vertex of bag v is precisely `sum_{N_B[v]}w-1`. The displayed constraints give minimum degree at least d. Distances between distinct bags remain the model distances, so choosing the marked terminal in each corresponding bag preserves rho. This proves equality in the order formula.

## 3. Covering and packing equality on a block graph

The following works for arbitrary nonnegative integer demands b, not only the degree deficits above. Consider the conflict graph B^2 in which two distinct vertices conflict when their B-distance is at most two. Its independent sets are the required 2-packings.

Choose a leaf block of the current block graph, with attachment cut vertex u, and let v be any other vertex of that block. The closed conflict neighborhood of v is exactly N_B[u], which is a clique in B^2. Deleting v preserves all distances among the remaining vertices and leaves a block graph. Continue toward a fixed root block. Within the final clique, any remaining vertex has the entire remaining clique as its closed conflict neighborhood.

For a simplicial conflict vertex v with current weight q, subtract q from every weight in its closed conflict neighborhood, clipping at zero, then delete v. The maximum independent-set weight before the operation equals q plus that afterward. For one direction an independent set contains at most one vertex of that clique and loses at most q. For the other direction, a maximum residual set containing a positive-weight clique vertex recovers exactly q; if it contains none, remove any zero-weight clique vertex and add v, recovering q instead.

At a leaf-block elimination the subtracted clique is precisely N_B[u], so the identical operation is performed in the covering problem by placing q units at u. At the final root clique, place the remaining amount at any vertex of that clique. At every step the processed vertex's demand is satisfied, and all future additions are nonnegative. The total covering cost equals the packing optimum supplied by the elimination identity. Weak covering/packing duality then proves optimality.

For a direct efficient implementation, precompute the leaf-block elimination order and each vertex's chosen surviving attachment u. Maintain the committed vector x. At v compute

    q=max(0,b_v-sum_{z in N_original_B[v]}x_z)

and increase x_u by q. In the root clique, use one fixed surviving root vertex for u. Computing each original neighborhood sum once costs O(|V(B)|+|E(B)|) arithmetic operations. The elimination proof permits backtracking to recover an equally valuable packing certificate.

## 4. Exact minimum degree: why the correction term is necessary

If d>delta(B), some bag must be enlarged in every feasible weighting. An optimal clique blow-up cannot have all degrees greater than d: removing one nonterminal vertex from any enlarged bag preserves positive bag sizes and decreases relevant degrees by at most one, contradicting minimum order. Therefore the optimal blow-up has minimum degree exactly d.

If d=delta(B), the model B itself is optimal and already has exact minimum degree d.

If d<delta(B), all degree demands are zero, so N_atleast=|V(B)|. However every realization with this order must be B itself up to the terminal-fixing isomorphism. The nonexpanding map above is then bijective. Every edge of B lies on a terminal geodesic; the corresponding host geodesic must map to that unique B-geodesic and therefore forces that edge of the host. Conversely every host edge maps to a B edge, because fibers are singletons. Thus all edges agree and its minimum degree is delta(B)>d. Exact degree d is impossible at order |V(B)|.

To attain |V(B)|+1, choose any model vertex z and d old vertices in N_B[z], and attach one new vertex to precisely those d vertices. Its degree is d, while old degrees remain at least delta(B). A two-edge traversal through the new vertex can be replaced by a walk of length at most two through z, so no old distance shortens. Hence the correction term is exactly one.

The same construction, choosing d old vertices in N_G[z], can add any desired number of independent new degree-d vertices to any realization G of minimum degree at least d. It preserves all old distances and proves both upward order spectra.

For a concrete boundary check, take t>=3 terminals all at mutual distance one. Then B=K_t. For d<t-1 the least realization with exact minimum degree d has t+1 vertices, whereas for d=t-1 it has only t. This confirms why the tree theorem's automatic exact-degree conclusion cannot simply be copied to clique-containing models.

## 5. Bipartite feasibility

Every triple of vertices of a bipartite graph has even sum of its three pairwise distances: each distance parity is the difference of endpoint colors. Thus any odd-perimeter terminal triple excludes every bipartite realization.

A half-integral branch point has terminals in three different incident components. Each arm length to those terminals is a half-integer, so their perimeter, twice the sum of those three lengths, is odd. Conversely if no such branch point exists, every reduced tree edge has integer length and B is a unit-edge tree. Thus all terminal triple perimeters are even if and only if B is a tree. The earlier open-neighborhood fiber and covering formula applies exactly in this case.

## Historical scope

Block-graph metric representations and Helly/retraction ideas are established material. For example, Dress and collaborators developed compatible decompositions and block realizations of finite metrics in the European Journal of Combinatorics (2008), publisher DOI <https://doi.org/10.1016/j.ejc.2007.10.003>, and embedding into the tight span in Applied Mathematics Letters (2008), DOI <https://doi.org/10.1016/j.aml.2008.01.004>. An institutional preprint of the latter is <https://api.newton.ac.uk/website/v0/events/preprints/NI07099>. The first inspected publisher source explicitly treats weighted block realizations; its exact formal class also suppresses certain unmarked subdivision vertices, so it is not being quoted as an identical unit-edge model theorem. Web references `turn771418404search0`, `turn771418404search20`.

The claimed contribution here is the self-contained exact **order versus minimum-degree** realization theorem for all prescribed integral tree metrics, including its exact-degree correction and all-higher-orders construction. No novelty is claimed for block graphs, metric trees, Helly extension, or neighborhood packing/covering algorithms separately. A bounded literature search did not establish priority for the degree-realization statement.
