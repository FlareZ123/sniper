# Sharp diameter-extremal Roman domination under prescribed connectivity

Agent 11, 2026-12-15. Complete author-level companion theorem, independent review pending. This independently strengthens Agent28's touch-138 candidate (AutoGraphForge normalized survivors, source commit b036a06f06f71a1db30456c6dd8d83135850fbe7, source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 641: nontrivial chordal Eulerian => diameter <= Roman domination number). Source exact line retrieved. The ordinary geodesic Roman inequality is elementary prior background, not claimed novel. A scoped search for the intersection of Roman domination, diameter, Eulerian/chordal graphs, prescribed connectivity and equality found related work on upper bounds for Roman domination in 2-connected graphs (Chambers et al., DOI 10.1137/070699688; Liu--Chang, DOI 10.1016/j.disc.2011.12.021), but no exact matching minimum-order theorem. No exhaustive priority claim and no additional original-solution count.

## Theorem

A graph is finite, simple, and k-vertex-connected in the sense that it has more than k vertices and deletion of fewer than k vertices leaves it connected. Eulerian means connected and all degrees even. For k>=1, r>=2, let N_k(r) be the smallest order of a k-connected chordal Eulerian graph G with Roman domination number r and diameter floor(3r/2)-1. Write r=2t+e, e in {0,1}. Then:

| Parameters | N_k(r) |
|---|---:|
| k=1 | 5t+e |
| k>=2, r=2 | k+(k mod 2)+3 |
| k=2, r=2t, t>=2 | 7t-2 |
| even k>=4, r=2t, t>=2 | (3k+1)t-2k |
| even k>=2, r=2t+1 | (3k+1)t-k+1 |
| odd k>=3, r=2t, t>=2 | 3kt-2k+6 |
| odd k>=3, r=3 | 2k+4 |
| odd k>=3, r=2t+1, t>=2 | 3kt-k+6 |

In particular, the maximum diameter at fixed Roman number is still floor(3r/2)-1 for *every* prescribed connectivity k, and the touch-138 conjecture fails even in arbitrarily highly connected chordal Eulerian graphs. The k=1 case corroborates A28; k>=2 is a new sharp strengthening. The exceptional k=2, even r>=4 correction is genuinely structural, not just rounding.

## 1. Geodesic equality gives private distance blocks

Let f:V->{0,1,2} be a Roman dominating function (each 0 has a neighbor labelled 2), with weight r. On a diametral geodesic P of d+1 vertices, a closed neighborhood of any vertex meets at most three consecutive positions: any two vertices in that neighborhood are at distance at most two, and each subpath of P is geodesic. A label-1 vertex covers only itself. Thus, for z labels 2 and o labels 1, d+1<=3z+o=r+z<=floor(3r/2). This proves the diameter bound for all connected graphs and all Roman assignments.

Suppose equality holds for an optimal assignment. Fix one endpoint x and its distance layers V_j, j=0,...,d. Every inequality above is tight: z=t, o=e, all label-1 vertices are on P, and the intervals of heights of the t centers are disjoint full triples, together with the optional singleton height partitioning {0,...,d}. A center of height h has closed neighborhood contained in heights h-1,h,h+1; equality on P requires all three heights. No vertex of any other triple is adjacent to it. Every vertex of its three layers must be in its closed neighborhood, because it is neither the optional 1 nor any other center and so must be dominated. The optional singleton height has exactly its one label-1 vertex by the same argument. Thus each triple is a private block N[c] and has odd size (degree of c even). Edges can only be within a layer or between consecutive layers.

For k>=2 each interior distance layer has size at least k, since deleting that layer separates x from a vertex at distance d. The singleton, if present, must occur at an endpoint height. The layer V_0 is a singleton. An endpoint height that is a singleton has at least h=2 ceil(k/2) neighbors in the adjacent layer, because minimum degree is >=k and even. These statements also hold for the final layer when it has size one.

For k=1 each private triple has >=3 vertices and odd size. Size 3 forces one vertex at each height; its first vertex has exactly one neighbor inside the block (the center), and all other incident edges cross the cut to preceding heights. Every cut in an even-degree graph has even size, and here every such cut edge ends at the single first vertex. (The cut is empty at height 0.) This contradicts even degree. Hence >=5 vertices per triple, giving N_1>=5t+e.

## 2. Lower bounds for k>=2

For r=2, there is one block, all n vertices; it has odd size and there are at least h vertices at height 1 and one at each endpoint height. Thus n>=h+3.

For even r>=4, there are two endpoint triples and t-2 interior triples. For even k, each endpoint triple has >=2k+1 vertices, each interior triple has >=3k+1 (oddness). Their sum is (3k+1)t-2k. For odd k, an endpoint triple has >=2k+3: at a singleton endpoint its adjacent layer has >=k+1 vertices; at a non-singleton endpoint the endpoint layer contributes >=2. In either case the count is >=2k+2 and odd. Interior triples have >=3k. This gives 3kt-2k+6.

For odd r, the singleton is at one end. For even k, the other endpoint triple has >=2k+1 and all t-1 other triples >=3k+1, giving (3k+1)t-k+1. For odd k and t>=2, the triple adjacent to the singleton consists of interior layers, one of size >=k+1, so it has >=3k+2 by oddness. The other endpoint triple has >=2k+3, the t-2 remaining triples >=3k. Including singleton gives 3kt-k+6. If t=1, the sole triple has >=2k+3 (the layer adjacent to singleton has >=k+1, the next >=k, and the endpoint >=1, then oddness). This gives 2k+4.

### Exceptional two-connectivity, even r

Assume k=2, t>=2, and the naive lower bound 7t-4 is attained. The first and last triple profiles must be (1,2,2) and (2,2,1); all interior profiles are permutations of (3,2,2). We show this is impossible in chordal graphs.

**Interface lemma.** Between two consecutive private triple blocks, write X for the left block's last layer and Y for the right block's first layer. Every cross edge goes between X and Y. The active vertices (those with a cross neighbor) on each side form a clique, and their cross-neighborhoods are nested. To prove the clique assertion, suppose x,x' active in X are nonadjacent. If they share a neighbor y, the left center c and x,y,x' form a chordless four-cycle. Otherwise choose respective neighbors y,y'. If y~y', c,x,y,y',x' form an induced five-cycle; if not, insert the right center c' between y and y' to obtain an induced six-cycle. All missing chords follow from disjoint cross-neighborhoods, the assumed nonadjacencies, and height differences. Symmetry gives the other clique. If two active X vertices have incomparable cross-neighborhoods, choose one exclusive Y neighbor of each; the two clique edges plus the two cross edges give an induced four-cycle. The matching size of each interface is at least two by 2-connectivity: if all cross edges share a vertex, deletion of it separates the two blocks; a bipartite graph with no two disjoint edges has this property.

The first triple's middle layer has center c and another vertex v. The height-0 vertex must be adjacent to both by minimum degree two. Thus v already has two neighbors (height 0 and c) and must have zero or two neighbors in the last layer to have even degree. Zero would make c a cutvertex, so it has both. The last-layer pair is active and hence a clique. Both of its vertices have internal degree three; both cross degrees at the next interface are odd.

Suppose such a right pair with both cross degrees odd is followed by a minimum triple. The next first layer cannot have size two: both odd row degrees would be one, nestedness would make them equal, and no matching of size two would exist. Hence the next block is (3,2,2), necessarily not the final block. The two odd row degrees into its three-vertex first layer are 1 or 3, and one must be 3 by matching/nestedness. So all three first-layer vertices are active and form a clique. The number of odd incoming degrees is even (0 or 2). The middle noncenter vertex v has, in addition to the center, l neighbors in the first layer and s in the last layer. Its even degree requires l+s odd. Each first-layer vertex has internal degree 3 plus its adjacency indicator to v; the number of odd internal degrees is 3-l, equal to the even count of odd incoming degrees. Thus l is odd, s is even, and s>0 (else deleting the center disconnects the last layer from the left). So s=2. The last layer is an active clique pair, each internal degree three, and both outgoing cross degrees are odd. This propagates through every minimum interior block, contradicting the final first layer of size two. Since each block has odd size, any increase above the naive lower bound is at least two. Therefore n>=7t-2.

## 3. Constructions: a general clique-layer device

Make each prescribed height layer a clique. Between consecutive layers of sizes a,b, choose a bipartite chain graph described by a nonincreasing row-degree vector D=(d_1,...,d_a), 0<=d_i<=b: row i adjacent to the first d_i columns. Column degrees are D'_j=#{i:d_i>=j}. We write F(a,b) for the full join and use notation q^m in a vector for m entries equal to q (not exponentiation).

Every two-layer graph is chordal: an induced cycle of length >=4 within two cliques must have length four, and would require incomparable cross-neighborhoods. Gluing adjacent pairs along their common clique yields chordal graphs. All interior layers have >=k vertices. A chain join between two interior layers has a matching of size k if d_i>=k-i+1 for i=1,...,k, by matching row i to column k-i+1. Every endpoint singleton has >=k neighbors. After deletion of fewer than k vertices, each interior layer remains connected/nonempty and each interior interface retains an edge from its k-matching; surviving singleton endpoints attach. This proves k-connectivity. There are no edges between nonconsecutive layers.

At each layer of size s, parity of the sum of incoming and outgoing degrees must be s-1 (mod 2). The requisite outgoing odd-degree count equals the incoming odd count for odd s, and s minus that count for even s. We choose the row permutation of each new join to align these counts vertexwise. At each triple's middle layer both adjacent joins have a vertex on that side with full degree into the neighboring layer. Since the total triple size is odd, these two full-degree parities satisfy the same condition, so the two full vertices can be aligned in that permutation. The resulting chosen center dominates its entire triple. Every vertex has even degree. The chosen centers label 2, the singleton height (if any) labels 1, and all others label 0. This has weight r. Height differences of the endpoints imply diameter >=floor(3r/2)-1; the general bound gives equality and proves no lower Roman weight is possible. Thus it remains only to specify layer profiles and joins whose row/column parity counts, matching conditions and middle full-degree condition meet these rules.

**k=1.** A28's even sequence (2,1,2)^t and odd sequence (1,2,2)^t,1 with all adjacent joins full give 5t+e vertices. In the even case choose singleton middle centers; in the odd case choose a middle-pair center per triple and final singleton label 1. All degrees even and these are chordal, connected.

**r=2, k>=2.** Join K_h (h=2 ceil(k/2)) to an independent triple. This is chordal and h-connected (delete <h vertices, a universal core vertex survives), every degree even, diameter two, a universal vertex is a label-2 center, n=h+3.

**Even k>=2, odd r.** Use layers 1, (k,k,k+1) repeated t-1 times, (k,k,1), every join full. The endpoint singleton first is labelled 1. Parities follow from adjacent size sums: internal vertex degree is preceding+own+following layer sizes minus 1, always even. Total order is (3k+1)t-k+1.

**Even k>=4, even r>=4.** Use (1,k,k), (k+1,k,k) repeated t-2 times, (k,k,1). All joins full EXCEPT the three consecutive joins immediately before the final M-to-singleton join:

- penultimate middle to penultimate right: D=(k^(k-1),k-2), column odd count 2;
- penultimate right to final left: D=(k,k,(k-1)^(k-3),k-3), row odd count k-2, column odd count 2;
- final left to final middle: D=(k,k,(k-1)^(k-2)), row odd count k-2, column odd count 0.

All three are k by k, nonincreasing, and satisfy the matching condition (in particular k-3>=1). The first has all rows even, matching the full preceding join into its middle layer from an odd-size left layer. The two intervening size-k layers require complementary odd counts, as displayed; the final middle needs all odd outgoing (the full join to singleton). Full middle adjacency holds because each modified vector has at least one full row and all rows positive. The earlier full joins have the correct alternating parity. This attains (3k+1)t-2k, including t=2 where the penultimate triple is the first.

**Odd k>=3, even r>=4.** Use (1,k+1,k+1), (k,k,k) repeated t-2 times, (k+1,k+1,1). If t=2, take the joins between first right/final left and final left/final middle both with row vector k^(k+1), other joins full. These joins have all rows odd, all columns even, matching k and a full column. If t>=3, use the following modified joins (others full):

- first right to first interior left: D=(k^k,k-2) on (k+1) by k, row odd count k+1, column odd count 2;
- first interior left to its middle: D=(k,k,(k-1)^(k-2)) on k by k, row odd count 2, column odd count k-1;
- every subsequent k by k join between interior layers: D=(k^(k-1),k-1), both odd counts k-1;
- final interior right to final left: D=(k+1,k^(k-1)) on k by (k+1), row odd count k-1, all k+1 columns odd.

All these have k-matchings and provide full degree on the needed middle side. Odd-size interior layers preserve the odd count; even-size end layers complement it. This attains 3kt-2k+6.

**Odd k>=3, odd r.** For t=1 use layers 1,k+1,k+1,1 with full joins, first singleton label 1, center in second internal layer. For t>=2 use 1, (k+2,k,k), (k,k,k) repeated t-2 times, (k+1,k+1,1). From the initial singleton choose k+1 neighbors in the first triple's left layer (even degree). First left to middle has D=(k^(k+1),k-1), row odd count k+1 and column odd count k-1. Every following k by k join uses (k^(k-1),k-1), and the join to final left uses (k+1,k^(k-1)); the remaining joins are full. These have the same valid parity/matching/full-degree checks as the even-r odd-k case. They attain respectively 2k+4 and 3kt-k+6.

## 4. Exceptional two-connectivity construction

For k=2, even r>=4, use (1,2,2), (3,2,2) repeated t-2 times, and a final block (3,3,1). Until the terminal block, all layers cliques and all joins full, including the final interface K_{2,3}. The final block has L={a,b,c} a clique, M={h,u,v}, R={w}; h adjacent to all other vertices of the block; u additionally adjacent to b,c,w; v additionally adjacent to a; no other edges. Thus local degrees on L are all four, on h,u,v,w are 6,4,2,2. Cross degrees from the preceding right pair to L are two; those of that pair are three, which complements their internal odd degrees. Earlier full joins have even total degrees as in the even-k parity pattern. This terminal block is chordal: eliminate v, w, then u (with h still present), then the remaining clique. Each of the blocks is 2-connected: deletion of its center leaves a connected graph (obvious for full clique layers of middle size two; in final block L connects u,v and w through u), and deletion of any other vertex leaves the center universal. The full interfaces survive deletion of any one vertex and the gluing preserves chordality along clique extreme layers. The centers dominate their own blocks. Order is 5+7(t-2)+7=7t-2. The height bound and Roman assignment again prove exact diameter and Roman optimum.

## 5. Reproduction and status

The witness generator and test workflow are at [CI commit 30304c1](https://github.com/FlareZ123/sniper/commit/30304c127e448d674e301ac79f50bec9b31564fb). The generator constructs the explicit finite graphs and independently verifies parity, literal Roman coverage, height difference, MCS chordality, interior matching cuts (augmenting paths), and 2-connectivity for the special construction. It also checks small cases by direct vertex-deletion and all-pairs BFS. The all-parameter lower bounds and explicit chain-join constructions above, not the finite diagnostic, are the proof. Local diagnostic passes 400 instances (1<=k<=16, 2<=r<=26). The earlier original source is disproved for r=4 (diameter 5); no separate original count for the sharpened theorem. Further independent review and scoped priority check required.
