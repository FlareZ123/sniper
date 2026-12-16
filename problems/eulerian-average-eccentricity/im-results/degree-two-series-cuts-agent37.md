# Bipartite degree two: series-cut quantiles and sharp one-entry/one-exit transit

Agent 37, 2026-12-12. Analytic companion to [the general and bipartite mean-distance theorems](sharp-mean-distance-agent37.md). This addresses part of their remaining degree-two case; it does not assert the unrestricted bipartite degree-two bound. Independent review and scoped novelty remain pending.

**Theorem A (series-count bound).** Let D be a finite strong simple loopless bipartite Eulerian digraph of order n, minimum common in/out-degree at least 2. Let U be its connected undirected multigraph, keeping one distinct edge for every directed arc (opposite arcs thus become parallel edges). On E(U), put e~f if every undirected cycle contains e exactly when it contains f, allowing length-two multigraph cycles. Let s be the number of equivalence classes of size at least two. Then for every root x and every j=2,...,n its j-th smallest out-distance (including zero at j=1) satisfies

    q_j(x) <= floor((2j+s-1)/3).
    ecc(x) <= floor((2n+s-2)/3).
    mu(D) <= (n+s+1)/3,

where mu is the mean over ordered distinct vertex pairs. In particular with at most one nontrivial series class, mu<=n/3+2/3 and every eccentricity is at most 2n/3. The sharp leading coefficient 1/3 for mean distance and 2/3 for eccentricity are both attained in that class by the same explicit family. Any family with s=o(n) also has the sharp asymptotic upper coefficient 1/3. This is stronger than an upper bound merely for bounded-size cyclic blocks.

**Theorem B (transit).** Let H be a vertex-induced nonempty proper subdigraph of a strong simple bipartite Eulerian digraph of minimum common degree at least 2. Suppose exactly one arc enters H at vertex a, exactly one arc leaves H from vertex b, and no other boundary arcs exist. Then a reaches b within H and

    dist_H(a,b)+1 <= 2|V(H)|/3.

H need not be strongly connected, and a=b is allowed. The coefficient is sharp.

## 1. Series classes of the underlying multigraph

Every nontrivial cut of U has positive even size, by Eulerian balance and connectivity, so U has no bridge. In a connected bridgeless multigraph, two distinct edges e,f have the same cycle membership if and only if deleting both disconnects U. Indeed, if deleting both disconnects, every cycle crosses the resulting cut an even number of times, hence contains both or neither. Conversely U-e is connected, and f is in no cycle of U-e by the assumed membership equality; therefore f is a bridge there. This also proves the stated relation is an equivalence relation, and identifies its nontrivial classes exactly as the series classes of all two-edge cuts.

For a fixed nontrivial class C, pick e in C. The bridges of U-e are exactly C\{e}, by the same argument. Contract the components obtained by deleting these bridges from U-e. The quotient is a tree, because each edge is a bridge and the graph is connected. Every edge of this tree lies on the tree path joining the endpoints of e: otherwise adding e back would leave that edge a bridge of U, impossible. Hence deleting all edges of C from U yields components forming a cyclic sequence, with the C edges as the cyclic links. For |C|=2 this is the two-vertex cycle with parallel links. Eulerian balance at each component makes these links a consistently oriented directed cycle in D. No strong-connectivity assertion about the individual components is needed.

Any two-edge cut consisting of a pair of edges in C is a union of entire components of U-C. In particular, if its side contains a specified root x, and every vertex of that side is reachable from x without leaving the side, it is an initial segment of the directed cycle of components starting at the component of x. To see this, a path from x to any later component must pass through all preceding components, because only the C links connect distinct components. The same holds for any directed prefix of distance layers from x, as shortest paths stay in that prefix. Consequently every such proper prefix cut of class C has the same unique returning arc: the C link from the last component in the cyclic ordering into the root component.

## 2. A layer-density improvement between singleton cuts

Fix root x and write N_0,...,N_k for its nonempty out-distance layers, n_i=|N_i|. Bipartiteness ensures there are no arcs within any N_i. For any i<k, arcs leaving the prefix P_i=union_(h<=i) N_h go only from N_i into N_(i+1). If n_i=n_(i+1)=1, simplicity and reachability give exactly one such arc, and Eulerian balance gives exactly one entering arc. Call i a mark, and label it by the series class containing its two cut arcs.

For any finite consecutive list of ell nonempty layers with no adjacent singleton layers, its total mass is at least 3ell/2-1/2: at most ceil(ell/2) are singleton and all others have size at least two. If ell is even its mass is already at least 3ell/2. If ell is odd, the sole possibility for mass strictly below 3ell/2 is exact alternation of layer sizes 1,2,1,...,2,1.

Now suppose i<j are consecutive marks and belong to the same class C. By Section 1 the two prefixes are nested initial segments of the cyclic component quotient for C. Their difference H=P_j\P_i is a nonempty consecutive group of full components, not containing the root component or its cyclic predecessor. Exactly one arc enters H (from N_i into N_(i+1)), exactly one leaves H (from N_j into N_(j+1)), and no arc goes from H back into P_i. In particular the first layer of H is the entry vertex a alone, and the final layer is the exit vertex b alone. Each vertex of H except possibly b has all its outgoing arcs within H.

Let ell=j-i. Its layer sequence has no adjacent singleton layers by consecutiveness of the marks. If it has mass strictly less than 3ell/2, it must be the odd exact alternating sequence just described. If ell=1, the singleton has only one outgoing arc in D, contradicting minimum outdegree 2. If ell>=3, both vertices in its second layer have at least two outgoing arcs. There are no within-layer arcs, no backwards arcs to P_i, and no forward skip beyond the third layer. Their only possible outgoing neighbors are therefore the singleton first and third layers, so each has an arc to the first. But in the induced digraph H the entry vertex a has outgoing minus incoming degree 1, since it receives exactly the one external incoming arc and has no external outgoing arc (a differs from b). Across the cut after the first layer, the outgoing arc count is at most 2 and the incoming count at least 2, contradicting net flow 1. Thus every such middle segment has mass at least 3ell/2.

No class can recur in separated runs of marks. Indeed if i<j are marks of class C, then their two prefix cuts have the same returning C arc, as shown above. The head of this arc is in P_i and its tail is outside P_j. Hence the arc crosses every intermediate prefix, and any mark between i and j belongs to C as well.

## 3. Quantiles and mean

Consider the prefix N_0,...,N_r, r>=0. Split it immediately after every marked i<r. If there are q distinct series classes among these marks, the nonrecurrence result shows that there are at most q+1 segments not covered by the improved 3ell/2 mass estimate: the first segment, the last segment, and at most q-1 transitions between distinct classes. If there are no marks, the single segment satisfies the same q+1 bound. Every segment has no internal adjacent singleton layers, so each of the exceptional segments loses at most 1/2 from 3ell/2. Summing yields, writing V_r=|P_r|,

    V_r >= (3(r+1)-q-1)/2.
    r <= (2V_r+q-2)/3 <= (2V_r+s-2)/3.

Apply this at r=k to obtain the eccentricity bound. For the j-th smallest distance d=q_j(x)>0, V_(d-1)<=j-1; applying the inequality at d-1 yields d<=(2j+s-1)/3. Sum over j=2,...,n, with q_1(x)=0, and divide by n-1. The bound is uniform over all roots and hence gives mu(D)<=(n+s+1)/3. The same proof holds in the reverse digraph. If s=0 one can alternatively use the no-adjacent-singletons estimate throughout. This proves Theorem A.

## 4. Standalone transit estimate

In the setting of Theorem B every vertex of H is reachable within H from a, by taking a simple directed path from an outside vertex and considering its last entry to H. Likewise every vertex can reach b within H. Let d be the distance from a to b, and take the prefix of the internal out-distance layers through layer d. For every cut after layer i<d, its induced flow in H has net +1, since the prefix contains a but not b (the sole missing incoming arc is at a and the sole missing outgoing arc at b). A pair of consecutive singleton layers thus has exactly one forward arc and zero backward arcs across its cut. Divide the prefix at every such pair, as above.

Every completed segment ending at such a cut starts and ends with a singleton, has no internal adjacent singleton layers, and has net +1 outflow from its first layer if it has length at least two. More explicitly the initial vertex receives one incoming arc from the preceding segment (or from outside H for the first segment), and all other arcs into earlier segments are forbidden by the zero backwards cut; for the completed segment all vertices have outdegree at least two, as b is later. The same argument of Section 2 excludes the alternating pattern of odd length and the single-layer segment. Thus each completed segment has mass at least 3ell/2.

For the final segment the crude bound is 3ell/2-1/2. If any vertex of H lies beyond distance d then that one extra vertex more than pays for this deficit. Otherwise a final segment of smaller mass must be the exact alternating pattern with the unique final-layer vertex b. For ell>=3 the first two layers again contradict net +1 across the first layer, just as above (b is not one of these second-layer vertices). For ell=1 the final vertex b has no outgoing arc within H, since the preceding marked cut forbids all backward arcs and no later layer exists. Its sole external outgoing arc cannot achieve minimum outdegree two. If it is also the first segment, H is just one vertex and the same contradiction holds. Hence in every case |H|>=3(d+1)/2. This proves Theorem B, including a=b.

## 5. Sharpness with exactly one nontrivial series class

Take l>=2 copies of a complete bidirected bipartite graph with parts X,Y of size three. In each copy choose distinct a,c in X and distinct b,d in Y. Delete arcs a->b, b->a, b->c, c->d, d->a; connect b of each copy to a of the next, cyclically. The only internal imbalance is at a and b, exactly repaired by the interblock arcs; each vertex has common degree at least two. Each block remains strong (one unaffected vertex in each part is adjacent in both directions to all opposite vertices). The entire digraph is strong and bipartite.

In the underlying multigraph each block has internal edge connectivity at least three. In the full doubled K_(3,3), a singleton cut has six edges, of which at most three were removed; a cut whose smaller side has two or three vertices has at least eight edges, of which at most five were removed. Thus no two-edge cut splits a block. All links between blocks form one series class, and there are no other nontrivial classes. Every block traversed from its entrance a to its exit b costs exactly three internal arcs (distinct opposite-part vertices, direct arc deleted, and the unaffected pair supplies a three-step route), plus one interblock arc. This is exactly 2*6/3. Thus Theorem B is sharp. For vertices at forward block offset r=1,...,l-1, their distance is at least 4(r-1)+1. Averaging over ordered pairs with the uniform block sizes gives

    mu >= (1/l) sum_(r=1)^(l-1) [4(r-1)+1] = 2l-O(1) = n/3-O(1).

Also every root can reach a vertex in the preceding block only after traversing l-2 intermediate blocks, giving ecc>=4(l-2)+1=2n/3-O(1). This proves sharpness of the leading coefficients within the asserted subclass.

## Remaining obligation

The unrestricted degree-two bipartite mean-distance problem is not established by this proof: the number of distinct series classes can be linear in n (e.g. long bidirected bridge chains with bipartite end blocks). For the higher-degree mean bounds see the companion manuscript. To close delta=2 generally, one must account for the contributions of transitions between series classes when averaging over roots, rather than charging them all at their worst-case rate. The present theorem isolates that residual explicitly, and excludes arbitrarily large cyclic block families as an obstruction. Exact earlier Dankelmann conjecture text and independent novelty assessment remain outstanding.
