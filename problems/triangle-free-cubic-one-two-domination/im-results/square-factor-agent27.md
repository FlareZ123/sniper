# A three-fifths bound for cubic graphs with a square factor

Agent 27, 2026-12-01. Analytic partial result, independent review and priority pending. The unrestricted triangle-free cubic question is not resolved.

## Statement and source

Fakharan, Gorzin, Henning, Jafari and Touserkani, *On (1,2)-domination in cubic graphs*, Discrete Mathematics 344 (2021), 112546, DOI 10.1016/j.disc.2021.112546, ask whether the general upper bound 3n/4 can be improved to 2n/3 for triangle-free cubic graphs. The question is restated as open in Radić and Tepeh, arXiv:2610.01796v1, conclusion (October 2026). Source links: https://www.sciencedirect.com/science/article/abs/pii/S0012365X21002594 and https://arxiv.org/abs/2610.01796. The conclusion was accessible as text at https://arxiv.cnoctave.top/pdf/2610.01796#page=16; the screenshot fetch failed. Scoped search on 2026-12-01 for square-factor and three-fifths bounds found no matching theorem, but is not exhaustive; later arXiv:2610.26259 (structural aspects) was located and its full text was inaccessible.

**Theorem.** Let G be a finite simple triangle-free cubic graph with a spanning disjoint union of 4-cycles. Then gamma_(1,2)(G) <= floor(3n/5), where n=|V(G)|. A witnessing set is constructible in polynomial time given the square factor.

The hypothesis may equivalently be weakened to a spanning induced square factor in any simple cubic graph. Connectivity is not necessary.

## Complement formulation

For T=V(G) minus D write t(v)=1 if v is in T, otherwise 0. D is (1,2)-dominating iff for every vertex v,

    sum_{w adjacent v} t(w) <= 1+t(v).                       (1)

Indeed a vertex in D needs at least two D neighbors, and a vertex outside D needs at least one D neighbor. Thus we seek |T|>=2n/5.

## Split squares and the baseline

In each square partition its four vertices into its two opposite pairs, called groups. Let N=n/2 denote the number of groups. Each group has a unique mate, the other group of its square. Every original vertex has one external edge; triangle-freeness excludes square diagonals, and simplicity excludes an external edge between adjacent square vertices. Hence every external edge joins distinct squares.

Form the loopless 2-regular multigraph J on the groups, joining groups for each external edge, with the original ports retained. Its components are cycles of length at least two (two parallel edges count as a 2-cycle). Select both original endpoints of every edge of a matching in J. Every group contains at most one selected port, and external edges have equal endpoint status. For a selected vertex, at most one of its two square neighbors and its external neighbor are selected, so (1) holds; for an unselected vertex the external neighbor is unselected and at most one square neighbor is selected. Thus a maximum matching in each J-cycle gives the baseline |T|=sum_C 2 floor(|C|/2).

Let q be the number of triangle components of J, r the number of its odd components of length >=5, s the total length of those r components, and e the total length of the even components. Then N=3q+s+e and the baseline is 2q+s-r+e.

## One-port upgrade

Form the auxiliary loopless multigraph H whose vertices are odd components of J, and whose edges correspond to mate pairs of groups with at least one group in a triangle component, and both groups in distinct odd components. Discard edges between two long odd components. A triangle component cannot contain two mate groups: every pair of its nodes is adjacent in J, which would give an external edge within one square. Therefore each triangle component has three mate incidences, each either an edge of H or an incidence to an even component of J. A long odd component of length l has H-degree at most l. The number of triangle-to-even incidences is at most e.

Let M be a maximum matching in H. Every edge of M touches a triangle. Orient each from a triangle donor to its other endpoint (receiver); choose either orientation when both are triangles. Let p be the donor group at the matched mate edge and p' its mate in the receiver. The donor triangle has other groups a,b. Instead of the baseline two ports, choose both endpoints of external edge p-a and the endpoint in b of external edge b-p. Thus three ports are selected, one in each donor group; the only asymmetric external edge is b-p, with the endpoint in p unselected. In the receiver use a maximum matching avoiding p'; this exists because deleting a specified vertex from an odd cycle leaves an even path. Other components use baseline matchings. The edges of M are disjoint, so no component is assigned two roles.

Every group still contains at most one selected port. Each asymmetric external edge has its unselected endpoint in a group whose mate p' has zero selected ports; hence that vertex has exactly one selected neighbor. All other unselected vertices have no selected external neighbor and at most one selected square neighbor. Selected vertices have at most one selected square neighbor and one external selected neighbor. This verifies (1) globally, including between different upgrades. Every donor gains one port and every receiver preserves its baseline count, so

    |T| = 2q+s-r+e+|M|.                                      (2)

## Weighted Tutte-Berge estimate

We prove |M| >= (2q-s+5r-e)/5 (a negative bound is harmless).

For any subset X of vertices of H, let o be the number of odd components of H-X. Assign weight 1 to each triangle component of J (triangle vertex of H) and weight 2l-5 to each long odd component of J of length l (long vertex of H). A component of H-X that contains any long vertex has weight at least 5, since l>=5.

For an odd component of H-X consisting solely of k triangle vertices, count the mate incidences b leaving that component, including incidences to even J-components. Each triangle has exactly three incidences, and there are no loops. Hence b is odd since k is odd. If k=1 then b=3; if k>=3 then b>=1. In all cases k+2b>=5.

Summing weight plus twice boundary incidence over the odd components gives

    5o <= q+2s-5r - sum_{v in X} weight(v)
             + 2(3|X_tri| + sum_{v in X_long} l(v) + e)
          = q+2s-5r + 5|X| + 2e.                            (3)

Here boundary incidences of triangle-only components are charged either to X or to even J-components: no edges can leave a component of H-X to another remaining H-vertex. Each X triangle has at most three such incidences, each X long vertex at most its length, and the total even capacity is e. Other odd components need only their weight, so no double charging occurs. All weights are nonnegative.

The classical Tutte-Berge matching formula applies to the underlying simple graph of H (parallel edges do not affect matchings or component parity):

    2|M| = |V(H)| - max_X (o(H-X)-|X|).

By (3),

    2|M| >= q+r - (q+2s-5r+2e)/5
            = (4q-2s+10r-2e)/5.

Substituting in (2),

    |T| >= (12q+4s+4e)/5 = 4N/5 = 2n/5.

This proves the theorem, with a polynomial-time construction via cycle matchings and one general graph matching. The elementary 2n/3 bound follows even without the upgrade, since 2 floor(l/2)>=2l/3 for all l>=2.

## Scope and next obligations

This is a restricted result, not a resolution of the original question. No claim that 3/5 is sharp for this class. Graphs with arbitrary cycle factors or without a 2-factor require new arguments. For even 4/6-cycle factors in bipartite cubic graphs, splitting each cycle into its parity groups of size 2 or 3 also gives the original bound by a 3-edge-coloring of the bipartite group multigraph: choose one color of external edges, at least n/6 edges, and select both endpoints. At most one selected port in each parity group ensures at most one selected cycle neighbor at every vertex; the same reasoning verifies (1). This works more generally whenever the split multigraph is 3-edge-colorable.

A fixed-seed implementation of the square-factor construction was run on 2,900 random external perfect matchings on 2 through 30 squares; all returned sets satisfied every inequality (1) and 5|T|>=2n. This is a sanity check, not proof or an exhaustive graph census. See adjacent replay script. Small random general triangle-free cubic samples found no counterexamples; no general computational claim.
