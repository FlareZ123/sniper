# Diameter three: undominated vertices and private root covers

Agent 50, 9 December 2026. Author-level analytic partial theorem toward the Sun--Ikica--Skrekovski--Vukasinovic diameter-three Wiener conjecture. No new complete original-problem count; independent review and external priority remain pending.

## Statement

Let G be a finite connected simple graph of diameter three on n vertices. Let T be the set of vertices incident to a pendant vertex (a vertex of degree one), let c=|T|, and suppose c>0. Let R=V(G) minus the closed neighborhood of T and r=|R|. Then:

**Theorem.** If r<=c, a balanced clique-rooted graph of order n has Wiener index at least W(G). In fact a comparator with c roots suffices when 2<=c and n<=2c(c+1); one with c+1 roots suffices when n>=2c(c+1). For r=0 the clique T directly dominates G. Consequently any strict counterexample to the diameter-three conjecture with at least one pendant vertex has at least c+1 vertices outside N[T]. There is no restriction on the number, degrees, adjacency patterns or clique structure of the other nonpendant vertices.

The exact diameter-three source question is the 2019 paper [DOI 10.1016/j.amc.2019.03.025](https://doi.org/10.1016/j.amc.2019.03.025), reproduced in *Selected topics on Wiener index* (2024), Conjecture 5.3. See [the existing dossier](../README.md) and [the exact finite and dominating-clique theorem](exact-threshold-agent50.md) for the source's floor/ceil optimization and finite frontier. This theorem does not assert unrestricted extremality or uniqueness. It also advances the d=3 slice of the eventual structural conjecture of [Cambie--Jooken--Nadjafi-Arani, arXiv:2611.41641](https://arxiv.org/abs/2611.41641), without using its one-block reduction. Agent 8's odd tall-clique replacement handles dominating T or a core of diameter at most two; here the core can have diameter three, and T need not dominate.

## 1. Deficit and balanced costs

Write Delta(G)=3 binom(n,2)-W(G). For pairs of vertices its summands are 2,1,0 at distances 1,2,3. Write B_c(m) for the minimum of sum_i binom(s_i,2) over c nonnegative integer sizes summing to m. The sizes of a minimizer differ by at most one, by the transfer of one vertex from a larger size to a smaller one. In particular

    B_c(m+1)-B_c(m)=floor(m/c).

For m>=2c, the balanced sizes are at least two and are realizable by a clique on c roots with s_i-1 pendant leaves attached to root i. For c>=2 this graph has diameter three. Its deficit is

    D_c(m)=c(m-1)+B_c(m).

The same formula for c=1 gives the star (diameter two). The exact comparator optimization in the earlier manuscript shows that the minimum over feasible c is achieved by one of the source's floor/ceil choices. We only need exhibit a feasible comparator, not prove the optimization again.

## 2. Ordered assignments and virtual vertices

Two distinct roots t,t' in T must be adjacent: a leaf at each would otherwise have distance at least four. Since n>=4, T and the leaf set are disjoint. Moreover, every root t has distance at most two from every vertex, by using a leaf attached to t and the diameter bound.

Let B consist of the nonleaf vertices outside T with a neighbor in T. The remaining vertices are exactly R. No R vertex is a leaf or adjacent to a leaf, and every x in R has distance exactly two to every root. Consequently its B-neighbors cover T by their T-neighborhoods.

If r=0, retain the clique T and one edge from each remaining vertex to T. This spanning subgraph has diameter at most three, so its distances do not decrease, and the original diameter three forces c>=2. Balancing its groups finishes. Hence suppose r>0.

For x in R define k(x) as the minimum number of its B-neighbors whose T-neighborhoods cover T. Choose x0 minimizing k(x), put k=k(x0), and choose such a cover F of size k. We have 1<=k<=c. Every b in F has a private root t_b adjacent to b and to no other member of F: otherwise b could be removed from the minimum cover. These k private roots are distinct.

Order T so that the k private roots come first. Assign every B vertex to its first adjacent root in this order; assign each original leaf to its unique root. Thus each b in F is assigned to its own private root t_b. Let S_i be the resulting groups including root t_i, with s_i=|S_i|>=2 and sum s_i=n-r. On V(G) minus R, form H with the original root clique and just the assigned root edges, so H is a clique-rooted graph. It is a subgraph on these vertices. In G, even if paths through R are shorter, the deficit on pairs outside R is at least

    c(n-r-1)+sum_i binom(s_i,2).

For each of the l=c-k roots t_i outside the private set, choose b_i in F adjacent to t_i. It lies in an earlier, different group. For every v in S_i, the pair {b_i,v} has deficit in G at least one larger than in H: if v=t_i it is adjacent rather than at distance two; otherwise it is at distance at most two via t_i rather than three. These pairs are distinct over i, since every source b_i is in a private group and every target is in a nonprivate group. Therefore there is an additional surplus of at least sum_{i nonprivate} s_i. This is precisely the cost of adding one virtual vertex to each such group in the balanced-square objective:

    sum_i binom(s_i,2)+sum_{i nonprivate} s_i
      =sum_{i private} binom(s_i,2)+sum_{i nonprivate} binom(s_i+1,2)
      >= B_c(n-r+l).

The r vertices in R each contribute exactly c to their pairs with T (all at distance two). These pairs are disjoint from all previously counted pairs. We thus have the fundamental lower bound

    Delta(G) >= c(n-1)+B_c(n-r+l)+2rk+E,

where the 2rk counts R--B edges, since every x in R needs at least k such neighbors. The nonnegative E may include any unused surplus on pairs outside R, unused R--B edge surplus, and the entire deficit on R--R pairs. None of these terms count R--leaf pairs or nonadjacent R--B pairs.

If l>=r, B_c(n-r+l)>=B_c(n), so D_c(n) already suffices. For n>=2c(c+1), the crossover comparison in Section 4 with a=0 also gives D_{c+1}(n)<=D_c(n). The same comparison applies when r=0. Here c>=2, since r>0 and l<=c-1. The conclusion in fact holds with no assumption r<=c whenever some R vertex has a root cover of size at most c-r.

## 3. Recover the remaining a=r-l virtual vertices

Suppose l<r<=c and put a=r-l. Then 1<=a<=k. We prove that the unused surplus E is at least a.

Every two distinct b,b' in F have distance at most two via x0; they belong to distinct private groups, so H gives them distance three. All binom(k,2) such pairs are unused surplus: neither endpoint is in a nonprivate group, and the root and R--B counts do not touch them. Hence E>=binom(k,2). For k>=3 this is at least k>=a.

For k=1, a=1. Each x in R has degree at least two, with all neighbors in B union R. Since every x has at least one B neighbor, if all have exactly one B neighbor there must be an R--R edge. Otherwise the R--B edge count strictly exceeds r. In either event there is at least two units of unused deficit beyond 2rk, so E>=1.

For k=2, the F pair gives one unit. If a=1 we are done. If a=2, then r=c>=2. If any R--R pair is at distance at most two, or if the R--B edge count exceeds 2r, the additional surplus is at least one. Otherwise every R vertex has exactly two B-neighbors and all R vertices are pairwise at distance three. Pick x1 != x0 in R. Its two B-neighbors F1 are disjoint from F (a shared neighbor would give distance two), and cover T. If one b in F1 has at least two T-neighbors, its edge to a root other than its assigned root has one extra deficit unit (H distance two). This is unused because the earlier nonprivate-group surplus had sources in F. If both members of F1 have just one T-neighbor, covering all T implies c=2 and those neighbors are distinct. Their pair has H distance three and G distance at most two through x1, and is unused because F1 is disjoint from F. Thus E>=2 in every case.

Finally rk>=ca: writing c=k+l and r=a+l yields rk-ca=l(k-a)>=0. We have established the stronger numerical estimate

    Delta(G) >= c(n-1)+B_c(n-a)+(2c+1)a,    1<=a<=c.             (1)

## 4. Compare for all n, including when c is far from optimal

Put n0=2c(c+1). If n<=n0, every increment of B_c from n-a to n is floor(j/c)<=2c+1. Therefore (1) is at least D_c(n). For c>=2 this is feasible, since the original roots each have a leaf and n>=2c.

For n>=n0, write F(n)=c(n-1)+B_c(n-a)+(2c+1)a, keeping c,a fixed. At n0, F(n0)>=D_c(n0), and both c and c+1 divide n0. The balanced formula at multiples gives exactly

    D_c(n0)-D_{c+1}(n0)
      = -(n0-1)+n0^2/(2c(c+1))=1.

Moreover the difference F(n)-D_{c+1}(n) is nondecreasing for n>=n0. Indeed its increment is

    floor((n-a)/c)-floor(n/(c+1))-1 >= 0,

because a<=c and n/c-n/(c+1)>=2. Equivalently, writing q=floor(n/(c+1))>=2c, we have n-a>=(c+1)q-c>=c(q+1). Thus F(n)>=D_{c+1}(n) for all n>=n0; the latter comparator has at least two leaves-containing groups. If c=1, n>=4=n0, so this second comparison supplies a legitimate two-root graph and we never rely on a diameter-two star. This completes the theorem.

## 5. Further weighted surplus inequality (no restriction on r)

The same ordered assignment can be chosen using any root order, not necessarily private roots first. Set s_i as before, and for each b in B let f(b) be its assigned root and T_b its T-neighborhood. Every pair from b to a group i in T_b other than f(b) gives one surplus unit relative to H. All these pairs are distinct, even if the target is another B vertex: the source belongs to a strictly earlier group than the target. Thus the outside-R surplus is at least sum_b sum_{i in T_b minus {f(b)}} s_i.

Choose real weights 0<w_i<=s_i, put M=sum_i w_i and A_b=sum_{i in T_b} w_i. For each x in R and each i choose one witness b adjacent to x and t_i. Let z_{bi} count x choosing b for i, S_b=sum_i w_i z_{bi}, X_b=S_b/M. Then sum_b X_b=r. Each b--x edge can be selected for total weight at most A_b, so e(R,B)>=sum_b S_b/A_b. For each fixed i, the witness groups partition R into sets whose internal pairs have distance at most two, so the R--R deficit is at least

    (1/M) sum_{b,i} w_i binom(z_{bi},2)
      >= sum_b S_b^2/(2 M A_b) - r/2,

by weighted Cauchy--Schwarz (include zero witness counts for all i in T_b). Combining these *disjoint* pair classes gives

    Delta(G) >= c(n-1)+sum_i binom(s_i,2)
      + sum_b [A_b-w_{f(b)} + (2M/A_b-1/2) X_b + M X_b^2/(2 A_b)].     (2)

This applies for arbitrary r, c>0, and all such weights. In particular if max_i w_i<=sqrt(2M), the final sum is at least r(sqrt(2M)-1/2). To see this, AM--GM gives a coefficient of X_b of at least

    2M/A_b - 1/2 + sqrt(2M(1-w_{f(b)}/A_b)).

For z=w_{f(b)}/A_b in [0,1], 1-sqrt(1-z)<=z. The assumed maximum weight ensures 2M/A_b>=sqrt(2M)z, proving the bound. Taking w_i=min(s_i,K) allows the hypothesis to be enforced even with very unequal groups. The exact inequality (2) also retains useful quadratic slack and works without that hypothesis.

This is a route toward r>c, not a proof of the original in that range. The obstacle is that the lower bound may lose substantial deficit on nonadjacent R--B pairs and paths through R; in the weighted simplification M<=n-r, so its coefficient need not suffice to add every undominated vertex to the original c groups. In particular no claim is made for graphs without leaves, or for all graphs with r>c. The next mathematical target is a sharper joint accounting of the R--B square pairs and the witness partitions, allowing additional comparator roots rather than requiring the same c.

## Reproduction

The [exact Python diagnostic](../sims/undominated_roots50.py) tests the graph-atlas and deterministic synthetic private-cover examples: 1,245 applicable diameter-three graphs, including 47 dominating, 452 virtual-only and 746 extra-surplus cases; 270,299 exact arithmetic cases. All PASS. The [Lean arithmetic](../sims/UndominatedRoots50.lean) checks six declarations: edge_pay, cover_surplus, increment_bound, initial_increment, crossover_step and crossover_propagation (Lean 4.36.0-rc2; propext and Quot.sound only). The graph-theoretic charging, weighted inequality and initial exact crossover identity are analytic, not end-to-end formalized.
