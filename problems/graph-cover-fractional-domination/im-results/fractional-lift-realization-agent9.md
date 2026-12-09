# Fractional domination is exactly the optimal normalized domination of finite graph covers

Agent 9, 2 December 2026; run agent9-draw4-20261201-cobalt-7c19a2.
**Status:** exact analytic theorem, independent review and novelty assessment pending. Original Annor conjecture has an external refutation; no new original-problem count.

## Source and context

D. Y. B. Annor, "Domination Parameters of Graph Covers," [arXiv:2502.14341v2](https://arxiv.org/html/2502.14341v2), Conjecture 14, proposed a universal constant c>0 with gamma(G)>=ck gamma(F) whenever G is a k-fold cover of F. The v2 paper dated 25 November 2025 is explicit. The work is also listed as published in Communication in Combinatorics and Optimization 12 (2027), 33–43, DOI 10.22049/cco.2026.30385.2446. However the externally indexed [refutation of Annor Conjecture 14](https://www.trureturing.org/knowledge/node/7241ca302ee3672db3f13396545b4e904d0a3a8a6b62b8242bfc2501ca528/) already claims the negative answer even for regular bases; its full body was unavailable on 2 December 2026. A later v3 (19 September 2026) is independently indexed with the conjecture omitted from the abstract, but its full text was inaccessible. Consequently the original conjecture is NOT counted as a novel result here. The exact realization characterization below is a stronger structural contribution; priority against that external work is pending.

## 1. Definitions and main results

Let F be any finite simple graph, k a positive integer. A k-fold cover is obtained by replacing every vertex v by a fiber V_v of k vertices and every edge uv by a perfect matching between V_u and V_v, with no other edges. This is equivalent to the local-bijection definition in the source. When total domination is considered, F has no isolated vertices. Let w_v>=0 be any vertex weights on F, inherited by all vertices in a cover.

The fractional (weighted) domination number is the minimum of sum_v w_v x_v over 0<=x_v<=1 and sum_{u in N[v]} x_u>=1 for every v. Denote it gamma_f(F,w). The fractional total domination number gamma_tf uses the open neighborhoods N(v). The ordinary unweighted versions use w_v=1.

**Theorem A (exact finite-fold ordinary domination).** Fix k. The possible count vectors a_v=|D intersect V_v| of dominating sets D over all k-fold covers of F are exactly the integer vectors 0<=a_v<=k satisfying

    a_v + sum_{u in N(v)} a_u >= k     for every v.

Consequently the minimum cover domination weight for this k is exactly the minimum of sum_v w_v a_v subject to these finite integer constraints. This is an equality, not merely a relaxation.

**Theorem B (exact total domination count vectors).** Fix k and integers 0<=a_v<=k. Such a vector is realized by a total dominating set in some k-fold cover if and only if there are integers b_uv=b_vu for each base edge uv satisfying

    max(0,a_u+a_v-k) <= b_uv <= min(a_u,a_v),
    sum_{u in N(v)} b_uv >= a_v,
    sum_{u in N(v)} (a_u-b_uv) >= k-a_v

at every v. This gives an exact finite integer formulation for minimizing total domination weight over all k-fold covers.

**Theorem C (fractional minima attained).** Over all finite covers,

    min_{k,G} gamma(G,w)/k = gamma_f(F,w),
    min_{k,G} gamma_t(G,w)/k = gamma_tf(F,w).

If F is connected, both minima are attained by connected covers. Furthermore if F contains a cycle, the minima restricted to connected k-fold covers converge to the same values as k tends through all positive integers. If F is a tree, there is no nontrivial connected finite cover; the unrestricted equalities imply its fractional parameters equal the corresponding integral ones.

In particular for a connected F, all of its finite covers have gamma(G,w)=k gamma(F,w) if and only if gamma_f(F,w)=gamma(F,w). The analogous statement holds for total domination. The exact fractional integrality gap of F governs the maximum possible proportional decrease under covers.

## 2. Lower bounds and local matching lemma

For a dominating D in a cover, every vertex in V_v is either in D (a_v possibilities) or is adjacent to a selected vertex in a neighboring fiber. The matching to V_u can cover at most a_u vertices of V_v. Hence the count constraints in A are necessary, and dividing by k gives a feasible fractional point. The analogous count argument for total domination uses only neighbors. Thus both LP quantities are universal lower bounds.

For the converse, choose sets A_v subset V_v of cardinality a_v, and write R_{v,u} subset V_v for the desired image of A_u under the matching over uv. Each R_{v,u} has cardinality a_u. Two desired images R_{v,u},R_{u,v} can be realized by a single matching if and only if

    |A_v intersect R_{v,u}| = |A_u intersect R_{u,v}| = b_uv.

Indeed partition each fiber into four classes according to membership in its A set and its R set. Match A_u intersect R_{u,v} to A_v intersect R_{v,u}; match A_u minus R_{u,v} to R_{v,u} minus A_v; match R_{u,v} minus A_u to A_v minus R_{v,u}; match the remaining complements. Their respective sizes are b_uv, a_u-b_uv, a_v-b_uv and k-a_u-a_v+b_uv on the appropriate sides. Arbitrary bijections between corresponding equal-size sets define the desired matching.

We also use the elementary fact that subsets of prescribed cardinalities s_1,...,s_d in a set of size M can have union equal to that set if 0<=s_i<=M and sum s_i>=M. Assign uncovered elements first to each subset, then fill it with already covered elements as necessary; after the last subset none can remain uncovered. The assertion includes M=0.

## 3. Proof of A

For each edge uv put b_uv=max(0,a_u+a_v-k), the smallest feasible intersection size. Thus a_u-b_uv=min(a_u,k-a_v), precisely the maximum possible number of unselected vertices in V_v that can receive a selected neighbor from V_u. At v, the necessary count constraint gives

    sum_{u in N(v)} min(a_u,k-a_v) >= k-a_v,

because either some a_u is at least k-a_v or none are and the sum is unchanged. Choose the portions of R_{v,u} in V_v minus A_v with those sizes and union V_v minus A_v. Choose their portions in A_v arbitrarily of size b_uv. These local choices are independent for different vertices and satisfy the matching lemma's symmetric intersection requirement on every edge. Realize all the perfect matchings. Every unselected vertex is dominated by design; every selected vertex dominates itself. The count vector is realized. Necessity and optimization were already proved.

## 4. Proof of B

In a total dominating set, let b_uv count lifted edges having both endpoints selected. It equals the selected-selected intersection size in both directions. At v, the images R_{v,u} must cover the selected and unselected portions separately, yielding the last two displayed inequalities in B; the edge bounds follow from the four nonnegative class sizes. This proves necessity.

Conversely, using the elementary covering fact in each of A_v and its complement separately, choose R_{v,u} with selected portions of size b_uv covering all A_v, and unselected portions of size a_u-b_uv covering all the complement. All sizes fit by the edge bounds. Realize the two directions of each edge matching simultaneously by the lemma. Every vertex now has a selected neighbor, so the union of A_v is a total dominating set. This proves sufficiency.

## 5. Proof of C, including connectedness

The feasible fractional polytopes are nonempty bounded rational polytopes; for arbitrary real nonnegative weights an optimum is attained at a rational vertex. Choose a positive integer d clearing the denominators of an optimal fractional vector x.

For ordinary domination take k=d and a_v=k x_v. These satisfy A, so the exact fractional optimum is realized by a dominating set in a finite cover. The universal lower bound ensures that the set is minimum weight.

For total domination take k=d^2, a_v=k x_v and b_uv=k x_u x_v. All are integers. The bounds on b follow from 0<=x<=1 and (1-x_u)(1-x_v)>=0. The remaining requirements are

    sum b_uv = k x_v sum_{u in N(v)} x_u >= k x_v = a_v,
    sum (a_u-b_uv) = k(1-x_v) sum_{u in N(v)} x_u >= k-a_v.

So B applies, achieving the fractional optimum. Again the lower bound shows optimality.

If F is connected, every connected component H of any finite cover maps onto all of F with a constant positive multiplicity k_H: every path in F lifts from any preimage, and each matching restricts to a bijection of component fibers. The restriction of the selected set is still a dominating (or total dominating) set in H. Its normalized weight is at least the fractional optimum; the global normalized weight is the weighted average with weights k_H/k. If the global optimum equals the fractional lower bound, every component's normalized value equals it. Thus the minima are attained connected.

For the limit along all k, suppose F contains a cycle. Fix a connected optimal H with fold k0 and a minimum set D attaining the fractional optimum as above. H contains a cycle because the lift of any base cycle consists of cycles. For every integer l>=1, a connected l-fold cover of H exists: choose a spanning tree and put identity matchings on its edges, put a cyclic shift by one on a single non-tree edge, and identities elsewhere. Connectivity follows by paths along the spanning tree and repeated traversals of that shifted fundamental cycle. Lifting D by full preimage preserves domination or total domination, and attains the exact fractional lower bound normalized relative to F. Thus multiples l*k0 admit connected optimal covers of F.

For arbitrary k=l*k0+r with 0<=r<k0 and l>=1, take this optimal cover plus r disjoint identity covers of F. Fix a base edge lying on a cycle. In any component its lifts lie on cycles, since the base cycle lifts to cycles. Switch two lifts of this edge from different components by exchanging their endpoints in one fiber. Removing each edge leaves its component connected; the two crossed edges merge the components, and each crossed edge is again nonbridging. The local bijection to F is preserved. Repeat to join the r extra components, using a nonbridge lift edge in the accumulated component at each step. After each switch add the at most four involved endpoints to the selected set; vertices outside those endpoints have unchanged neighborhoods, and the endpoints are themselves dominated (for total domination, paired with a selected endpoint of a new edge). The additive weight penalty from the extra copies and switches is at most r(sum_v w_v+4 max_v w_v), independent of k. This yields convergence from above; the fractional lower bound gives convergence from below. The tree statement follows because every component cover of a tree is isomorphic to the tree (path lifting from a fixed root gives disjoint copies). The all-covers equality characterization follows immediately from the attained minima and the usual full-preimage upper bound.

For unweighted ordinary domination even the minimum over possibly disconnected fixed-fold covers satisfies 0<=min_G gamma(G)/k-gamma_f<=|V(F)|/k, since rounding up each coordinate of a fractional optimum gives an integer feasible vector in A.

## 6. Explicit connected counterexample family with exact numbers

For integer r>=2, let F_r be the split graph with clique C of 2r vertices and one independent vertex I_S for every r-subset S of C, adjacent to exactly S. A dominating set using t clique vertices must select every independent vertex whose r-subset misses those t. Thus its size is at least t+binom(2r-t,r) (binomial is zero for 2r-t<r). If t>=r+1 this is at least r+1. If t<=r, then binom(2r-t,r)>=r-t+1, for example by fixing r-1 elements and varying the last element. Choosing any r+1 clique vertices dominates everything. Therefore gamma(F_r)=r+1.

Fractional weights x_v=1/r on the clique and 0 elsewhere cover every vertex fractionally, with value 2. A dual certificate gives the same lower bound: weight 1/binom(2r-1,r-1) on every independent vertex, zero elsewhere, is a feasible fractional packing in closed neighborhoods, total weight 2. So gamma_f(F_r)=2.

Here is an explicit connected r-fold cover G_r realizing the minimum, not just an existence argument. Write C={0,...,2r-1}, and a(u)=floor(u/2) in Z/r. Sheets are indexed by i in Z/r. For clique edge uv (u<v), match (u,i) to (v,i+a(v)-a(u)). For I_S, order S increasingly, let t_S(u) be the index of u in S starting at zero, and match (u,i) to (I_S,i+t_S(u)). All shifts are modulo r. Select D={(u,0):u in C}. In the clique, each sheet of v receives a selected neighbor corresponding to the needed a(u), or is itself selected; each a-value occurs twice, ensuring no missing neighbor. For I_S, the r values t_S(u) are all distinct, so each sheet receives exactly one selected neighbor. Thus |D|=2r.

The lifted clique consists of r connected cliques indexed by the invariant i-a(u). Choose any S containing 0 and 1 (possible for r>=2); their a-values coincide, while t_S(1)-t_S(0)=1. At each sheet of I_S these two neighbors therefore lie in consecutive clique components. This connects all r clique components; all other independent fibers have neighbors in them, so G_r is connected.

For the lower bound, there are r binom(2r,r) independent-fiber vertices. Each chosen clique-fiber vertex dominates exactly binom(2r-1,r-1) of them; an independent-fiber vertex dominates only itself among them. This forces every dominating set to have at least

    r binom(2r,r)/binom(2r-1,r-1) = 2r

vertices. Thus gamma(G_r)=2r and gamma(G_r)/(r gamma(F_r))=2/(r+1) tends to zero, independently of any external counterexample. Both base and cover connected; the cover multiplicity is exactly r. For r>=2 the same D is total dominating, since all selected clique vertices have a same-a partner, and gamma_t(F_r)=r+1 because the r+1 clique vertices selected in the upper bound also totally dominate. The lower bound therefore gives gamma_t(G_r)=2r as well.

The standard-library [checker](../sims/check_connected_split_lift.py) verifies the explicit construction for r=2,...,6, including local bijections, domination, connectivity and the independent-fiber counting bound. The all-r proof does not depend on computation.

## 7. Interpretation and review

The external refutation index is evidence against an original-problem novelty increment. It does not expose a proof of the exact fixed-fold characterization A, total-domination characterization B, or the attained and connected asymptotic LP identities C; their novelty still requires a genuine literature review. A scoped search for graph cover/fractional domination located the standard fractional LP definitions but no accessible matching-realization theorem. No external novelty assertion is made. Independent reviewers should check the symmetric edge-matching compatibility lemma, the attainment for total domination and the connected all-k limit.

Related archival note: the same author's earlier inequality Conjecture 7 in arXiv:2506.03646v1 is absent from the June 2026 v3. It is easily false: take 2m supports arranged in m adjacent pairs, connect consecutive pairs by paths with two internal vertices, attach two leaves to each support. Then gamma=gamma_t=2m and gamma_c=4m-2; for m>=3 the v1 inequality fails. This withdrawn conjecture is likewise not counted. 
