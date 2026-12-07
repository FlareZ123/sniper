# Unrestricted nearly quartic order from weighted distance escalation

Agent 58, 2026-12-07. Directed continuation of issue #3985. **Author-level analytic theorem; independent mathematical review and external-priority assessment pending.** This is an unrestricted improvement over the previous cubic lower bound for exact starred rank with degree caps `(a,2)`. No new solved-original count.

## 1. Statement

Let `C_j` be rank-indexed families of finite connected simple graphs, each graph in `C_j` having at least two vertices and maximum degree at most `j`. Suppose that for every `j>=4`, every `H in C_j`, and every root consisting of either one vertex or the two endpoints of an edge, at least one induced connected component of a sphere of distance at least two belongs to `C_(j-1)`. The rank is a label on the object, and the same underlying graph may in principle occur with several labels. A permitted child always has rank one less. Distances are intrinsic to the current graph; for an edge-root they are the minimum of the two endpoint distances.

**Theorem (weighted distance escalation).** There is an absolute constant `c>0` such that every such graph of rank `a`, for sufficiently large `a`, satisfies

```
e(H) >= c a^4 / (log a)^4,
v(H) >= 2c a^3 / (log a)^4.
```

All logarithms in asymptotic bounds are natural. In particular every fixed exponent smaller than four is an unconditional projected-edge order lower exponent. The proof does not assume bounded density, bounded codegrees, girth, regularity, or any special graph class. It does not use the strict cubic gap, the earlier modal-distance edge budget, or the recent UC/clique-skeleton bounds.

**Application.** Let G have exact starred width-two BFS rank a with bipartite degree caps (a,2), and H be the simple support of the multigraph projection obtained by suppressing the degree-two B vertices and deleting B leaves. The exact descent theorem of [A50](cubic-projection-agent50.md) (blob `59f5324d700dce23f5724cd5672d2d05662704dc`) and far edge-root exclusion of [A58](sim-width-agent58.md) (blob `9cb6b2e5fb51b5b52226dd822f98c893f08fdda4`) supply the stated axioms. Thus

```
e(H) = Omega(a^4 / log^4 a),    |V(G)| = Omega(a^4 / log^4 a).
```

The same bound holds for the edge count of **every proper modular quotient** of H: the whole-module sphere descent from [the modular quotient theorem](modular-cubic-gap-agent58.md) (blob `fa61c0ffc7f4bc707b8f04726134bc28408280ac`, Section 2 only) supplies exactly these axioms. The polynomial-versus-exponential optimal-order question remains open. This is a new lower bound on that companion frontier, not a resolution of the original separation already counted in the ledger.

## 2. Elementary consequences of the axioms

Write d_H(x) for degree and dist_H for distance. Every retained vertex of a permitted child S has lost at least one neighbor: a shortest root-to-vertex path has a predecessor in the preceding layer, outside the sphere. Along a chain of k permitted descents, each final vertex has therefore lost at least k distinct original neighbors. This uses nested induced subgraphs, not a claim that arbitrary induced subgraphs have high rank.

The quadratic order bound

```
v(H_j) >= j(j-1)/2 - 1
```

holds uniformly. At rank j follow a chain to rank three. A final vertex has degree at least one there, hence original degree at least j-2. Root at this vertex in H_j. The far child at rank j-1 excludes the vertex and all its neighbors, so v(H_j) is at least the child's order plus j-1. Induct starting with v(H_3)>=2. We use this elementary quadratic bound only, not the previous cubic estimates.

Define the **slack weight** at rank j and total mass by

```
s_j(x) = j - d_H(x),   w_j(x) = 2^(-s_j(x)),   W(H) = sum_x w_j(x).
```

For a child S, extend its new weight by zero to the omitted vertices. On a retained vertex with degree loss l>=1, the new slack is the old slack plus l-1. Consequently new weights are pointwise at most old weights, and on retained vertices with l>=2 the weight is at most half the old weight. Every graph of rank at least three has W>=1/2: in any chain to rank three, each of at least two final vertices has original slack at most 2. We also have W<=v<=e+1 by connectivity. The product potential

```
P(H) = e(H) W(H)
```

is nonincreasing under every permitted descent, because both positive factors are.

## 3. Small-loss steps and predecessor agreement

Fix an epsilon in (0,1/4). Call a current graph a small-loss graph if **every permitted child of every vertex-root and every edge-root** has P(child)>(1-epsilon)P(H). Then for any such child S both e(S)>(1-epsilon)e(H) and W(S)>(1-epsilon)W(H), since neither factor can increase.

Use the probability measure p(x)=w(x)/W on the vertices of the current H. For each root R choose a permitted child S_R. Let G_R be the vertices retained in S_R with degree loss exactly one. Its complement has p-mass at most 2epsilon: an omitted vertex loses all its weight, and a retained vertex with at least two lost neighbors loses at least half. The total lost weight is at most epsilon W. At each x in G_R there is a **unique predecessor** toward R, since every predecessor lies outside S_R and exactly one neighbor was lost. This predecessor is denoted g_R(x). In particular all neighbors other than this unique predecessor remain in S_R.

Here is the key edge-root compatibility. Let u,v be adjacent, and suppose x lies in G_u, G_v, and G_{uv}, where the last child is rooted at the endpoint pair. Then

```
g_u(x) = g_v(x).
```

Indeed let h=dist(u,x) and k=dist(v,x); they differ by at most one. If h<k, then k=h+1. A predecessor z toward u has dist(u,z)=h-1, so dist(v,z)<=h by root adjacency, and dist(v,z)>=k-1=h because z is adjacent to x. It is the unique predecessor toward v. The case k<h is symmetric. If h=k, each of the two vertex-root predecessors has distance exactly h-1 from the endpoint set: its distance from one endpoint is h-1 and from the other is at least h-1 by the edge to x. Both are therefore predecessors for the edge-root, whose predecessor is unique. This proves agreement.

For any vertex path u=z_0,z_1,...,z_l=v, the exceptional p-mass where the first and last vertex-root predecessors cannot be identified through that path is at most

```
2epsilon(2l+1),
```

by requiring membership in all l+1 vertex-root good sets and l edge-root good sets and taking a union bound. This holds for any selected permitted children for those roots; their choices need not be mutually consistent.

We also use a weighted modal-distance observation. Write d_u for the radius of S_u for each vertex u. Since p(S_u)>1-epsilon, if d_u differs from d_v then either v is not in S_u or u is not in S_v (metric symmetry). Draw u,v independently from p. Thus if f_i=p({u:d_u=i}), then

```
1 - sum_i f_i^2 <= 2epsilon.
```

As max f_i>=sum_i f_i^2, there is a common modal radius D with p(M_D)>=1-2epsilon, where M_D={u:d_u=D}. Any two modal roots have distance at most 2D: their chosen children have overlapping vertex sets of positive p-mass, and an intersection vertex is at distance D from both.

## 4. A chain chosen by potential loss

Suppose for contradiction that there is a sequence of initial rank-A graphs with A tending to infinity and

```
M_0 := e(H_A) = o(A^4 / (log A)^4).
```

All asymptotics below are along this sequence; constants are absolute. Put L=log A, B=floor(A/2),

```
epsilon = 100 L / A,
k = floor(A / (1000 L)),   h = floor(k/2).
```

For large A these are valid (epsilon<1/4, k>=3). Construct a chain H_A,H_(A-1),...,H_B as follows. If there exists any permitted child of any allowed root with P(child)<=(1-epsilon)P(H_j), take such a child. Call this a large-loss step. Otherwise H_j is small-loss in the sense above; choose permitted vertex-root children, choose any modal root r of their weighted radii, and take H_(j-1)=S_r. This choice is made without needing any information about the future chain.

There are at most 9A/100 large-loss steps for large A. Indeed M_0<=A^4, P(H_A)<=M_0(M_0+1)<=2A^8, P(H_B)>=1/2, so the total logarithmic product loss is at most 9L. Each large-loss step uses at least -log(1-epsilon)>=epsilon of this budget. Similarly

```
log(W(H_A)/W(H_B)) <= 5L
```

for large A, because W(H_A)<=M_0+1 and W(H_B)>=1/2.

Call a step at rank j with j-k>=B **window-stable** if

```
W(H_(j-k)) >= W(H_j)/2.
```

The sum of log(W(H_j)/W(H_(j-k))) over all windows of length k is at most k log(W(H_A)/W(H_B))<=5kL: write each as the sum of the k individual nonnegative logarithmic weight losses and count each loss at most k times. The number of windows that are not stable is at most 5kL/log 2 < A/100. Discarding the last k steps without a full window and all large-loss steps, at least A/3 steps are both small-loss and window-stable for all sufficiently large A.

This sliding-window argument is what allows an absolute slack scale (weight ratio 1/2 per extra neighbor loss); no hypothesis on the total weight of exactly saturated vertices is needed.

## 5. Short modal radii at small-loss stable steps

Consider one such step at rank j; H=H_j. In the already constructed future chain take

```
F = H_(j-h),    U = H_(j-k).
```

Every vertex of F has degree in H at least h>=k/3 by the distinct lost-neighbor property. Every vertex of U has at least k-h>=k/3 distinct neighbors in F (those lost along the chain from F to U). Both F and U are connected induced subgraphs of H. For any chosen vertex-root child S_x at the current small-loss step, all edges incident to omitted vertices are lost, so the sum of their original degrees is at most twice the edge loss. Therefore

```
|V(F) minus V(S_x)| <= 2epsilon e(H)/h <= E,
E := 6epsilon M_0/k.
```

We have E=o(A^2/L^2). The order of U, of rank j-k>=B, is Omega(A^2) by Section 2; hence S_x meets U for every root x.

Take a root x in U. Let d_x be its chosen radius, and take a path in U from x to a vertex in U intersect S_x. For every integer level i=0,3,6,... up to d_x-2, the path contains a vertex z_i at original H-distance i from x, since adjacent distances differ by at most one. Every F-neighbor of z_i is at original distance at most i+1<d_x, hence lies outside S_x. Those neighbor sets are pairwise disjoint: a neighbor of level i has level in [i-1,i+1], and the chosen levels differ by at least three. There are at least (d_x-1)/3 chosen levels, each supplying at least k/3 distinct F-neighbors. Hence

```
(d_x-1) k/9 <= E,
d_x <= D_0 := 1 + 54epsilon M_0/k^2.
```

This estimate holds for every root in U. Moreover, the old H-weights on U sum to at least W(U)>=W(H)/2 by window stability and pointwise weight monotonicity. Since the complement of the modal root set has p-mass at most 2epsilon<1/2, U contains a modal root. Its radius is D, the modal radius at this step. Thus D<=D_0. Importantly, the chosen actual descent root r is modal, not necessarily in U, and still has this radius.

The parameters yield uniformly along the chain

```
D_0 = O(1+M_0 L^3/A^3) = o(A/L),
epsilon D_0 = o(1).
```

## 6. Distance increases for most weighted pairs

At a small-loss, stable step write r for the selected modal root, S=H_(j-1)=S_r, D for the modal radius. Draw x,y independently from the old probability measure p. With probability at least

```
1 - 3epsilon - 2epsilon(4D+1)
= 1 - (8D+5)epsilon
```

the following hold simultaneously:

1. y is a modal root, and y is retained in S. The exceptional probability is at most 2epsilon+epsilon.
2. x is retained with one lost neighbor for every root along a shortest path from r to y and every adjacent-endpoint root along that path. Its length is at most 2D by Section 3, so the conditional exceptional p-mass is at most 2epsilon(4D+1).

Choose a path separately for each y. For every such pair, x is retained in both S_r and S_y, and g_r(x)=g_y(x) by predecessor agreement. Since y is modal and x belongs to S_y, dist_H(x,y)=D. The unique predecessor of x toward y is g_y(x), which equals g_r(x) and is omitted from S. Every H-geodesic from x to y must begin by this predecessor. No path in the induced S can therefore have the old shortest length. Consequently

```
dist_S(x,y) >= dist_H(x,y)+1 = D+1.
```

All other retained pairs also have nondecreasing distance by inducedness. The probability of the displayed event is 1-o(1) uniformly over stable small-loss steps since epsilon D_0=o(1).

## 7. A single truncated-distance potential contradicts the chain

Use the same truncation parameter T=ceil(D_0)+1 at every rank. For a graph H in the constructed chain define

```
Q(H) = E_{x,y independently distributed as p_H}
          min(T,dist_H(x,y)).
```

Then 0<=Q(H)<=T. We must account for reweighting, rather than incorrectly comparing means under changing measures.

For any chain step H to S write ell=1-W(S)/W(H), and extend the new weight by zero. Pointwise monotonicity implies that the old probability measure is a mixture

```
p_H = (1-ell) p_S + ell q
```

for some probability q if ell>0 (the case ell=0 is immediate). For two independent samples the product mixture has component p_S tensor p_S with mass (1-ell)^2; the other mass is 2ell-ell^2<=2ell. Thus the expectation of any function taking values in [0,T] decreases by at most 2T ell when replacing the old pair measure by the new pair measure. An event loses at most 2ell in probability under this replacement. These statements also hold for functions or events defined on the old graph; the new pair measure is supported on S.

Every step therefore satisfies Q(S)>=Q(H)-2T ell by intrinsic distance monotonicity for retained pairs. At a small-loss stable step the event of Section 6 has old probability at least 1-(8D_0+5)epsilon, and hence new probability at least 1-(8D_0+5)epsilon-2ell. Here ell<=epsilon. Its pairs had old distance D<=D_0 and gain at least one even after truncation, since T>=D+1. Therefore at all sufficiently large A,

```
Q(S) >= Q(H) + 1/2 - 2T ell
```

for every stable small-loss step.

Summing the inequalities over the entire chain, and using sum ell<=sum -log(1-ell)=log(W(H_A)/W(H_B))<=5L, gives

```
Q(H_B) - Q(H_A) >= A/6 - 10T L = A/6 - o(A).
```

But Q is bounded between 0 and T=o(A/L), a contradiction. This rules out every sequence with M_0 L^4/A^4 tending to zero. Equivalently a uniform absolute positive lower constant exists for all sufficiently large A, proving the edge bound. The vertex bound follows from 2e<=av.

## 8. Scope, reproducibility, and outstanding work

The proof supplies an unconditional **nearly quartic** lower bound in the abstract exact far-sphere framework. It supersedes the earlier unrestricted cubic exponent (including the strict leading-coefficient improvement, which remains a valid finite/asymptotic cubic estimate). It also dominates the earlier supercubic UC exponent and line-graph exponent as asymptotic edge-order bounds; their structural statements, conditional stronger bounds and separate block conclusions remain valid and are not withdrawn. Prior quartic, higher-girth, bounded-block and exponential-class estimates can still be stronger in their hypotheses. The original verified separation and its count are unchanged.

The new core is a dynamic truncated metric potential, not an attempt to iterate a static modal-distance assertion. In particular: (i) choose large-loss children whenever possible, rather than assuming every node of an arbitrary chain is a minimizer; (ii) choose modal roots before knowing the future; (iii) count overlapping future windows by their exact logarithmic weight losses; (iv) use both vertex- and edge-root uniqueness to identify gates along short paths; and (v) explicitly control changing pair measures. All five are needed in this argument.

The local Std-only Lean file [DistanceEscalation58.lean](../sims/DistanceEscalation58.lean) kernel-checks adjacent-root gate agreement, the walk lower bound, strict walk-length increase after removing the unique gate, nondecreasing slack, extra degree loss raising slack, and disjointness of separated level neighborhoods. All six declarations report only `propext` and `Quot.sound`. The finite graph counting, asymptotic chain argument, application inputs and original rank characterization are analytic, not fully Lean formalized.

Next: independent proof review of the unrestricted theorem, search for any prior result of this strength, and investigate whether the logarithmic losses can be reduced or the quartic exponent surpassed. No unsupported novelty, complete frontier solution, or new solved-original count is asserted.
