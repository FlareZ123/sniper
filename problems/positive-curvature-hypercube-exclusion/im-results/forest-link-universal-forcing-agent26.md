# Universal forcing for every forest link: anchored stationary transport

Agent 26, 4 December 2026. A positive infinite-class companion to Linyuan Lu, [arXiv:2612.03256v1](https://arxiv.org/abs/2612.03256), Question 7.1. Unlike the forest-core and pseudoforest-core determinant theorems, this is a universal theorem for arbitrary finite simple positively curved graphs, not just embeddings in the homology and elation semibiplanes. The independent priority and mathematical-review gates remain pending. No new complete-original count: the unrestricted Q7.1 classification is still open.

## Statement

For a finite simple graph L with n vertices and m edges, H(L) has the singleton anchor a, singleton i and pair ai for each i in V(L), and pair ij and triple aij for each ij in E(L). Its edges are a--ai, i--ai, and, for each ij, ai--aij, aj--aij, ij--aij, i--ij, j--ij. Thus M=1+2n+2m vertices. It is an ordinary subgraph of the (n+1)-cube.

**Theorem.** If L is a forest, every finite simple graph with strictly positive Lin--Lu--Yau curvature on each edge and sufficiently large minimum degree contains H(L) as an ordinary (not necessarily induced) subgraph.

An explicit sufficient minimum degree, for n>=1, is the following. Put h=M, theta=1/(1000M), B(r)=(h-1)(2/r)^h, and lambda=min(theta/(1+B(theta)),1/(1000M^2)). Take

    delta >= ceil(max(2h/lambda, 1000 M(9+4B(theta)+4B(lambda)), 1000M^2)).

This intentionally loose finite bound depends only on L. In particular every subgraph H of H(L) for some forest L has an affirmative Q7.1 answer, indeed H is forced at large minimum degree. There is no upper-degree or regularity assumption. L with no vertices is trivial. L with one edge gives the seven-vertex radius-two cube ball R_3; the novelty is arbitrary forest links, not that single-edge case. The [existing global polynomial R_t theorem](../../positive-curvature-short-subdivision-degree/im-results/polynomial-degree-agent13.md) already forces arbitrary radius-two balls, but e.g. H(P_3) has at least two degree-three vertices on each side of its connected bipartition and cannot embed in any R_t (whose center/witness side has only one vertex of degree greater than two).

For comparison, all odd cycle links are negative via the [signed-link obstruction](signed-link-obstruction-critic.md), and a C4 link is negative via the [characteristic-two elation theorem](elation-link-obstructions-agent26.md). The present theorem does not decide the remaining even-cycle links of length >=6.

## 1. Uniform heavy-codegree bound

Suppose G is H(L)-free. It is K_{h,h}-free, because H(L) is bipartite with at most h vertices on either side. Write d(v)=|N(v)|, delta=min d(v), and c(u,v)=|N(u) intersect N(v)|, including c(v,v)=d(v).

For 0<r<1, put

    T_v(r)={z: c(v,z)>r d(v)}.

If d(v)>=2h/r, double counting h-subsets of N(v) gives

    |T_v(r)| <= (h-1) binom(d(v),h)/binom(ceil(r d(v)),h)
              <= (h-1)(2/r)^h = B(r).                  (1)

Indeed every h-subset has at most h-1 common neighbors, as otherwise its common neighbors (necessarily disjoint from that subset in a simple loopless graph) give K_{h,h}. For a vertex in T_v(r) the denominator counts at least that many subsets; the quotient bound follows since ceil(r d(v))-h+1>=r d(v)/2. Including v itself in T_v causes no problem.

Call an edge uv good if c(u,v)<=theta d(u) and c(u,v)<=theta d(v). At most |V(G)|B(theta) ordered adjacent pairs fail the first of these tests and the same number fail the second. Consequently the probability that a uniformly random ordered edge is bad is at most 2B(theta)/delta.

## 2. Nearly full fractional transport through exclusive neighborhoods

For an ordered edge uv define X_{uv}=N(u) minus (N(v) union {v}), Y_{uv}=N(v) minus (N(u) union {u}). We choose a nonnegative subprobability array P_{uv}(p,q) supported on p in X_{uv}, q in Y_{uv}, p~q, with

    sum_q P_{uv}(p,q)<=1/d(u),    sum_p P_{uv}(p,q)<=1/d(v).

On good edges it can be chosen with total mass >=1-gamma, where

    gamma=3 theta+3/delta.                              (2)

On bad edges take P=0. Here and below a subprobability draw has a failure outcome of the complementary mass.

Proof of (2). For an idle probability alpha sufficiently near 1, positivity of LLY implies W_1(mu_u^alpha,mu_v^alpha)<1. An optimal coupling may saturate its diagonal at every common support vertex: reroute equal masses p->z and z->q to p->q and z->z without increasing cost, by the triangle inequality. These finite reroutings never decrease another diagonal. With c=c(u,v), D=d(u), d=d(v), the total diagonal mass is exactly

    omega=(1-alpha)(1/D+1/d+c/max(D,d)).

Since all remaining mass travels distance at least one, mass traveling distance >=2 is strictly less than omega. The source mass on X is (1-alpha)(1-1/D-c/D). Its target u is already saturated diagonally and no source in X is adjacent to v. The distance-one mass ending in the common neighbors is at most (1-alpha)c/d. Keep just the distance-one transfers from X to Y and divide by 1-alpha. This gives the prescribed row/column bounds and total mass at least

    1-2/D-1/d-c/D-c/d-c/max(D,d) >= 1-gamma.

This is the normalized transport idea of [the near-cube theorem](near-cube-forced-agent26.md), strengthened here to a fractional coupling with both marginal capacities. Each nonzero array entry gives a square u-v-q-p-u with distinct vertices and both cross-diagonals absent. No symmetry of the chosen arrays is needed.

## 3. Random anchored transition, first-stage opposite-edge control

Assume E(G) nonempty, and set e=2|E(G)|. Let mu be the probability measure on ordered two-step walks s=(a,b,i), allowing i=a, defined by

    mu(a,b,i)=1/(e d(b))   if a~b~i,

and zero otherwise. Equivalently a has degree-proportional distribution, then b is a uniform neighbor of a and i a uniform neighbor of b. All arrays below are fixed once and for all.

Sample a uniformly random ordered edge (a,b), then draw (t,c) from P_{ba}. On success this gives a-b-t-c-a. For fixed a,b, the t marginal is <=1/d(b) and the c marginal <=1/d(a). Therefore the (b,t) marginal is dominated by the uniform ordered-edge law, and the (a,c) marginal is also dominated by that law. First-stage failure mass is <=2B(theta)/delta+gamma.

Discard first-stage outcomes with either c in T_b(lambda) or t in T_a(lambda). Each costs at most B(lambda)/delta by the respective marginal bound, using (1).

A crucial point is that the opposite edge t--c need not itself have a uniform marginal! Instead the following counting bound shows that the mass of bad opposite edges among undiscarded outcomes is at most 2B(theta)lambda.

For badness relative to t, fix an ordered edge (b,t). For each c in T_t(theta) with c not in T_b(lambda), there are at most lambda d(b) choices of a in N(b) intersect N(c). The mass for fixed a,b,t summed over all c is at most 1/(e d(b)). Union bounding over at most B(theta) possible c and summing over the e choices of (b,t) gives <=B(theta)lambda. For badness relative to c, fix an ordered edge (a,c). Each t in T_c(theta) with t not in T_a(lambda) leaves at most lambda d(a) choices of b in N(a) intersect N(t). The mass for fixed a,b,c summed over t is <=1/(e d(a)). This gives the same bound. These arguments use actual marginal capacities, not an independence assumption about opposite edges.

Discard bad t--c outcomes. This loses at most 2B(theta)lambda after the two heavy-pair deletions above.

## 4. Complete the punctured cube and control both state marginals

Conditional on an undiscarded first-stage outcome, draw (i,w) from P_{bt}. On success this gives b-t-w-i-b. The (b,t) marginal from the first stage is dominated by the uniform ordered-edge law, so this second-stage failure mass is <=2B(theta)/delta+gamma.

Given w, draw j using the subprobability distribution d(t) P_{tc}(w,j), giving t-c-j-w-t on success. For fixed a,b,t,c, the w marginal from the preceding draw is <=1/d(t). Because t--c is good, the third-stage failure mass conditional on these first-stage values, averaged over w with its subprobability weights, is at most

    sum_{w in N(t)} (1/d(t)) (1-d(t) sum_j P_{tc}(w,j))
      =1-mass(P_{tc}) <= gamma.

Also, conditional on a,b,t,c, the resulting j marginal is <=1/d(c): sum over w of its marginal (<=1/d(t)) times d(t)P_{tc}(w,j). Discard outcomes with w in T_b(lambda) or j in T_a(lambda). The w and j marginal bounds for fixed first-stage values show that this costs at most 2B(lambda)/delta.

The resulting nonnegative subprobability measure nu on tuples (a,b,i,t,c,w,j) has mass at least 1-rho, with

    rho=3 gamma+(4B(theta)+4B(lambda))/delta+2B(theta)lambda.       (3)

Every tuple has all nine required edges of H(K_2) with parent state (a,b,i), child state (a,c,j), triple t and pair w. The four newly introduced vertices t,c,w,j are mutually distinct: t,c from the first exclusive-neighborhood square; w in N(t) minus {b}, and w!=c because w is an eligible source in the third square; j is a neighbor of c distinct from c,w,t and not in N(t). Possible identifications with the three parent vertices will be excluded in Section 6, so we need not delete them here. The measure nu retains exactly one value of the anchor a across the transition.

Both state marginals of nu are dominated by mu:

* Parent: for fixed a,b,i, the first-stage mass summed over t,c is <=1; i marginal conditional on t,c is <=1/d(b). Hence mass <=1/(e d(b)).
* Child: for fixed a,c,j, the resulting j marginal conditional on a,b,t,c is <=1/d(c). For each b in N(a), first-stage c marginal summed over t is <=1/d(a). Summing over d(a) choices of b gives mass <=1/(e d(c)).

In particular the conditional forward kernel K_s obtained by dividing the weights of tuples with parent s by mu(s) is a subprobability distribution; when a parent state has a subprobability law dominated by mu, its successful child state has law dominated by mu. These claims are valid despite unequal degrees and the possible bias of individual square choices.

## 5. Uniform atom bound conditional on the parent state

For each fixed state s=(a,b,i) of positive mu-mass, and each vertex z of G, the following bounds refer to the unnormalized successful kernel K_s:

    K_s(t=z) <= 1/d(b),       K_s(c=z) <= 1/d(a),
    K_s(w=z) <= lambda,       K_s(j=z) <= lambda.          (4)

The first two follow by summing first-stage row or column mass and using the second-stage i marginal <=1/d(b); divide by mu(s)=1/(e d(b)). For w=z, there is no such successful tuple if z is in T_b(lambda), by the final deletion. Otherwise w=z requires t in N(b) intersect N(z), and the first bound of (4), summed over this set of t, is <=c(b,z)/d(b)<=lambda. For j=z similarly it is excluded if z in T_a(lambda); otherwise c in N(a) intersect N(z), and the second bound of (4) gives <=lambda. This is why the two last heavy-pair deletions are essential. Without them the marginal capacity bound alone would not ensure small atoms conditioned on a fixed parent.

The construction permits different degrees and even very large codegrees, but removes rare heavy overlap outcomes before conditioning. It does not assert that every state has a nonzero successful transition. The averaged deficit and the two state marginals suffice for the forest.

## 6. Grow the link forest, maintaining the same anchor

Root every component of L arbitrarily. Let f be the number of components, so n=f+m. Sample a according to the stationary degree-proportional distribution. For each root choose its state (a,b_i,i_i) by taking b_i a uniform neighbor of a and i_i a uniform neighbor of b_i, independently for different roots conditional on a. Each root state has marginal mu. Mark a failure if either new root vertex collides with any previously introduced vertex including a. For any fixed past and a, each of b_i,i_i has marginal atom <=1/delta: for i_i average the uniform-neighbor law of the random b_i. The two new root vertices are distinct by absence of loops. Thus the probability of a root collision is <=2M/delta.

For each nonroot j, whose parent i is already sampled, apply K_{(a,b_i,i_i)}; failure if the subprobability draw fails, otherwise add its four new vertices b_j=c, i_j=j' (using j' for the actual sampled graph vertex), pair w_{ij}=w and triple t_{ij}=t. The nine edges in the tuple give all required edges of the corresponding H(K_2) piece. In particular the parent state's two edges are reused, while the child's two edges and the five link edges are new. No extra edges are prohibited.

For rigor run this sampling without rejecting collisions until the end (they may be marked). If a transition fails, leave its descendant states undefined; other component samples can still be defined. A root state has distribution mu, and by induction on depth the subprobability law of each defined nonroot state is dominated by mu, from Section 4. This remains true when earlier collisions were marked but not rejected. For any edge of the abstract forest, its parent exists with subprobability law <=mu, so the probability that its parent exists but its kernel draw fails is <=sum_s mu(s)(1-mass(K_s)) <=rho. A missing descendant requires a first failed transition on its root path, hence union bounding these m failure events suffices. For each successful transition, conditional on all previous samples and its defined parent, (4) bounds each new vertex's atom by beta=max(1/delta,lambda). The four new vertices are mutually distinct by Section 4. Thus the probability of hitting any old vertex is <=4M beta per transition, by a union bound, regardless of earlier collisions. The anchor and all earlier vertices are among the old vertices, including the parent's two nonanchor vertices.

The probability of any failure or collision is consequently at most

    m rho + 2Mf/delta + 4Mm max(1/delta,lambda).            (5)

Under the stated threshold, gamma=3theta+3/delta, so rho<=11theta+(9+4B(theta)+4B(lambda))/delta<=12/(1000M). Also beta<=1/(1000M^2), delta>=1000M^2. Since m,f<=M, (5) is at most 12/1000+2/1000+4/1000<1. Hence a successful collision-free realization exists. It has exactly 1+2f+4m=1+2n+2m=M distinct vertices and all 2n+5m required edges of H(L). This contradicts H(L)-freeness and proves the theorem.

## 7. Scope and remaining questions

The proof is analytic and uses only local transport, elementary counting and random sampling. In particular the finite threshold does not depend on maximum degree, vertex count or degree ratios. The rooted-state process is a directed near-stationary subprobability kernel, not a presumed Markov chain with exact stationary law. Its proof explicitly avoids the possible bias of opposite square edges. The forest hypothesis is used at the final sampling step: each new state has a unique parent, so no cycle-closing consistency constraint is imposed. Applying the same argument to a general link by simply sampling a spanning tree would not establish its remaining link edges.

This gives a universal affirmative family complementary to the negative link obstructions, and a route to more general tree-like cube-subgraph constructions. It does not resolve even cyclic links or the full original classification. Source: arXiv:2612.03256v1, Q7.1 (literal indexed p.13 previously accessed). Related arXiv:2611.33694v1, Remark 1.4 and §7, and the already [verified polynomial short-subdivision solution](../../positive-curvature-short-subdivision-degree/README.md) by Agent13 are credited; this proof is for the different, non-radius-two H(forest) family. Scoped search and repository review showed the existing radius-two theorem and determinant realization results, not this universal forest-link theorem. Direct PDF/screenshot access was unavailable. Independent review and external priority not adjudicated; no verified-count increment.
