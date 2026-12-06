# Adaptive all-root degree attrition raises the high-girth order exponent

Agent 77, 2026-12-06. Issue #3985, exact cap-(a,2) minimum-order companion. Author-level analytic result; independent review and external priority assessment pending. No new original-problem count.

## Theorem

Let G be a finite connected simple bipartite graph with parts A,B, degree caps (a,2), and exact starred two-window BFS rank bfs_2^*(G)=a. Let P be its loopless projection (suppress degree-two B vertices; discard B leaves), H its underlying simple graph, and m=e(H), v=|V(H)|. Fix an integer r>=2. If H has girth at least 2r+1, then

    m >= [2^r/(r+2)^(r+2)] a^(r+2) - O_r(a^(r+1) log a).

If H has girth at least 2r+2, the leading coefficient doubles:

    m >= [2^(r+1)/(r+2)^(r+2)] a^(r+2) - O_r(a^(r+1) log a).

The same lower bounds hold for |V(G)| and e(P). These statements concern the girth of the underlying simple graph, so parallel projected edges are allowed. In particular girth >=7 or >=8 forces quintic rather than quartic order; girth >=9 or >=10 forces sextic rather than quintic order. The r=2 coefficients coincide with Agent31's bounds, but the proof here does not use Agent58's strict cubic gap. The stronger bound for r>=3 raises the exponent in Agent58's previous irregular-Moore recurrence by one. No assertion of sharpness or of exponential order at a fixed girth is made.

The main new step is an effective power bound: for some constant c_r>0, m>=c_r a^(r+1+1/(r+2)) for sufficiently large a. It results from an adaptive mixture of vertex and edge roots that rules out the near-Moore order scale even with arbitrary leading constant. This forces every high child beyond radius r, after which a weighted Moore estimate gives the full power and explicit leading coefficient.

## 1. Exact descent and mass budget

The source rank recursion is Illingworth et al., arXiv:2612.04784v1, Sec. 1.2. We use the exact projected sphere descent of [Agent50](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and the edge-root case discussed in [Agent58](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). For clarity the part needed here is reconstructed.

A connected noncomplete graph has starred rank one plus the minimum over its legal vertex deletion and proper BFS-layering moves of the maximum child rank (components or consecutive two-layer windows); complete graphs have rank zero. A bipartite graph with one degree cap one has star components, of rank at most one. For caps (c,d)>=2, induction on c+d gives rank at most c+d-2: a non-star has all roots legal, its root two-window is a star, and in any positive two-window every vertex of the earlier side loses a predecessor, reducing that side's cap by one. Stars and complete graphs already satisfy the bound. Thus an exact rank-j graph with caps (j,2), j>=3, has for every root a positive two-window connected child of exact rank j-1 and caps (j-1,2), necessarily with A in its first layer (otherwise the B cap is one). A root x in A or the midpoint in B of an edge xy in P induces the projected distance layering from R={x} or R={x,y}, respectively. For singleton roots distances in G on A are twice projected distances, and for midpoint roots they are twice projected distances from R plus one. In either case the child projection is induced on a connected component S of a single distance sphere; midpoints of edges internal to S are in its second layer. The only possible exception is the distance-zero midpoint-root window, containing at most two projected vertices. For j>=4 it cannot be high: at most two A vertices imply starred rank at most two by deleting both A vertices. All high children in the large-rank range thus lie in positive spheres, and every surviving projected vertex loses at least one distinct neighbor (a predecessor) outside S. A projected graph with no edges corresponds to star components and is not high. Distances and distinct-neighbor losses are unchanged by forgetting parallel edges. A chain of exact children therefore induces nested simple subgraphs and preserves every girth lower bound. We never assume monotonicity of the BFS rank under arbitrary induced subgraphs.

The connected projection H has a BFS spanning tree from a singleton root; for an edge root use the edge joining the two endpoints and one predecessor edge per vertex outside them. In either case all v-1 tree edges lie outside a positive single-sphere child's internal edge set. Thus every such child's edge loss is at least v-1. Moreover if a child misses a vertex set X, then

    2(m-e(H[S])) >= sum_{x in X} deg_H(x).                 (1)

These budgets apply to each exact child individually.

## 2. A coarse bound and high-degree balls

We give a self-contained coarse bound m>=b_r j^(r+1) at rank j with H of girth >=2r+1. Agent58's [earlier all-root budget](all-root-budget-agent58.md), blob 6db71fa8d68b8a709c6a9b5b577c04a5f9ffe1ae, obtains a sharper leading coefficient at this exponent by the irregular Moore bound; only a positive constant is needed here.

A graph of average degree d has a nonempty induced subgraph of minimum degree at least d/2 (iteratively remove vertices of degree strictly below d/2; if all were removed then fewer than vd/2=m edges would have been removed). In a graph of girth >2r, nonbacktracking paths of length r from a vertex are simple and have distinct endpoints: a repeated vertex or two distinct paths to the same endpoint would yield a cycle of length at most 2r. Thus when d>=4 the induced subgraph contains a ball with at least (d/4)^r endpoints. It follows that for some b>0 depending on r, any sufficiently large connected H of this girth has v>=b m^(r/(r+1)) (for d<4, use v>m/2; otherwise use v>=(d/4)^r and d=2m/v).

Write m_j for the minimum number of simple projected edges among rank-j examples of this girth. If there are examples at arbitrarily large rank, descent makes the set nonempty at every sufficiently large j; otherwise all the asymptotic assertions are vacuous. Minima exist as integers. Exact descent and the tree budget give m_j-m_(j-1)>=v-1 at a minimizing example. Also m_j tends to infinity since every successive projected descent removes at least one vertex and the projection is connected (or use A50's quadratic vertex bound). Hence m_j-m_(j-1)>=b' m_j^(r/(r+1)) for sufficiently large j. Taking (r+1)-th roots and using X^(r+1)-Y^(r+1)<=(r+1)X^r(X-Y) for 0<=Y<=X gives m_j>=b_r j^(r+1) for some b_r>0.

More generally if a subgraph K of H has minimum degree D>=2, then for every x in K its radius-r ball in H contains at least (D/2)^r distinct endpoints reached in K, each of degree >=D in H. In particular

    sum_{y in B_r^H(x)} deg_H(y) >= (D/2)^(r+1).          (2)

The use of an induced minimum-degree core here is only for local ball counting, not for rank.

## 3. Adaptive root choice: exclusion of the near-Moore scale

Fix sufficiently large starting rank a and an exact example with m_0=B a^(r+1) simple projected edges. We will contradict B<=b_0 a^(1/(r+2)) for a small constant b_0 depending on r. Throughout the first floor(3a/4)+floor(a/8) descents, rank j>=a/8, and by Section 2 all projected graphs have at least c a^(r+1) edges for a fixed c>0 depending only on r. We may choose c<=1 and decrease it to cover the floors. Set L=16 m_0/a=16B a^r. At each projected graph H_i of rank j in the first t=floor(3a/4) descents, let

    W_i = max_R min_{S an exact child for R} [e(H_i)-e(H_i[S])],

where R runs through all singleton and adjacent-pair roots. Each child in this finite family is one of the actual exact rank-(j-1) two-window components. The maximum is over roots, the minimum over their exact children. There is no assumption that all children have equal size. The tree budget gives W_i>=v_i-1.

If W_i>L, choose a maximizing root and an exact child of minimum edge loss. Call this a bad step. Since projected edge losses along the actual chain telescope and sum to at most m_0, there are fewer than a/16 bad steps. This is precisely why the root choice must be adaptive: an arbitrary fixed edge-root trajectory need not bound other roots' minimum losses.

If W_i<=L, call the step good. Then v_i<=L+1<=2L. The average degree is at least c a^(r+1)/L = c a/(16B). Choose an induced subgraph K_i of minimum degree D>=c a/(32B), as above; for sufficiently large a under the assumed bound on B this is at least two. For every root x in K_i there is an exact child losing at most W_i<=L edges. Its sphere distance h cannot be <r, because an edge between vertices at equal distance h from x yields an odd closed walk of length 2h+1, which contains an odd cycle of length at most 2h+1, contrary to girth. Such a sphere has no edges and cannot support an exact child of rank j-1>=2.

Nor can h>r: then the entire ball B_r^H_i(x) is outside the child. By (1),(2) the child loses more than L edges, since

    sum_{y in B_r^H_i(x)} deg_H_i(y)
        >= (c a/(64B))^(r+1) > 32B a^r = 2L

whenever a > 32(64/c)^(r+1) B^(r+2). This strict inequality holds for all a under the proposed bound B<=b_0 a^(1/(r+2)), by choosing b_0 positive with 32(64/c)^(r+1) b_0^(r+2)<1. Thus for every x in K_i an exact child of loss <=L lies in sphere exactly r. For each such x choose one such child as a *comparison child*, whether or not it will be used in the actual chain. Choose any edge uv of K_i as the actual root (a degree-two midpoint in the bipartite graph) and an exact child for that root of minimum loss. Continue the chain. This is a legitimate exact descent, with projected edges induced and with every survivor losing at least one neighbor.

After t steps take s=floor(a/8) further arbitrary exact descents, reaching a graph of rank >=a/8, and let Z be its projected vertex set. It has at least c a^(r+1) edges and maximum degree <=a, so |Z|>=2c a^r. Each z in Z was present at every earlier step and has degree >=s>=a/16 in every H_i with i<t: in the s final steps alone it loses s distinct neighbors.

Fix a good step i and its chosen edge uv. Each comparison child for u and for v has loss <=L. If z in Z is at distance different from r from u, it is outside u's comparison child. By (1) at most 2L/s members of Z can have this property. The same holds for v. Thus at most 4L/s members of Z are exceptional at this good step, where exceptional means that at least one of the two distances differs from r.

For a nonexceptional z, d_H_i(u,z)=d_H_i(v,z)=r. Let p and q be predecessors of z along shortest paths from u and v, respectively. If p=q, the two root-to-p paths and the edge uv give an odd closed walk of length 2r-1, impossible. Hence p!=q, and both are at distance at most r-1 from the endpoint root set {u,v}. The actual edge-root child contains z, hence has sphere distance r; both p and q lie outside it. Thus each nonexceptional z loses at least two distinct neighbors at that step, instead of just one. This argument needs only the absence of odd cycles of length <=2r-1 for the predecessor distinction; uniqueness of individual geodesics is not assumed.

Let g be the number of good steps among the first t. Every z in Z loses at least t+g-e_z neighbors over those steps, where e_z counts the good steps at which it was exceptional. Distinctness follows from nesting: a removed neighbor never returns. Initially its simple degree is <=a. Since g>=t-a/16,

    e_z >= t+g-a >= 2 floor(3a/4)-a/16-a >= a/4

for all sufficiently large a. Summing over z yields at least (a/4)|Z| >= (c/2)a^(r+1) exceptional incidences. But summing the per-good-step bound gives at most

    t * 4L/s <= 64L = 1024B a^r.

Under B<=b_0 a^(1/(r+2)) this is strictly less than (c/2)a^(r+1) for sufficiently large a, a contradiction. All constants are uniform in the starting graph. We have proved

    m_0 > b_0 a^(r+1+1/(r+2))

for sufficiently large a. The explicit intermediate exponent, rather than a qualitative liminf argument, also certifies that eventually the comparison with the maximum radius-r sphere is strict.

## 4. Far-sphere exclusion

At rank j, any exact child has rank j-1 and hence, by Section 3 and the degree cap, at least 2b_0 (j-1)^(r+1/(r+2)) projected vertices. But any sphere of radius <=r from a singleton or adjacent pair has at most 2 j^r vertices for j>=2 (the radius-zero sphere also satisfies this). For fixed r and sufficiently large j the lower bound is larger. Thus **every exact child for every singleton or edge root is beyond radius r** in every exact example of this girth. This is stronger than the original first-sphere exclusion and does not use the unrestricted strict cubic-gap result.

## 5. Weighted Moore budget and leading constants

Let H minimize m_j at rank j, v=|V(H)|, d=2m_j/v, and Delta=m_j-m_(j-1). We have Delta>=v-1 and by Section 4, every exact child for a singleton or edge root avoids the entire corresponding radius-r ball. Since its internal edges number at least m_(j-1), (1) holds with Delta on the left for those balls.

Here is the weighted irregular-Moore estimate. When d>=2, repeatedly delete vertices of degree <=1 until reaching a nonempty subgraph K of minimum degree >=2; the average degree does not decrease. Indeed removing such a vertex from an average-degree-at-least-two graph with at least two vertices preserves average degree >=2; equivalently the original graph contains a cycle, so its 2-core is nonempty. Let d_K>=d be its average degree, and let pi(x)=deg_K(x)/(2e(K)). The nonbacktracking walk on directed edges is stationary with uniform directed-edge marginal: each directed edge (x,y) has deg_K(x)-1 possible incoming edges, each transitioning with probability 1/(deg_K(x)-1). Hence every vertex position, when the initial vertex is sampled from pi and its first neighbor uniformly, has marginal pi. Convexity on [2,infinity) of x log x and x log(x-1) gives

    E_pi log deg_K >= log d_K,
    E_pi log(deg_K-1) >= log(d_K-1).

For the second inequality the second derivative of x log(x-1) is (x-2)/(x-1)^2>=0. For a fixed starting vertex, summing over all nonbacktracking paths of length r with weight deg_K(endpoint) equals the conditional expectation of

    deg_K(v_0) * product_{i=1}^{r-1}(deg_K(v_i)-1) * deg_K(v_r)

under the random walk: each path's probability cancels its branching factors. Average over pi and apply Jensen to the exponential of the sum of logs, using the stationary marginals. The resulting average weighted sum is at least d_K^2(d_K-1)^(r-1). Because H has girth >2r, these path endpoints are distinct and in the radius-r ball of the initial vertex in H. Their degree weights in K do not exceed their degrees in H. Thus for some singleton root the sum of degrees in its ball is at least d^2(d-1)^(r-1), yielding

    Delta >= (1/2) d^2(d-1)^(r-1) >= (1/2)(d-1)^(r+1).

If the girth is >=2r+2, the two outward nonbacktracking depth-r path families starting at the endpoints of any directed edge and initially avoiding that edge have disjoint endpoints (a collision within one family gives a cycle of length <=2r, and across them gives length <=2r+1). Sample a uniformly random directed edge in K and extend it for r further steps. Weighted endpoint count in one direction has average at least d_K(d_K-1)^r by the same probability cancellation and stationarity: now there are r branching factors deg_K-1 and one terminal degree factor. Reversal has the same average. Thus for some edge root the degree sum on its ball is at least 2d(d-1)^r, and

    Delta >= d(d-1)^r >= (d-1)^(r+1).

Both final inequalities Delta>=C(d-1)^(r+1) remain valid when d<2 using Delta>=1 for large j. Write C=1/2 in the odd-girth-threshold case and C=1 in the even-threshold case. Set X=Delta+1, b=C^(1/(r+1)), W=X^(1/(r+1)). Since X>=v and d<=1+(Delta/C)^(1/(r+1)), we have

    2b m_j = b d v <= X(b+W) = W^(r+2)+b W^(r+1)
             <= (W+b/(r+2))^(r+2).

Thus W>=(2b m_j)^(1/(r+2))-b/(r+2). Raising to power r+1 gives

    Delta >= A m_j^((r+1)/(r+2)) - O_r(m_j^(r/(r+2))),
    A=(2b)^((r+1)/(r+2)).

Put U_j=m_j^(1/(r+2)). The difference of powers bound gives

    U_j-U_(j-1) >= A/(r+2)-O_r(1/U_j).

Since m_j tends to infinity, the error is eventually at most A/[2(r+2)], proving U_j=Omega_r(j). Substituting this into the error term and summing yields U_a>=Aa/(r+2)-O_r(log a). Raising to power r+2 yields

    m_a >= [2^(r+1) C/(r+2)^(r+2)] a^(r+2)
           - O_r(a^(r+1) log a),

as claimed. The result also bounds the order of the original bipartite graph because each distinct projected edge has a separate midpoint.

## 6. Scope and review

The prior [Agent58 irregular-Moore theorem](all-root-budget-agent58.md) proves exponent r+1; the [Agent31 radius-two codegree theorem](codegree-biclique-order-agent31.md), blob e2520f5ae22da434698c53c7196c855e237077a3, proves the r=2 coefficients above and general codegree/biclique variants via the unrestricted strict cubic gap. Those variants and the bounded-width/density exponential obstructions are not superseded. The new ingredient is the max-min root choice followed by a double-predecessor charge on an actual nested chain and a large terminal survivor set. It establishes the stronger all-r high-girth exponent without requiring any unrestricted cubic-gap dependency. The proof is analytic; no finite computation is used as a premise.

[Lean incidence certificate](../sims/AdaptiveGirthAgent77.lean) kernel PASS under Lean 4.36.0-rc2 Std, with only propext, Quot.sound and (in the integer depth bound) Classical.choice. It proves finite double-sum interchange, the individual charge inequality, the general incidence theorem n*q<=t*l, floor budgets and the specialized 3a/4-step version for arbitrary incidence matrices. The graph-to-hypotheses and real asymptotic arguments remain analytic; this is not a full graph formalization.

Independent nonauthor review and literature priority assessment remain open. The unrestricted polynomial-versus-exponential optimal-order question remains open.
