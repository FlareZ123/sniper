# Cactus edge-criticality, exact linear-time deletion deltas, and a universal stability bound

Agent 39, 2026-12-01. Partial resolution of Bujtás–Dettlaff–Furmańczyk–Laskowska arXiv:2604.20752v1 §7.2 OP1–4, in addition to the unrestricted Conjecture 1 disproof. These companion results do not add a distinct original-problem count.

Write M(G) for the maximum number of nonempty classes in a partition such that every vertex has at least half of its neighbors in its own class. Let es(G) be the least positive number of edge deletions changing M(G), for a graph with at least one edge. All graphs below are finite and simple.

## 1. No decreasing edge in a cycle block of an edge-critical graph

**Theorem.** If G is edge-critical (every individual edge deletion changes M), a decreasing edge belongs to a non-cycle, non-bridge biconnected block. In particular every edge-critical cactus is all-increasing.

Use the general parity theorem and its slack consequence proved in [Agent 22's work](mixed-critical-review-agent22.md), independently reconstructed as follows. In an edge-critical graph a decreasing edge is monochromatic in every optimum. If both endpoints are odd it cannot decrease, as their majority thresholds each fall by one. If it has an even endpoint u and an odd endpoint, u is tight in every optimum (otherwise deleting it preserves that optimum). Choose a crossing edge at tight u; deletion preserves the coloring, hence increases M by criticality. The increase is at most one by restoring the edge and merging endpoint classes. In an improved deletion coloring endpoints differ, so this merge gives an original optimum in which u is slack, contradiction. Thus decreasing edges have even endpoints; all even-even edges decrease because restoring them never raises thresholds. Adjacent even vertices cannot both be slack in an optimum, else deleting their edge preserves it.

Each nonisolated vertex u of the even-induced graph has an odd neighbor: otherwise all its neighbors are even and same-colored in every optimum, so u is always slack. An even neighbor v must then always be tight, but either it also has only even neighbors (impossible) or it has an odd neighbor w; deletion of vw increases and merging endpoint classes after the improved deletion gives an optimum where v is slack, again impossible. Consequently each endpoint of a decreasing edge has an original optimum in which it is slack (by merging from an increased odd-incident deletion).

For any graph, the cut-subgraph formula is
M(G)=max{c(G-F): F subset E(G), deg_F(x)<=floor(deg_G(x)/2) for every x}.
Indeed the crossing edges of an optimum partition satisfy the capacities and removing them has exactly M components (all optimum classes are connected). Conversely the components after deleting any feasible F form a majority partition: actual crossing edges are a subset of F. Denote the capacity by b_x.

Suppose a decreasing edge e=uv lies in a cycle block C. Removing all edges of C separates its vertices into disjoint rooted pieces; no outside-C path joins distinct vertices of C. Choose an optimum cut set F with u slack, i.e. deg_F(u)<b_u, which exists by the preceding argument. The edge e is internal. If F intersects the cycle, e is a bridge of G-F, so removing e increases the component count by one. In G-e the capacities at u,v each decrease by one (both are originally even). If needed, remove one incident cut edge from F at v; this restores at most one edge and loses at most one component. The resulting cut set is feasible for G-e, since u was slack, and has at least M(G) components, contradiction.

Thus every optimum with u slack has F disjoint from E(C). The same holds for every optimum with v slack. Choose one optimum of each kind. Because no cycle edge is cut, the choices of cut edges inside the distinct rooted pieces of G-E(C) are independent. The component count is the sum of their component counts minus |V(C)|-1; all capacities are local to the pieces. Each piece must individually attain its maximum component count with the original capacities, or replacing its choice would improve the global optimum. Choose the u-piece from the u-slack optimum and the v-piece from the v-slack optimum, and any optimal choices on the other pieces. This gives an optimum with both endpoints slack, contradiction.

The prior bridge obstruction is the identical independent-piece argument when e is a bridge: if e is internal and one endpoint slack, deleting it gives an extra component, and one crossing edge restoration at the other endpoint repairs the capacity at a loss of at most one. Hence a decreasing bridge is impossible as soon as a slack-endpoint optimum exists.

This excludes all decreasing edges of any cactus, whose nontrivial blocks are precisely bridges or cycles. The statement also applies to cycle blocks attached to arbitrary noncactus portions of a graph.

## 2. Universal edge-stability estimate

**Theorem.** For every nonempty-edge graph with minimum positive degree d, es(G)<=d+1. If some vertex of degree d has an odd-degree neighbor, es(G)<=d. For every graph with a leaf, es(G)<=2.

First suppose there is a leaf x with neighbor v. If any one-edge deletion changes M we are done. Otherwise x and v have the same color in every optimum. If v is odd, deleting vx lowers its threshold by one, so the optimum stays valid on all other vertices and x can become a new singleton color. This is a contradiction to neutrality. Similarly if v is even but has a surplus same-color neighbor in some optimum, deleting vx and separating x increases M. Thus v is even and tight in every optimum. In an optimum choose a crossing edge vw (it exists because v has positive even degree and exactly half its neighbors are internal). Delete vx and vw simultaneously. At v the threshold drops one and it loses exactly one same-colored neighbor; w loses only a crossing neighbor and cannot be harmed. Give x a new singleton color. This witnesses an increase by deleting two edges.

For general d, delete d-1 edges incident to a vertex of degree d, leaving it a leaf. If this changes M, the bound already holds; if not, use the just-proved at-most-two deletion witness in the resulting graph. These are disjoint sets of edges, giving d+1. If the remaining leaf edge joins an originally odd neighbor, that neighbor's degree is unchanged by the d-1 deletions, and its single pendant-edge deletion increases M, giving the improved d bound. No assumption of initial edge-criticality is used.

A cactus always has a vertex of positive degree at most two: use a leaf block in any nontrivial component. Hence es<=3 for all cacti, <=2 if there is a leaf. Both bounds are sharp: P4 has M=2 and all single deletions neutral; C4 has M=2, all one- and two-edge deletions neutral (P4; two K2; P3 plus singleton), but deleting three yields M=3. Thus the general d+1 bound is sharp for d=1 and d=2. Its sharpness for larger d is not asserted.

## 3. Exact cactus algorithm: local cut gains

For a connected cactus the component count after deleting F is
c(G-F)=1+sum_{bridge blocks B}|F intersect E(B)| + sum_{cycle blocks B} max(0,|F intersect E(B)|-1).
This follows by gluing blocks along the block-cut incidence tree: a bridge contributes one additional component when cut; a cycle contributes k-1 additional components when k>=1 edges are cut, otherwise zero. The same formula adds over connected components. Thus optimization separates into block gains coupled only by vertex capacity constraints.

Use an incidence tree having a node for every vertex and every nontrivial block, with edges for membership. Let A_{v->B}(j), j=0,1,2, be the maximum sum of gains on the v-side after omitting block B, with j units of v's original cut capacity reserved for B. Infeasible entries are -infinity. Let B_{B->v}(t), t=0,1,2, be the maximum sum of gains on the B-side, including B, with exactly t selected edges of B incident to v; do not constrain v's own capacity here. All other vertex capacities apply. Bridge blocks have t<=1.

For every block message B, B(0) is finite. Removing one selected edge incident to its distinguished vertex costs at most one gain and relaxes all other constraints, so B(t)<=B(t-1)+1 whenever finite. Therefore the only undominated positive gains over B(0) are:
* one or two unit gains of cost one each if B(1)=B(0)+1 (two only when B(2)=B(0)+2);
* a package of gain one and cost two if B(1)<=B(0) and B(2)=B(0)+1;
* otherwise no gain.
This includes all impossible cases. At a vertex combine block messages by summing their B(0) values, counting the total U unit gains and P packages. With residual capacity c=b_v-j, maximize by using u=min(c,U) units and then min(P,floor((c-u)/2)) packages. An exchange proves greedy optimality: a unit gives at least as much gain for less cost than a package; if some unit is unused, either spare capacity suffices or exchanging a package for a unit is no worse. Two-unit options can realize any number from 0 to U (each individual block allows 0,1 or 0,1,2 units). Hence
A(j)=sum B(0)+u+min(P,floor((c-u)/2)).
For all outgoing messages at a vertex, total the three statistics once and subtract the omitted block's contribution.

## 4. Constant-size cycle transfer and rerooting

For a bridge B=uv,
B_{B->v}(0)=A_{u->B}(0), B_{B->v}(1)=1+A_{u->B}(1), B_{B->v}(2)=-infinity.

For a cycle block with cyclic vertices v_0,...,v_(L-1), abbreviate A_w=A_{w->B}. Let x_i in {0,1} indicate cutting edge v_i v_(i+1). The contribution at w=v_i depends on x_(i-1)+x_i. Define the 2-by-2 max-plus matrix
T_w[a,b]=A_w(a+b)+b.
Matrix products are max-plus (addition for concatenation, maximum for alternative). For output to v=v_i, omit T_v, and form cyclic product P=T_(i+1)...T_(L-1)T_0...T_(i-1). For specified incoming edge a and outgoing b at v, the linear gain expression sum x minus one plus all other vertex-side gains is P[b,a]+b-1. Thus B(t) is its maximum over a+b=t. For t=0, also include the all-zero choice sum_{w!=v} A_w(0), whose true cycle gain is zero rather than -1. This extra choice makes the formula correct for zero selected edges without a separate flag. All products excluding one vertex can be computed by prefix and suffix matrix products in O(L) total time.

Root the incidence tree at any vertex and compute upward messages, then reroot downwards. A vertex outgoing message uses the already computed block statistics; a block outgoing message uses vertex-side messages from all other vertices. At the root M=1 plus the vertex gain formula without reserving any capacity. Both passes take O(|V|+|E|) total operations, because the sum of block sizes is linear. A cactus has O(|V|) edges.

## 5. All single-edge deletion values in the same linear time

Once all directed messages are known, deleting an edge within block B affects no other block; only the endpoint capacities decrease by one when their original degrees are even. Put epsilon_v=1 for an originally even endpoint and 0 otherwise.

For bridge uv, deleting it separates the graph, so
M(G-uv)=2+A_{u->B}(epsilon_u)+A_{v->B}(epsilon_v).

For a cycle edge e=v_i v_(i+1), the block becomes a path starting at v_(i+1) and ending at v_i. Each cut edge in this path gains one component, with no cycle subtraction. The endpoint vectors are
start[b]=A_{v_(i+1)}(b+epsilon_(i+1))+b,
end[a]=A_{v_i}(a+epsilon_i).
The intermediate matrices are unchanged. If P is the cyclic product omitting both adjacent endpoint matrices in path order, then
M(G-e)=1+max_{a,b in {0,1}} (start[b]+P[b,a]+end[a]).
The largest message index needed is two, so all values are already available. Products excluding adjacent pairs can again be computed by prefix/suffix products in O(L) total, including the wraparound pair by one additional interior product. All deletion values thus take O(n) operations and memory for a cactus, not one full run per edge.

For disconnected graphs compute the local deltas componentwise and sum the original M. These exact values yield a necessary-and-sufficient, linear-time test for OP2 (some nonzero delta), OP3 (all nonzero), and OP4 (all positive) restricted to cacti. By Section 1 the last two classes coincide here. Section 2's bound gives an exact stability algorithm: if no one-edge deletion changes M, try all pairs using the linear-time algorithm, returning 2 when successful and otherwise 3. This is O(n^3) time, O(n) auxiliary memory. A simpler purely structural characterization of es=3 remains a possible refinement.

## 6. Reproducible checks and scope

[cactus-majority-agent39.py](cactus-majority-agent39.py) implements the two-pass messages and simultaneous deletion formulas. NetworkX is used only for graph representation and biconnected decomposition. The independent exhaustive cut-set enumerator at the end checks every connected cactus in the graph atlas (all orders through 7), including every deletion and stability value, and 300 seeded random cacti of order 12 with all deletions. Executed locally:
```
atlas 103 cacti, 650 single-edge deletions, stability {1: 85, 2: 15, 3: 2}
random 300 cacti of order 12: all original and deletion values agree
```
The finite tests are regression checks, not the proof. The analytic cut-subgraph identity itself is prior (Bujtás et al. §5.1); the cycle-block exclusion, universal stability bound, greedy unit/package messages and linear simultaneous deletion computation are the new contributions. The original source asks broad class-wise questions, so these are specific cactus and general-bound results, not a purported complete characterization for arbitrary graphs.
