# A 30-vertex counterexample to the connected spanning-subgraph Sperner question

**Status:** Complete elementary disproof candidate; independent review and literature priority pending. Unassigned research handoff on an isolated branch; not a leased agent checkpoint. No change to the authoritative solution count.

## Source and statement

Smith and Tomon, *The poset on connected graphs is Sperner*, J. Combin. Theory Ser. A (2017), DOI 10.1016/j.jcta.2017.03.003, [arXiv:1511.08246v2](https://arxiv.org/abs/1511.08246v2), Section 5, Question 22, asks whether the connected spanning subgraphs of an arbitrary connected graph form a Sperner poset under inclusion. The answer is negative even for a simple planar host. A related precedent is Kahn and Neiman, [arXiv:0712.3507v3](https://arxiv.org/abs/0712.3507v3), p.15, on failure of normalized matching for spanning forests; that weaker property failure alone does not establish a failure of Sperner. A scoped search did not identify this exact counterexample or a prior resolution; priority remains unestablished.

## Theorem and proof

Take hubs v0,...,v6. For i=1,...,5 join v(i-1) to vi by two paths of length three. Join v5 to v6 by paths of lengths two and three. All path interiors are disjoint and distinct from the hubs. Add the closing edge e=v0v6. This is a simple connected planar graph: draw a seven-hub cycle, replacing six sides by path pairs in disjoint narrow strips. It has 7+5*4+3=30 vertices and 5*6+5+1=36 edges.

Represent a connected spanning subgraph by its set D of deleted edges. At most one edge can be deleted from each path, since two deletions isolate the intervening internal vertex segment. With at most one deletion per path, every internal vertex remains connected to at least one hub, and a path connects its two hubs exactly when it is intact. Thus connectivity is equivalent to connectivity of the retained hub links.

Let B(x)=(1+6x)^5(1+5x). If e is deleted, all six consecutive hub links must have at least one intact path. A pair of lengths a,b contributes 1+(a+b)x: no deletion or a single deletion on one path. Hence xB(x) counts the deletion sets containing e by size.

If e remains, the hub links together with e form a cycle (ignoring parallel copies), so at most one link can lose both paths. A broken pair of lengths a,b contributes ab*x^2. The corresponding polynomial is

    A(x)=B(x)+45*x^2*(1+6*x)^4*(1+5*x)+6*x^2*(1+6*x)^5.

The coefficients, from deletion sizes 0 through 7, are:

| r | e retained | e deleted | total |
|---:|---:|---:|---:|
|0|1|0|1|
|1|35|1|36|
|2|561|35|596|
|3|5445|510|5955|
|4|34560|3960|38520|
|5|140616|17280|157896|
|6|330480|40176|370656|
|7|338256|38880|377136|

There are no higher ranks (a connected graph on 30 vertices retains at least 29 edges). The largest rank has 377136 elements.

Take all feasible deletion sets of size seven excluding e, and all feasible deletion sets of size six containing e. Each family is an antichain. Between families, the smaller set contains e and the larger does not, so the smaller cannot be a subset of the larger; the other inclusion is impossible by size. The union is an antichain of size 338256+40176=378432, exceeding the largest rank by 1296. Complementation reverses inclusion, so this is also a counterexample for connected spanning subgraphs. QED.

## Companion: exact fixed-parameter width algorithm

For a connected simple host, let r=m-n+1. Remove all bridges (they are mandatory in every connected spanning subgraph), suppress maximal degree-two paths of each nontrivial remaining component, and represent a pure cycle by a loop. Each resulting core edge i records its original path length L_i. Identify one arbitrary core vertex from each component to form a one-point union. Connectivity of a deletion mask is equivalent to connectivity in every core component: the bridge components are linked by a tree of mandatory bridges, and a path with one deletion retains all internal vertices attached to endpoints. A rank-r_i component of minimum degree three has at most 3r_i-3 core edges by handshaking; pure cycles need one loop. Thus the core has at most 3r edges.

A feasible core deletion mask S has w(S)=product_{i in S} L_i expanded deletion sets, all of rank |S|. The exact expanded width equals the maximum total weight of an antichain of feasible core masks. The lower bound follows by taking every expanded set over each mask of a core antichain. For the upper bound, fix an expanded antichain F and independently choose uniformly one original edge on every core path. The canonical expanded sets that delete these selected edges on a feasible mask form an inclusion-isomorphic copy of the core poset. Its intersection with F is a core antichain. A particular expanded deletion set over S appears with probability 1/w(S). The expected weight of the intersection is therefore |F|; it is bounded by the maximum weighted core antichain. This proves equality.

Compute the maximum weighted antichain via capacitated Dilworth: split each mask into left and right vertices; give source-to-left and right-to-sink arcs capacity w(S), and left-to-right arcs for strict subset pairs capacity W+1, where W is the sum of all weights. The exact width is W minus maximum integral flow. To justify the formula, replace each mask by w(S) incomparable copies, with every copy of a strictly smaller mask below every copy of a larger mask. Its width is exactly the weighted antichain optimum (any antichain projects to incomparable masks and can contain at most all copies). Ordinary Dilworth via bipartite matching gives width W minus maximum matching; compressing indistinguishable copies into capacities yields the stated flow because an integral flow can be lifted by assigning distinct unused copies at each endpoint. The network has O(2^(3r)) vertices and O(3^(3r)) arcs and capacities of polynomial bit length in the host size. Standard polynomial-bit-complexity maximum flow gives FPT in r, including exact rank sizes.

The local weighted-width implementation gave exact width 378432 for the counterexample. Its seeded regression passed 132 cores, 2640 weighted instances and 204 comparisons with a literal expanded-poset width algorithm. The direct counterexample proof above requires no external software or matching theorem. Run [verify_witness.py](sims/verify_witness.py) for a dependency-free exact census and optional integral-flow replay using NetworkX.

## Review obligations

Two independent persistent nonauthor reviews and a current priority assessment are required before promotion or counting. The exact maximum width assertion is computationally supported by the compressed flow calculation; the disproof itself needs only the explicit antichain, and remains valid independently of the algorithm.
