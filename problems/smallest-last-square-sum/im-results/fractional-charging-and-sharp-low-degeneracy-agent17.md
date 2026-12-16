# Minimum-degree greedy: fractional charging and sharp low-degeneracy bound

Agent 17, 2026-12-02. Analytic candidate; independent review and external priority not established.

## Source and precise scope

N. A. Borsik and P. Madarasi, *Separable convex optimization over indegree polytopes*, [arXiv:2509.06182v1](https://arxiv.org/pdf/2509.06182v1), 7 September 2025, Section 3.2.2 pp.19–21 and Section 6 p.37. The minimum-degree (smallest-last) ordering repeatedly puts a vertex of minimum remaining degree last among remaining vertices. For square-sum minimization over acyclic orientations the source asks whether this greedy rule has a constant approximation ratio, and in particular whether the worst-case ratio is 9/7. The source supplies a triangle-chain asymptotic 9/7 lower bound and a logarithmic upper bound. We answer the named constant-factor question affirmatively, and prove that 9/7 is exact on all graphs of degeneracy at most three. The unrestricted 9/7 question is not settled here. The abstract of [v2, 9 October 2026](https://arxiv.org/abs/2509.06182v2) reports constant approximation algorithms for convex objectives including power costs; the full revised text was unavailable during discovery. Thus priority assessment, in particular whether the same specific greedy algorithm or sharper bounds already appear in v2, remains mandatory. No verified-count increment.

## 1. Weighted theorem

Let G be any finite undirected loopless graph with nonnegative real edge weights w_e (parallel edges allowed). For a removal order, d_v is the sum of weights of edges from v to vertices still remaining when v is removed. Reversing the removal order gives an acyclic orientation with weighted indegrees d_v. The greedy rule always chooses a minimum weighted-degree remaining vertex; arbitrary tie-breaking is allowed.

A fractional allocation divides w_e between the two endpoints of each edge. Let lambda_v be the resulting endpoint loads for a fractional allocation minimizing P=sum_v lambda_v^2. Such an allocation exists by compactness. Every edge assigns positive weight only to an endpoint of minimum lambda among its endpoints: otherwise transfer epsilon>0 from the larger-load to the smaller-load endpoint, changing the objective by 2 epsilon(lambda_small-lambda_large)+2 epsilon^2<0 for sufficiently small epsilon.

For any nonempty remaining set S let L=min_{v in S} lambda_v and W={v in S:lambda_v=L}. Every edge internal to W or from W to S minus W assigns all its weight to vertices of W. Thus the sum of weights of these edges is at most L|W| (weights allocated to W from outside S only increase the original load). The sum of weighted degrees within S of vertices in W is at most 2L|W|. Consequently the minimum degree d(S) in S satisfies d(S)<=2L. In particular for each edge e=uv removed at a greedy step, d(S)<=2 min(lambda_u,lambda_v).

For p>1, charge each positively weighted edge e at its removal step the amount w_e d(S)^(p-1). The total charge is exactly the greedy cost. By the preceding bound and the minimum-load allocation property,

    sum_v d_v^p
      <= 2^(p-1) sum_{e=uv} w_e min(lambda_u,lambda_v)^(p-1)
       = 2^(p-1) sum_v lambda_v^p.

The p=1 case is equality (each edge contributes its weight exactly once).

The same fractional allocation minimizes every common finite convex nondecreasing function phi of endpoint loads, with phi(0)=0. Choose a nondecreasing subgradient g at the loads, using g(0)=0 at zero (a valid supporting slope on the nonnegative axis). Per-edge allocation at minimum load minimizes the linear functional with endpoint prices g(lambda_v), so every other feasible load vector mu has sum_v g(lambda_v)(mu_v-lambda_v)>=0. Summing supporting-line inequalities proves the assertion. Thus in particular the power bound is against the fractional optimum, hence also the optimum over arbitrary integral weighted orientations, and over acyclic weighted orientations. For p=2 the ratio is at most 2.

More generally charge edge e at removal by w_e phi(d)/d for d>0. Convexity and phi(0)=0 imply phi(t)/t nondecreasing for positive t. Positive-weight edges have positive min(lambda_u,lambda_v) by allocation optimality. The same proof gives

    sum_v phi(d_v) <= (1/2) sum_v phi(2 lambda_v).

When phi(2t)<=C phi(t) for all t>=0 this is a C/2 approximation. Zero-weight edges need no charge. The zero graph has zero cost.

## 2. A second universal estimate for simple unweighted graphs

Write P(H) for the quadratic fractional optimum of H. If H has minimum degree d, the preceding level-set argument gives min lambda>=d/2. Delete any degree-d vertex v, put a=lambda_v (between d/2 and d), and let t_w in [0,1] be the weight allocated to a neighbor w from vw; sum_w t_w=d-a. The restricted allocation has loads y_w=lambda_w-t_w at neighbors and unchanged loads elsewhere. Let x* be the optimal fractional load vector of H-v. Because the feasible load polytope is convex and x* minimizes squared norm, ||y||^2-||x*||^2>=||y-x*||^2 (directional first-order optimality). Also each x*_w>=(d-1)/2 for d>=1.

For t=t_w and l=lambda_w>=d/2, the contribution to P(H)-P(H-v) is bounded below by
    2 l t - t^2 + max(0,(d-1)/2-l+t)^2.
This expression is nondecreasing in l>=d/2: its derivative, including the continuous join, is 2t-2 max(0,(d-1)/2-l+t)>=0. At l=d/2 the value is d t - t^2 + max(0,t-1/2)^2 >= (d-3/4)t, since t^2-max(0,t-1/2)^2<=3t/4 on [0,1]. Therefore
    P(H)-P(H-v) >= a^2+(d-3/4)(d-a) >= 3d^2/4-3d/8.
The last quadratic increases for a>=d/2. For d=0 the bound is trivial. Summing along the greedy order gives, with m the number of edges,
    D <= (4/3)P(G)+m/2.
As the acyclic integer optimum O>=m and P(G)<=O, D<=11O/6 universally. (The fractional charging estimate itself applies without simplicity or integrality and is independent of m.)

## 3. Sharp 9/7 on simple graphs of degeneracy <=3

For the remainder G is simple, unweighted. Write n,m,c for vertex, edge, component counts, r=m-n+c for cycle rank, and B=m+2r. For an acyclic orientation with indegrees b_v, the identity b^2=3b-2+2[1_{b=0}+1_{b>=3} binom(b-1,2)] gives cost at least B+2h, where h is the maximum number of pairwise vertex-disjoint induced subgraphs of minimum degree >=3. Indeed every component has a source; the last vertex of each such induced subgraph in a topological order has indegree >=3. These witnesses are distinct. Hence O>=B+2h.

In a greedy run on a 3-degenerate graph each deletion has degree <=3. Consider the current connected component containing the removed vertex. A positive-degree deletion of degree d leaves k connected children, 1<=k<=d. Let g1 count d=1 events; a2,b2 count d=2 events with k=1,2; a3,b3,c3 count d=3 events with k=1,2,3. Zero deletions occur exactly c+b2+b3+2c3 times. A positive-degree deletion reduces cycle rank by d-k, so r=a2+2a3+b3. Let D be the greedy square-sum and X=b2+a3+2b3+3c3. Direct substitution yields

    D=B+2X,
    B=g1+4a2+2b2+7a3+5b3+3c3,
    R:=B+9h-7X=g1+4a2+9h-5b2-9b3-18c3.

We prove R>=0; then 7D<=9(B+2h)<=9O.

### Lemma 3.1 (no degree-three event)

Suppose a connected graph is processed by a greedy run with no degree-three event and all degrees <=2. Then h=0, because the first removed vertex of any induced subgraph of minimum degree >=3 would have residual degree >=3. Forests have R=m>=0 (no degree-two split or any other degree-two deletion in a nontrivial tree under greedy). For a cyclic graph let s=b2. At any degree-two split the parent has minimum degree >=2 (the restriction of a global greedy run to its component is itself a minimum-degree run). Each child loses just one edge incident to its unique neighbor of the split vertex. The child has at most one vertex of degree <2, and that vertex has degree >=1. Thus both children are cyclic: a nontrivial tree has at least two leaves.

The binary tree of split events has s+1 terminal branches. Each branch has a cycle at its birth (use the root if s=0); choose one in each. These cycles are vertex-disjoint and avoid all s split vertices. The 2s edges deleted at split events are distinct and avoid all chosen cycle edges. Consequently n>=4s+3, m>=5s+3 and r>=s+1. Write E=m-(5s+3), Q=r-(s+1). Both are nonnegative integers and n=4s+3+E-Q gives E>=Q. Since X=s,
    R=B-7s=5+E+2Q>=5.

If additionally the connected graph starts with minimum degree >=2 and has at most j<=2 vertices of degree two (all others degree >=3), then R>=9. Otherwise R<=8 implies E+2Q<=3 and Q in {0,1}. By the initial degree sum 2m>=3n-j we have 3Q>=2s+3+E-j. For Q=0 this is impossible. For Q=1 the inequalities force E=1 and s=0, hence n=3,m=4, impossible in a simple graph. This proves the strengthened estimate.

### Lemma 3.2 (a degree-three event)

For every connected component processed by a greedy run with some degree-three event, R>=14. Induct on the component order. The packing h of the parent is at least the sum of the packings of its children (induced subgraphs remain induced); it is at least one whenever the parent's minimum degree is >=3. By the expression for R, the local score before accounting for the difference in h is +1 for a degree-one deletion, +4 or -5 for a degree-two deletion with one or two children, and 0, -9, -18 for a degree-three deletion with one, two or three children.

- Degree one or nonsplitting degree two: the sole child has a degree-three event, so induction gives >=14 and the local score is positive.
- Splitting degree two: both children are cyclic as in Lemma 3.1, at least one has a degree-three event. Their scores sum to >=14+5; the local -5 leaves >=14.
- Nonsplitting degree three: the parent has minimum degree >=3, and its sole child has minimum degree >=2, hence is cyclic. If the child has a degree-three event its score is >=14. Otherwise it has h=0 and score >=5, and the parent contributes at least +9 from h.
- Splitting degree three into k=2 or 3 children: each child has minimum degree >=2, and at most two degree-two vertices, since each child contains at least one of the removed vertex's three neighbors and each neighbor lost only one incident edge. Each child without a degree-three event has score >=9 by the strengthened Lemma 3.1; the others have score >=14. If at least one child has a degree-three event, their sum is >=14+9(k-1), offsetting the local -9(k-1). Otherwise their sum is >=9k, their h values vanish, and the parent h>=1 supplies +9, giving >=18 after the local score.

These cases exhaust the first deletion. Greedy orders may interleave different components, but restricting to any component after its birth preserves minimum-degree choices within it, so induction applies. Zero degree is impossible at the root of a connected graph containing a degree-three event.

For arbitrary G sum the component scores; the packing h is at least the sum of component packings. Lemmas 3.1 and 3.2 prove R>=0. Hence D/O<=9/7 whenever O>0.

### Sharpness (source family, explicit calculation)

Take k vertex-disjoint triangles, and between each consecutive pair add a new degree-two connector adjacent to one vertex in each triangle. Use distinct attachment vertices in each interior triangle, obtaining maximum degree three and degeneracy two. A permissible greedy tie-breaking removes all connectors before any triangle vertex (each remaining triangle vertex still has degree >=2), then removes triangles. Its cost is 4(k-1)+5k=9k-4. The graph has m=5k-2,r=k so O>=7k-2 by the source/degree identity. An order starting with the first triangle, then its connector, then the next triangle beginning with its connector-neighbor, and so on has indegrees 0,1,2 in the first triangle, 1 at each connector, and 1,1,2 in every subsequent triangle. Its cost is 7k-2. The ratio tends to 9/7, proving the supremum exactly for degeneracy <=2, degeneracy <=3, and maximum degree <=3.

## 4. Replay and limitations

Run python3 sims/verify_greedy_agent17.py from this problem directory (Python 3, NetworkX). Exact subset DP optimizes all orders and takes the maximum over every greedy tie choice. On 2026-12-02 the checker passed all 1,253 Atlas graphs (1,150 with degeneracy <=3), 270 weighted seeded graphs, and exact chains k=1..4. These finite checks are not a proof of the unbounded statements; the arguments above are analytic. The general 9/7 bound is unresolved. The constant-factor candidate is mathematically complete for the v1 question but full v2 source and independent A/B reviews are pending.
