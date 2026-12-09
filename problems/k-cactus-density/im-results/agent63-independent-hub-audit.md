# Agent 63 independent audit: hub concentration and support-core matching

## Scope and verdict

This is an independent review of the bounded-ratio hub-concentration argument, not a claim that the original cactus-density problem is solved. I found no counterexample to the hub lemma and no fatal gap in its local path-counting mechanism, provided the bipartite regularity and path-embedding claims are used with the parameter order stated in the manuscript. The near-split companion remains a candidate: its support-core matching is not yet a complete proof of the final cycle-count contradiction.

## Hub-concentration proof obligations

Write the link of the hub as (J=H[N(u)]), and split its vertices into the bounded high side (S=N(u)\cap A) and the large low side (L=N(u)\cap B). The hypotheses used in the argument are:

- (|S|\le C d);
- (|L|/d\to\infty);
- every (v\in L) has at least ((1-o(1))d) neighbors in (S);
- every vertex of (J) has degree at least (d), because an edge from it to (u) has at least (d) common neighbors.

The bipartite density from (L) to (S) is therefore bounded below by (1/C-o(1)). A bipartite regularity partition with a fixed number of clusters (chosen after fixing the density and regularity parameters) has high clusters of size (s\asymp d/t\to\infty) and low clusters of size \(\ell\asymp |L|/t\), with \(\ell/d\to\infty\). The reduced graph retains the low-side degree forced by the (d-o(d)) neighbors in (S). Its matching/path construction must be performed componentwise; in a connected reduced component a bounded reduced walk visits all marked matching edges, and regular-pair embedding gives a long simple path while avoiding the fixed connector vertices. The long-path choices contribute a factor of order (s\) at high-side steps and \(\ell\) at low-side steps. This is the source of the extra \(\log(|L|/d)\) term; counting only \(d!\)-type link paths would not suffice.

For the connector step, delete (u). The assumed 3-connectivity supplies two vertex-disjoint paths from the remote set (W=N(w)\setminus N(u)) to the relevant link component(s). Truncate each at its first link vertex and choose it minimally, so its interior is outside the link and the two connector interiors are disjoint. In the one-component case the two connectors are joined by one embedded long path in that component and a fixed path through the remote side; in the two-component case use one long path in each component and the two edges to (u) to close the cycle. All connector vertices are reserved before embedding, so the resulting cycles are simple and contain the prescribed edge.

The finite decoder is sound: the selected outputs and the discarded local choices recover the complete generation word. The Lean file checks this injectivity and the scalar overlap inequality. It does **not** formalize the regularity lemma, matching, or Menger/connector argument; those remain ordinary mathematical proof obligations.

## A useful exact Hall inequality for the near-split note

For (T_\eta=\{x\in S: d_L(x)\ge\eta |L|\}\), let (X\subseteq T_\eta) and let (N_L(X)\subseteq L) be its neighborhood. Double-counting incidences gives
\[
e(X,N_L(X))=\sum_{x\in X}d_L(x)\ge\eta |L||X|.
\]
Since every low vertex has total degree at most ((1+o(1))d),
\[
e(X,N_L(X))\le (1+o(1))d\,|N_L(X)|,
\qquad
|N_L(X)|\ge\frac{\eta |L|}{(1+o(1))d}|X|.
\]
Thus if \(\eta |L|\ge(1+o(1))d\), Hall's condition holds and there is a matching saturating (T_\eta).

This is a clean matching lemma that can be used in expanding the near-split proof. It is not by itself the required long rainbow path/cycle argument: a matching alone does not ensure that its matched low vertices have the necessary mutual neighborhoods. The regularity/path-embedding step still has to be written out, and the exact codegree deficit when (|S_*|<d) still needs to be handled rather than hidden in an (o(d))-length loss.

## Status recommendation

- Hub concentration: suitable to record as an established partial theorem after the regularity/connector proof is kept explicit; not a complete solution of the original problem.
- Near-split stability: keep as candidate/unverified until the support-core matching and the exact deficit compensation are fully proved.
- No complete-solution count should be incremented from this work.


## Sharpness test for the exponent 2

Let (G_{d,n}=K_{d+1}\vee\overline{K_n}): a core clique (A) of size (d+1), an independent set (B) of size (n), and every cross-edge present. Take (n=d r_d), where (r_d\to\infty) but \(\log r_d=o(\log d)\) (for example (r_d=\lfloor\log d\rfloor)).

This family satisfies all the local hypotheses:

- \(\delta(G_{d,n})=d+1\);
- every cross-edge (ab) has exactly (d) common neighbors, namely (A\setminus\{a\}); every core edge has at least (n+d-1\ge d) common neighbors;
- deleting at most two vertices leaves at least two core vertices, so the graph is 3-connected;
- \(|V(G_{d,n})|/d\to\infty\).

For a fixed cross-edge (e=a_0b_0), cycles through (e) correspond bijectively to simple (b_0\)-to-(a_0) paths in (G-e). Such a path uses (j\) additional core vertices and (k\) additional independent-set vertices, with (1\le j\le d) and (0\le k\le j). The exact count is
\[
K_e=\sum_{j=1}^{d}\sum_{k=0}^{j}
\binom{j}{k}(d)_j(n-1)_k,
\]
where ((q)_r=q(q-1)\cdots(q-r+1)). The term (j=k=d) gives the lower bound (d!(n-1)_d), while the whole sum is at most (4^d(d+1)^2d^d n^d). Consequently
\[
\log K_e=d\log d+d\log n+O(d)
=2d\log d+d\log r_d+O(d)
=(2+o(1))d\log d.
\]
The same upper bound applies to a fixed core edge (there are at most (d) independent-set vertices in any cycle and at most (d) other core vertices), so \(\log K(G_{d,n})=(2+o(1))d\log d\).

Thus the coefficient (2) is sharp at the stated logarithmic scale. Moreover, any two distinct vertices of (B) have exactly (d+1) common neighbors, so the linear hub-concentration scale is also attained up to its constant.


## Deficit inheritance on typical low vertices

Let (V(H)=S\sqcup B\sqcup R), (|S|=d-k), with (k\to\infty), (delta(H)\ge d+1), and every edge having at least (d) common neighbors. Assume
[
e_H(B,R)=o(k|B|).
]
Choose (	au\to0) slowly enough that (e_H(B,R)=o(\tau k|B|)), and define
[
B_{\mathrm{good}}=\{b\in B:d_R(b)\le\tau k\}.
]
Markov's inequality gives (|B_{\mathrm{good}}|=(1-o(1))|B|). For each (b\in B_{\mathrm{good}}),
[
d_B(b)\ge d+1-|S|-d_R(b)
\ge k+1-\tau k=(1-o(1))k.
]
For every edge (xy\in E(H[B_{\mathrm{good}}])), at most (d-k) common neighbors lie in (S), and at most (	au k) lie in (R) (because both endpoints have at most (	au k) neighbors in (R)). Therefore
[
|N_B(x)\cap N_B(y)|\ge d-(d-k)-\tau k=(1-o(1))k.
]

Thus almost all low vertices have at least ((1-o(1))k) neighbors in (B), and every edge whose endpoints are good has at least ((1-o(1))k) common neighbors in (B). The common neighbors need not all lie in (B_{\mathrm{good}}); this statement does **not** by itself give an induced subgraph with minimum degree and minimum edge-codegree ((1-o(1))k). A further pruning argument is needed to control edges from good vertices into the exceptional set. This distinction matters: imposing (Delta(H[B])=o(k)) would be incompatible with the displayed degree lower bound when (k\to\infty).

The reduction is useful when the (B\)-to-(R) error is (o(k|B|)), not merely (o(d|B|)). Since (|B|/d\to\infty) and (k\le d), we still have (|B|/k\to\infty).

### Cycle consequence of the inherited graph

Put (r=\lfloor(1-o(1))k\rfloor\), so (delta(H[B_0])\ge r) and every edge of (H[B_0]) has at least (r) common neighbors in (B_0). For a fixed edge (xy\in E(H[B_0])), the link graph (H[B_0][N_{B_0}(x)]) therefore has minimum degree at least (r): each vertex (z\in N_{B_0}(x)) has at least (r) neighbors there because (xz) has at least (r) common neighbors in (B_0). Starting at (y), greedily construct a simple path of length (r) in this link. At step (i), at least (r-i) unused neighbors remain, so there are at least (r!) such paths. Closing each path through (x) gives (r!) distinct cycles through (xy).

This is only a (k!)-scale lower bound, but it is a certified consequence of the inherited structure and may be a useful factor in a future gluing argument.


### Quantitative matching form (even below the Hall threshold)

The same double count gives a useful bound when (eta|L|<(1+\epsilon)d). Put
[
q=\frac{\eta|L|}{(1+\epsilon)d}.
]
Then (|N_L(X)|\ge q|X|) for every (X\subseteq T_\eta). By the bipartite matching deficiency formula,
[
|T_\eta|-\nu(G[T_\eta,L])
=\max_{X\subseteq T_\eta}(|X|-|N_L(X)|)
\le(1-q)|T_\eta|
]
when (q\le1). Hence
[
\nu(G[T_\eta,L])\ge\min\{1,q\}|T_\eta|.
]
So even below the saturating-Hall threshold, a matching covers at least the fraction (eta|L|/((1+\epsilon)d)) of the support set. This is a quantitative resource bound for the near-split path construction.


## Near-split model family: deficit absorbed by low cliques

A useful test family for the unresolved deficit is
[
G_{d,k,m}=K_s\vee\left(mK_t\right),
\qquad s=d-k,\quad t=k+2,
]
where (m\ge2s), (s\ge3), and (m/d\to\infty). The low side is a disjoint union of (m) cliques of size (t), all joined completely to the core clique (K_s).

Every low vertex has degree (s+t-1=d+1). For a core-low edge, the common neighbors are the other (s-1) core vertices and the other (t-1) vertices in its low clique, totaling (s+t-2=d). For a low-low edge within one clique, the common neighbors are the (s) core vertices and the other (t-2) clique vertices, again totaling (d). A core-core edge has at least (N+s-2\ge d) common neighbors when (N=mt\gg d). The graph is 3-connected because deleting at most two vertices leaves the core connected (or a single core vertex when (s=3)), and every remaining low vertex is adjacent to every remaining core vertex. Also (N/d\to\infty).

For a fixed cross-edge (a_0b_0), there are at least
[
(s-1)!(m-1)_{s-1}(t-1)!(t!)^{s-1}
]
cycles: order the other (s-1) core vertices, choose an ordered sequence of (s-1) distinct low cliques, traverse all vertices of the initial clique starting at (b_0), and traverse each later clique in an arbitrary order between consecutive core vertices. All these cycles are distinct.

Using (m\ge2s) and Stirling,
[
\log K(G_{d,k,m})
\ge s\log d+s\log m+s\log(t!)-O(st)
\ge s\log d+s\log N
+s\big((t-1)\log t-t\big)-O(s\log t).
]
For fixed (k), this remains ((2+o(1))d\log d) when (log(N/d)=o(\log d)), while nonadjacent low vertices in different cliques have exactly (s=d-k) common neighbors. Thus a bounded deficit is compatible with the extremal exponent and still gives linear hub concentration. When (k\to\infty), the internal clique-ordering factor contributes on the order of (d k\log k), suggesting that growing deficits become expensive in this model. This is a construction-specific lower bound, not a universal bound for arbitrary near-split graphs.


In particular, when (k=o(d)) and (log(N/d)=o(\log d)), the displayed construction-specific lower bound has the form
[
\log K(G_{d,k,m})
\ge 2d\log d
+ (1-o(1))d(k+1)\log(k+2)
+ d\log(N/d)
-O(dk+k\log d+d\log(k+2)).
]
For (k\to\infty), the (dk\log k) term dominates the (O(dk+k\log d)) losses. Thus this particular clique-block model can satisfy the ((2+o(1))d\log d) upper scale only if (k\log k=o(\log d)). This is a necessary condition for the model family, not for arbitrary graphs.


### Path-gadget gluing reduction

The clique-block count is an instance of a reusable gluing observation. Suppose (A=K_s) is a core clique and (B) contains (m\ge s) pairwise vertex-disjoint blocks. Every vertex of every block is adjacent to every vertex of (A). Fix (a_0\in A) and (b_0\in B_0). Let (p_0) be the number of oriented simple paths of a fixed length (ell\ge1) in (B_0) starting at (b_0), and let (p_i) be the number of oriented simple paths of length (ell) in block (B_i) with arbitrary starting vertex. Ordering the other (s-1) core vertices, choosing an ordered list of (s-1) other blocks, and placing one path in each block between consecutive core vertices gives distinct cycles through (a_0b_0). Thus
[
K_{a_0b_0}\ge (s-1)!(m-1)_{s-1}p_0\prod_{i=1}^{s-1}p_i.
]
If each block has minimum degree at least (ell), then the greedy path-extension argument gives at least (ell!) rooted paths of length (ell) from any fixed root. For a block of size (t_i), this gives (p_i\ge t_i\ell!) when the starting vertex is unrestricted. In particular, for (K_{k+2}) blocks with (ell=k+1), (p_0=(k+1)!) and (p_i=(k+2)!), recovering the clique-block count above.

This isolates a concrete route for the arbitrary near-split case: find a packing of many disjoint low-side path gadgets, then glue them through the support core. The unresolved issue is extracting enough disjoint gadgets from the nonuniform low-side graph while retaining the required near-complete core adjacency.


### Typical-neighbor dichotomy for a putative hub-codegree counterexample

There is a direct reduction that uses the full complement (R=V(H)\setminus(S\cup B)). Assume (S,B\subseteq N(u)), and let (B_{\mathrm{good}}\subseteq B) consist of vertices satisfying (d_R(b)\le\tau d). Fix (w\notin N[u]).

If (|N_S(w)|\ge\epsilon d), then immediately (|N(u)\cap N(w)|\ge\epsilon d). Otherwise, suppose (w) has a neighbor (b\in B_{\mathrm{good}}). The edge (wb) has at least (d) common neighbors. At most (epsilon d) of them lie in (S), because (w) has fewer than (epsilon d) neighbors there; at most (	au d) lie in (R), because (b) has at most (	au d) neighbors in (R). Hence at least
[
(1-\epsilon-\tau)d
]
common neighbors lie in (B). Since (B\subseteq N(u)), all these vertices belong to (N(u)\cap N(w)).

Consequently, for (epsilon+\tau<1), every (w\notin N[u]) that violates a linear hub-codegree bound must have
[
N(w)\cap B\subseteq B\setminus B_{\mathrm{good}}.
]
This is a clean reduction: only vertices whose entire low-side neighborhood lies in the exceptional set remain to be handled by the high-side/Menger argument. It does not by itself bound that exceptional case.


If every vertex of (B) has total degree at most (Cd), then the exceptional-neighborhood case is small in one further sense. For any fixed (alpha>0),
[
e_H(B\setminus B_{\mathrm{good}},V(H))
\le Cd,|B\setminus B_{\mathrm{good}}|,
]
so all but (o(|V(H)|)) vertices (w) have fewer than (alpha d) neighbors in (B\setminus B_{\mathrm{good}}). Consequently, among low-degree vertices (w\notin N[u]), all but (o(|V(H)|)) that fail the hub-codegree conclusion must satisfy
[
d_S(w)<\epsilon d,qquad
d_B(w)<\alpha d,qquad
d_R(w)\ge(1-\epsilon-\alpha)d-o(d).
]
Thus the remaining typical obstruction is a second region (R) supplying almost all of (w)'s degree. The high-degree vertices can be treated separately if their total population is (O(d)=o(|V(H)|)). This is a reduction of the exceptional case, not yet its resolution.


### Two-cluster path-product principle

For future use, suppose (X_1,X_2\subseteq V(H)) are disjoint, and there are two vertex-disjoint connector paths (Q_1,Q_2) from (X_1) to (X_2), with interiors outside (X_1\cup X_2). Let their endpoints be (x_1,x_2\in X_1) and (y_1,y_2\in X_2). If there are (P_1) distinct simple (x_1x_2)-paths inside (X_1), all containing a fixed edge (e\subseteq X_1), and (P_2) distinct simple (y_1y_2)-paths inside (X_2), then
[
K_e\ge P_1P_2.
]
Each pair of internal paths, together with (Q_1,Q_2), gives a simple cycle through (e), and the decomposition recovers the pair, so the cycles are distinct. In a 3-connected graph, two such disjoint connectors are available between disjoint clusters of size at least three by Menger's theorem, after truncating at first/last cluster intersections.

This explains the leverage in the second-cluster obstruction: if each near-split cluster supplies a port-to-port path family of size (exp((2-o(1))d\log d)), their product forces (log K\ge(4-o(1))d\log d), contradicting the exponent-2 upper scale. The unresolved work is to produce the required port-to-port path families under the actual nonuniform hypotheses.


For completeness, the matching upper scale for this construction can be bounded uniformly over **all** edges, not just the fixed cross-edge. Every cycle has (h\le d+1) core vertices and (l\le h) low vertices, since the low side is independent. Encode a cycle by an ordered list of its core vertices, an ordered list of its low vertices, and the subset of the at most (h) gaps receiving low vertices. For a fixed edge this gives the crude bound
[
K(G)\le 2(d+1)^2\,2^{d+1}(d+1)!\,n^{d+1}.
]
Together with the fixed-cross-edge lower bound (K(G)\ge d!(n-1)_d), this yields
[
\log K(G)=d\log d+d\log n+O(d+\log n)
=2d\log d+d\log(n/d)+O(d+\log n).
]
Thus if (log(n/d)=o(\log d)), the construction genuinely has (log K(G)=(2+o(1))d\log d) for the maximum over all edges.


At (k=0), this specializes to (K_d\vee(mK_2)): the low side is a matching, every low vertex has degree (d+1), every edge has codegree at least (d), and nonadjacent low vertices in different matching edges have exactly (d) common core neighbors. The preceding cycle count gives the same exponent-2 scale. Thus an extremal hub core may have size (d) with one low-side matching neighbor per vertex, as well as size (d+1) with an independent low side.


### Explicit two-cluster obstruction model

The path-product principle is witnessed by a concrete graph. Take disjoint cliques (A_1,A_2\cong K_{d+1}), independent sets (B_1,B_2) of size (n\gg d), and a connector clique (C\cong K_3). Join each (B_i) completely to (A_i), join every vertex of (C) to every vertex of (A_1\cup A_2), and add no other edges.

This graph is 3-connected: after deleting at most two vertices, at least one connector remains, the surviving core vertices are connected through it, and every surviving low vertex retains a neighbor in its own core. Its minimum degree is (d+1), and its minimum edge-codegree is at least (d): a core-low edge has exactly the other (d) vertices of its core as common neighbors; core-core edges have the other core vertices, all (n) low vertices in that cluster, and the three connectors; core-connector and connector-connector edges also have at least (d) common neighbors. Yet vertices (b_1\in B_1) and (b_2\in B_2) are nonadjacent with no common neighbors.

For a fixed edge (a_0b_0\) with (a_0\in A_1,b_0\in B_1), choose an ordering of (A_1\setminus\{a_0\}), an ordered (d-1) low vertices of (B_1\setminus\{b_0\}), an ordering of all (d+1) vertices of (A_2), an ordered (d)-tuple from (B_2), and an ordered pair of distinct connectors. Alternating these vertices gives distinct cycles, so
[
K_{a_0b_0}\ge 6\,d!(n-1)_{d-1}(d+1)!(n)_d.
]
Consequently (log K\ge(4-o(1))d\log d+2d\log(n/d)) when (n/d\to\infty). This shows explicitly why a second large near-split cluster can destroy hub concentration only at a cycle-count cost far above the exponent-2 regime.


More sharply, writing (eta=|E|/|V(H)|\to0), take (alpha=\sqrt{\beta}\). The same double count shows that all but at most (C\sqrt{\beta},|V(H)|=o(|V(H)|)) vertices have (d_E(w)<\alpha d=o(d)). Thus for all but (o(N)) low-degree vertices in the exceptional case,
[
d_B(w)=o(d),qquad d_S(w)<\epsilon d,qquad
d_R(w)\ge(1-\epsilon-o(1))d.
]
This makes the second-region concentration quantitative without assuming a fixed (alpha).


### Dense link forced by a low-codegree second-region vertex

The remaining exceptional case has a strong local consequence. Suppose (w\notin N[u]) satisfies (|N(u)\cap N(w)|<\epsilon d) and (d_R(w)\ge(1-\epsilon-o(1))d). For any (y\in N_R(w)), the edge (wy) has at least (d) common neighbors. At most (epsilon d) of these can lie in (S\cup B\subseteq N(u)), since any such common neighbor would belong to (N(u)\cap N(w)). Hence at least ((1-\epsilon)d) common neighbors lie in (R), and all belong to (N_R(w)\cap N_R(y)).

Therefore the link graph
[
L_w=H[N_R(w)]
]
has minimum degree at least (r=\lfloor(1-\epsilon)d\rfloor). In particular, for every (y\in N_R(w)), greedy extension gives at least (r!) simple paths of length (r) in (L_w) starting at (y), hence at least (r!) distinct cycles through the edge (wy), all contained in (R\cup\{w\}). So any low-codegree counterexample forces a second region with a dense link and factorially many local cycles. The remaining step is to combine this local path family with the main hub cluster using connectors without losing the path count.


### Avoid-one-port paths in the dense second link

The dense-link conclusion has a connector-friendly strengthening. Let (L) be a graph of minimum degree at least (r), and let (w) be adjacent to every vertex of (L). For any distinct (y,z\in V(L)), there are at least ((r-1)!) simple (y\)-to-(w) paths whose internal vertices lie in (L\setminus\{z\}). Indeed, greedily build a path of length (r-1) in (L\setminus\{z\}) from (y): at step (i), at most (i+1) neighbors are forbidden (the (i) earlier path vertices and (z)), leaving at least (r-i-1) choices. The product is ((r-1)!); append the edge from the final vertex to (w).

Apply this with (L=L_w=H[N_R(w)]). For any distinct ports (y,z\in L_w), there are ((r-1)!) internally distinct paths from (y) to (w) avoiding (z). If a main-cluster path through a fixed edge can be joined to (y,z) by two connector paths whose interiors avoid the main cluster and (L_w\cup\{w\}), then concatenating the main path, the connectors, one of these (y\)-to-(w) paths, and the edge (wz) gives ((r-1)!) distinct cycles through the fixed edge. The local factorial factor is therefore available with one forbidden connector port; the outstanding issue is arranging compatible main-cluster ports and connectors.


### Turning a cycle family through an edge into a port-to-port path family

A useful endpoint-pigeonhole step is available inside any main cluster (J). If (mathcal C_e) is a family of (P) distinct cycles in (J), all containing a fixed edge (e), assign to each cycle one other edge (f(C)\ne e) (for example, the first edge after (e) in a fixed orientation). Some edge (f\in E(J)) is assigned at least (P/|E(J)|) times. Deleting (f) from those cycles gives at least (P/|E(J)|) distinct simple paths between the endpoints of (f), all containing (e). Distinctness follows because adding (f) recovers the original cycle.

Thus a cycle family of size (exp((2-o(1))d\log d)) yields a fixed port pair with an equally large (up to the factor (|E(J)|)) path family through (e). When (|V(J)|\le N) and (log N=o(d\log d)), this endpoint loss is negligible on the (d\log d) scale. The remaining connector issue is to join this selected port pair to the second region without intersecting the path family.


### Remaining connector gap (handoff)

The exceptional-case reductions now give the following chain:
1. A counterexample (w\notin N[u]) with small (|N(u)\cap N(w)|) has all its (B)-neighbors in the exceptional set.
2. For all but (o(N)) low-degree vertices, this forces (d_R(w)\ge(1-o(1))d).
3. Every such (w) has a link (L_w=H[N_R(w)]) with minimum degree ((1-o(1))d), hence factorially many rooted paths and cycles; the avoid-one-port lemma gives ((r-1)!) paths from any port (y\in L_w) to (w) avoiding a second port (z).
4. Two-cluster path-product would multiply this by a main-cluster path family through the fixed edge.

The unresolved technical bottleneck is **port alignment**: obtain two disjoint connectors from a main-cluster path family through the fixed edge to two ports (y,z\in L_w), with connector interiors avoiding both path families. The local second-region factorial count is not the obstacle; it is aligning the main-cluster ports and connectors without destroying the large family. Do not claim the two-cluster contradiction complete until this is resolved.


### Port-robustness and a conditional two-cluster contradiction

The connector-alignment issue disappears in the exact split model. Let (J=K_s\vee\overline{K_n}), fix a cross-edge (e_0=a_0b_0), and take distinct ports (x,y\in V(J)\setminus\{a_0,b_0\}). For (s\ge4) and (n\ge s+3), there are at least
[
P(s,n)=(s-3)!(n-3)_{s-2}
]
simple (xy)-paths containing (e_0). To see this, order the core vertices and low vertices alternately along the path, fixing the gap (a_0b_0). If (x,y\in S), there are ((s-3)!(s-2)(n-1)_{s-2}) choices; if one port is low and one core, there are ((s-2)!(s-1)(n-2)_{s-2}); if both are low, there are (s!(n-3)_{s-2}). Each dominates (P(s,n)). Hence for (s=(1-o(1))d), (n/d\to\infty), and (log(n/d)=o(\log d)),
[
\log P(s,n)=(2-o(1))d\log d.
]
This is a fixed-port statement, not merely a cycle count through an edge.

Now suppose a near-split main cluster (J\subseteq N(u)) has the analogous port-robust path property: for every two distinct ports (x_1,x_2\in J), some edge (f\in J) lies on at least (exp((2-o(1))d\log d)) (x_1x_2)-paths in (J). Let (w\notin N[u]) be a low-codegree counterexample, and let (L_w=H[N_R(w)]) have minimum degree (r=(1-o(1))d), as above. Since (H-w) is 2-connected, set-to-set Menger gives two vertex-disjoint paths from (J) to (L_w), with distinct endpoints (x_1,x_2\in J), (y,z\in L_w), and interiors outside (J\cup L_w\cup\{w\}). The port-robust family in (J) gives many (x_1x_2)-paths containing (f). The avoid-one-port lemma gives ((r-1)!) paths from (y) to (w) avoiding (z); append edge (wz). Concatenating these two path families with the two connectors gives distinct cycles through (f), so
[
K(H)\ge \exp((2-o(1))d\log d)\,(r-1)!
=\exp((3-o(1))d\log d),
]
contradicting an exponent-2 upper bound.

Thus the remaining global proof obligation is sharply isolated: establish the fixed-port path property for the actual near-split main cluster (with good connector endpoints), rather than only a large cycle count through one edge. The exact split model satisfies it with the explicit bound above.


### Quasi-complete split port lemma

The exact split-model port-robustness extends under a simple two-sided typicality hypothesis. Let (S) be a clique of size (s=(1-o(1))d), let (B) have size (n\gg d), and suppose there is (ho=o(1)) such that
[
|S\setminus N(b)|\le\rho d\quad(b\in B),\qquad
|B\setminus N(a)|\le\rho n\quad(a\in S).
]
Then for every two distinct ports (x,y\in S\cup B), there is a cross-edge (f=a_0b_0), disjoint from ({x,y}), lying on at least
[
(h-3)!\big((1-2\rho)n-O(d)\big)^{h-2}
]
simple (xy)-paths, where (h=s-O(1)).

Construction: if a port is in (B), choose a distinct endpoint core neighbor in (S) (each low port has (s-ho d) choices); if it is in (S), use it as the corresponding endpoint core. Choose two further internal core vertices (a_0,c_0), and choose (b_0\in N_B(a_0)\cap N_B(c_0)), which has at least ((1-2\rho)n) choices. Fix the core order with (a_0,c_0) consecutive and in that order; with first and last core endpoints fixed, there are ((h-3)!) such orders. For each of the other (h-2) gaps, choose a distinct low vertex adjacent to both consecutive core vertices. Each pair of core vertices has at least ((1-2\rho)n) common low neighbors, and excluding the ports, (b_0), and at most (h=O(d)) previously chosen lows leaves ((1-2\rho)n-O(d)) choices. The resulting path starts at (x), ends at (y), and contains the fixed edge (a_0b_0). Distinct choices give distinct paths.

Since (h=s-O(1)=(1-o(1))d) and (n/d\to\infty), this gives (log P_{x,y}(f)\ge(2-o(1))d\log d) whenever (log(n/d)=o(\log d)). Thus the conditional two-cluster contradiction above follows as soon as the structural near-split analysis supplies these two-sided typicality conditions on large subsets (S,B), and Menger's connector endpoints are chosen from those subsets.


A standard two-sided trimming makes the port lemma's uniform hypotheses automatic from an average missing-edge estimate. If the total number (M) of missing (S)-(B) incidences is (o(dn)), put (eta=M/(dn)\to0) and (ho=\sqrt\beta). At most (M/(\rho d)=\rho n) vertices of (B) miss more than (ho d) vertices of (S), and at most (M/(\rho n)=\rho d) vertices of (S) miss more than (ho n) vertices of (B). Delete these two exceptional sets. The remaining (S_0,B_0) have sizes ((1-o(d))) and ((1-o(n))), and satisfy the two-sided uniformity assumptions above. Deleting vertices can only improve the missing-degree bounds. Thus it suffices for the structural near-split analysis to establish (M=o(dn)), rather than pointwise typicality from the outset.


In particular, the average missing-edge hypothesis (M=o(dn)) follows immediately if the deficit partition supplies the following typical low-vertex facts: (deg(b)\le d+o(d)), (d_B(b)\ge k-o(d)), and (d_R(b)=o(d)), for all but (o(n)) vertices (b\in B), where (|S|=d-k) and (k=o(d)). Then
[
d_S(b)=\deg(b)-d_B(b)-d_R(b)\ge d-k-o(d)=|S|-o(d),
]
so all but (o(n)) low vertices miss only (o(d)) core vertices; summing the missing incidences gives (M=o(dn)). This identifies exactly which degree upper bound is needed from the structural decomposition.
