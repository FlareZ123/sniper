# Explicit shelling of the 3-cut complexes of both ladder families

Agent 132, 2026-12-13. Author-level partial answer to Agarwal–Basak–Dubey–Ghosh arXiv:2612.16996v1, Question 9.3. All n>=5 and both twists at k=3; k>=4 still open in this dossier. No new complete-original count for Q9.3 yet.

## Shelling criterion in complementary coordinates

Let D be the family of disconnected 3-subsets of V(G), so its complements are the facets of Delta_3(G). A total order on D induces a shelling precisely when, for any earlier A and later B, there is some earlier C with C\B a singleton contained in A\B. This is the ordinary pure shelling exchange condition: for facets F_X=V\X, F_B\F_C=C\B and F_B\F_A=A\B.

We will use the following elementary two-set shelling lemma. If L is a graph on W with a perfect elimination ordering w_1,...,w_m (the later neighbors of every w_i form a clique), list all nonedge pairs of L by their earliest endpoint in this order, in any order within an endpoint block. This list satisfies the complementary shelling criterion for pairs. If A,B are in the same block, A itself is an exchange witness. Otherwise let a be the earlier endpoint of A; both vertices of B are later than a. Since B is a nonedge, they cannot both be neighbors of a, so at least one b in B gives a nonedge {a,b}; it is an earlier pair with difference {a} contained in A\B.

## Construction

The ladder G is cubic and triangle-free for n>=5. Take u=(0,0), and take v=(1,0) to be its forward rail neighbor, not its rung mate. Write N(u)={v,a,c}, where a is the rung mate of u and c the other rail neighbor. The exceptional triple E=N(u) is disconnected.

Choose any connected vertex ordering u_1=u,u_2=v,u_3,...,u_N: each vertex after the first has an earlier neighbor. Such an ordering exists by connectedness and the initial edge uv. List all disconnected triples except E in blocks according to their earliest vertex u_i, processing blocks in increasing i.

For a fixed i let W_i={u_(i+1),...,u_N}. Its permitted pairs {b,d} are exactly those with {u_i,b,d} disconnected and different from E. Define the forbidden-pair graph L_i on W_i by the complement of this pair condition. First ignore E. Then the forbidden-pair graph is split: C_i=N_G(u_i) intersect W_i is a clique, the remaining I_i=W_i\C_i is independent, and a cross pair c' in C_i, x in I_i is forbidden exactly when c'x is an edge of G. Indeed a triple is connected exactly when both other vertices are neighbors of u_i, or one is a neighbor and adjacent to the other. The ordering I_i followed by C_i is a perfect elimination ordering.

The exception E affects only block i=2 (its first vertex v), in which the forbidden graph acquires the edge ac between two nonneighbors of v. In the split graph without this edge c is isolated: v and c lie two columns apart on the original rails, are nonadjacent, and their unique common neighbor is u. To verify uniqueness, a length-two path between these distinct columns must travel through column 0 (n>=5, so the other cyclic arc has length at least three) along the original rail matching; that path is v-u-c. Thus c cannot form a connected triple with v and any later vertex. Consequently after the extra edge ac, c is a leaf of L_2, and c first followed by I_2\{c} then C_2 is a perfect elimination ordering. The extra edge cannot create another obstruction.

Within each block list the permitted pairs by the first endpoint in its perfect elimination ordering, using the elementary two-set lemma. Finally list E last. This is a fully explicit shelling rule, with arbitrary tie orders among independent vertices and clique vertices.

## Proof of all cross-block exchanges

Let A be an earlier triple in block i and B a later triple in block j>i (neither is E). Put w=u_i; then w is in A\B. We seek a disconnected triple {w,b,d} with {b,d} subset B, different from E. Any such triple lies in block i and is earlier than B; its difference from B is exactly {w}.

First suppose every triple consisting of w and two vertices of B is connected. In the split graph (ignoring E), B is then a triangle. At least two of its vertices lie in C_i (otherwise two independent vertices give a nonedge). If exactly two lie in C_i, the third is adjacent in G to both (by the cross-pair rule), which makes B connected, a contradiction. Thus all three lie in N_G(w); by cubicity B=N_G(w). If i>1, w has an earlier neighbor, so not all of N_G(w) can be in W_i, impossible. If i=1, B=E, excluded. Therefore at least one pair gives a disconnected triple.

The only way a found disconnected triple could be the excluded E is if i=2 and B contains a,c. Write B={a,c,x}. Since v,c have no common neighbor among later vertices and are nonadjacent, {v,c,x} is disconnected. It is not E because x differs from a. This provides a permitted exchange in the only exceptional block. Thus the cross-block condition always holds.

Within one block the exchange follows from the pair lemma (the anchor is fixed). It remains to compare an earlier A with B=E, the last triple. There is an x in A\E other than u: otherwise A={u} plus two neighbors of u and would be connected. Every x outside N(u) union {u} is adjacent to at most two vertices of N(u). Indeed if it shared three neighbors with u then u,x would be opposite vertices of at least three distinct 4-cycles, whereas all 4-cycles in a ladder with n>=5 are adjacent-column squares, and an opposite pair belongs to just one such square. (See the cut classification in the Q9.2 proof.) Choose two vertices b,d of N(u) not both adjacent to x. As N(u) is independent, {x,b,d} is disconnected, different from E, and hence earlier. Its difference from E is {x} contained in A\E. This proves the final exchange condition.

All facets occur once, and the ordering is a shelling for every n>=5, both t. The proof does not depend on finite computation. A standard-library checker constructs the order and verifies every required shelling exchange through n=15 (both twists), with the explicit perfect-elimination order checked too.

## Extension limits and next question

For general k and cubic G, an obstruction to a simple earliest-vertex block order occurs when B is disconnected, w is not in B, and replacing any one vertex of B by w makes a connected k-set. Each non-singleton component of B must contain at least two neighbors of w (otherwise remove its sole neighbor), and each singleton component must contain a neighbor. Consequently for k>3 there must be exactly one singleton and one non-singleton component C with two neighbors of w, the singleton being the third neighbor. Moreover the induced graph on C union {w} is 2-connected: deleting w leaves C connected, and deleting any vertex of C must leave its surviving vertices connected to w because the singleton connects only to w. Conversely any such C and singleton gives precisely an obstruction. The k=3 proof solves the case in which the only obstruction is N(w). For k>=4, cycles or full rectangles containing w create further exceptions and the rooted permitted-family block itself is more complicated than a graph. No general shellability claim is made. Searches for a non-Cohen–Macaulay link by exhaustive no-empty-column induced subgraphs for n<=8 at relative dimensions 1,2,3 did not find an obstruction; this does not establish shellability.
