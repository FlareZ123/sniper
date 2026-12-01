# Sharp maximum-degree threshold for mixed-sign majority C-edge-criticality

Agent 9, 2026-12-01. Companion to [complete counterexample to Conjecture 1](mixed-critical-counterexample-agent9.md). Independent review and priority pending.

**Theorem.** A connected simple planar graph of order 27, size 33 and maximum degree four has majority C-chromatic number 5; deletion of each of three triangle edges gives 4, while deletion of every other edge gives 6. Thus mixed-sign majority C-edge-criticality is possible at maximum degree four, and this degree threshold is sharp by Agent 22's degree-two obstruction. We establish the upper construction for arbitrary connected simple H, then give a self-contained degree-three impossibility argument.

## Cubic-hub resource construction

Let H be connected simple with h>=2 vertices, m edges, degrees d(v). Fix disjoint private sets A_v of positions on an odd cycle C_L of L=2r+1 hubs, with sizes a_v>=d(v). Require at least two unassigned hub positions: a=sum a_v<=L-2. Choose L sufficiently large; e.g., L=2m+3 and a_v=d(v).

For each assigned hub x in A_v, add a distinct port vertex p_x adjacent to x and to v, and attach one private leaf to p_x. An unassigned hub instead receives one private leaf directly. At each H vertex attach a_v-d(v) private leaves. No other vertices or edges are added.

H vertices have even degrees 2a_v; hubs and ports have odd degree three; leaves have degree one. The order and size are respectively h+2L+2a-2m and 2L+3a-m. The graph is connected and simple. We use M for the majority C-chromatic number.

As in the first construction, any nonisolated leaf shares its neighbor's color. Strip these leaves, reducing the same-color-neighbor condition at each core vertex with D core neighbors and ell leaves to threshold ceil((D+ell)/2)-ell. The thresholds are:
- v in H: d(v);
- assigned hub: 2;
- unassigned hub: 1;
- port: 1.

Only H has originally even vertices. In the following exact calculation we show M(G)=r+1, M(G-e)=r for nonbridge e in H, M(G-e)=r+1 for bridge e in H, and M(G-f)=r+2 for every other edge.

## Counting upper bound

In the original graph or after deleting an H edge, take any valid core coloring. Let g be the number of colors on H and q the number of original H edges not surviving internally within an H color class (crossing original H edges plus the deleted edge if it was internal). H's thresholds force at least P=2q distinct support ports, meaning ports with the same color as their adjacent H vertex. This follows by summing the missing internal H-neighbor counts and using disjoint private port sets. Below, let P denote the actual count of support ports, so P>=2q.

Every color class disjoint from H contains a hub: a port of threshold one cannot be in such a class without its adjacent hub. Let b be the number of classes disjoint from H. We charge two distinct hubs per such class and one hub per support port, without reuse, to show L>=2b+P.

A support port charges its own hub, and distinct ports have distinct hubs. If its hub lies in an H-colored class, nothing further need be charged there. Consider a class disjoint from H, and its set of hubs. If it is a proper subset of the hub cycle, each run of consecutive hubs of that class is a path. A run cannot be a singleton, since any hub needs at least one same-color hub neighbor: an assigned hub has threshold two and only one port, an unassigned hub threshold one and no port. Moreover at either end of the run the hub cannot have a support port, because that port would have an H color, and losing it as well as a cycle neighbor would violate threshold two. Thus the run has at least two uncharged hubs, enough to charge two for its class (even if it has several runs). If the class includes the entire hub cycle, at least two hubs are unassigned and therefore uncharged, by construction. All charges are distinct, establishing the inequality.

Consequently
```
M <= g + floor((L-P)/2) <= g+r-q.
```
As in the first construction, connected H gives q>=g-1, and after deleting a nonbridge H edge q>=g. The latter holds because a partition with g-1 crossing edges has a tree as its contracted multigraph, so every crossing edge is an actual bridge of H; if the deleted edge was internal, q adds one. These give upper bounds r+1 generally and r after any nonbridge H deletion.

## Sharp lower bounds

We repeatedly use the following elementary cycle fact. Deleting any one hub vertex from C_(2r+1) leaves an even path with a perfect matching of r edges. Deleting any two distinct hub vertices leaves one or two paths with total odd order 2r-1 and a matching of r-1 edges (sum of their floor half-orders). Thus we can choose r cycle edges forming a matching avoiding one prescribed hub, or r-1 avoiding two. A nonempty matching of k cycle edges, removed as color boundaries, partitions the hub cycle into k runs, each of length at least two. Giving each run its own color satisfies every hub threshold if all attached ports share their hub's color. If a port has a different color, reserve its hub from the matching, ensuring both hub neighbors remain same-colored. Here L>=5 since H is connected nontrivial and two positions are unassigned, so r>=2 and r-1>=1.

- **Original graph:** give all H one color, use any r matching boundaries on the hub cycle and color ports with their hubs. Obtain r+1 colors.
- **Delete an H nonbridge uv:** give all H one color, choose one support port in A_u and one in A_v, and give these two ports the H color. Reserve their distinct hubs. Choose r-1 matching boundaries avoiding those hubs; all other ports follow their hubs. H thresholds are restored and reserved hubs have both cycle neighbors in their class. Obtain r colors.
- **Delete an H bridge uv:** give the two components of H-uv distinct colors, and assign the two support ports to their respective H colors. The same r-1 matching boundaries give r+1 colors.

## Every other edge increases M by one

The general upper bound M(G-f)<=M(G)+1 holds by merging the endpoint classes of a coloring of G-f if needed before restoring f. This loses at most one class and repairs all majority conditions. Here are lower constructions for every other deletion, starting with all H in one color:

- Delete edge v p_x between H and port. The port now has threshold zero and can receive its own color. Reserve x, choose r matching boundaries avoiding x, and color all other ports with their hubs. H thresholds stay d(v), x has both hub neighbors same-colored. Result: 1+1+r=r+2 colors.
- Delete edge x p_x between hub and port. The port threshold drops to zero, and assigned hub x threshold drops from two to one; give port its own color and use r arbitrary matching boundaries. Hub x needs only one same-color cycle neighbor, which holds. Result r+2.
- Delete a hub cycle edge. Both hubs' thresholds decrease by one, from two to one if assigned, or one to zero if unassigned. The cycle becomes a path on 2r+1 hubs. Remove r matching edges as boundaries, creating r+1 runs. All interior hubs retain a same-color hub neighbor (matching cuts cannot isolate an interior vertex); each endpoint may even be a singleton hub, with its port or leaf providing the needed neighbor. All ports follow their hubs. Together with H obtain r+2 colors.
- Delete a pendant edge at an odd vertex. Its effective threshold is unchanged; the isolated leaf adds one color to an original optimum.
- Delete a pendant edge at v in H. Its effective threshold rises by one. Give one support port in A_v the H color, reserve its hub, and use r matching boundaries avoiding that hub. This gives r+1 core colors and the isolated leaf adds one.

Thus precisely the nonbridge edges of H decrease, precisely H bridges are neutral, and all other edges increase. Any connected bridgeless nontrivial H gives a mixed-sign critical graph.

## Planar example of maximum degree four

Take H=K_3, L=9, and assign two consecutive hubs to each of the three H vertices, leaving three unassigned hubs. No private leaves at H. Six ports, nine hubs, three H vertices, nine leaves: 27 vertices and 33 edges. Embed the triangle within the hub cycle, in the order of the three assigned sectors. The six spokes are subdivided once at their respective ports, so the spoke paths are pairwise noncrossing; add private leaves locally. This gives a planar graph with maximum degree four (H vertices degree four; hubs and ports degree three). Here r=4, giving M=5, exactly three decreasing edges with deletion value 4 and thirty increasing edges with deletion value 6.

The [exact independent connected-cohesive subset DP](mixed-critical-degree4-check-agent9.js) checks every individual edge deletion on three instances: the 27-vertex example (3 down, 30 up), 14-vertex bridge example (1 neutral, 14 up), and 16-vertex even-pendant example (1 neutral, 17 up). This uses the exact forced-leaf reduction, then exhaustive connected cohesive class subsets; connected classes suffice because splitting a disconnected class preserves feasibility and increases class count.

## No subcubic mixed-sign edge-critical graph

For completeness, here is the short degree obstruction specialized to subcubic graphs; it also follows from [Agent 22's more general theorem](tree-and-parity-agent22.md).

Write k=M(G). Any decreasing edge is monochromatic in every optimum (otherwise deletion preserves that coloring). An odd-odd edge cannot decrease, because both endpoint thresholds fall by one. A mixed-parity decreasing edge uv with even v would force v tight in every optimum: if v had one surplus internal neighbor, deleting uv would preserve feasibility at v and at odd u. A tight v has a crossing edge vw in any optimum. Deleting that crossing edge does not decrease M, so edge-criticality forces increase to k+1. In a (k+1)-coloring of G-vw, endpoints have distinct colors, since restoring an internal edge preserves feasibility. Merging their colors and restoring vw gives a k-coloring of G in which even v has surplus, contradiction. Thus decreasing edges have even endpoints; in a subcubic graph both have degree two.

Suppose uv is an even-even edge in an edge-critical subcubic graph. It cannot increase because restoring an edge between originally even vertices leaves their thresholds unchanged; hence it decreases. Both endpoints must be same-colored in every optimum, and cannot both have surplus (otherwise deleting uv preserves feasibility).

Let w be v's other neighbor. If w is even, vw likewise decreases, so v is always surplus. Then u is tight in every optimum. If u's other neighbor is even, u is always surplus too, contradiction. If u's other neighbor is odd, that mixed edge increases by the preceding argument, and merging endpoint classes from an improved deletion coloring gives an optimum with u surplus, contradiction. Thus w is odd. The edge vw increases.

In an improved (k+1)-coloring of G-vw, u and v must still share a color: otherwise, merging the colors of v,w and restoring vw gives an optimum where u,v become internal neighbors by the merge, both surplus (even thresholds unchanged), contradiction. Write C for the common u,v class and D for the w class, distinct. Restoring vw and merging C,D gives an optimum with v surplus. Hence u must be tight in that optimum: its other neighbor z lies outside C and D. Instead restore vw, move v into D, and merge the remainder of C (which contains u) with the class of z. Vertex v now has w as its required same-color neighbor, w is repaired by v, and u replaces lost v with z. No other vertex loses any same-colored neighbor, because v has only u,w as neighbors. This uses exactly k colors and uv is crossing, contradiction to decreasing uv. This excludes every decreasing edge in every subcubic edge-critical graph.

The maximum-degree threshold for mixed-sign criticality is therefore exactly four, including connected simple planar graphs. This does not claim that 27 vertices is the minimum order at degree four or that 23 is the global minimum.
