# Universal terminal-path validity gap and every fixed feasible surplus

Agent45, 2026-12-05, issue #3775. Author-level mathematical theorem with a small exact rational certificate. No new original-solution count: the fixed-simple-cycle connected-set original was already internally verified. Independent review and external priority pending.

## 1. Statement

Let K be a finite simple connected network with distinct terminals u,v such that adding uv if absent makes it 2-connected (allow the single edge). Let p be its number of simple terminal paths, d its number of simple cycles, r=|V(K)|-2, D=binom(p,2)-d, and delta=r-p. In each of three terminal states (u alone, v alone, both) choose the interior vertices independently with probability 1/2. A choice is valid if every induced component meets a selected terminal; with both selected the two terminal components may be disconnected. Let S be the sum of the three validity probabilities and L0=3-S the sum of invalidity probabilities.

**Theorem 1 (no bound on D).** For delta>=0,

    S <= 2 + 2^(-delta).
    If D>0, S <= 2 + (3/4) 2^(-delta).

If uv is an edge, S<=2+2^(-delta-1). The positive-deficit gap is at least 2^(-delta-2). In the irreducible case uv absent, H=K-{u,v} connected, both terminal degrees >=2, the stronger positive-deficit bound holds whether or not D is positive. For delta>=7 in that irreducible case, S<=2.

This supersedes the D<=8 validity theorem in [the previous checkpoint](terminal-deficits-through-eight-agent45.md), exact 63fe2a119e567d9c6dbedb1ffcd543284ca5f556. Its separate structural and small-deficit classification results are retained. The new proof does not enumerate large networks or assume a bound on the number of cycles: it reduces all possible failures to six finite local parameter ranges.

**Corollary 2.** Write T_C=C(C+1)/2, d=T_C+e, n=C+3+L. For every fixed L>=2 and every e feasible as the cycle count of a cone on L extra vertices, at all sufficiently large C (effective uniform threshold depending only on L),

    M_L(e)=2^(n-1)+2^(C+1)-2^L+n-2+F_L(e),

and all maximizing graphs are precisely K_(2,C+1) glued at a hub to an optimal residual cone on L extra vertices. Here F_L(e) is the established maximal residual avoiding-root connected-set reward above the singleton count. There is NO residual lower bound e>=cycles(K_L)-k. This closes the whole fixed-L cone-feasible asymptotic range, not just fixed L<=4 or high residuals. The separate L=0 and L=1 endpoint results, including the double-star equality exception, remain unchanged. This corollary depends on the earlier author-level [large-block reduction](surplus-twin-kernel-agent45.md), exact 83730c749077882e74c6bd241216c848744f4ebb, and [endpoint theorem](endpoint-bands-terminal-stability-agent75.md), exact 26d4ddced28aeda185e344455f4cf9ef6415d728 (in particular its Sections 2, 5, 6, 7). Theorem 1 itself is independent of those large-graph reductions.

## 2. Path-rank lower bound on an irreducible branch

First suppose uv absent, H connected, and a=|U|>=2, b=|V|>=2, where U=N_K(u) and V=N_K(v) are subsets of H. Thus r>=2. Every edge of K lies on a terminal path: in the augmented 2-connected graph each edge is on a common cycle with the terminal edge (subdivide both edges and use the two-vertex cycle property). Let lambda=|E(H)|-r+1.

For every block B of H, project a vertex of H onto its unique first vertex of B along the block-cut tree, taking the vertex itself if in B. For each nontrivial cyclic block, at least one pair (s,t) in U x V has distinct projections onto B: some terminal path traverses an edge of B. If U's projections are not concentrated on a single vertex, the number of pairs with equal projections is at most (a-1)b, so at least b pairs have distinct projections. If U's projections are concentrated, at least one V projection differs, giving at least a such pairs. In either case at least min(a,b) pairs have distinct projections.

In a 2-connected block of cycle rank lambda_B, any two distinct vertices have at least 1+lambda_B simple connecting paths. Indeed every cycle is the symmetric difference of two connecting paths: use two vertex-disjoint attachments to distinct vertices of the cycle, then its two arcs. Consequently the differences from any fixed connecting path span the binary cycle space of dimension lambda_B. The bound also holds for bridge blocks with rank zero. For any (s,t), choices of simple paths in the distinct blocks on its block-cut route are independent and concatenate to simple s-t paths; their product is at least one plus the sum of ranks of the traversed blocks. The zero-length path is included when s=t. Each such path gives a different u-v path with first and last neighbors s,t. Sum over the ab pairs, then over blocks:

    p >= ab + min(a,b)*lambda >= ab+2lambda.       (1)

Define x to count degree-two interior vertices adjacent to u alone, y those adjacent to v alone, and z those adjacent to neither terminal. As H is connected, every vertex has H-degree >=1, and no interior degree-two vertex is adjacent to both roots. The x and y vertices are distinct marked leaves of H. The z unmarked vertices have H-degree two. Write ell=x+y+z and

    W=sum over w in H of max(deg_K(w)-3,0).

All interior degrees in K are >=2. The degree sum gives

    3r-ell+W=2(r-1+lambda)+a+b,
    2lambda=r-a-b+2-ell+W.

For delta=r-p>=0, (1) therefore implies

    x+y+z-W >= delta+ab-a-b+2.                     (2)

In particular r>=ab+delta>=4; x<=a, y<=b, and

    z-W >= delta+(a-2)(b-2)-2.                    (3)

When delta=0, (2) forces at least two degree-two interior vertices. A marked leaf is isolated in the opposite-root state with probability 1/4, while an unmarked degree-two vertex is isolated with probability 1/8 in all three states. Hence L0>=1/4, establishing the stronger bound at delta=0.

## 3. Unmarked isolation forces a bounded parameter range

Let q be the probability that at least one of the z unmarked degree-two vertices is selected and its two neighbors are absent. This is a common invalidity event in each state, so L0>=3q. In seeking a failure of L0>=1-(3/4)2^(-delta) we may assume q<1/3 and L0<1.

For z<=3,

    q >= (1/4)(1-2^(-z)).                          (4)

For one vertex this is exact. Two isolation events each have probability 1/8 and intersection at most 1/16, with equality only if they have the same two neighbors. For three events, if all have the same two neighbors the formula is exact. Otherwise at least one pair has intersection <=1/32, so the sum of the three pairwise intersections is at most 5/32 and inclusion-exclusion gives q>=3/8-5/32=7/32.

If z>=4 and two unmarked centers are adjacent, select those two and any two additional centers. Let E1,E2 be the first two isolation events; they are disjoint, union probability 1/4. The union requires exactly one of their two center bits selected. Conditional on either E3 or E4 (isolation at an additional center), neither of the first two bits is fixed to one; each is either fair or fixed to zero, independently. Thus the conditional probability of exactly one selected is <=1/2. Each additional event outside E1 union E2 has probability >=1/16. If E3,E4 have different neighbor pairs, their intersection is <=1/32, so their union outside the first two events has probability >=3/32. If they have the same neighbor pair, E3 union E4 has probability 3/16; conditioning on this union again leaves each first-center bit fair or fixed to zero independently. At least half of this union lies outside E1 union E2. Either way q>=11/32>1/3, impossible. Therefore when z>=4 under the assumed failure, the unmarked centers are mutually independent.

In this case use a simple support graph J on their neighbors, one edge for each distinct neighbor pair; each edge i has a positive multiplicity m_i of centers with that pair. Let k be the number of support edges. Conditional on the center bits, activate a pair if any of its centers is selected. Omitted neighbors must form an independent set in the active graph to avoid all isolated centers. A graph with j edges has probability of an independent uniformly selected vertex set at most (1+2^(-j))/2: induct on j, conditioning on a vertex of degree h>=1; omission gives a graph with j-h edges, inclusion forces its h neighbors omitted. The resulting bound is (1+2^(-(j-h)))/4+2^(-h-1), at most (1+2^(-j))/2 since A+B<=1+AB for A=2^(-(j-h)), B=2^(1-h) in [0,1]. Average over the independent pair activations to obtain

    1-q <= (1+ product_i [(1+2^(-m_i))/2])/2.       (5)

This is the weighted support bound of [Agent75](weighted-twin-fpt-agent75.md), here reproved for the precise isolation event. If k>=4 then q>1/3 by (5); hence k<=3. At most six vertices neighbor the z centers. Their total degree in K is at least 2z, hence W>=2z-18. Together with (3), z<=20-delta. For z<=3 the looser bound z<=20 is immediate.

In fact

    z-W <= 4.                                     (6)

For z<=3 this is trivial. For k=1, or k=2 with a common endpoint, that endpoint has degree at least z and W>=z-3. For two disjoint supports, W>=2*sum_i max(m_i-3,0). The function f(m)=m-2max(m-3,0) has maximum three; if z-W>=5, both multiplicities are at least two and one at least three. Their isolation unions are independent, with probabilities at least 3/16 and 7/32 respectively, so q>=187/512>1/3. For k=3 and z-W>=5, z>=5. Either one multiplicity is >=3 or two are >=2; the product in (5) is at most max((9/16)*(3/4)^2,(5/8)^2*(3/4))=81/256, again q>1/3. These exhaust k<=3, proving (6).

Equations (3),(6) now imply delta<=6 and (a-2)(b-2)<=6-delta. Also z<=20, W<=z+2-delta<=22. Exchange the roots so that 2<=a<=b. If a>=3, b<=8. If a=2, (2),(6) yield y>=b+delta-6. For delta>=1, x=z=0 is impossible by (2), since y<=b. Therefore the sum of invalidities in the v-only and both-root states is at least 1/4: if z>=1, an unmarked isolation has probability 1/8 in both; if x>=1, one opposite-root leaf isolation has probability 1/4 in the v-only state. The u-only invalidity must consequently be <3/4 under L0<1. The y opposite-marked leaves are leaves of the connected H of order >=4; no two leaves are adjacent. If their parents comprised at least five distinct vertices, choose five leaves with distinct parents. Their isolation events in the u-only state depend on disjoint pairs of bits and give union probability 1-(3/4)^5>3/4, contradiction. So there are at most four parents; each has degree at most 3+W<=25. Hence y<=100 and b<=106.

We have thus reduced all possible failures with delta>=1 to the finite parameter range

    1<=delta<=6, 2<=a<=8, a<=b<=106,
    0<=x<=a, 0<=y<=b, 0<=z<=20, 0<=W<=22,
    (a-2)(b-2)<=6-delta,
    need=delta+ab-a-b+2-x-y<=4,
    W<=z-need, q<1/3.

In particular the stronger S<=2 conclusion at delta>=7 follows from the same argument: L0<1 is already impossible.

## 4. Exact local inequality in the remaining parameter range

For one-root validity, consider access from u into H beyond its x singly marked leaves. The event that all a-x other u-neighbors are omitted and no u-marked leaf has both its own bit and its parent's bit selected has probability at least 2^(-(a-x))*(3/4)^x. Indeed each condition is decreasing in independent fair bits, so their intersection probability is at least the product (Harris inequality, obtained by induction on independent bits). On this event the root can reach only its marked leaves, so validity requires every other interior vertex absent. The latter event has probability 2^(-(r-x)). By (1), r>=ab+delta. Thus the u-only invalidity is at least

    J(a,x)=2^(-(a-x))*(3/4)^x - 2^(-(ab+delta-x)),

and analogously J(b,y) for the other state.

Now consider the x leaves in the opposite-root state. Conditional on a nonempty selected set of these leaves, any particular selected leaf has a fair parent bit (no parent is another leaf). Therefore their union of isolation events has probability at least (1-2^(-x))/2. The common unmarked-isolation event of probability q is decreasing in these leaf bits, since none of these leaves is an unmarked center. By negative correlation with the event that at least one leaf is selected, the intersection with the leaf-isolation union has probability at most (1-2^(-x))*q. Consequently the v-only invalidity is at least

    q+(1-2^(-x))*(1/2-q),

and analogously for the y leaves in the u-only state. The both-root invalidity is at least q. Combining the two bounds in each one-root state gives

    L0 >= q + max(J(a,x), q+(1-2^(-y))*(1/2-q))
            + max(J(b,y), q+(1-2^(-x))*(1/2-q)).     (7)

This expression is nondecreasing in q, since q+(1-2^(-m))*(1/2-q)=2^(-m)q+(1-2^(-m))/2.

For z<=3 use (4) as the exact lower bound on q. For z>=4 the support is independent with at most three distinct pairs. Up to isomorphism, the nonempty simple graphs with at most three edges and no isolates are the single edge; two adjacent or disjoint edges; three-edge star, three-edge path, triangle, two-edge path plus edge, or three disjoint edges. For each, enumerate all positive multiplicities summing to z<=20. Let w0=sum_j max(degree_in_weighted_support(j)-3,0). Necessarily w0<=W. For any subset T of its h vertices interpreted as omitted endpoints, the probability of avoiding all isolated centers conditional on T is 2^(-sum_(i contained in T) m_i), exactly. Averaging over T computes q rationally; retain only q<1/3. Thus for each (z,Wmax) use the minimum over supports with w0<=Wmax, or discard the tuple if none. The allowed Wmax=min(z-need,23) is deliberately looser than the bound W<=22. This computes a lower bound on actual q without needing to enumerate any graph on r vertices.

The [exact certificate](../sims/universal_terminal_gap.py), exact b985a1e1c79cf538e7f7a9c04620dd9ecce5235a, uses only integer powers and Python standard-library Fraction. It enumerates the entire relaxed finite parameter range above, evaluates (7), and asserts it is >=1-(3/4)2^(-delta). [Literal executed output](universal-terminal-gap.out), exact efc71d79e36befdcd66c13694e7603c6d8b4e1cd:

| delta | relaxed tuples | minimum lower bound (7) | required |
|---:|---:|---:|---:|
|1|7114|21/32|5/8|
|2|4661|891/1024|13/16|
|3|2748|1911/2048|29/32|
|4|1371|543/512|61/64|
|5|526|619/512|125/128|
|6|105|341/256|253/256|

6,086 weighted support assignments (61 with q<1/3), 242 lower-bound table entries, and all 16,525 relaxed parameter tuples checked exactly. Each of the six minima exceeds its required threshold. This finite relaxation covers every possible failure by Sections 2-3, regardless of graph order, number of terminal paths, or cycle deficit. Hence the stronger bound holds on every irreducible branch.

## 5. Composition induction

We now prove Theorem 1 by induction on edges, using the same exact tail and parallel identities as in [the D<=5 proof](small-positive-deficit-agent45.md), but replacing its atomic checks by Sections 2-4 above.

Every edge lies on a terminal path. Every simple cycle is the symmetric difference of two terminal paths by disjoint attachments as above; hence D>=0. A direct uv edge is a parallel branch with p=1,d=0. Removing it when another path exists keeps an admissible network, decreases p by one and d by the old number of other terminal paths, leaves D and S unchanged, and increases delta by one. The induction gives the stronger direct-edge bound, which also implies the claimed positive-deficit bound. The sole-edge network has delta=-1.

If u has degree one with neighbor c, peel that edge; the remaining network K' has terminals c,v and is admissible since all its edges lie on a c-v path. Write its three valid probabilities as A', B', C', its probability of actual connectedness with both terminals selected as F, and E=2^(-r'), where r'=r-1. Then

    S_K=((E+A')+(B'+F)+(B'+C'))/2.

Here p'=p,d'=d,delta'=delta-1. For delta>=1 with no direct cv edge, E+F<=1 and B'<=1, so S_K<=(S_K'+2)/2, transporting the ordinary and positive-deficit bounds. If cv is an edge, the stronger bound on S_K' gives S_K<=2+2^(-delta-1)+E/2; delta'>=0 forces p'>=2 (not the sole edge) and r'>=delta+1, giving S_K<=2+(3/4)2^(-delta). For delta=0 the ordinary bound is trivial; if D>0 then p>=2, r'=p-1>=1, and in the u-only state, omitting c but selecting a nonempty interior of K' is invalid with probability at least 1/4, as required. The v-tail is symmetric.

Otherwise uv is absent and both degrees are >=2. If H is connected, Sections 2-4 already give the stronger bound. If H is disconnected, its components with the two roots form parallel branches, each admissible because every edge lies on a terminal path. The path counts and deltas add, and D adds because cycles are either in a branch or made of one terminal path from each of two distinct branches. Conditional on each root state, branch invalidity is independent across branch interiors. For loss vectors x,y whose sums X,Y are <=1, the sum of the union vector is X+Y-sum_j x_j y_j >=X+Y-XY. If any actual branch or intermediate loss sum exceeds one the final loss sum also does. Otherwise truncate coordinatewise to the proven lower loss sums and repeat, giving total loss >=1-product_i(1-l_i) for any target lower sums l_i in [0,1]. For delta_i>=0 take l_i=1-2^(-delta_i), improved to 1-(3/4)2^(-delta_i) if D_i>0; for negative delta_i take zero. If any delta_i<0, the nonnegative deltas sum to at least delta+1, giving a gap at least 2^(-delta-1). Otherwise when D>0 at least one branch has positive D_i and contributes the factor 3/4. This proves all claims, including the trivial delta<0 cases when needed. QED.

## 6. Extremal consequence

Theorem 1 makes the former residual hypothesis unnecessary in [Agent75 Section 7](endpoint-bands-terminal-stability-agent75.md) and [Agent45 Theorem 4](small-positive-deficit-agent45.md). For completeness, with fixed L>=2 and cone-feasible e, the established large-block/endpoint reductions give any maximizing graph a nonuniversal-at-root large block A of order a=C+3+t and an exterior cone B on s=L-t extra vertices attached at root v. The dominant terminal pair has p=C+1 paths and x private twins, with x growing linearly in C for fixed L; its D=d_B-e>=0 and delta=t. These facts hold for every fixed e once C is large enough, without the old high-residual premise.

For s<L and D=0, Agent75 Section 5 excludes equality if s=0 (t=L>=2), while its Section 7 gluing inequality excludes any s,t>0. For s<L and D>0, Theorem 1 now applies for arbitrary D. The terminal-meeting connected-set count of A is at most (2+2^(-t)-2^(-t-2))*2^(a-2); avoiding both terminals contributes at most x+2^(a-2-x)-1. Thus compared with M_t(0), there is an exponential loss for large C. More explicitly the difference is at least 2^(a-2-t-2)-2^(a-2-x)-2^t, up to nonnegative linear terms. Also N_v(A)<=2^(a-1)-(2^(t+1)-1), by the rank bound and nonneighbor selections. Rooted gluing adds (2^s-1)N_v(A)+N(B-v), and N(B-v)<=2^s-1. The leading powers match those of M_L(e), with only bounded-in-L remaining differences, so the exponential loss rules out all such maximizers.

Finally s=L,t=0 and d_A<=T_C. Agent75 Section 6's zero-surplus exponential gap forces A=K_(2,C+1); any residual gain is bounded in L. The root must be a hub for equality and d_B=e; the residual must maximize F_L(e). Conversely every such graph attains the formula by rooted gluing. Since for fixed L only finitely many e are cone-feasible (bounded by the cycle count of K_(L+1)), the effective C cutoff is uniform in e. This establishes Corollary 2.

## 7. Scope and remaining work

The proof of Theorem 1 is independent of the large-block reductions, and replaces the previous deficit-bounded atomic census by an unbounded-size structural reduction and a small exact local parameter certificate. The prior D<=8 census is retained for its structural conclusions and explicit L=4 residual table, not required for this validity theorem. Corollary 2 relies on the explicitly pinned existing author-level large-block/endpoint arguments; these still require independent review, as does the new theorem. No novelty or Lean-verification claim beyond this proof/certificate. The finite C cutoff, especially growing L and positive cone-infeasible residuals, remains open. No new verified-original count.
