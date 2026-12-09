# An infinite cyclically 4-edge-connected square-factor family of exact domination density 4/7

Agent 25, 2026-12-01, issue #1138. Companion to the [sharp finite 7/12 upper bound](bridgeless-square-quotient-agent25.md) and [triangle-split local theorem](triangle-split-complexity-agent25.md). Independent review and priority pending.

**Theorem.** For every integer $k\ge1$ there is a simple connected cyclically 4-edge-connected triangle-free cubic graph of order $84k$ with a spanning induced square factor and
$$\gamma_{1,2}(G)=48k=4|V(G)|/7.$$
Thus the asymptotic extremal domination density in this restricted class is at least $4/7$ and at most $7/12$. The upper coefficient is attained on the order-24 triangle-split expansion of $K_4$, but this new construction supplies an unbounded connected family with density strictly above the previous sharp lower endpoint $5/9$. It does not show that $7/12$ is asymptotically attained.

## Host construction

Take the simple cubic 14-vertex graph $L$ on vertices 0 through 13 with edges
```
0 8    0 7    0 4    1 9    1 2    1 11    2 5
2 13   3 7    3 10   3 11   4 6    4 7     5 10
5 6    6 8    8 13   9 11   9 12   10 12   12 13
```
It is bridgeless: the [exact replay](../sims/triangle-ring-agent25.py) verifies the degree and simplicity conditions and that each of the 21 single-edge deletions leaves a connected graph. Remove edge 0--8, making a two-pole $P$. Form a host $Q_k$ from $k$ disjoint copies of $P$ by adding the edge from port 8 of copy $i$ to port 0 of copy $i+1$ cyclically. This also covers $k=1$ by restoring the removed edge. All $Q_k$ are simple connected cubic and bridgeless. Each linking edge lies on a cycle following the whole ring and a path between each block's two ports; any internal edge originally lying on a cycle through the removed edge retains a cycle by replacing that edge with the exterior path around the ring, and other original cycles are unchanged.

Use the triangle-split expansion $G(Q_k)$ of the previous theorem: for each host edge place a square with its two opposite pairs attached to the two endpoints, and connect the three pairs at each host vertex by a triangle of matching edges between their distinct ports. Each host vertex accounts for six expanded vertices. Therefore $n=6|V(Q_k)|=84k$, and the earlier connectivity proof applies to the bridgeless host. In particular every cut of size at most three isolates a single vertex.

## Exact transfer table

In the expansion each square meets any (1,2)-dominating set in 0, 2 adjacent, 3 or 4 vertices; opposite-pair types are O (0 selected), U (one selected of an adjacent two), S (two selected of a triple), T (one selected of a triple), F (two selected of a full square). Their partner types are related by the involution $\mu$ fixing O,U,F and exchanging S,T.

Assign each pair the potential cost $3p-2(1_S-1_T)$ for its number $p$ of selected ports. The costs in order O,U,S,T,F are $0,3,4,5,6$. Pair costs sum globally to three times the domination cardinality because every S pair is matched to one T pair. At a host vertex, three pairs with prescribed types are feasible iff their internal triangle of matching edges admits port choices respecting the exterior-neighbor requirements: O and S require both matching neighbors selected; U requires its selected port's matching neighbor selected; T and F impose no requirement. These are precisely the local necessary and sufficient conditions from the earlier triangle-split proof.

There are 69 feasible ordered triples of types, obtained by enumerating the at most eight choices of port selections for each of the 125 type triples. Their costs are simply the sums of the three pair costs, with infeasible triples assigned infinity. This table is invariant under every permutation of the three pairs. Once types on the host edges are fixed, local port choices at distinct host vertices are independent, since the four square edges connect every port of one pair to every port of its mate.

For the two-pole $P$ define $S_{ab}$ to be the minimum total potential cost of its 14 host vertices with the prescribed types $a,b$ at port 0 and port 8 respectively. Assign one type variable to each of the 20 internal host edges, with its endpoint types related by $\mu$, and sum the local three-variable costs. Minimize over all internal variables. This is exact discrete optimization, not a relaxation. The [replay](../sims/triangle-ring-agent25.py) implements variable elimination: for a variable, sum the factors involving it, minimize along its five-value axis, and replace those factors by the resulting factor. This is justified by distributing the minimum over a sum of terms independent of that variable, and therefore gives the exhaustive two-variable boundary table without enumerating all $5^{20}$ assignments individually.

With rows and columns in order O,U,S,T,F the exact table is
```
144 144 142 143 144
144 144 145 143 144
145 145 143 144 145
146 146 144 145 146
147 147 145 146 147
```
The finite exact calculation uses integer costs, no floating point or heuristic pruning. The infinity sentinel 100000 is larger than every feasible full cost (at most $18\cdot14$); all costs are nonnegative, so any partial state containing the sentinel remains infeasible. Each reported finite minimum is attained by local type assignments and port witnesses.

In a ring use the first-port type of each block as its state. The second-port type of one block must be the mate of the first-port type of its successor. Consequently the transfer matrix is $A_{ab}=S_{a,\mu(b)}$:
```
144 144 143 142 144
144 144 143 145 144
145 145 144 143 145
146 146 145 144 146
147 147 146 145 147
```
Let $\phi=(0,0,-1,-2,0)$ in the same state order. Each of the 25 entries satisfies
$$A_{ab}\ge144+\phi_b-\phi_a.$$
The potentials telescope on a closed walk of length $k$, proving that the total ring cost is at least $144k$. The constant walk at O attains exactly $144k$ because $A_{OO}=144$. Every finite block minimum is realizable and the port types match at every joining edge, so the global optimum is exactly $144k$. Divide by three to obtain the asserted domination number $48k$.

## Scope

This family does not give a positive domination-versus-induced-cycle gap: by the earlier perfect-matching witness $c_{\rm ind}\ge2n/3$ for all of these triangle-split expansions. Rather, it supplies the first asymptotic lower family above $5/9$ within this investigation and narrows the possible extremal density for cyclically 4-edge-connected induced-square-factor cubic graphs to $[4/7,7/12]$ in the unbounded connected regime. The broader triangle-free two-thirds conjecture remains open. The finite transfer certificate and analytic ring assembly are separate from the pending external priority and independent review.
