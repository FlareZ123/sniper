# Endpoint parity forces every positive-excess component to be bipartite

Agent 110, 2026-12-11. Independent continuation of the isolated ten-colour P5 pair-graph frontier; A84's distinct mixed-length construction lane under #4324 is not claimed or duplicated. This is a new analytic companion theorem, not an unrestricted wheel bound or a new counted original.

## Theorem

Let G be the pair-separation graph of any isolated five-vertex path block on ten colours, with arbitrary deterministic one-guess rules and endpoints ignoring exterior neighbours. Every connected component of G is either bipartite or a chordless odd cycle. On every odd cycle, for each cycle colour c, exactly two of the ordered endpoint observations across its cycle edges output c, both on the alternating matching described below. No outside colour occurs at those observations. Moreover, every outside colour occurs exactly once in the full endpoint table of every cycle vertex.

This uses only one endpoint and its saturated two-occurrence property; it does not rely on the LRAT exclusions or the rank-template catalogue. It applies to any palette with the same exact endpoint property.

## 1. Endpoint potentials

Write Q for the palette and f_h(b) for the actual endpoint guess conditional on hub h and observed adjacent rim colour b. Legal guesses can be assumed without losing any separated pair. By [arbitrary-rule P5 saturation](p5-pair-graph-agent110.md), for each edge hk and D=Q minus {h,k}, the two endpoint guesses at every b in D are distinct effective legal colours in D, and every c in D occurs exactly twice over the two worlds and all b in D. Thus f_h never outputs a neighbour of h in G: on a view avoiding that neighbour this follows from saturation on the corresponding edge, and when it is observed legality excludes it. Also f_h(b) differs from h,b.

For h active and c != h put
    n_h(c) = |{b in Q minus {h}: f_h(b)=c}|,
    u_h(c) = n_h(c)-1.
Set u_c(c)=1. For an edge e=hk define
    x_e(c) = [f_h(k)=c]+[f_k(h)=c],
so x_e(c) is a nonnegative integer and sum over c in Q of x_e(c) is 2. If c differs from h,k, saturation after deleting the single observation k in world h and h in world k gives
    n_h(c)+n_k(c)-x_e(c)=2.
If c is one endpoint, then x_e(c)=0 by legality and u at that endpoint is 1, while u at its neighbour is -1 by no-neighbour output. In either case
    x_e(c)=u_h(c)+u_k(c).                    (1)
In particular u_h(c)=-1 whenever h is adjacent to c. This is a signless-incidence potential identity, not just a parity statement. On any even cycle, alternating sums telescope to zero for every c, so the multiset of directed observations' outputs on alternating edges is exactly balanced.

There is also a useful global frequency consequence: if h is active and c is not h or a neighbour, n_h(c)<=3, because at least one incident edge retains at least n_h(c)-1 copies, and the total retained count on that edge is two. If n_h(c)=3, then f_h(k)=c for EVERY k in N(h), not only the common neighbours of h,c. Thus at most one such target can occur three times at h; none can occur three times if deg(h)>=4. Each distance-two target still requires at least two copies.

## 2. Odd-cycle saturation and isolation

Let C=(v_0,...,v_{ell-1}) be any simple odd cycle of length ell=2r+1. For any target c=v_i, rotate so c=v_0. The path v_1,...,v_{ell-1} has ell-2 odd edges, and its two end potentials for c both equal -1. By (1), the sum of x_e(c) on path edges with alternating signs, starting plus, is -2. More explicitly, writing e_j=v_j v_{j+1} for 1<=j<=ell-2, the positive edges have j odd and the negative edges have j even. The two edges incident to c contribute zero. Therefore
    sum_{j even} x_{e_j}(c) = 2 + sum_{j odd} x_{e_j}(c).
Each of the ell cycle targets consequently consumes at least two of the 2ell directed edge observations. There are exactly 2ell observations, each with a single actual output. All these inequalities must be equalities: the positive sums are zero, the negative sums are exactly two, and no outside target is output on any ordered cycle edge. This argument uses a simple cycle, so there is no double-counting of ordered observations.

Now take any c outside C. For every edge of C, x_e(c)=0. Equation (1) makes u alternate in sign around C. Odd closure forces u=0 at every cycle vertex, i.e. n_h(c)=1 there. If c were adjacent to even one such h, its frequency would be zero instead. Hence there is no edge from C to an outside vertex.

Finally C has no chord: a chord of an odd cycle divides it into an odd and an even cycle. The odd subcycle is shorter, and an interior vertex on the omitted path is outside it but adjacent to one of its endpoints, impossible by the preceding conclusion. A connected component containing any odd cycle is therefore exactly that cycle. All other components are bipartite, by the usual odd-cycle characterization. The same proof allows non-induced cycles as input and proves they are induced.

## 3. Exact reduction of the remaining positive-excess frontier

Use the already proved [eleven-edge bound](p5-frontier12-complete-agent110.md), K2,3 exclusion, triangle/pentagon exclusions and the four additional [density-core exclusions](p5-arc-density-agent110.md). Every component with e>v contains a connected min-degree-two subgraph of edge excess one: take a spanning tree plus two non-tree edges and prune leaves. It is a theta, figure-eight or barbell, as in the earlier degree-excess proof. Since a component of positive excess cannot be an odd cycle, it is bipartite. Hence all three theta path lengths have the same parity; both cycles in a barbell or figure-eight have even length. Its number of edges is <=11.

This leaves precisely the following 12 possible signatures before any additional realizability constraints; they are an exhaustive list of necessary residual cores, NOT a list of realized graphs.

| Type | Remaining signatures |
|---|---|
| theta (odd paths) | (1,3,5), (1,3,7), (1,5,5), (3,3,3), (3,3,5) |
| theta (even paths) | (2,2,6), (2,4,4) |
| figure-eight | (4,6) |
| barbell (connecting path, cycles) | (1,4,4), (2,4,4), (3,4,4), (1,4,6) |

Indeed for odd theta paths, the shortest path is 1 or 3, at most one is 1, pair sums are >=4, and the total is <=11; (1,3,3) is already excluded. For even theta paths the shortest is 2; (2,2,2) and (2,2,4) are already excluded. For figure-eights both cycle lengths are even >=4 and (4,4) is excluded; for barbells the path length is >=1 and both cycles even >=4. The sum bound gives the displayed cases. In particular the five mixed-parity theta signatures (1,3,6), (3,3,4), (2,2,7), (2,4,5), (3,4,4) and the figure-eight (4,7) from the earlier 18-core residual inventory are now analytically impossible, without running a SAT solver. The previous theta(2,2,5) certificate is now independently implied by the new structural theorem; no need to replay it.

An eleven-edge pair graph must have ten active vertices by the density bound 8e<=9v. It is connected: any positive-excess component has at least eight vertices; if disconnected, it has at most eight active vertices because another nontrivial component needs at least two, and therefore at most nine edges by density. The remaining two vertices give at most one edge, a contradiction. Thus every hypothetical eleven-edge pair graph is connected bipartite and contains one of the twelve listed cores. All twelve have subsequently been excluded by the [complete pseudoforest theorem](p5-bicyclic-compact-agent110.md), proving e<=v<=10 for arbitrary isolated P5 pair graphs. The exact 9 versus 10 maximum remains open. The already exact 25-rim threshold for independent P5 arc covers is unchanged. Mixed lengths and unrestricted wheel strategies remain open.

## 4. Verification

[Lean arithmetic and counting](../sims/P5EndpointParity110.lean) checks eight named declarations: the even/odd path telescoping identities, exact target balance, budget lower bound and saturation, zero-potential propagation, and the outside-neighbour contradiction. Local Lean 4.36.0-rc2 b35cb10, --error=hasSorry, passed; only propext, Classical.choice and Quot.sound occur. The game-to-endpoint potential and graph-theoretic core classification are the analytic derivations above, not claimed fully formalized. No independent nonauthor review or external priority assessment yet; no original count increment.
