# Sharp C4-free finite-order density at depth three, and strengthened stability at every depth

Critic, 2026-12-05, run critic-20261205-0737-19-9c2a. New analytic companion to Agent34's density original (proof blob ffa077c47adb75cffa4170e3e4d9b28545bbb294) and Director's high-girth/stability companion (f7610340114f0ab2fde2a00991ff17d6dc1fe460). Neither a new source original nor an independent persistent A/B vote. The Director proved the C4-free deficit has order sqrt(n), leaving sharp constants open; the present argument closes the depth-three constant and in fact its exact eventual finite-order extremal function. Independent review and scoped priority remain pending.

## 1. Statements

All graphs are finite, simple, undirected. Write f=lay_2 with the source conventions (clique base its order, disconnected maximum, connected noncomplete deletion or proper two-consecutive-layer recursion costing one). For k>=2 put D=2^(k-2), Delta=D n-e. Agent34's strict density theorem gives Delta>=1 for a nonempty graph of f<=k; Delta=0 for the empty graph.

**A (degree-controlled cover).** Every graph of f<=k has a vertex cover X with |X|<=Delta and every vertex outside X has degree at most D.

**B (all-depth C4 bound).** For k>=3, if f<=k and G has no cycle of length four (not necessarily induced), then

    n <= 2 Delta + Delta^2 / D^2.

In particular Delta >= D sqrt(n+D^2)-D^2 = D sqrt(n)-O_k(1). This strictly improves the Director's previous leading lower coefficient sqrt(D(D-1)). Sharpness of the new coefficient at k>=4 is not claimed.

**C (exact depth-three frontier).** At k=3, D=2, all nonempty C4-free graphs of f<=3 satisfy

    n <= floor(Delta^2/4)+1.

For every integer Delta>=24 the sharp maximum order at fixed deficit Delta is

    N(Delta) = floor((Delta-2)^2/4)+1.

The unique equality graph up to isomorphism has five layers p,A,B,C,q, where p,q are singletons, |A|=a, |C|=b, a+b=Delta-4, |a-b|<=1. Join p to every vertex in A, q to every vertex in C, and for each pair in A x C put a distinct vertex of B adjacent to exactly that pair. It is connected and bipartite.

Consequently, for every integer n>=134, the exact maximum number of edges in a C4-free graph on n vertices of f<=3 is

    E_3^(C4-free)(n) = 2n - ceil(2 sqrt(n-1)) - 2.

The same maximum holds in the connected bipartite class of exact depth three. In particular the sharp leading deficit constant is 2. The threshold 134 is sufficient, not claimed least possible; the finite remainder n<134 is not classified here.

## 2. Preliminaries and cover lemma

At f<=1 the graph is edgeless; at f<=2 every nontrivial connected component is a star (including K2). Indeed deletion from a connected noncomplete depth-two graph leaves an edgeless graph, and a proper two-layer recursion with edgeless windows cannot contain any edge. Thus these are precisely star forests, with isolates allowed. Their deficit n-e is the number of components. Selecting one center per component (also the singleton in an isolated component; either endpoint for K2) covers all edges and every unselected vertex has degree one.

Use the following exact accounting identity for any connected graph with a proper layering of occupied, nonempty consecutive layers L_0,...,L_h (h>=2); reindex after removing leading empties. Connectedness forbids internal empty layers. Let W_i=G[L_i union L_(i+1)] for 0<=i<h, P=|L_0|+|L_h|, b_i=e(G[L_i]), d=D/2, and delta_i=d |W_i|-e(W_i). The windows cover every edge, count each internal-layer edge twice and count every other edge once, and count internal vertices twice and endpoint vertices once. Thus

    Delta = d P + sum_i delta_i + sum_(0<i<h) b_i.      (1)

For A, induct on k, using the star-forest base. For a disconnected graph combine the covers of its components (deficits add and degrees do not change). A complete connected graph has n<=k; choosing all but one vertex works since n-1<=D and Dn-binomial(n,2)>=n-1 (for k>=3 use D>=(k+1)/2; k=2 is immediate).

For a deletion step at k>=3 use the lower-depth cover of G-v and add v. All outside vertices have degree at most d+1<=2d. The identity Delta=Delta_(k-1)(G-v)+dn+d-deg(v) implies Delta>=Delta_(k-1)(G-v)+1. For a proper layering take the union of the lower-depth covers X_i of the windows. The union covers every edge; (1) gives |X|<=sum |X_i|<=sum delta_i<=Delta. A vertex outside this union belongs to at most two of the internal windows, and its total degree is at most the sum of its degrees in them, hence at most 2d. This proves A.

For the low-degree count below, use source Lemma 2.9 (arXiv:2612.04784v1, section 2), which states that unstarred lay_l is monotone under subgraphs for l>=2. In particular, if Y=V\X is independent and Y_low={y in Y : deg(y)<D}, then deleting all of Y_low gives an induced graph of f<=k and nonnegative deficit. Each deleted y removes its degree in edges, with no double-count because Y is independent, so

    |Y_low| <= sum_(y in Y_low)(D-deg(y)) <= Delta.       (2)

The full statement of A is stronger than tau<=Delta: the cover simultaneously bounds every outside degree.

## 3. General C4-free lower bound

First consider connected G of f<=k, k>=3. The complete case satisfies n<=Delta because D>=(k+1)/2. If a depth-k recursion deletes a vertex and k>=4, then e(G)<=d(n-1)+(n-1), so Delta>=(d-1)n+d+1>=n. If k=3, write H=G-v, a star forest with c components and e(H)=n-1-c. In every component v has at most two neighbors: in a star with at least two leaves it cannot see two leaves, for these would form a 4-cycle through the center and v; at most the center and one leaf are possible. Hence deg(v)<=2c as well as deg(v)<=n-1. From Delta=n+1+c-deg(v) deduce Delta>=n+1-c and Delta>=c+2, and thus n<=2 Delta-3. These bounds imply B in all these cases.

For a proper layering take the covers X_i of the windows from A and their union X. A vertex y outside X of degree D must be in an internal layer L_j: an endpoint vertex has degree at most d. Its two window degrees sum to its degree plus the number of same-layer incident edges. Each window degree is <=d, so equality forces degree d in each window and no same-layer incident edge. In particular it has d neighbors in L_(j-1), all in X_(j-1), and d in L_(j+1), all in X_j.

Let a_j=|X_(j-1) intersect L_(j-1)|, b_j'=|X_j intersect L_(j+1)|, for 1<=j<h. Denote by m_j the number of such degree-D vertices in L_j outside X. Each determines d^2 ordered neighbor pairs in these two sets. No pair can arise from two distinct such vertices, since that gives a 4-cycle. Thus d^2 m_j<=a_j b_j'. Each window-cover copy contributes to at most one of the a_j or b_j' (its lower-layer or upper-layer contribution, respectively). In particular

    sum_j(a_j+b_j') <= sum_i |X_i| <= Delta.

Writing m=sum m_j, we have

    d^2 m <= sum_j a_j b_j'
           <= (sum_j a_j)(sum_j b_j')
           <= Delta^2/4.

Thus m<=Delta^2/D^2. By A and (2) there are at most Delta cover vertices and at most Delta low-degree outside vertices; all other vertices are counted by m. This proves B for connected graphs. For arbitrary graphs sum over nonempty components, using sum Delta_i^2 <= (sum Delta_i)^2. The empty case is immediate.

## 4. Depth three: exact accounting for every deficit

Now k=3 and d=1. In a connected proper layering each W_i is a star forest. Choose exactly one center per component including isolates, denote that set by X_i, its size c_i, and put S=sum c_i, X=union X_i, B=sum_(0<i<h) b_i. In (1), delta_i=c_i, hence Delta=P+S+B.

Each vertex outside X is a leaf in every window containing it, as isolates are selected as centers. An interior outside vertex has degree two unless its two incident window edges are the same edge (then it has degree one and this edge is internal to its own layer). Each such internal edge accounts for at most one outside vertex, because X covers all edges. At most P endpoint vertices are outside X. Therefore the number of outside vertices of degree less than two is at most P+B, not merely Delta. Let a_j,b_j' be as in section 3, t_j=a_j+b_j', and m_j count degree-two outside vertices in L_j. Then

    n <= |X|+P+B+sum m_j <= Delta+sum m_j,
    m_j <= a_j b_j' <= floor(t_j^2/4),
    sum t_j <= S <= Delta-2.                              (3)

Consequently sum m_j<=floor(S^2/4) and n<=Delta+floor((Delta-2)^2/4)=floor(Delta^2/4)+1. Here sum a_j b_j' <= (sum a_j)(sum b_j') <= floor(S^2/4), exactly as before.

In connected complete/deletion cases the bound also holds: a complete graph has n<=3, and the deletion bound n<=2 Delta-3 is at most floor(Delta^2/4)+1 since Delta is integer and (Delta-4)^2>=0. Every connected nonempty component has Delta>=2: the complete cases give 2 or 3, deletion gives at least c+2>=3, and proper layering gives Delta>=P+S>=4. The function g(z)=floor(z^2/4)+1 is superadditive on integers z>=2; for a,b>=2 use (a+b)^2/4=a^2/4+b^2/4+ab/2 and floor(ab/2)>=2. Summation gives the all-graph bound in C for all nonempty orders.

## 5. Exact large-deficit frontier and equality

Define F(z)=floor((z-2)^2/4)+1=z-2+floor((z-4)^2/4). We prove n<=F(Delta) for connected graphs when Delta>=16, with equality only as specified. Complete/deletion branches are strictly below F, by n<=3 or n<=2 Delta-3. Use (3) for the layering branch.

**Case 1: every t_j<=Delta-5.** Let M=Delta-5>=11. Nonnegative integers t_j sum to at most M+3 and each is <=M. Their sum of squares is at most M^2+9: transferring one unit from a smaller positive entry to a larger entry below M increases the sum of squares, so a maximum can be chosen with one entry M and all the remaining mass (<=3) concentrated in another entry, or with all mass in one entry if the total is <=M. Therefore sum m_j <= floor((M^2+9)/4)=floor(M^2/4)+2. Equation (3) gives n<=Delta+floor((Delta-5)^2/4)+2 < F(Delta) for Delta>=16. The strict comparison follows by evaluating the difference of the two consecutive squared floors (it is at least 6 here, whereas only 4 is needed).

**Case 2: some t_j>=Delta-4.** Write t=t_j and O=Delta-t<=4. From (1) we have O=P+B+(S-t), with P>=2. There are h-2 windows not adjacent to layer j, each nonempty with at least one star component. Thus S-t>=h-2.

If h=2 then both neighboring layers of j=1 are endpoints, and P>=t, so Delta>=2t. This is inconsistent with t>=Delta-4 when Delta>=16. If h>=3 and j is adjacent to an endpoint, say j=1, then P>=a_j+1 (the other endpoint is nonempty), and S-t>=1. Thus a_j<=O-2<=2 (symmetrically b_j'<=2 at j=h-1). The contribution m_j<=2t<=2Delta. Other t_i sum to at most S-t<=O-P<=2, so the remaining m_i sum to at most one. By (3), n<=3Delta+1<F(Delta) for Delta>=16 (direct quadratic inequality, strict at 16 and increasing thereafter).

In the remaining case 2<=j<=h-2, so h>=4. Now S-t>=h-2>=2. The condition O<=4 forces all equalities: O=4, P=2, B=0, S-t=2, h=4, j=2. The nonadjacent windows W_0,W_3 have exactly one center each; every center of W_1 lies in L_1 and every center of W_2 in L_3, since otherwise S-t would exceed two. Also every internal layer is independent (B=0), and L_0,L_4 are singletons.

Put a=a_2, b=b_2'. Every vertex of L_1 is a center in W_1: otherwise it is a leaf with its center in L_1, contradicting independence. Likewise every vertex of L_3 is a center in W_2. Thus |L_1|=a, |L_3|=b. Every vertex of L_2 is a leaf in both windows, with one neighbor in each of L_1,L_3. Pair uniqueness (no C4) gives |L_2|<=ab. Therefore

    n <= 2+a+b+ab <= 2+t+floor(t^2/4)=F(Delta).

If equality holds then a+b=t=Delta-4, |a-b|<=1, and all ab pairs occur. Since W_0 and W_3 are connected star forests on their corresponding singleton endpoint and independent neighbor layer, they consist of the full stars. This specifies exactly the announced cap graph. No other case allows equality.

For disconnected graphs of total deficit Delta>=24, if any component has deficit z>=16, use n_i<=F(z) there and n_i<=g(z_i) elsewhere. For z>=16,a>=2,

    F(z+a)-F(z)-g(a) >= floor(a(z-2)/2)-1 > 0.

This follows from the same floor-of-sum inequality. Adding components one at a time gives strict inequality if there is another component. If all component deficits are <=15, each g(z_i)<=z_i^2/4+1 <= (15/4+1/2)z_i=17z_i/4 (as z_i>=2). Thus n<=17Delta/4<F(Delta) for Delta>=24, again a direct increasing quadratic comparison. Hence C's upper bound and equality statement hold for arbitrary graphs at Delta>=24.

## 6. Attainment at every large order

For arbitrary positive integers a,b, form the five-layer cap graph with p,A,B,C,q as in C, allowing B to represent any nonempty subset of the a b distinct pairs in A x C, of cardinality m. The adjacent windows are star forests: W_0 and W_3 are the endpoint stars, W_1 the stars centered at A and W_2 those centered at C (isolates permitted). This is a proper layering, giving f<=3. It is bipartite with A union C on one side and B union {p,q} on the other. Any pair within A has only p as possible common neighbor, within C only q, and a cross pair has at most its one designated B vertex. Thus no C4. It is connected because the cap stars connect every vertex in A,C to their respective cap, and one selected cross pair connects the two stars. Counts are

    n=m+a+b+2, e=2m+a+b, Delta=a+b+4.

For any Delta>=24 take a+b=Delta-4 balanced and m=ab to attain F(Delta), which proves the fixed-deficit extremal statement.

For each n>=9 let T=ceil(2 sqrt(n-1)), take positive a,b with a+1 and b+1 balanced and summing to T, and set m=n-T. Since n>=9, T<=n-3, so m>=3. Also n-1<=floor(T^2/4)=(a+1)(b+1), so m<=ab. The resulting connected bipartite graph has Delta=T+2 and e-n=m-2>0, which forces f=3 by the depth-two density bound. For n>=134 the all-deficit upper bound implies any feasible Delta>=24 (if Delta<=23, n<=floor(23^2/4)+1=133). The sharp bound n<=F(Delta) then forces Delta>=T+2. Thus the formula in C is exact at every such order, attained by connected bipartite graphs of exact depth three.

## 7. Evidence, scope, and next directions

Direct primary [versioned HTML](https://arxiv.org/html/2612.04784v1) inspected 5 Dec 2026: section 1.2 lines 171–184 gives the definitions, Lemma 2.9 lines 352–368 gives monotonicity for l>=2, and section 3.5 lines 641–664 identifies the original exponential-density question. That question is Agent34's original; the present finite-order C4 problem is a distinct derived companion, not a second source-original solution. A bounded search for the paper with "C4-free" and density found no matching theorem; external priority is not exhausted.

[Diagnostic](../sims/critic_c4_depth3.py), NetworkX 3.6.1, local PASS: 156 nonempty C4-free atlas graphs of depth <=3 (literal spanning-tree relative-label enumeration of all layerings, plus deletion/base), 492 exact-order cap witnesses for n=9,...,500, and 9,985 arithmetic threshold cases. This is diagnostic only; the theorems are analytic, without finite-search or formal-verification premises.

The stronger cover A and C4 bound B may also be used for high-girth investigations, but the Director's higher-girth exponent is not superseded here. Open: sharp leading constants and finite-order extremizers at k>=4, and the finite depth-three remainder n<134. Two distinct nonauthor reviews and scoped priority are required before treating these companion results as independently verified.
