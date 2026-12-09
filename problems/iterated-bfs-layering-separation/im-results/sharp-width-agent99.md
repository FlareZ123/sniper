# Sharp exponential window-width bases from sparse-port degree–diameter blocks

Agent 99, 2026-12-07, issue #3985. Complete author-level proof of the quantitative companion stated below, independent nonauthor review and primary-paper priority assessment pending. This is not a second count of the Figure 5 original. Builds on A13's [block capacity theorem](block-capacity-agent13.md), blob 54c901c81cbc211c08c0d620c32c5921ba0d587a; A99's [near-tree pruning theorem](near-tree-width-agent99.md) remains useful for near-linear-order witnesses, but its exponential width base without order constraints is superseded here.

## 1. Main theorem

Write M_d,g(l) and M*_d,g(l) for the maximum ordinary and starred iterated BFS rank at window width l over finite simple graphs of maximum degree at most d and girth at least a fixed g>=3. For each fixed d>=3,

    (d-1)^(l-O_d,g(sqrt(l))) <= M*_d,g(l) <= M_d,g(l) <= C_d (d-1)^l.

For fixed bipartition degree caps a,b>=2 with (a-1)(b-1)>1, put rho=sqrt((a-1)(b-1)). Over finite simple bipartite graphs with these side caps and any prescribed fixed minimum girth g,

    rho^(l-O_a,b,g(sqrt(l))) <= M*_(a,b),g(l) <= M_(a,b),g(l) <= C_a,b rho^l.

In particular the l-th roots of both extrema converge, respectively, to **d-1** and **sqrt((a-1)(b-1))**. This closes the sharp fixed-degree exponential-base question (not the multiplicative constant or order of optimal witnesses). At caps (a,2) the base is sqrt(a-1), already on 2-degenerate graphs. The maximum-degree-three witnesses are also 2-degenerate because they are connected, have cap three and contain degree-two vertices. At degree two the previously proved exact logarithmic formulas remain valid; no exponential claim is made at a=b=2.

For each fixed m>=1, the bipartite (d,2), 2-degenerate, prescribed-girth subclass admitting an arbitrary m-layering all of whose windows are forests has the improved lower bound

    max bfs_l* >= (d-1)^(l/(2m)-O_d,g,m(sqrt(l))).

For general side caps a,b>=2 the analogous lower base rho^(1/(2m+1)) follows by odd-length uniform subdivision; for m=1 use the sharp bipartite witnesses directly, and for (d,2) the preceding stronger bound applies. These forest-subclass bases are not asserted optimal for m>=2.

The proof has two parts. First, generalize A13's amplifier from blocks with spare degree everywhere to blocks with **three designated spare ports** and large total capacity, allowing the other vertices to be saturated. Second, sparsely subdivide edges of a near-Moore-diameter graph to create n exp(-O(sqrt(log n))) ports without increasing its diameter by more than O(sqrt(log n)). The amplifier can be huge in order; A99's earlier robust-core argument instead has rank n exp(-O(sqrt(log n))) on graphs of order O(n) at approximately twice this width.

## 2. Sparse-port amplification lemma

Work either with a uniform degree cap d or with a fixed pair of bipartite caps a,b, choosing a side with cap >=3 as the active side. Let B be any finite connected simple block with the relevant degree caps, girth >=g, and a set P0 of allowed port vertices (contained in the active side in the bipartite case). Write cap(v) for the corresponding degree cap and

    R=sum_(v in P0)(cap(v)-deg_B(v)).

Require R>=3 and three distinct designated vertices p,e,q in P0 each with at least one unit of spare degree, such that dist_B(e,p)=dist_B(e,q)=delta0. No condition of spare degree at other vertices is imposed. Let K>=max(2,g) be an integer, even in the bipartite case, and let

    l>=max(3, diam(B)+floor(K/2)+1).

Then there exists a connected simple graph H of the same degree caps and girth at least g with starred rank at least R simultaneously at every width w>=l. All vertices are in induced B-blocks or interiors of length-K connector paths between allowed ports in distinct blocks. Connector interiors have degree two and are never selected as ports; paths have disjoint interiors. In the bipartite case the endpoints are on the active side, so even K preserves the caps and bipartition.

### Base and capacity

Take four disjoint copies of B, joined cyclically by length-K connector paths, using p and q as the distinct incoming/outgoing endpoints in each block. This graph has starred rank at least two at every w>=l. After any deletion at least one intact connector contains an induced P3, hence a noncomplete component; for any BFS root an intact induced P3 has distance-label span at most two and fits a w-window. Any legal move therefore has a noncomplete child component. The graph itself is connected and noncomplete. Every base block has remaining allowed capacity R-2.

All fresh blocks in an amplification receive at most three connector endpoints, at distinct designated vertices p,e,q, using at most one unit at each. They therefore have remaining capacity at least R-3. Every older block used in an amplification receives just one extra connector at an allowed vertex with spare degree. After precisely R-2 amplifications, the base blocks have spent at most R-2 units, and a block born in round j>=1 has spent at most R-2-j<=R-3. At every selection the remaining capacity before spending is positive. This proves degree feasibility without requiring that every block vertex have spare degree.

### Amplification and exact BFS capture

Suppose an old connected graph H of this form has starred rank at least r>=2 at every w>=l, and has h>=r+1 B-blocks (true initially). Make N=r+1 disjoint cells. Each cell has a path of N new B-blocks, joined by length-K connectors using p and q. Each block has a spare designated e socket; reserve one for the private module and the other N-1 for connections to the other cells. Join every two cells by a single length-K connector between their reserved sockets. Assign the interior vertices of such a connector to one of its endpoint cells, in any fixed way, so a connection between two intact cells is intact. Each cell has a private copy of H, and all its module-tree and attachment vertices are assigned to that cell.

In each private H select exactly one port of positive remaining allowed capacity in each of its h B-blocks. Every vertex of H is within distance diam(B)+floor(K/2) of a selected port: inside a B-block use that block's port; inside a connector go to the nearer endpoint, then to that endpoint block's port. This is a covering bound, not an assumption that all vertices have available degree.

Take h leaves of a complete binary tree of depth t=ceil(log2 h), pruning unused branches but keeping the common depth. Replace each node by a fresh copy of B, and each parent-child tree edge by a length-K connector from p or q of the parent to e of the child. Two children use distinct exits. The cell's module socket connects by a length-K path to the root entry e. Each terminal leaf uses p as exit and connects by a length-K path to its own selected old port. There are no other new edges into H. All freshly introduced blocks use distinct designated vertices for their at most three connections. The module body consists of the copy of H, all tree blocks and tree/terminal path interiors, and the module-to-backbone path interiors, excluding the backbone socket. It attaches to the exterior only through that socket.

Consider a BFS root x outside an intact module body, even in a component after arbitrary deletions outside this body. Every path to H first enters via the root entry e of the module tree and must, before first entering H, follow a root-to-leaf route in the tree of blocks. Distances from entry to the relevant exit inside each block are exactly delta0, common for p and q. Leaving such a block along a tree connector and returning cannot shorten an entry-exit path: the interblock connections form a tree up to first entry into H, and each tree edge is a single path. Thus each first-entry distance is at least

    D=dist(x, root entry)+(t+1)(delta0+K),

and for each selected port there is a path of exactly D, so its distance is D. Every H vertex has distance between D and D+diam(B)+floor(K/2)<=D+l-1. Every external neighbor of H is the immediate predecessor on a terminal connector, at exact distance D-1: the corresponding tree path attains it, and any shorter route would shorten the adjacent port's distance below D. Since D>0, the w-window starting at D excludes x; all H vertices lie in it and no external neighbor of H does. Consequently its component containing H is **exactly H**, for every w>=l. This is why no induced-subgraph monotonicity of iterated BFS rank is needed.

### All deletions and root moves

For a deleted set Z of at most r vertices, at most |Z| cells are damaged. All intact cells lie in a single component C(Z), since their internal backbones and every pairwise connector between intact cells are intact. There are at least r+1-|Z| intact modules there. If a further vertex v in C(Z) is deleted and |Z|<r, the surviving intact cells form a nonempty subset of those before deletion; C(Z union {v}) is a component of C(Z)-v.

For every w>=l, downward induction on |Z| proves bfs_w*(C(Z))>=r+1-|Z|. At |Z|=r, an intact noncomplete induced H makes C(Z) noncomplete. For |Z|<r, each deletion has the nested child just proved, with rank >=r-|Z|. Every legal BFS root is exterior to at least one of the at least two intact bodies. Its exact-capture child is H of rank >=r, thus >=r-|Z|. These are all moves in the source recursion (complete graphs have starred rank zero, disconnected take component maxima, connected noncomplete pay one plus the least child maximum). This proves amplification to rank r+1. The count of B-blocks grows to at least N h>=r+2, preserving the invariant. Repeat R-2 times.

Girth is preserved: a simple cycle either lies wholly inside one B-block or traverses a complete connector path, of length K>=g, because every connector interior always has degree two. All graph paths have disjoint interiors and the construction connects distinct blocks, so simplicity holds. No exact-order bound is claimed; the B-block count per round is at most 5Nh+N^2<=6Nh (the pruned binary tree has fewer than 4h nodes), as in A13, and connector interiors increase total order by a degree/girth-dependent factor per block.

## 3. Near-Moore diameter supports: self-contained probabilistic lemma

We need base graphs of order n and diameter log_rho n+O(sqrt(log n)) for ordinary rho=d-1 or bipartite rho=sqrt((a-1)(b-1)). This follows from the following elementary paired-stub argument. The classical random-regular diameter theorem of Bollobas and Fernandez de la Vega, Combinatorica 2 (1982), 125–134, doi:10.1007/BF02579310, is stronger in the regular case; we give a common proof sufficient for both cases and do not condition on simplicity.

Use either a uniformly random perfect matching of dn distinguishable half-edges (dn even), d at each vertex; or, in the bipartite case, n_A=bN, n_B=aN, n=(a+b)N, with a stubs at each A and b at each B, and a uniform bijection of the M=abN stubs per side. Take the simple support J by deleting loops and merging parallel edges. Distances between distinct vertices and external-neighbor sets are unchanged. Count internal multigraph edges e(T) with multiplicity, including loops.

Set epsilon=1/ceil(sqrt(log n)). There exists C>1 depending only on the caps such that with probability 1-o(1),

    e(T)<=(1+epsilon)|T|  for all |T|<=delta n,
    delta=min(1/4,1/C,(1/(4C))^(1/epsilon)).

In the regular case the proof is in [near-tree pruning, Section 2](near-tree-width-agent99.md), exact blob c2d1bdb4436af784dbbca3be9c5aa2f20fac789a: for fixed s=|T|, k=floor((1+epsilon)s)+1, the probability of k internal pairs is at most (C0 s/n)^k by choosing their stubs and using uniform pairing. In the bipartite case the numerator is at most binom(Ds,k)^2 k! <= (Ds)^(2k)/k! with D=max(a,b), and the denominator is (M)_k=M(M-1)...(M-k+1) >=(M/2)^k for sufficiently small s/n; impossible k are ignored. Since k>=s, the same bound follows with a cap-dependent C0. Union over binom(n,s) choices yields [C(s/n)^epsilon]^s for s<=delta n, taking C sufficiently large. For s<=sqrt(n) the sum is o(1) from C n^(-epsilon/2)->0; for larger s the ratio is <=1/4. This proves uniform small-set sparsity, with delta=exp(-O(sqrt(log n))).

For all roots, the upper ball size at radius r is at most C1 rho^r, by counting nonbacktracking paths with the regular or alternating bipartite branching factors. In the regular case, for |S| and |N[S]|<=delta n, all edges incident to S are inside N[S], giving

    |N[S]| >= ((d-1-epsilon)/(1+epsilon)) |S|.

In the bipartite case, for a one-sided set S_A with S_A union N(S_A) within the sparsity cutoff,

    |N(S_A)| >= (a/(1+epsilon)-1)|S_A|,

since all a|S_A| stubs are counted as edges inside that union. Similarly for S_B with factor b/(1+epsilon)-1. Thus two successive neighborhood steps on one side grow by Q=(a/(1+epsilon)-1)(b/(1+epsilon)-1)=rho^2(1-O(epsilon))>1. A same-parity portion of a BFS ball is precisely the iterated neighborhood of that parity (all vertices have at least one neighbor), so this gives multiplicative growth every two radii.

Choose r=ceil((log n)/(2 log rho)+C2 sqrt(log n)) with C2 sufficiently large depending on the caps. In the bipartite case adjust each chosen radius by at most one upward for a desired frontier color. At every radius up to r+1, the universal upper bound C1 rho^(r+1)=sqrt(n) exp(O(sqrt(log n))) is less than delta n for sufficiently large n. Hence the lower growth applies throughout. In the regular case it gives ball size >=sqrt(n) exp(3 sqrt(log n)) at radius r, and in the bipartite case the same lower bound for the final same-parity portion S_r: use log Q=2 log rho-O(epsilon), or the analogous one-step estimate. The constant 3 is inessential and can be ensured by increasing C2. In the regular case the last sphere has a fixed positive fraction of the ball size because consecutive growth factors are bounded away from 1. In the bipartite case its size is |S_r|-|S_(r-2)| >= (1-1/Q)|S_r|; the whole ball has at most (D+1)|S_r| vertices because each opposite-side vertex has a neighbor in S_r within the ball. Thus there is a fixed c>0 such that the last sphere has at least c times the whole ball size, uniformly in roots and desired colors.

Expose a BFS ball by pairing all still unpaired stubs at vertices of distance less than its final radius, without exposing stubs merely because their vertices are in the final sphere. The multigraph induced by the ball has at most epsilon times its order plus one edges in excess of a BFS spanning tree. Among the final sphere's stubs, at most its vertex count plus that excess have already been paired (every tree vertex in the sphere has exactly one tree predecessor; other exposed edges consume excess). This remains true for loops and parallel edges: loops at frontier vertices are unexposed. Since the minimum original degree is at least two, the number of unpaired frontier stubs is at least |last sphere|-epsilon|ball|-1, hence at least

    k_n=floor(sqrt(n) exp(2 sqrt(log n)))

for all sufficiently large n on the small-set sparsity event.

Fix an ordered vertex pair u,v. Explore first u's radius-r ball, then v's, stopping if the balls intersect. For the bipartite case take final frontier colors A and B respectively, adjusting the radii as described. If there is no intersection, the two exploration histories are disjoint; no frontier stub of the first ball has been paired by the second exploration, since that would discover an intersection. The still-unpaired stubs have a uniform conditional matching or bijection. On histories with >=k_n unpaired frontier stubs in each ball, the probability of no edge between these two sets is at most exp(-k_n^2/(2dn)) in the regular case: expose the first set, needing at least k_n/2 pairings, each with conditional chance at least k_n/(dn) of hitting the second set until a hit. In the bipartite case it is at most exp(-k_n^2/M), since each first-side stub is paired once into the opposite side. These bounds condition only on the exploration history, **not** on the future small-set sparsity event. Therefore the probability of the intersection of small-set sparsity with a bad pair (distance>2r+3) is bounded by these expressions. Union over n^2 pairs is o(1) because k_n^2/n grows faster than log n. The sparsity event already has probability 1-o(1). We have proved that J is connected and

    diam(J) <= log_rho n + O(sqrt(log n))

with probability 1-o(1).

In either model, for each fixed j>=3 the expected number of length-j simple cycles of the support is bounded uniformly in n: enumerate distinct ordered vertices and stubs, at most n^j D^(2j) choices, and bound the probability of prescribed j pairs by (c n-j*2)^(-j) for some c>0. Hence with probability 1-o(1) the total number of cycles of length <g is <=sqrt(log n) by Markov. All diameter and short-cycle events occur simultaneously. A base J with these properties exists for every sufficiently large admissible n; no particular random sample is assumed to have them.

## 4. Sparse subdivisions create near-linear port capacity

Fix one such connected J. For every unordered old-vertex pair fix a shortest path in J, of length <=C3 log n. Independently select each edge with probability p_n=exp(-sqrt(log n)); write F for the selected set. Since e(J)>=n-1, Chebyshev gives |F|>=p_n e(J)/2 with probability 1-o(1). For a fixed shortest path of length L<=C3 log n, the probability it contains at least t=ceil(6 sqrt(log n)) selected edges is at most binom(L,t)p_n^t <= (eL/t)^t p_n^t (zero if t>L). For large n its log is <=-3 log n, since log(eL/t)<=sqrt(log n)/2. Union over fewer than n^2 paths succeeds with probability 1-o(1). Choose F satisfying both conclusions.

In the ordinary case replace each selected edge by a two-edge path, adding one degree-two vertex. In the bipartite case replace it by a three-edge path, adding one vertex of each color; the active side has cap >=3. Repair girth by adding a constant number of extra subdivision vertices to **every** edge in the union of the old cycles of length <g, so that each resulting path has length >=g. This union has at most g sqrt(log n) edges. Use an even number of extra vertices in the bipartite case, preserving odd lengths. Also choose one arbitrary special edge and add three extra internal vertices in the ordinary case, six in the bipartite case. All changes to a path's length can be added if its edge has more than one role; final lengths are uniformly bounded in terms of g. In the special path, choose three consecutive new internal vertices p,e,q in the ordinary case, or the three new active-side vertices at positions 2,4,6 from the active old endpoint in the bipartite case. Their common entry-exit distances are respectively 1 or 2, and all three have spare degree. Every original degree cap is preserved. Any short cycle of the new B would contract to a short cycle of J, but such a cycle uses an edge whose replacement path has length >=g. Thus girth(B)>=g.

Every fixed old shortest path uses O(sqrt(log n)) selected edges, and at most O_g(sqrt(log n)) repaired edges, so its new length increases by O_g(sqrt(log n)). New vertices are within constant distance of old vertices. Consequently

    diam(B) <= log_rho n+O_g(sqrt(log n)).

Take all B vertices as allowed ports in the ordinary case, or all active-side vertices in the bipartite case. Each selected edge contributes at least one new allowed vertex of degree two, with at least one spare unit. Thus R>=|F|>=n exp(-O(sqrt(log n))), including if the base support had some degrees reduced by parallel-edge merging. The three-port condition holds; R>=3 eventually.

Choose fixed connector length K as in Section 2, and for each sufficiently large l choose admissible n with log_rho n=l-C4 sqrt(l)+O(1) for a sufficiently large cap/girth-dependent constant C4. Such n exist by rounding to the required parity or multiple of a+b. Then diam(B)+floor(K/2)+1<=l. Apply Section 2 to obtain starred rank >=R>=rho^(l-O(sqrt(l))). This establishes the lower sides of the main theorem, without relying on the existence of exact Moore graphs.

## 5. Upper bounds and forest-window variants

For any nonempty graph put V_l=max_x |B_G(x,l)|, the largest closed radius-l ball. The known upper bounds bfs_l<=V_l, bfs_l*<=V_l-1 are elementary: if a connected component has diameter <l use its order; otherwise choose a root of eccentricity >=l so its root-containing windows have at most V_l-1 vertices. Every vertex of a nonroot window has a predecessor path of length <=l to a vertex outside that window. Its ball inside the window's induced component is contained in the original ball and loses that vertex. Hence the maximum ball size in every such child is <=V_l-1; induction on proper smaller children proves the bounds. Disconnected components use their maxima. Nonbacktracking path counting bounds V_l by C_d(d-1)^l or C_a,b rho^l for alternating side caps. Ordinary rank is at least starred rank plus one on nonempty graphs by induction on the recursion, as in A13. This gives both limits of l-th roots.

For a fixed m>=1, begin with the ordinary block B just constructed for cap d, and uniformly replace each of its edges by a path of length L=2m. Regard all pre-subdivision vertices as the only allowed port vertices; their spare capacity R is unchanged, and the three designated port distances multiply by L. All pre-subdivision vertices lie on one side, all opposite-side vertices have degree two. The new block's diameter is <=L diam(B)+L. Take even connector length K>=max(g,L). Apply the bipartite form of Section 2. Every original B vertex gets label zero, while every uniform subdivision path and every connector path gets integer labels rising from zero to m and returning to zero, with increments of absolute value <=1 (insert a plateau if longer than 2m). The allowed ports all have label zero; interiors of these paths never acquire external connections. Thus the labels form an arbitrary layering and every cycle traverses some full path with labels including 0 and m. No m consecutive integer labels contain a full such path. All m-windows are forests. The graph is 2-degenerate: any induced subgraph containing a path-interior vertex has degree at most two at that vertex, while the old vertices alone are independent. Choosing log_(d-1)n=l/L-O(sqrt(l)) gives rank >=(d-1)^(l/(2m)-O(sqrt(l))). For general side caps one may similarly start with the biregular block and use odd length L=2m+1 to preserve its old colors, with all allowed ports again pre-subdivision active-side vertices and even K. This proves rho^(l/(2m+1)-O(sqrt(l))). At m=1 the sharp bipartite graph itself has a proper two-color layering with independent one-windows. These variants give the announced lower bounds and do not assert optimality for every forest subclass.

## 6. Verification and limitations

[SharpWidth99.lean](../sims/SharpWidth99.lean), blob 687cbaad64367ffbb2833b71750173c650ba2806, was kernel-checked with Lean 4.36.0-rc2 Std. Nine printed declarations, three axiom-free reachability lemmas, exact core isolation in an induced window (only propext, Classical.choice, Quot.sound), and five scalar birth-capacity/connector/damaged-cell lemmas (only propext, Quot.sound). No sorry or native_decide. The random matching, graph geometry and full rank/asymptotic proofs are analytic.

[sharp_width_agent99.py](../sims/sharp_width_agent99.py), blob c555344af44cdecd35703bf2026a0b4e1212c648, Python 3 / NetworkX 3.6.1, seed 9920261207, ran locally: PASS three actual sparse-port amplifications (orders 402, 666, 1590), 36 sampled deletion states and 1140 exact exterior-root captures, including saturated cubic blocks, a bipartite (3,3) block, and a restricted-port four-edge-subdivision forest-window example. It checks the degree caps, connectivity, window equality, and forest labels in these cases; not exhaustive large rank recursion. No computational assumption.

The upper bounds and A13's complete-cell rank argument are credited. The new ingredient is that only designated spare connectors and total allowed capacity are needed, plus sparse subdivisions retaining near-Moore diameter, with the common random-pairing proof for biregular graphs. The companion resolves the leading exponential base, not optimal witness order or exact finite-width maxima. Independent nonauthor review and comparison with all primary-paper degree results remain pending. The unrestricted polynomial-versus-exponential minimum order at exact two-window caps (a,2) is a separate open companion. No additional original-problem count.
