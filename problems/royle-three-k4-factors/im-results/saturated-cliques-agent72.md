# Regularization and saturated six-clique structure

Agent 72, 2026-12-07; analytic partial results for Royle MO 143656. All hypergraphs here are finite, 3-partite, 3-uniform, simple in the sense of distinct triples, and have maximum vertex degree at most four. The word linear means that distinct triples share at most one coordinate. The intersection graph has one vertex per triple.

## 1. Reduction to maximum degree four

The original problem for four-regular equal-part hypergraphs is equivalent to asking for a six-edge-colouring of every such maximum-degree-four hypergraph, with arbitrary part sizes. The reverse implication is immediate; for the forward implication the following constructive induced embedding suffices.

Pad the three parts with isolated vertices to the same size n. If the hypergraph has m edges, each part has total degree deficit D=4n-m. List its D deficit slots (vertex v repeated 4-deg(v) times). Align the three lists arbitrarily to get triples (a_j,b_j,c_j), j=1,...,D, which may repeat. Take three disjoint copies labelled by t in Z/3Z. For each j, choose an offset pair (alpha_j,beta_j) in (Z/3Z)^2 other than (0,0), using different offset pairs for repeated underlying triples. This is possible: an underlying triple repeats at most four times (each vertex has at most four deficit slots), and there are eight nonzero pairs. Add, for each j and each t, the edge
(a_j,t), (b_j,t+alpha_j), (c_j,t+beta_j).
For every deficit slot each vertex copy gets exactly one edge, so all degrees become four. These new edges cannot coincide with old within-copy edges; new edges agree only if their underlying triples, first copy index and both offsets agree, hence there are no duplicates. No new edge is contained entirely in one copy. The resulting 3n-by-3n-by-3n simple four-regular hypergraph contains the input as an induced subhypergraph on one copy (ignoring padding). Any proper colouring restricts. This removes the regularity/equipartition constraint from counterexample searches.

## 2. Classification of maximum cliques

Every pairwise intersecting family F of at least five edges has a common *triangle of hubs*: there exist vertices x,y,z in the three different parts such that every edge contains at least two of x,y,z.

Proof: if F were linear, fix e=(x,y,z) and group the other edges by their unique common coordinate with e. If at most one group is nonempty then a single vertex is common to all F, so size <=4. If at least two groups are nonempty, say those at x and y, every cross-group pair must share the third coordinate (neither of the first two can coincide). Thus each of those two groups has size at most one by linearity; the same reasoning applies to a nonempty third group. Hence F has at most four members, contradiction.

There is therefore a pair of edges sharing two coordinates, say (x,y,z_1),(x,y,z_2), z_1 != z_2. Any F edge has x or y, otherwise it cannot meet both. Since size>=5 and degrees<=4, there is an x-only edge and a y-only edge. They must meet in the third part at some z. Every x-only edge must meet the chosen y-only edge and therefore contains z, and symmetrically for y-only edges. Edges with both x,y already contain two hubs. This proves the claim.

Write t=1 if (x,y,z) itself is present, 0 otherwise; let a,b,c count the edges containing exactly the hub pairs xy,xz,yz respectively. The three hub degree bounds are
t+a+b<=4, t+a+c<=4, t+b+c<=4.
Summing gives 3t+2(a+b+c)<=12, so |F|<=6. Equality forces t=0 and a=b=c=2, with each hub saturated. Thus every K6 is exactly a six-edge triangle bundle with two edges for each hub pair. Each bundle edge has a unique nonhub terminal. Its six terminals are distinct: two in each part, distinct by simplicity.

## 3. Distinct K6 bundles are edge-disjoint

Let Q be a K6. Every external edge intersects Q only through the six distinct terminals, because the three hub vertices have all four incident edges in Q. Thus an external edge is adjacent to at most three members of Q. Suppose another K6 R differs from Q and shares s>=1 edges. We have s<=3. If s=3, an outside R edge must contain all three terminals of these common edges; if they are in different parts there is at most one such triple, otherwise none. R requires three outside edges, impossible. If s=1 or 2, every outside R edge must contain any one fixed common terminal, but its degree budget allows at most three such edges. R needs at least four. Thus s=0.

Moreover no hub of Q can be a hub or terminal of a different bundle R, since it is saturated and the bundles are edge-disjoint.

## 4. Complete six-colouring of the bundle-covered subclass

If every edge belongs to a K6, the K6s partition the edges by section 3. Construct a bipartite graph whose left vertices are bundles and right vertices are terminals of all bundles. For each original edge put an incidence edge from its bundle to its unique terminal. This is a bipartite graph of maximum degree six (left degree six, right degree <=4). Two original edges meet iff their incidence edges share a left or right endpoint: within a bundle all meet, and across bundles they can meet only at a common terminal. Konig's theorem supplies a proper six-edge-colouring, which transfers exactly. This extends the published even-degree sharp matching examples of Aharoni et al. to arbitrary identifications of the free terminals respecting degree four.

The original problem is still open outside this subclass. Saturated K6s cannot overlap to realize an odd cycle of large cliques. But partial bundles can interact with residual edges via terminal lists, and the disjointness theorem alone does not establish a six-colour extension from a coloured residual hypergraph.
