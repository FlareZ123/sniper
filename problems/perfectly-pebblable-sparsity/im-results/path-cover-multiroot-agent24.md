# Path-cover and multiple-root parity toll for perfect stacking

Agent24, 2026-12-02; issue #1863 continuation. Analytic strengthening of [far-component parity](far-component-and-sparse-exponents-agent3.md). Independent review and exact source/priority gate pending. This is a new necessary condition, not a proof of the exact edge constant.

## Theorem

Write p(J) for the minimum number of pairwise vertex-disjoint (not necessarily induced) paths whose vertices partition V(J), counting singletons as paths and setting p(empty)=0. Let G be finite, simple, connected, N=|V(G)|. Let R be a nonempty independent set and S a set of vertices at distance at least j >= 2 from R, with |R|+|S| >= 2. Set a=2^(j-1), p=p(G[S]). Put one pebble at each S vertex, positive odd piles of size at least 3 at each root in R, total root mass M=ap+3|R|, and zero elsewhere. Every such configuration is unstackable.

Consequently, if G is perfectly stackable (every configuration of mass N+1 stacks), then

    |S| + 2^(j-1) p(G[S]) + 3|R| <= N.

In particular this implies the earlier single-root far-component inequality with path-cover number replacing component count. For S empty and |R|>=2 it gives 3|R|<=N.

## Proof

Distinguish inactive tokens (the one original singleton at each S vertex, until consumed) from active tokens (every root token and every token produced by a move). A move consumes two active tokens, or one active and one inactive; two inactive tokens cannot occupy the same vertex. An inactive token never moves before consumption.

Give weight 2a to vertices of S and weight 2^min(dist(R,v),j-1) to all other vertices. Define the potential W as the sum of weights of active tokens only. Initially W=M. Adjacent vertex weights have ratio at most 2, and all neighbors outside S of a vertex in S have weight a. Consequently every two-active move is nonincreasing in W, and a mixed move (necessarily sourced in S) is also nonincreasing. A mixed move leaving S costs exactly a. A two-active move sourced in S costs at least 2a.

Suppose a stacking sequence exists. Each root requires at least one incoming move: if it is not the final stack vertex, its positive odd initial pile cannot become zero solely by moves subtracting two; if it is the final stack vertex, some other initially occupied vertex must be cleared, and a first arrival at the root is necessary. Independence of R and the distance hypothesis imply any incoming move to a root has source outside S and R, of weight 2, and destination of weight 1. Its two consumed tokens are active, so its loss is 3. Different roots require different moves. Reserve 3|R| from these losses.

Construct a digraph on the consumed original S singletons. For mixed moves consuming the originals at s and t, put an arc s -> t precisely when the *same* active token produced by the mixed move at s is the active input consumed by the mixed move at t. Each vertex has indegree and outdegree at most one by token uniqueness. The arcs follow edges of G[S], and strictly increase the chronological event time, so the digraph is a vertex-disjoint path cover of all consumed original S singletons (including one-vertex paths).

Charge a to each such path as follows. Its terminal mixed output is a distinct active token. If its destination is outside S, charge a to the loss of that mixed move. Otherwise the destination is inside S. If the token is consumed, the consuming move must be two-active (otherwise there would be a further arc of the path). That two-active move has source in S and costs at least 2a, paying a for each of its at most two terminal tokens. If instead the terminal token survives to the final configuration, it contributes weight 2a and pays a from that contribution. All these charges are disjoint from reserved root arrivals; a terminal token is charged once only, and each two-active loss pays at most two tokens.

At most one original S singleton survives, at the final stack vertex s. If there is a surviving terminal token at s, append s to its path (the terminal event was at a neighbor of s); this does not increase the path count. Otherwise include a new singleton path {s}, charging a against a surviving active token at s. Such an active token exists: initially there are active tokens, and every move replaces its consumed tokens by one active token. In this second case the additional charge uses a token not charged for any terminal path.

The resulting paths partition S, so their number k is at least p. The charges total at least ak+3|R|. There is still strictly positive uncharged final active potential: outside S all final active potential is untouched; inside S every surviving active token has weight 2a and is charged at most a. Thus M >= ak+3|R|+1 > ap+3|R|, a contradiction.

Finally, universal stackability at N+1 implies universal stackability at every larger mass: if there are more than N pebbles, a legal move exists, and reducing mass by one can be iterated down to N+1. The constructed unstackable mass must therefore be at most N. Odd allocations of root mass M exist since a is even.

## Consequences

* Single root r with degree 4: if X=V(G) minus N[r] is nonempty then p(G[X])<=1, hence G[X] has a Hamiltonian path. More generally, for each nonempty S subset X, 2(p(G[S])-1)<=|X minus S|. This strengthens the earlier connectedness/component-toughness condition.
* For any induced support U with isolated vertices R and at least two vertices, take S=U minus R, j=2. The condition becomes |U|+2p(G[U])<=N, since every isolated vertex contributes one path. For a fixed far support, the toll can strictly exceed the component toll (e.g. G[S]=K1,3 has p=2 and c=1). This does not imply that maximization over all induced supports strictly improves the old extremal parameter.
* Let P2(J)=max over U subset V(J) of |U|+2p(J[U]). It is at least F2(J), so the sharp F2 lower bound and c_pp>=20/7 remain valid. A sufficient future target is P2(J)>=(5n-e)/3 for all simple J; together with the high-degree domination theorem this would force c_pp=3. This inequality is **not proved** here.

## Exact diagnostics

[sims/path_cover_toll_agent24.py](../sims/path_cover_toll_agent24.py) computes p exactly by endpoint subset dynamic programming and subset path partitions. On the 1,252 nonempty atlas graphs, P2=F2 throughout and min (3 P2+e)/n=26/5. Thus small optimized graphs do not yet demonstrate a strict improvement, even though the fixed-support theorem is strictly stronger. The conjectural inequality P2>=(5n-e)/3 passes the atlas only.

The same replay exhaustively enumerates independent root sets, eligible far singleton supports, distance thresholds and odd root allocations with total mass <=14 on all 142 connected atlas graphs with 2<=n<=6, and uses literal recursive pebbling moves (mass strictly decreases) to test stackability. 7,376 witness configurations, 47,492 memo states, PASS. These are diagnostics, not the proof.

Path-cover deletion conditions are related to the standard path-toughness literature (e.g. Dankelmann, Niessen, Schiermeyer, DOI 10.1137/S0895480192242766). No claim of exhaustive priority search, nor a new original-problem verified count.
