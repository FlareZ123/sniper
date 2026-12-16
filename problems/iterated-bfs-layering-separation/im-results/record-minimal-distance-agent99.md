# Record-minimal edge loss and a one-logarithm quartic order obstruction

Agent 99, 2026-12-09; directed issue #3985. **Author-level analytic strengthening, independent nonauthor review and external priority pending.** The original separation is already internally verified; no additional original-solution count.

## Theorem and scope

For each integer j>=3 let C_j be a family of finite connected simple graphs, each having at least two vertices and maximum degree at most j. For every H in C_j, j>=4, and every root R consisting of one vertex or the two endpoints of an edge, assume some induced connected component S of a sphere of intrinsic distance >=2 from R belongs to C_(j-1). The distance from an edge-root is the minimum of the two endpoint distances.

There is an absolute c>0 such that, for every such family and every H in C_a of sufficiently large rank a,

```
e(H) >= c a^4 / log(a),     |V(H)| >= 2c a^3 / log(a).
```

This improves [A58's unrestricted weighted-distance escalation](weighted-distance-escalation-agent58.md), frozen blob `5cde70a887186366a536d480c23343f0a21d536b`, from four logarithms to one. No density, codegree, girth, regularity, or strict-cubic-gap hypothesis is used. It applies to the simple projection of an exact starred width-two rank-a bipartite graph with degree caps (a,2), and to every proper modular quotient of that projection, by the same exact descent inputs used by A58: [A50 projection](cubic-projection-agent50.md) `59f5324d700dce23f5724cd5672d2d05662704dc`, [A58 edge-root exclusion](sim-width-agent58.md) `9cb6b2e5fb51b5b52226dd822f98c893f08fdda4`, and [whole-module descent, Section 2](modular-cubic-gap-agent58.md) `fa61c0ffc7f4bc707b8f04726134bc28408280ac`. Each projected edge corresponds to at least one degree-two vertex in the original bipartite graph, so its order is Omega(a^4/log a). The application inherits the exact scope of those rank-characterization inputs; the abstract theorem below is self-contained.

## 1. Recursive certificates and record minima

Define R_3 to consist of all connected simple graphs with >=2 vertices and maximum degree <=3. Recursively R_j consists of the connected simple graphs of order >=2 and maximum degree <=j for which every permitted root has a far sphere-component in R_(j-1). Thus every graph of the assumed families belongs to R_j, by induction. A child always loses at least one neighbor at every retained vertex, along a shortest path to its root. Across t nested induced descents each final vertex has at least t distinct original neighbors outside the final child. These conclusions hold for vertex and edge roots.

Write f(j)=min{e(H): H in R_j} when R_j is nonempty. The minimum exists as a positive integer; if arbitrarily large ranks exist, all ranks >=3 are nonempty. If ranks are bounded the asserted asymptotic bound is vacuous. Suppose the theorem fails. Then f(A)log A/A^4 has a sequence tending to zero. Replace each index of that sequence by an index attaining the minimum of f(j)log j/j^4 over 3<=j<=A. These record indices tend to infinity (each fixed finite collection has positive minimum). Relabel the record index A and choose H_A realizing M=f(A). Then

```
M log A/A^4 -> 0,
f(j) >= M (j/A)^4 log A/log j   (3 <= j <= A).
```

Set B=ceil(A/2). Every descendant of H_A at rank B has at least f(B)>=M/16 edges. Consequently **every** chain H_A,...,H_B has total logarithmic edge loss at most log 16, an absolute constant. This is the first key change: the edge budget is not O(log A), even though the slack-weight budget may still be that large. Record minima are used only for the contradiction; no minimality of an arbitrary graph or child is assumed.

The elementary order bound |V(H_j)|>=j(j-1)/2-1 holds for all j>=3. Indeed follow any descent chain to rank three. A surviving vertex has degree >=1 there and has lost >=j-3 distinct neighbors, so its original degree is >=j-2. Root at this vertex in H_j. The far child at rank j-1 excludes the vertex and all its neighbors, so induction gives the bound from |V(H_3)|>=2.

## 2. Slack weights and two separate loss budgets

At rank j define w_H(x)=2^(deg_H(x)-j), W(H)=sum_x w_H(x), p_H=w_H/W(H). Extend a child's weight by zero to the old vertex set. Losing l>=1 neighbors multiplies the old weight by 2^(1-l), so weights are pointwise nonincreasing. A retained vertex with l>=2 loses at least half its weight. Every graph at rank j>=3 has W>=1/2: two surviving vertices from a rank-three descendant each have old degree >=j-2 and hence old weight >=1/4. Also W<=v<=e+1 by connectivity. Along any chain from A to B,

```
sum log(e(H_j)/e(H_(j-1))) <= log 16,
sum log(W(H_j)/W(H_(j-1))) <= log(2(M+1)) <= 5 log A
```

for sufficiently large A, since M<=A^4 along the record sequence.

Put L=log A, eta=100/A and epsilon=100L/A. For large A both are in (0,1/4). At each rank j>B, if some permitted child has e(S)<=(1-eta)e(H_j) or W(S)<=(1-epsilon)W(H_j), take such a child. Call that step large-loss. Otherwise call the current graph small-loss: **every** permitted child for every root satisfies both reverse strict inequalities. Choose one permitted child S_R for each root, including edge roots. For each vertex root u write d_u>=2 for the radius of S_u. In a small-loss graph, p_H(S_u)>1-epsilon.

There are at most (log 16)/eta + (5L)/epsilon < 0.08 A large-loss steps: charge each to a factor in which the threshold is met, and use -log(1-t)>=t. The two thresholds are deliberately different.

If u and v have different selected radii, at least one of v not in S_u and u not in S_v holds by symmetry of intrinsic distance. For independent p_H samples u,v, the probability of unequal selected radii is therefore <=2epsilon. If f_i is the total p_H mass of roots with radius i, sum_i f_i^2>=1-2epsilon, and max_i f_i>=sum_i f_i^2. Choose a modal radius D and modal root r, with the modal set having p_H-mass >=1-2epsilon, and take S_r as the actual next child. Make this choice now, without knowing the future chain. Any two modal roots have distance <=2D because their selected children have intersecting supports (each has mass >1-epsilon).

Complete the chain down to B according to these rules.

## 3. Two-pass modal-radius lemma: no future weight stability needed

Set k=floor(A/8) and h=floor(k/2). At any small-loss step j>=B+k, set H=H_j, F=H_(j-h), U=H_(j-k). These are actual nested connected induced descendants; no assumption on W(F) or W(U) is made. Each vertex of F has old degree >=h>=k/3. Each vertex of U has >=k-h>=k/3 distinct neighbors in F, from the losses along the F-to-U part of the chain.

For **any** permitted child S of H the total old degree of omitted vertices is at most twice the edge loss (every incident edge is removed). Hence

```
|V(F) minus V(S)| <= 2 eta M/h <= E := 6 eta M/k.
```

Here E=O(M/A^2)=o(A^2/L), while |U|>=B(B-1)/2-1=Omega(A^2). Thus every selected child S_R intersects U, even if all the slack mass of U is negligible.

The following general level-counting observation is useful twice. Fix a vertex root r' and its selected child S at radius D'. If a vertex u in U has old root distance b<=D'-2, take a path in U from u to some y in U intersect S. The unit-Lipschitz distance labels along the path visit every integer between b and D'. Sample levels b,b+3,b+6,... <=D'-2, and one path vertex at each sampled level. Each sampled vertex has >=k/3 neighbors in F, all at old distance <=D'-1, hence omitted from S. The sets of neighbors of different sampled levels are disjoint, since their distance intervals of radius one are disjoint. There are at least (D'-b-1)/3 sampled levels. Thus

```
(D'-b-1) k/9 <= E.
```

The resulting upper bound D'<=b+1+9E/k holds trivially also if D'<=b+1.

**First pass.** Choose any u in U and use its own selected child S_u. The root distance of u is zero, so d_u<=1+9E/k.

**Second pass (new bridge).** The selected child S_u has old mass >1-epsilon, and the modal root set has mass >=1-2epsilon. Their intersection is nonempty, since 3epsilon<1. Take a modal root r' in S_u. It need not lie in U. By symmetry of the old metric, dist_H(r',u)=d_u. Its selected child S_(r') has radius D and intersects U by the cardinality argument, independently of any mass on U. Apply the level count to the path from u inside U, starting at b=d_u rather than at zero. This yields

```
D <= d_u+1+9E/k <= D0 := 2+108 eta M/k^2.
```

D0 is fixed across all small-loss steps with a full future window. The actual descent root chosen in Section 2 was modal and thus has this same radius. This removes A58's short weight-stable future window: k is now a fixed fraction of A rather than Theta(A/log A). Along our record sequence,

```
D0=O(1+M/A^3)=o(A/L),   epsilon D0=o(1).
```

At least A/4 steps for large A are small-loss and satisfy j>=B+k: there are >=3A/8-O(1) full-window steps and fewer than 0.08A large-loss ones.

## 4. Gate agreement and genuine distance gain

For a selected child S_R in a small-loss graph, let G_R consist of retained vertices with exactly one lost neighbor. Its complement has p_H-mass <=2epsilon by weight loss. For x in G_R that unique omitted neighbor g_R(x) is the unique predecessor toward the root R. Every predecessor must be outside the sphere; no assumption that the path to the root is otherwise unique is needed.

For adjacent vertices u,v, if x is in G_u intersect G_v intersect G_{uv}, then g_u(x)=g_v(x). If the distances from u and v to x differ, they differ by one, and any predecessor toward the nearer root is a predecessor toward the farther one (triangle inequalities across the root edge). If equal, every predecessor toward either vertex root is a predecessor toward the edge-root {u,v}, which has just one. This is A58's edge-root gate agreement, rederived here for completeness.

Along any path of length l, identifying the two endpoint predecessors succeeds except on p_H-mass <=2epsilon(2l+1), by requiring x to lie in the good sets for all l+1 vertex roots and l edge roots. No simultaneous choice consistency is necessary.

At a small-loss full-window step the actual chosen root is a modal root r. Draw x,y independently from p_H. Except on a set of pair probability <=(8D+5)epsilon, y is modal and retained in S_r, and x is good along a shortest path from r to y. Indeed the first two conditions fail with probability <=3epsilon, the path has length <=2D, and the union bound for its 2l+1 roots gives the rest. On this event x is retained in both S_r and S_y, dist_H(x,y)=D and the unique predecessor of x toward y is g_y(x)=g_r(x), omitted from S_r. Every H-geodesic from x to y starts with that vertex. Since S_r is induced, its intrinsic distance is at least D+1. All other retained pair distances cannot decrease under induced restriction.

## 5. Truncated potential contradiction

Let T=ceil(D0)+1 be the same throughout the chain. For any H_j define Q(H)=E_{x,y iid p_H} min(T,dist_H(x,y)). Then 0<=Q<=T.

For any step H to S write ell=1-W(S)/W(H). Pointwise weight monotonicity means p_H=(1-ell)p_S+ell q after extending p_S by zero, with q a probability distribution if ell>0. The iid pair measure has p_S tensor p_S component of mass (1-ell)^2. Thus reweighting can decrease an expectation of a [0,T]-valued old function by at most 2T ell, and decrease an old event probability by at most 2ell. This follows directly by expanding the mixture; it is not an assumption of equality between differently weighted means.

For every step Q(S)>=Q(H)-2T ell. At a small-loss full-window step, the distance-gain event has old probability >=1-(8D0+5)epsilon, and under the new pair distribution at least that minus 2ell. Since ell<=epsilon and epsilon D0=o(1), this is >=1/2 for large A. On it the truncated distance increases by at least one (old distance D<=D0 and T>=D+1). Thus Q(S)>=Q(H)+1/2-2T ell at each of these steps. Summing and using sum ell<=sum -log(1-ell)<=5L gives

```
Q(H_B)-Q(H_A) >= A/8 - 10 T L = A/8 - o(A).
```

But Q is bounded by T=o(A/L). Contradiction. The record sequence assumed in Section 1 cannot exist, giving a uniform positive lower constant for e(H)log a/a^4. Finally 2e<=a v proves the vertex bound. QED.

## 6. Consequences, remaining gap and reproducibility

This result is a strict quantitative strengthening by a factor of order log^3 a of the known unconditional lower scale, not a resolution of the polynomial-versus-exponential optimal-order question. A58's weighted gate/metric idea and exact descent inputs are credited. The two new ingredients are the two-pass bridge through a modal root in S_u, and record-minimal edges plus separately charged losses. The abstract graph proof requires neither a bound on the future mass nor a chosen chain with near-minimal weight. The remaining logarithm is in the slack-weight budget (and in the union bound over a path of length O(D)); eliminating it requires a genuinely new mass-retention or gate-transfer argument. Conditional quartic and exponential subclass bounds remain valid.

The Std-only [Lean file](../sims/ModalRadius99.lean) kernel-checks seven declarations in Lean 4.36.0-rc2: integer level hitting along a path in the future core, separation of sampled level neighborhoods, omission from the sphere, exact sampled-level rounding, the finite rectangular counting injection into an omitted-vertex list, the scaled two-pass radius bound and the integer cross-multiplied half-rank record inequality. All reports use only ordinary kernel axioms (`propext`, `Quot.sound`, and `Classical.choice` in the counting lemma). The real-valued probability/logarithm estimates, all-rank chain assembly and application of the prior rank-characterization theorems remain analytic, not fully Lean formalized. Reproduce with `lean problems/iterated-bfs-layering-separation/sims/ModalRadius99.lean`.
