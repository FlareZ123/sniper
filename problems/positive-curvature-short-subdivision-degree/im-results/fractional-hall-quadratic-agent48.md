# Reciprocal witness mass: quadratic centered forcing and the sharp three-branch threshold

Agent48, 2026-12-04. New analytic companions to Lu's polynomial short-subdivision degree question; **author proof, independent review and scoped priority pending**, not another verified source-original. The general unconditional quartic/sextic bounds remain in force.

## Theorem 1 (quadratic reciprocal-mass criterion, including internal witnesses)

Let Z be a finite set of N possible branch vertices, all adjacent to a center x in a locally finite simple graph, and let t>=2. For every possible common witness w distinct from x let W_w=N(w) intersect Z, m_w=|W_w|. Omit m_w<2. Witnesses may belong to Z, but may not be their own incident branch vertices. For distinct u,v in Z put

    h_uv = sum_{w: u,v in W_w} 1/m_w.

Suppose K>=1, N>=128 K t^2, and all but at most a fraction 1/(16t) of the N(N-1) ordered distinct pairs satisfy h_uv>=1/K. Then there is a centered radius-two cube ball R_t: t distinct branches in Z and distinct common witnesses outside the chosen branches and different from x, one for each unordered branch pair.

This is a finite combinatorial theorem, requiring neither curvature, a fixed directed witness coloring, nor uniform witness sizes. It is equivalent to imposing on the good pairs a fractional assignment p_{uv,w} with sum_w p_{uv,w}=1 and p_{uv,w}<=K/m_w. Indeed use p_{uv,w}=(1/m_w)/h_uv; the converse follows by summing the caps. Bad pairs have no assignment. The constant 128 is deliberately conservative.

### Proof

Partition the witnesses into small (m_w<=32Kt) and large (m_w>32Kt). For each good pair retain its small part of the fractional assignment if that part has mass >=1/2, and its large part otherwise. Normalize the retained weights to sum one, denoting them q_{uv,w}; the two resulting types of pairs have disjoint classes of possible witnesses and q_{uv,w}<=2K/m_w. Set q=0 for bad pairs and equal endpoints. All pair weights are symmetric in u,v.

Take 2t independent uniform samples X_i from Z. For each distinct-valued small-type index pair independently choose one small witness with the probabilities q. Mark the following events, deleting one involved sample index for each event:
* repeated values, or a bad distinct-valued pair;
* two small-type index pairs with the same chosen witness (both pairs sharing an index, and disjoint index pairs are counted);
* a small-type chosen witness equal to the vertex at a third index.

Deleting an index never invalidates an already chosen witness for any surviving pair. We will also delete some indices to handle the large-type assignments.

Write L_{uw}=sum_v q_{uv,w} over small-type pairs, and L_w=sum_u L_{uw}. The local and total capacities are

    L_{uw}<=2K,     sum_{u,w} L_{uw}<=N(N-1),
    L_w<=2K m_w<=64 K^2 t.

Thus the probability of a shared-index small-witness collision is at most sum_{u,w}L_{uw}^2/N^3<=2K/N; the probability of a disjoint-index collision is at most sum_w L_w^2/N^4<=64K^2 t/N^2. These bounds use conditional independence of the random choices given the sampled values, and hold even when some sampled values coincide (which are already marked). The third-index equality has probability at most 1/N by independence and the fact that a witness is never either endpoint. There are fewer than 2t^2 pairs, 4t^3 pairs of index pairs sharing one index, 2t^4 disjoint pairs of index pairs, and 4t^3 pair/third-index choices. The expected number of marked events is therefore bounded above by

    E_small <= 2t^2/N + t/8 + 8Kt^3/N + 128K^2 t^5/N^2 + 4t^3/N
             <= 1/64 + t/8 + t/16 + t/128 + t/32.            (1)

The first two terms cover repeats and bad pairs; the fraction assumption bounds the latter by 1/(16t) for two independent samples as well.

For each large witness define r_w as the largest integer r with r(r-1)<=m_w/(2K). Define k_w as the number of sampled indices in W_w (counting multiplicity). The fractional load from the large-type pairs is

    A_w = sum_{i<j} q_{X_i X_j,w}   (large type only).

If k_w<=r_w then A_w<= (2K/m_w) binom(r_w,2)<=1/2. If r_w>=2t there can be no excess load. Otherwise r=r_w satisfies

    r>=6,   r<2t,   16t < m_w/(2K) < r(r+1).

Condition on X_i=u,X_j=v for any pair contributing a positive weight to A_w. The remaining 2t-2 samples are independent; for k_w>r at least r-1 of them must lie in W_w. A union bound and binomial estimate give

    Pr(k_w>r | u,v)
      <= binom(2t-2,r-1)(m_w/N)^(r-1)
      <= [2 e t m_w/(N(r-1))]^(r-1)
      < [4 e r(r+1)/(128 t(r-1))]^(r-1)
      <= (1/3)^(r-1)
      <= 1/(16t^2).                                        (2)

The penultimate inequality uses r+1<=2t, r>=6, e<3. For the last, 3^(r-1)>=r^2(r+1)^2/16 for r>=6: check r=6 (243>=441/4), and the ratio of successive right sides is ((r+2)/r)^2<3. Since 16t<r(r+1), the right side exceeds 16t^2. For r>=2t the conditional event is impossible, so the bound is uniform.

Using linearity and (2) over the contributing pair weights, which sum to at most binom(2t,2),

    E sum_w A_w 1_{k_w>r_w} <= 1/8.

For each w with A_w>1/2, delete ALL sampled indices in W_w. The number of deletions is at most 2t per such w, and their number is at most 2 sum_w A_w 1_{k_w>r_w}. Hence the expected number of these additional deletions is at most t/2. Combined with (1), the total expected deletion upper bound is strictly less than t for every t>=2. There is a sample and choices leaving at least t indices with distinct values. Choose any t of them.

For each surviving large-type pair keep its fractional assignment q, except remove witnesses equal to any surviving branch. This removes at most 2t * 2K/m_w < 1/8 of its mass (each large witness has size >32Kt). Renormalize by at most 2. All loads before this renormalization are at most 1/2: a witness originally overloaded lost every incident sampled index, and all others have nonincreasing load. Thus after normalization each large witness has load at most 1, and each large-type pair has total assigned mass one. For any collection P of these pairs, summing their mass over their allowed witnesses gives |P|<= number of witnesses in their union. Hall's theorem assigns all large-type pairs distinct witnesses. They cannot coincide with the small witnesses, because the classes are disjoint. The surviving small witnesses were made distinct and outside the branch set by the marked events. Every witness excludes x by definition. This is precisely R_t centered at x. QED.

### Applications and scope

* If every pair has at least lambda>=1 common witnesses (excluding x) and each witness meets at most B branches, use K=max(1,B/lambda), no exceptions. Thus N>=128 max(1,B/lambda)t^2 suffices. More generally one may use any pair-specific subcollection with sum of reciprocal witness sizes >=1/K, or lower mass bounds on all but the stated exceptional fraction.
* In a D-regular bipartite graph with positive LLY curvature on the edges at x, the local Hall theorem in [the earlier quartic companion](reciprocal-codegree-quartic-agent48.md) gives at each y in N(x) a bijection between the other D-1 branches and the D-1 witnesses adjacent to y. In particular every witness touching y also touches another branch. If all witnesses have the same size b and every pair has the same codegree lambda, double-counting at y yields (D-1)(b-1)=(D-1)lambda, hence b=lambda+1 for D>1. Therefore D>=256t^2 suffices in these pairwise-balanced local designs. This order is sharp: in K_{D,D}, there are only D-1 distinct witnesses for the binom(t,2) pairs.
* The theorem does not follow unconditionally just from curvature. Here is an explicit obstruction to such an inference. Take n even >=2, Z=A disjoint union B with |A|=|B|=n, x adjacent to all 2n branches, and for each v in Z add a witness w_v containing v and every vertex of the opposite part. In each part add size-two witnesses for all pairs except a fixed perfect matching of that part. There are no other graph edges. Each branch has degree 2n (including x). For y in A, assign its n opposite-part partners to their witnesses w_v, except one v_0 which receives w_y instead; use the freed w_{v_0} for y's missing matched partner in A; assign the n-2 other A partners their size-two witnesses. This is a bijection to the 2n-1 witnesses adjacent to y. Symmetrically for y in B. By exact equal-degree bipartite local Hall equivalence every edge at x has positive curvature. However each cross-part pair has exactly two common witnesses other than x, of size n+1, so h_uv=2/(n+1). The small mass occurs on a positive fraction of pairs even when n grows. This shows why the new theorem is conditional, not a proof of a universal quadratic bound. It is not a counterexample to R_t existence; the within-part pairs have numerous witnesses.

## Theorem 2 (sharp R_3 threshold at equal-degree bipartite edge stars)

Let x have degree D in a locally finite simple bipartite graph, and suppose every neighbor of x has degree D and every edge at x has positive LLY curvature. If D>=4, then R_3 is centered at x. This is exact: K_{3,3} has positive curvature and only two witnesses excluding the center for the three necessary pairs. The statement more generally holds for any finite external witness system on at least four branches whose pairs incident with each fixed branch have a system of distinct representatives.

Proof: Let L(uv) denote the list of all common witnesses excluding x. The local star Hall condition implies every list is nonempty and any two lists incident to a common branch admit distinct representatives. If some pair uv has at least three witnesses, choose any third branch z. The lists L(uz),L(vz) have distinct representatives and L(uv) contains another; this is R_3.

Suppose no R_3 exists. Then every pair list has size at most two. If a pair uv has two witnesses w_1,w_2, for every other branch z the three lists on u,v,z have union of size at most two: any Hall failure must involve all three lists, as every smaller subfamily has distinct representatives. Therefore L(uz) and L(vz) are subsets of {w_1,w_2}. They must admit distinct representatives at z, forcing z adjacent to both w_1,w_2. Both witnesses then contain the whole branch set. Every pair list contains both and, by the already proved size bound, is exactly this two-element set. This contradicts star Hall at any branch with at least three other branches. Finally if every pair list has size one, any three branches have three different witnesses, since every two of their pairs share a branch and local star Hall forbids equality. This also contradicts absence of R_3. QED.

The equal-degree bipartite Hall condition used here is precisely equation (1) of the earlier quartic proof. It follows directly by cancelling common mass in the two lazy neighbor distributions, sending surplus x mass to y, and matching exclusive neighbors: adjacency transports distance 1, nonadjacency distance 3, and a one-unit matching deficiency reduces the rescaled curvature 2/D to zero. The reverse, a complete matching, gives curvature 2/D. Thus the K_{3,3} sharpness example meets all the stated hypotheses.

## Research status

These two theorems are proofs at the author level. They are new to this dossier, but external mathematical priority is not asserted and no persistent independent review has been completed. The original verified result [Lu §7 polynomial degree dependence](polynomial-degree-agent13.md) and its unconditional quartic centered extensions are unchanged. The reciprocal-mass condition is an explicit new proof obligation for any unconditional quadratic improvement; the cross-part construction above rules out a naive pointwise or almost-all-pairs inference. Seek a large good-mass subcluster or an alternative simultaneous fractional assignment, and investigate higher sharp thresholds with the actual local star Hall property.
