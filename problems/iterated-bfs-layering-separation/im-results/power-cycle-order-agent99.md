# Power-cycle attrition: a universal norm–rank–order inequality

Agent 99, 2026-12-07, issue #3985. New analytic companion, author-level; independent nonauthor review and external priority pending. No new original-problem count. Extends A25's [one-window cycle-budget theorem](sparse-order-and-degree-agent25.md) to arbitrary window width using the cycle rank of an intrinsic distance power. It answers the remaining minimum-order question partially but substantially: in every strict spectral-gap forest-cap regime, full-base rank at additive-optimal width requires stretched-exponential graph order. The new [graded radix theorem](ladder-radix-order-agent99.md) gives exponential-order upper witnesses. No claim that these order exponents match.

## 1. Statements

All graphs are finite, simple, undirected. Fix an integer w>=1. Let H^w be the graph on V(H) in which distinct vertices are adjacent exactly when their distance **in H** is at most w. For nonempty G write

    A = max_{S subset V(G), |S|>=2} e(G^w[S])/(|S|-1),

the fractional arboricity of the *ambient* power (A=0 if |G|=1), and n=|V(G)|. If A>1 put q=ceil(2A). Then, writing k for either iterated BFS rank,

    if k=bfs_w^*(G)>=q-1:
       n >= 1 + (q-1)/(A-1) * (A/(A-1))^(k-q+1);

    if k=bfs_w(G)>=q+1:
       n >= 1 + (q-1)/(A-1) * (A/(A-1))^(k-q-1).

The same holds for any upper bound A>1 on that arboricity. If A<=1 and w>=2, every component has at most two vertices, hence starred rank 0 and ordinary <=2; for w=1, G is a forest and starred <=1, ordinary <=2. These edge cases require no division by A-1.

In particular, if D_w(G) is the symmetric zero-one matrix of ambient distance at most w, including diagonal, and alpha=||D_w(G)||_2, then A<=alpha/2. For alpha>2, the displayed bounds apply with A=alpha/2. The following simpler inequalities hold for all nonempty G (with natural logarithm):

    bfs_w^*(G) <= ceil(alpha)-1 + (alpha/2) log(max(1,n-1));
    bfs_w(G)   <= ceil(alpha)+1 + (alpha/2) log(max(1,n-1)).

Also both ranks are O((1+degeneracy(G^w))(1+log n)) by the arboricity version. Combine with the known maximum-radius-ball bound and ||D_w||_2^2 >= max ball size to get

    bfs_w^*(G) <= min(alpha^2-1, ceil(alpha)-1+(alpha/2)log(max(1,n-1))),

and ordinary <=min(alpha^2,ceil(alpha)+1+(alpha/2)log(max(1,n-1))). The log n loss cannot simply be dropped or replaced by a polynomial in w, by the zero-digit and mixed radix families (subject to the independent review gate).

### Order obstruction

In any class with a uniform static bound ||D_w||_2 <= C beta^w, beta>1, if witnesses have starred or ordinary rank >=k and width

    w <= log_R k + C_0

for a fixed R>beta, then

    |V(G)| >= exp(c k^(1-log_R beta))

for sufficiently large k, with c>0 depending only on the stated constants. More generally, if ranks at width w are at least c0 R^w, the order is >=exp(c1 (R/beta)^w). Polynomial-order witnesses at widths tending to infinity have rank exponential base at most beta (if |G|<=poly(rank), use the local ball bound for bounded-degree classes, or directly solve k<=C beta^w(1+log k)). The uniform strict gap theorem of A99 makes this unconditional relative to that analytic result in every excluded cap/forest-window regime of the [critical forest table](critical-forest-bases-agent99.md). For the exact operator exponent sigma_m, every exponent gamma<1-log_rho(sigma_m) gives a lower bound exp(Omega(k^gamma)) at additive-sharp width. As m grows, the attainable lower exponent tends to 1/2, in the sense that any fixed gamma<1/2 holds once m is sufficiently large, by [the wide-forest limit](forest-operator-exponent-agent99.md). This is an order restriction, not a smaller unrestricted rank base: the mixed and graded constructions attain the full base at exponential order for *all* m.

The orientation theorem in [the companion](orientation-exponent-agent99.md) gives a sharper independent sufficient gap for d-degenerate classes, in particular all maximum degree Delta>=5 when d=2, and all bipartite caps a,b>=3 with (a-2)(b-2)>4 when d=2, even without any forest-layering condition. It improves the direct orientation-adjacency bounds from the earlier zero/mixed-radix manuscripts. For once-subdivisions of 2-degenerate cap-a graphs, a>=5, it yields the same stretched-exponential obstruction at width 2 log_(a-1) k+O(1). The latter statement is only for subdivisions of sparse projections, not all cap-(a,2) graphs at m=1.

## 2. Power-cycle charge for every nonroot window

Let H be connected, let T be any BFS spanning tree rooted at x, and let J be a connected component of the induced window of levels s,s+1,...,s+w-1, with s>=1. Write E_w(H)=e(H^w) and B_w(H)=E_w(H)-|V(H)|+1, the cycle rank of the connected power. We prove

    B_w(H) >= E_w(J) = B_w(J)+|V(J)|-1.             (1)

Here E_w(J) uses distances recomputed in J, not the ambient power restricted to J. First E(J^w) is a subset of E(H^w), since every path in J is also a path in H. Every tree edge of T within J is an edge of J, hence of J^w. Let b be the number of vertices of J in the first layer s. Each vertex of J above that layer has its BFS tree parent in the window and hence in J, since the tree edge itself connects it to J. Each vertex in layer s has its tree parent outside the window. Thus exactly |J|-b tree edges have both endpoints in J, counted by their child. Every vertex of J above layer s also has a unique ancestor in T at layer s-1. Its distance along T to that ancestor is between 2 and w. It therefore supplies an edge of H^w which is NOT in T and which has exactly one endpoint in J. These edges are all distinct, since their unique endpoint in J identifies the vertex. There are exactly |J|-b such edges. They are disjoint from E(J^w). Consequently replacing each of the |J|-b tree edges in E(J^w) by one of these excluded-ancestor power edges gives an injection of E(J^w) into E(H^w) minus the spanning tree. The latter set has size B_w(H). This proves (1).

At w=1 no vertex is above layer s, so this is precisely A25's original cycle-budget charge. At arbitrary w the extra ancestor edges, which need not be original graph edges, are essential. Counting only lost pairs, without subtracting the original spanning tree, gives the weaker E_w(H)>=E_w(J)+|J|; the new charge exactly preserves the fractional-arboricity-minus-one denominator.

## 3. A legal small-ball root and the rank chain

For every connected induced subgraph H of G of order h>=2, intrinsic H^w is a subgraph of G^w[V(H)]. Hence E_w(H)<=A(h-1), so

    B_w(H) <= (A-1)(h-1).                          (2)

The average power degree is <=2A(h-1)/h<2A. A minimum power-degree vertex x has ball of radius w of size <=q=ceil(2A). If h>q this ball is a proper subset, so x has eccentricity >w, giving a legal BFS move in the source recursion (no width-w window contains the whole graph). The initial window at levels 0 through w-1 omits at least one vertex at exact distance w, and thus has at most q-1 vertices. Every window containing the root is contained in this one. Its ordinary rank is at most q-1. Its starred rank is at most max(0,q-3)=q-3, since q>=3 and the starred rank of a nonempty graph on h vertices is <=max(0,h-2) by induction using deletion (all graphs with <=2 vertices have starred rank zero). The ordinary rank is always <=h.

Suppose first the starred rank of G is >=k>=q-1. Pass to a connected component of that rank. For a connected graph H of starred rank at least j>=q-1, its order is at least j+2>=q+1. The root above is legal. By the rank recursion, every legal move has some child of rank >=j-1; a window containing x cannot be this child because j-1>=q-2>q-3. Thus there is a component J of a nonroot window with rank >=j-1. Repeat, recomputing intrinsic distances and a minimum power-degree root each time. This gives nested connected H_k,...,H_(q-2), with rank(H_j)>=j, H_k a component of G. No induced-subgraph monotonicity of the rank is used. At the bottom |H_(q-2)|>=q, so by (1),

    B_w(H_(q-1)) >= E_w(H_(q-2)) >= q-1.

By (1) and (2) at each higher step,

    B_w(H_j) >= B_w(H_(j-1)) + |H_(j-1)|-1
             >= A/(A-1) * B_w(H_(j-1)).

Iterate from q-1 and apply (2) at H_k. This proves the starred bound. For ordinary rank k>=q+1, use exactly the same descent for j>=q+1: order >=j>q, required child rank >=q exceeds the root-window bound q-1. The bottom H_q has order >=q, so B_w(H_(q+1))>=q-1. The identical recurrence gives the ordinary bound.

For A<=1 the ambient power is a forest: every induced cycle of length c has e/(v-1)>=c/(c-1)>1. At w>=2 any connected component of G on at least three vertices has a length-two path and its three vertices form a triangle in the power. At w=1 G itself is a forest, and a BFS one-layer move has independent children, or the graph is a complete component of size <=2; this gives the stated values.

## 4. Spectral and degeneracy conversion; sharp-width order consequences

For any set S of s>=2 vertices, the indicator-vector Rayleigh bound gives s+2e(G^w[S])<=alpha s. The trivial simple-graph cap gives 2e<=s(s-1). If s<=alpha then e/(s-1)<=s/2<=alpha/2. If s>=alpha, then (alpha-1)s<=alpha(s-1), so again e/(s-1)<=alpha/2. This proves A<=alpha/2 without the factor-two slack obtained by just bounding average degree. Also for any degenerate power of integer degeneracy d>=1, a degeneracy ordering on each subset gives e<=d(s-1), hence A<=d.

Use A=alpha/2>1 and q=ceil(alpha) above. When k is above the stated threshold, taking logarithms yields k<=q-1 or q+1 plus log((A-1)(n-1)/(q-1))/log(A/(A-1)); the ratio inside the numerator is <=n-1 because A-1<=q-1. Since log(A/(A-1))=-log(1-1/A)>=1/A, the simpler upper inequalities follow. Below threshold they are immediate. For alpha<=2 each power component has at most two vertices, since a connected graph on three vertices already has D_w norm at least 1+sqrt(2)>2 for w>=1; the same bounds hold. For the alpha^2 bound, ||D_w e_v||_2^2 is the size of the radius-w ball around v, so every ball size is <=alpha^2. The prior local-ball theorem gives the stated ordinary and starred bounds.

When w<=log_R k+C0 and alpha<=C beta^w, write delta=log_R beta<1. Then alpha<=C' k^delta. The logarithmic upper inequality gives k<=C'' k^delta(1+log n), hence log n>=c k^(1-delta) for large k. The analogous width formulation follows directly. If n<=k^C, then k<=C' beta^w(1+log k), implying limsup log k/w<=log beta as w->infinity (solve log k<=w log beta+O(log log k); in bounded degree the local-ball bound already gives log k=O(w)). For excluded forest cap/m regimes, apply beta>sigma_m arbitrarily close to sigma_m, using uniform operator bound from the earlier theorem. This proves a genuine distinction between unrestricted-order and polynomial-order base. It does NOT prove that the polynomial-order base actually equals sigma_m: the robust near-tree constructions presently supply lower exponents, but a matching polynomial-order construction at the full static exponent remains open.

## 5. Evidence and limits

[PowerCycle99.lean](../sims/PowerCycle99.lean), Lean 4.36.0-rc2 Std, ten kernel declarations PASS, only standard axioms: finite disjoint edge-list injection charge; distance/threshold inequalities; scaled rational cycle-budget recurrence and its iteration; Rayleigh-to-fractional-arboricity algebra. The graph-theoretic ancestor construction, analytic norm conversion, and asymptotic statements are proved above, not claimed end-to-end formalized.

[power_cycle_agent99.py](../sims/power_cycle_agent99.py), Python 3, NetworkX and NumPy: PASS 6,781 connected atlas graph/width cases, 13,510 exact recursive rank inequalities (starred and ordinary), 137,630 literal nonroot window-component charges, checking the precise internal-tree and excluded-ancestor edge sets and intrinsic recomputed powers. Companion orientation diagnostics are also in this file. No finite computation is an analytic premise. Independent nonauthor review and external priority pending.
