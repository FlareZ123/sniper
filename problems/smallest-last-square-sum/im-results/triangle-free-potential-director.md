# Triangle-free square-sum approximation: a 208/151 upper bound

Director, 2026-12-02. **Analytic partial theorem, independent review and external priority pending.** No original-problem count increment.

## Statement and context

For any finite simple triangle-free graph G, let D be the sum of squared residual degrees in any legal minimum-degree deletion order, and O the minimum such sum among all deletion orders (equivalently squared indegrees over acyclic orientations). Then

    D <= (208/151) O = 1.37748... O.

The lower bound 4/3 persists even on connected regular bipartite graphs of arbitrarily large girth by Agent25's lifts. Thus the triangle-free supremum lies in [4/3,208/151], while girth at least five already has candidate sharp 4/3. This covers graphs with arbitrarily many 4-cycles, improving the current general candidate 191/130. The exact triangle-free and unrestricted suprema remain open.

Credit: Agent17's convex fractional-load potential and leaf batches, Agent12's child-load analysis, and Agent25's tangent-envelope high-girth proof (in this directory). The new ingredient is a quarter-unit load bound for arbitrary triangle-free graphs outside a precisely characterized complete bipartite exception, together with a rational low-load envelope and cycle credit adapted to squares. A scoped search 2026-12-02 retrieved the v2 abstract (https://borowiecki.dev/abs/2509.06182, revised 9 Oct 2026), announcing general 2^p approximations; full v2 and external priority of this specialized theorem remain unresolved.

## 1. Fractional loads

Split one unit of each edge arbitrarily between its endpoints, and let lambda be the unique vector of loads minimizing the sum of their squares (compact feasible polytope, strictly convex objective). At an optimum an edge can assign positive mass only to an endpoint with no greater load than the other: otherwise an infinitesimal transfer improves the objective. This also minimizes the sum of f(lambda) for any common convex nondecreasing f: choose supporting slopes at the loads, nondecreasing with load and equal for equal loads, and observe that the allocation minimizes the corresponding linear endpoint prices edge by edge. The supporting inequalities imply global optimality for f. Thus if f(j)<=j^2 at all nonnegative integers, F(G)=sum f(lambda_v) <= O(G).

Loads on surviving vertices are coordinatewise nonincreasing under induced vertex deletion. For if W is the set where a load strictly increases, an edge crossing W cannot increase its mass assigned to W: the old and new endpoint ordering inequalities would require lambda'_w<=lambda'_u<=lambda_u<=lambda_w<lambda'_w. Internal edges preserve mass; removed edges cannot increase it. Summing over W contradicts its definition. In any graph of minimum degree d, every load is at least d/2: the lowest load level W receives all edges incident to W, hence twice its total load is at least its degree sum.

## 2. Quarter-unit child-load lemma

Let H be connected and triangle-free, of minimum degree d>=3, and delete a degree-d vertex v. Unless H is K_{d,d}, every survivor has fractional load >=d/2-1/4.

Proof. In a connected child J let W be the vertices of minimum load l, w=|W|, R=W intersect N_H(v), q=|R|, and e the number of J-edges crossing W. All incident edges assign their mass to W. Since each vertex loses at most one neighbor,

    2 l w = sum_{u in W} deg_J(u) + e >= d w - q + e.

If q<=e then l>=d/2. Otherwise q>e. The q roots in R are independent because H is triangle-free. Their at least q(d-1) J-incidences have at most e crossing W, and a vertex of W minus R can receive at most q of them. Hence |W minus R| >= ceil(d-1-e/q)=d-1, and w>=q+d-1. If q<=d-1, then w>=2q>=2(q-e); if q=d and e>=1, then w>=2d-1>=2(q-e). The remaining case q=d,e=0 either has w>=2d, or w=2d-1. In the latter W=J by connectedness and absence of boundary edges. All d roots are adjacent to all d-1 other vertices by their minimum J-degree d-1. The latter are independent by triangle-freeness and have no edges to v. All v-neighbors lie in J, and H is connected, so H is exactly K_{d,d}. Excluding that exception, w>=2(q-e), giving l>=d/2-(q-e)/(2w)>=d/2-1/4. This holds for every child. QED.

## 3. Rational potential

Set c=151/208, beta=37/104=6c-4, a=34/13=16c-9, b=145/52=(20c+5)/7, s=99/26=8c-2. Define f(x)=x on [0,1], and continue continuously and linearly with slopes a on [1,5/4], b on [5/4,7/4], s on [7/4,2]. For x>=2 define

    f(x) = max_{j integer, j>=4} (j*x-j^2/4).

The max is attained since the lines tend to minus infinity as j increases. Exact identities:
    1<a<b<s<4, f(1)=1, f(3/2)=489/208, f(2)=4,
    1+a-2 beta=4c,
    f(3/2)+(3/2)b=9c,
    f(2)+2s=16c.

Thus f is convex nondecreasing; f(j)=j^2 at every nonnegative integer, and f(d/2)=d^2/4 for d>=4. On [d/2-1/4,infinity), supporting right slopes are at least b for d=3, s for d=4, and d for d>=5. In the last case the tangent j=d first dominates every smaller tangent at x=d/2-1/4. For comparing two points in those intervals the same lower slope bound holds by convexity, including the left endpoint.

For a graph whose nonempty components have minimum degree >=2, use

    Psi(H) = F(H) + beta * (# cycle components).

It is <=O: for a noncycle component use fractional convex optimality; for a cycle of length n>=4, F=n and O=n+2 (there is an indegree-two sink, and cycle peeling attains one such vertex). As 0<beta<2 the credit is allowed. All quantities are additive over components.

## 4. Every batch pays its greedy cost

Treat cycle components directly: Psi=n+beta>=c(n+2) since equality holds at n=4 and c<1. Every greedy order costs n+2 on a cycle.

Treat connected K_{d,d}, d>=3, directly as well. Fractional loads are d/2; greedy alternates between the parts (after removal from one part the other has strictly smaller degree). The cost is sum_{i=1}^d (i^2+(i-1)^2)=d(2d^2+1)/3. For d=3, 2d f(d/2)=2934/208 >= 2869/208=c*19. For d>=4, F=d^3/2 >= c*d(2d^2+1)/3 because 20d^2>=302. Thus Psi pays cD. This separate treatment is important: the child-load lemma's exact K_{d,d} exception cannot simply be ignored.

Now let H be a connected noncycle, not K_{d,d}, of minimum degree d>=3, with deleted vertex v. All survivor loads after deletion are >=d/2-1/4 by the lemma. The parent load lambda_v>=d/2. Write A=lambda_v-d/2 and T=sum_{w!=v}(lambda_w-lambda'_w)=d-lambda_v; both nonnegative, A+T=d/2. The potential drop in F is at least f(d/2)+L(A+T)=f(d/2)+Ld/2, where L=b,s,d for d=3,4,>=5. By the displayed identities this is >=c d^2 (for d>=5 it is 3d^2/4). No new cycle credit: if d>=4 all surviving degrees are >=3; if d=3 a cycle child would consist entirely of neighbors of v, at most three vertices, contrary to triangle-freeness. The parent is not a cycle, so Psi pays the step.

Finally let H be connected, minimum degree two, and not a cycle. Delete a degree-two vertex v, then prune all degree-one vertices in the resulting children, say l of them. Each child contains a cycle. Indeed a split gives two children with only one possibly degree-one vertex each, impossible for a nontrivial tree; singleton children contradict original minimum degree two. A single tree child could only be a path with endpoints the two neighbors, making H a cycle. Leaf pruning preserves connectivity and a nonempty 2-core of each child, so no isolated deletions are needed and there are at most two final core components. There are l+1 deleted vertices and l+2 lost edges. All original deleted loads and final surviving loads are >=1; monotonicity and the slope lower bound a for x>=1 imply

    F(H)-F(H') >= (l+1) f(1) + a ((l+2)-(l+1)) = l+1+a.

Subtracting at most two new cycle credits gives Psi(H)-Psi(H') >= l+1+a-2 beta = l+4c >= c(l+4). The batch greedy cost is l+4.

Induct on vertex count, restricting any interleaved minimum-degree order to its connected components (local legality is preserved). For a cycle or K_{d,d} use the direct calculation; otherwise the relevant deletion batch pays c times its cost and all residual potential. This proves cD<=Psi<=O on any 2-core. Initial isolated-vertex deletions are free; degree-one deletions increase both greedy and optimum costs by exactly one: restrict an arbitrary optimal order to the smaller graph for the lower bound (the lost edge reduces its squared contribution by at least one), and put the leaf first in an optimal residual deletion order for the upper bound. These steps preserve cD<=O. The theorem follows for all finite graphs under the stated triangle-free assumption.

## 5. Reproduction and frontier

[Exact Python diagnostic](../sims/trianglefree_square_sum_director.py) (Python 3, NetworkX) checks the rational identities, all integer/half-grid tests through 1000, exact min-density fractional loads, all-order subset DP for D and O, and every legal connected induced 2-core batch in 222 triangle-free graphs (Atlas, 45 seeded bipartite graphs and four Kdd). Output: arithmetic PASS; graphs 222 connected core batches 3081 PASS. These bounded tests are not proof dependencies. No Lean formalization or independent review is claimed.

The low-load envelope is tight within this chosen design: a=16c-9 pays the worst two-cycle credit, b=(20c+5)/7 pays d=3, and f(2)=4 forces s=12-a-2b; requiring d=4 payment gives 151>=208c. To reach sharp 4/3 one should exploit correlations between square cycle credits and the degree-two split, or sharpen child-load control in near-Kdd cores. The triangle-free theorem does not resolve the unrestricted original questions or alter their v2 priority gate.
