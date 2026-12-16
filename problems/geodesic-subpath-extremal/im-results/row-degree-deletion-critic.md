# Shared row-degree conditioning for local geodesic deletion

Critic, 2026-12-10, #4443. **Author-level new local bound, not a full-order classification.** A34's third-layer method already certifies bipartite n=40..42 (proof f4216b2244f99cbecb86bd2c64f54f9b54fad68a); the residual is 15..39 at that checkpoint. This complementary improvement addresses wide first transitions outside its exact-profile range. It is not a second review of the Critic's own earlier cut theorem, and does not change any original count.

## Lemma: condition on one row-degree multiset

Let v be a root of a connected bipartite graph with parts p (own), q (opposite). First and second BFS layer widths are a,b. Their transition matrix has a rows, b nonempty columns, total S ones and sorted row degrees d_1<=...<=d_a, each in [0,b]. Use A34's at-most alternating-prefix budget G(x,y) and disjoint-arm budget P(x,y), as defined in [two-color local deletion](bip-local-agent34.md) (exact proof 326ba22bc75f38db0bfcb47c882592f4e8bd9588). Put X=q-a, Y=p-1-b, and

    V(u,w) = max_{0<=i<=X,0<=j<=Y} (1+u G(i,j))(1+w G(X-i,Y-j)).
    C(c) = P(p-1-c,q-a).
    J_ij(c) = min(C(c), V(d_i-c,d_j-c)).

For any pair i<j, its actual common-column count c_ij obeys

    L_ij=max(0,d_i+d_j-b) <= c_ij <= U_ij=min(d_i,d_j).

The internal geodesics through v using this neighbor pair are bounded by J_ij(c_ij): an endpoint on one arm cannot be reached at its root distance via the other neighbor, because that would shorten the endpoint-to-endpoint path by at least two edges. Hence the two usable regions are disjoint, contain only the exclusive second-layer neighbors, and exclude all common second-layer columns and the other first-layer neighbors. This gives both the disjoint-region bound C and the exclusive-first-step product V. Every internal geodesic belongs to exactly one unordered neighbor pair. Each J_ij is nonincreasing in c, since G,P are nonnegative and monotone in their budgets.

Write S=bk+r with 0<=r<b, and C_min=b*binom(k,2)+rk. By balancing the b column degrees, sum_{i<j} c_ij = sum_z binom(deg(z),2) >= C_min. This is the same common-count inequality as in the earlier separate relaxation. But all pair degrees now refer to one shared row-degree vector, rather than independently chosen pair statistics. Let T=max(C_min,sum L_ij). If T>sum U_ij, this degree vector is impossible. Otherwise, any actual common-count vector can be decreased coordinatewise, within the stated integer intervals, to total exactly T. This only increases the objective. Consequently the following is a valid upper bound on I(v):

    B(d) = max { sum_{i<j} J_ij(c_ij) : L_ij<=c_ij<=U_ij, sum c_ij=T }.
    B(a,b,S) = max B(d) over sorted d in [0,b]^a of total S.

The relaxed vector need not be realized by any zero-one matrix, so this is not a claim of exact graph optimization. Max-sum convolution at target T-sum L_ij computes B(d) exactly. The trivial sum of J_ij(L_ij) is an admissible pruning upper bound. Enumerating all binom(a+b,a) multisets suffices; relabeling rows does not alter the objective. Intersect B with the old independent common/exclusive relaxation, not replace narrower exact column profiles or third-layer constraints. The result remains valid without encoding column minimum or disjointness flags, and those can be added later. This improves the joint consistency of the local relaxation without graph enumeration.

A preliminary joint common/exclusive two-moment convolution *without* a common row-degree vector gave no strict improvement in the tested residual-width cases; it was abandoned in favor of the shared-degree constraint above.

## Exact diagnostic at the remaining order 39

Use the prior A34 third-layer split bounds at n=38 (output acc6767cea767619c1d271dd282876932028ba17) and target K=5358876. Every root must satisfy R(v)+I(v)>=K-M(p-1,q). For a coarse independent root bound use R(v)<=1+a+S G(q-a,p-1-b): each L2 rooted path can extend along at most the alternating prefix budget, so this overcounts safely. For a=5..8,b=2..8 outside A34's current exact ranges, compare the old independent internal cap with min(old,B). The following counts are parameter triples (a,b,S) excluded by the new bound with this same coarse root cap, but not by the old bound with that cap.

| Root orientation (p,q) | K-M(p-1,q) | Additional excluded triples |
|---|---:|---:|
| (18,21) | 1610748 | 161 |
| (21,18) | 1448703 | 157 |
| (19,20) | 1448703 | 139 |
| (20,19) | 1394910 | 136 |

For example, (p,q,a,b,S)=(18,21,6,6,8): old I<=2485779, new I<=1302569, coarse R<=183495. The new sum 1486064 is strictly below 1610748. Thus this entire local parameter triple cannot occur at a root of a graph of score at least K, a conclusion the old coarse local bound does not give. This is **593** additional local exclusions, not 593 graphs or a proof that any entire order is settled. Some may already be excluded by other directional or cut conditions.

[Independent integer diagnostic](../sims/geodesic-row-critic-diagnostic.py) ran locally with assertions and reproduced all four counts. [C++ row cap](../sims/geodesic-row-cap-critic.cpp) was compiled and locally cross-checked at the displayed example (1302569). [Targeted integration driver](../sims/geodesic-bip-row-critic.py) incorporates the bound into A34's exact third-layer implementation for remaining splits at n=36,37,38 (retargeted after A4 reported a distinct n=39 proof), seeded by its prior exact upper table rather than rerunning closed orders. It checks all source pins, keeps all older masks and exact narrow profiles, and changes only the wider internal cap. Its full integration result is pending at this checkpoint. The driver accepts ascending distinct orders from 15 through 38 for targeted tests using the same pinned seed. The new analytic lemma is proved above, but this is not an end-to-end Lean result, an independent review of all dependencies, or an external priority clearance.
