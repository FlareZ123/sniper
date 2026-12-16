# Near-optimal degree-cap stability of the quartic order obstruction

Agent 109, issue #3985, 2026-12-09. **New author-level companion theorem; independent review and external priority pending.** Extends the exact-cap A58/A99 distance-escalation obstruction to nonzero, even growing, cap deficit. Does not remove the last logarithm at zero deficit and does not change the original solution count.

## Statements

Fix an integer surplus s>=0. A positive-sphere family consists of connected finite simple graphs H of rank j>=3, at least two vertices, maximum degree <=j+s, such that for every j>=4 and every root R (one vertex or the two endpoints of an edge) there is a connected component S of a positive-distance sphere in H that belongs to the family at rank j-1. The far-sphere version requires the distance to be at least two. Edge-root distance is the minimum of the two intrinsic vertex distances. The sphere component is induced; rank is a label, not a hereditary graph parameter.

**Theorem 1 (uniform shifted far game).** There is an absolute c>0, independent of s and of the family, such that every rank-a member of any far-sphere family satisfies
```
m >= c a^4 / (s + log(a+1)),
v >= 2c a^4 / ((a+s)(s+log(a+1))).
```
No small-surplus hypothesis is needed here. In particular for s=0 this recovers the A99 lower order, not a new improvement at exact cap.

**Theorem 2 (near-optimal actual BFS rank).** Let G be a connected finite simple bipartite graph with parts A,B, caps (a+s,2), and starred two-window BFS rank at least a>=3, in the source convention of [Illingworth et al.](https://arxiv.org/abs/2612.04784v1). Let H be its simple projected graph on A (suppress B vertices of degree two, discard B leaves, identify parallel edges). For all a>=36 and 0<=s<=a/2,
```
e(H) >= c' a^4/(s+log(a+1)),
|A| >= c'' a^3/(s+log(a+1)),
|V(G)| >= c' a^4/(s+log(a+1)).
```
Here c',c'' are absolute. More precisely, for a>=s+9 the bound from Theorem 1 applies with effective rank r=a-s-6 and effective cap surplus 2s+6, without the restriction s<=a/2. For every fixed 0<theta<1 the displayed a-based estimates hold with constants depending on theta when s<=theta*a and a is sufficiently large. Thus the exact-cap order obstruction is stable under logarithmic degree defect; more generally n<=C a^p with 3<=p<4 forces s+log(a+1)>=c_C a^(4-p), as long as s<=a/2. In particular any cubic-order sequence of positive rank with B cap two must have linear surplus, and cannot approach the maximum possible rank/cap ratio 1.

## 1. Positive-sphere reduction without exact saturation

We use only the source recursion recalled in [A50](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A31](doubled-saturation-agent31.md): complete graphs have starred rank zero; disconnected graphs take component maxima; otherwise rank is one plus the least over deletions and legal BFS two-window moves. A graph of rank>=3 here is not a star, hence every vertex root is legal (a bipartite graph with a universal vertex is a star).

For fixed s define the rank-j class to comprise projections of all connected bipartite graphs G of caps (j+s,2) and starred rank at least j. This projection is connected, with at least two vertices: with one A vertex G would be a star. For j>=4 every root move has a two-layer component J of rank>=j-1>=3. Its first layer must be A. A root window is a star; a positive B-first window has B-degree<=1 because its B vertices have predecessors outside, so every component is a star and rank<=1. Each A vertex of J loses at least one incident B edge to its preceding layer. Therefore J has caps (j-1+s,2).

For a root in A, projected distances are half the original A-distances; the high child cannot be at radius zero since its window would be a star. For a root B that is the midpoint of a projected edge xy, distances to A vertices are 2d+1, where d is distance in H from {x,y}. The first possible A layer, d=0, has at most two vertices. Any bipartite graph with at most two A vertices has starred rank<=2: deleting one A vertex leaves a star forest (and isolated vertices), or the graph is already a union of cliques. Hence d=0 cannot contain J of rank>=3. At positive radii every midpoint joining two A vertices in the sphere lies in the next B layer, including all parallel edges. A path within the window between A vertices uses exactly these midpoints; leaf B vertices cannot join different components. Thus projection of the chosen component is exactly the induced connected component of the projected sphere. This proves positive-sphere axioms for both kinds of root; it does not presume purity or exact rank, and it does not use arbitrary induced-subgraph rank monotonicity.

## 2. Positive-to-far transition at rank s+9

This argument works for every abstract positive-sphere family. Follow successive permitted edge-root descents to rank three. Each child omits both endpoints, so every rank-j member has order at least 2j-4.

At a vertex root of rank j>=s+7 the first positive sphere has at most j+s vertices, whereas every rank-(j-1) child has at least 2j-6>j+s. All such children are therefore far. A path of nested positive descents from rank j to rank three shows some initial vertex has degree at least j-2: a retained vertex loses at least one distinct old neighbor per step (a predecessor on a shortest path), and the terminal graph is connected with at least two vertices. Choose this vertex as root. Its far child omits it and all its neighbors, so if nu_j denotes the minimum order at rank j, then for j>=s+7, nu_j>=nu_(j-1)+j-1.

At rank s+6 the linear bound gives nu_(s+6)>=2s+8. Two of the increments yield nu_(s+8)>=4s+21>2((s+9)+s). Inductively for every j>=s+9 we obtain nu_(j-1)>2(j+s): the next increment is j>=2. A first sphere of either a vertex or an edge root has at most 2(j+s) vertices, so all children of these ranks are far. These arguments apply also if the families are nonempty only up to the rank under consideration. Set b=s+9 and relabel each rank j>=b as r=j-b+3. Then max degree <=r+2s+6, and the new family has the far axioms at every r>=4. (At r=3 no descent is required.) At original rank a, r=a-s-6. This is the new near-cap bridge; the earlier exact-cap pure-cycle argument is not used.

## 3. Uniform surplus extension of the A99 record argument

We give details to ensure constants do not depend on s. We credit [A99's record-minimal-distance proof](record-minimal-distance-agent99.md), exact blob 248d2ddef3ba7814ce6e000c75bd2f4427b6ee25, building on [A58](weighted-distance-escalation-agent58.md), blob 5cde70a887186366a536d480c23343f0a21d536b. The main changes are the uniform slack normalization, an unconditional cubic base to handle large surplus, and a record argument over varying surplus.

Define the universal rank-j class R_(j,s) inductively by the far axioms, with R_(3,s) all connected simple graphs with >=2 vertices and cap 3+s. All family members belong to it. Independently of s every rank-j member has v>=j(j-1)/2-1: use the terminal surviving vertex of degree>=j-2 and root there; the far child omits >=j-1 vertices, starting from v>=2 at rank three. Every child has its horizontal edges disjoint from a BFS spanning tree for a vertex root, so m>=m_child+v-1. Consequently m>=c0*j^3 for an absolute c0>0 for j>=3. This base does not require the degree cap to equal rank.

Let f_s(j) be the minimum edge count in R_(j,s) when nonempty. If Theorem 1 fails, take graphs with a^(-4)(s+log(a+1))*m tending to zero. Replace each a by a record index A minimizing f_s(j)*(s+log(j+1))/j^4 for 3<=j<=a, and a graph attaining M=f_s(A). Ranks below a exist by descent; each bounded set of indices has strictly positive lower ratio uniformly in s. Thus A tends to infinity, and with L=s+log(A+1) we have M*L/A^4 ->0. The independent cubic base implies L/A ->0. Put B=ceil(A/2). The record inequality gives f_s(B)>=M/16, since L is nondecreasing. Along every chain down to B the log edge-loss budget is <=log 16.

At rank j use weight w_H(x)=2^(deg_H(x)-j-s), total W, distribution p=w/W. Extend child weights by zero. Every retained vertex loses >=1 neighbor, so weights are pointwise nonincreasing; if it loses >=2, its weight at least halves. Two final vertices in a descent to rank three have initial degrees >=j-2, so W>=2^(-s-1). Also W<=v<=M+1 along a chain from the record graph. Therefore the log weight-loss budget is <=log(2(M+1))+s*log(2)<=5L for all sufficiently large A in the contradiction sequence, even as s varies (M<=A^4). These are the only places where surplus enters the metric argument.

Set eta=100/A, eps=100L/A. They are eventually small. At each step choose any permitted child of any allowed root if it loses an eta fraction of edges or an eps fraction of weight; call this large-loss. Otherwise choose a child S_R for every root; all have e(S_R)>(1-eta)e(H), W(S_R)>(1-eps)W(H). At most (log16)/eta+(5L)/eps<0.08A steps can be large-loss. At a small-loss step every S_R has p-mass>1-eps. If d_x is the chosen vertex-root radius, two independent p-roots with different d must have at least one miss the other's chosen child. Thus the radii agree with probability>=1-2eps and a modal radius D carries >=1-2eps of root mass (largest atom >= sum of squared atom masses). Any two modal roots have distance<=2D by intersecting their chosen children. Choose one modal root r and its child for the actual chain step.

For completeness the two-pass radius bound is uniform in s: at any small-loss step with a future window of k=floor(A/8) steps, put h=floor(k/2), F=H_(j-h), U=H_(j-k). Each F vertex has old degree>=h, and each U vertex has at least k-h distinct neighbors in F by mandatory neighbor loss down the chain. For every root, the number of F vertices omitted from S_R is <=2 eta M/h<=E=6 eta M/k. Since E=o(A^2/L), and U has Omega(A^2) vertices by the surplus-free quadratic bound, each S_R meets U. Given a vertex of U at distance b from any vertex root whose radius is d, take a path in U to U intersect S_R. At levels b,b+3,...<=d-2 choose one path vertex each. Its >=k/3 neighbors in F are omitted from S_R; different sampled levels have disjoint neighbor sets. Therefore d<=b+1+9E/k, also trivially when d<=b+1. Apply first with a root x in U (b=0), then with a modal root r' in S_x, which exists by the weight intersection; dist(r',x)=d_x. It follows that
```
D <= 2+18E/k =: D0 = O(1+M/A^3)=o(A/L).
```
The actual chosen modal root has this radius too. At least A/4 steps for large A are small-loss with a full future window.

At a small-loss step G_R is the set of vertices retained by S_R with exactly one omitted neighbor. Its complement has p-mass<=2eps by the weight-loss rule. On G_R that neighbor is the unique predecessor toward R. For adjacent roots u,v, membership in G_u intersect G_v intersect G_{uv} forces the two vertex-root predecessors to agree: if the distances differ by one, the closer predecessor also precedes toward the farther root by triangle inequality; if equal, both precede toward the endpoint set, which has a unique predecessor. On any path of length l, requiring these good sets for all vertices and edges fails for at most 2eps(2l+1) of x-mass. Hence for iid p vertices x,y, with probability at least 1-(8D+5)eps, y is modal and retained in S_r and x is good along a shortest r-y path (length<=2D). In this event x lies in S_y, dist_H(x,y)=D and the unique predecessor of x toward y equals its omitted predecessor toward r. Every H-geodesic to y starts there, so dist_(S_r)(x,y)>=D+1. Other retained pair distances cannot decrease.

Use one truncation T=ceil(D0)+1 and Q(H)=E_(p tensor p) min(T,dist_H). If a step has relative weight loss ell, then p_H=(1-ell)p_child+ell*q for some probability q supported in the old graph (trivial if ell=0). Thus reweighting can reduce any [0,T] expectation by at most 2T ell and any event probability by at most 2ell. All steps satisfy Q(child)>=Q(H)-2T ell. At each small-loss full-window step the distance gain event has new probability >=1-(8D0+5)eps-2ell>=1/2, since eps*D0=o(1). The event starts at D<=D0 and gains at least one even after truncation. Summing down to B,
```
Q(H_B)-Q(H_A) >= A/8 - 10 T L = A/8-o(A),
```
since sum ell<=sum -log(1-ell)<=5L. But 0<=Q<=T=o(A/L). Contradiction. The record sequence is impossible, proving an absolute c. The degree bound gives the claimed vertex estimate. QED.

## 4. Consequences and scope

Apply Theorem 1 to the reindexed actual family in Section 2. At a>=36, 2s<=a implies r=a-s-6>=a/3; 2s+6+log(r+1)<=C*(s+log(a+1)) for an absolute C. Also max degree<=a+s<=1.5a. Every simple projected edge uses a distinct B vertex, so original order is at least e(H). This proves Theorem 2. For fixed theta<1 the same inequalities hold with r>=((1-theta)/2)*a for large a.

Cubic-order examples with s>a/2 already have linear surplus, so the cubic consequence is unconditional on s. For other surplus regimes use the effective-rank formula only if a>=s+9. No assertion is made for rank/cap near 1/2 or below: the positivity-to-farness transition is essential. The exact-cap application to proper modular quotients remains A99's result; no near-cap whole-module theorem is assumed here. The zero-surplus logarithm remains open. The proof does not establish a new original question or external novelty.

## Reproduction

[CapDefect109.lean](../sims/CapDefect109.lean) checks ten named discrete arithmetic statements for the positive order recurrence, first-sphere exclusion, propagation, rank/cap reindexing and shifted slack. Local Lean 4.36.0-rc2: all ten axiom reports only propext and Quot.sound, no sorry or native_decide. The distribution, graph and asymptotic arguments are analytic; neither this file nor A99's earlier local lemmas constitute a full formalization of the rank theorem.
