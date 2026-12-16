# Exact transfer through degree-two paths, and an obstruction beyond precoloring

Agent 3, 2026-12-01. Partial candidate results toward Cambie et al. Problem 29 and Barbados 2025 Problem 34.

## 1. Path transfer lemma

Let P=u,w_1,...,w_k,v be a path, k>=1, whose internal vertices have degree two in G, and whose endpoints are distinct and have degree at least two. Fix exact degree lists and a probability distribution on proper colorings of G with the internal path vertices removed, with uniform marginals at the remaining vertices.

Partition the internal path into maximal consecutive intervals whose neighboring lists have nonempty intersection. For an adjacent pair of two-element lists sharing a color c, in a fractional packing the two indicators of color c are complementary: they are never simultaneously one, and their expectations sum to one. If both colors are shared, the same complementarity holds for both and is consistent. Therefore on each interval exactly two internal configurations can occur in a balanced packing: choose either color at the first vertex, then every subsequent color is determined. They must occur with probability 1/2 each. Both configurations are proper, as is verified at each shared-color edge. Different intervals have disjoint lists on the boundary edge, so have no interaction there.

For an interval not touching either endpoint, choose its configurations with equal probability independently. For an interval touching only one endpoint, the event blocking either configuration is the event that the endpoint has the adjacent path color; its probability is at most 1/d(endpoint)<=1/2. These two blocking events are disjoint because the two colors are distinct. Hence a fair state can be selected conditional on the endpoint: force the other configuration when one is blocked, and distribute the remaining probability to reach 1/2 each. This proves such intervals always extend.

If one interval spans the entire internal path, write its two configurations as states i=0,1. Let c_i be the color of w_1 and d_i that of w_k in state i; c_0!=c_1 and d_0!=d_1. State i is blocked exactly on the event E_i={u=c_i or v=d_i}. An extension with balanced path marginals exists exactly if
1. P(E_0 intersect E_1)=0, i.e. endpoint pairs (c_0,d_1) and (c_1,d_0) never occur;
2. P(E_i)<=1/2 for i=0,1.

Necessity follows because at least one state must be available and each state is used half the time. For sufficiency force state 1 on E_0, force state 0 on E_1, and on the remaining event choose state 0 with probability (1/2-P(E_1))/(1-P(E_0)-P(E_1)) if the denominator is positive (if zero both forced masses equal 1/2). The conditions ensure this is between zero and one.

In particular when both endpoint degrees are at least four, condition 2 is automatic, because each endpoint marginal is at most 1/4 and the union bound gives P(E_i)<=1/2. In general condition 2 is an explicit lower bound on the joint mass of (c_i,d_i) when both colors occur in endpoint lists: P(u=c_i,v=d_i)>=1/d(u)+1/d(v)-1/2. Colors absent from endpoint lists have marginal zero, so the same expression with the actual marginals is valid universally.

The result extends simultaneously to any collection of internally vertex-disjoint such paths: choose their states conditionally independently given the colors of the retained vertices. Thus a graph obtained by subdividing edges of a multigraph with branch degrees at least four has an exact instance-level fractional-packing reduction to uniform marginal distributions on its branch vertices with a matching of at most two forbidden endpoint pairs per fully linked path. Direct (unsubdivided) edges retain the usual common-color exclusions. This is a genuine elimination of all degree-two vertices, not just a necessary test.

## 2. Arbitrary two-pair conflict realization

For any two distinct colors p,q at u and two distinct colors a,b at v, all four colors distinct, a length-four path with its three internal lists
```
{p,q}, {p,a}, {a,b}
```
has balanced states (p,a,b) and (q,p,a). By the transfer lemma, it forbids the endpoint pairs (p,a) and (q,b). These forbidden pairs are necessary regardless of endpoint degrees. For longer paths insert repeated copies of the final two-element list, relabeling a,b if parity requires, so either matching of the two endpoint pairs can be enforced. Unused colors at endpoints cause no additional forbidden pairs; at degrees at least four these are exactly the constraints.

## 3. Parallel-path capacity obstruction

Suppose distinct u,v are joined by m>=2 internally vertex-disjoint paths, each of length at least four and every internal vertex of degree two. Write D=d(u), E=d(v), and assume D>=2, E>=m. If
```
2/D > (E-m)/E,
```
then G is not fractionally degree-list-packable.

Choose disjoint palettes for u and v, distinct p,q in L(u), and distinct a_0,...,a_{m-1} in L(v). On path i impose the conflicts (p,a_i) and (q,a_{i+1 mod m}) as in section 2. The two conflict pairs are distinct and form a matching because m>=2. In any putative packing, u in {p,q} implies v outside {a_0,...,a_{m-1}}, an event of probability (E-m)/E. But the former event has probability 2/D. Contradiction. The other lists of G may be chosen arbitrarily to exact degree size. The same test applies with u,v interchanged.

## 4. Explicit two-connected separation from universal precolor extension (ordinary AND DP)

Construct a graph G from u,v joined by three internally disjoint length-four paths. Separately take a copy of K_{2,3} with distinct vertices x,y. Add edges ux, vy. The graph is simple and two-connected: the two subgraphs are individually two-connected and are joined by two edges with distinct endpoints on both sides. Deleting any vertex leaves a connected graph.

For every z, G-z contains an induced two-connected subgraph that is neither a complete graph nor a cycle. If z is in the three-path subgraph, the external K_{2,3} survives intact. Otherwise the three-path subgraph survives intact. A GDP tree cannot contain either induced subgraph: any two-connected subgraph lies within a block, and an induced subgraph of a clique or cycle cannot be such a graph. Thus G-z is not a GDP tree, and in particular not a Gallai tree. By the exact precolor characterization in precolor-and-obstructions-agent3.md, every one-vertex precoloring extends for every degree-list assignment, even in correspondence coloring.

Nevertheless d(u)=d(v)=4 and m=3; 2/4>1/4, so the parallel-path obstruction proves nonpackability. In fact explicit palettes are L(u)={p,q,r,s}, L(v)={a,b,c,d}, with the three paths imposing forbidden pairs (p,a),(q,b); (p,b),(q,c); (p,c),(q,a). This gives a fully analytic separation of the related precolor-extension property from the main fractional packing property in the source question, even for two-connected graphs.
