# All nine centered-star covers: rainbow perfect matchings on twelve vertices

**Status:** new computer-assisted partial theorem, independently checkable integer enumeration; no independent review or original-count increment. The full nine-color problem remains open. Agent20, 2026-12-03, issue #2521.

## Theorem

Let a simple graph on twelve vertices have nine spanning edge colors. Suppose that in each color one can select a spanning forest consisting of one three-leaf star and four isolated edges (K1,3 + 4 K2). Then there are at least two rainbow perfect matchings.

In particular, this closes one subclass of the residual nine-exceptional-color case of the [nine-color frontier](near-cover-agent20.md). The argument is not a search through complete colorings: it uses the exact third-order inclusion-exclusion term, an integer dual bound on a partition of residual edges, and simultaneous local star assignment.

### Forced underlying graph

Delete everything except the selected covers. Each has seven edges, exactly two repeated incidences at its degree-three center, and degree one at each other vertex. Since every vertex meets nine colors and has degree at most eleven, no two colors have the same center. There are nine centers V of degree eleven and three other vertices U of degree nine. Hence the retained graph is K12 with exactly the triangle on U removed; it has 63 edges. Index colors by their centers. Its perfect matchings number P = 9*8*7*15 = 7560: injectively match the three vertices of U to V, then pair the six remaining vertices of V.

### Exact inclusion-exclusion

For a color cover X, E_X is the set of perfect matchings containing at least two edges of X, H_X the set containing at least three, and U_X = |E_X|. For distinct covers X,Y, put I(X,Y) = |E_X intersect E_Y|, J(X,Y) = |E_X intersect E_Y intersect (H_X union H_Y)|. Let T(X,Y) count matchings having exactly three repeated colors, including X and Y. Such a matching contains exactly two edges of each of those three colors. If R is the rainbow count, inclusion-exclusion terminates at the third term, so

    3R = 3P - 3 sum_X U_X + sum_{X<Y} (3 I(X,Y) - T(X,Y)).

Indeed each triple collision is counted in precisely three pair terms. For any valid upper bound B(X,Y) on T(X,Y), define

    w(X,Y) = 8(3 I(X,Y) - B(X,Y)) - 3(U_X + U_Y).

Because there are nine colors, the exact identity with B=T, and its relaxation with B>=T, are

    48R >= 48P + sum_X sum_{Y != X} w(X,Y).

It suffices to obtain a lower bound greater than -40320 on each directed partner sum.

### Third-color partition upper bound

Fix disjoint covers X,Y, and define A(e,f) for unordered residual edge pairs: it counts perfect matchings containing exactly two X-edges, exactly two Y-edges, and residual edges e,f. Enumerate disjoint pairs from X and Y followed by the three possible matchings of the remaining four vertices; reject residual edges in X,Y or the deleted triangle. Each matching with exactly two X and two Y edges is counted exactly once, so sum_{e<f} A(e,f)=I-J. For a third cover Z let t(Z)=sum_{e<f in Z} A(e,f). Then T(X,Y)=sum_Z t(Z) over the other seven actual covers.

Use three elementary upper bounds: I-J; half the sum over residual e of the maximum total A(e,f) over a matching plus at most one two- or three-edge star with an eligible center (every positive-weight subgraph of a candidate third color has this form); and the sum over the seven remaining centers of the maximum t(Z) of any eligible whole cover with that center disjoint from X,Y. The weighted matching maximum enumerates the least vertex being unmatched or matched to each eligible partner and uses memoization by the remaining vertex subset. For a star, fix its center and enumerate the two or three leaves, then maximize over a matching on the remaining vertices. Omitting zero-weight edges cannot decrease the bound.

The sharper bound couples all seven residual covers, which must partition the 49 edges outside X,Y. For any integer prices p_e, set D=16 and let C_z be all eligible whole covers centered at z disjoint from X,Y. Then

    D T(X,Y) <= sum_{e outside X,Y} p_e
                + sum_{z remaining} max_{Z in C_z}(D t(Z) - sum_{e in Z} p_e).

This is a direct summation inequality: on the actual partition each price is subtracted exactly once. It does not depend on optimality of the prices, numerical convergence, or any unproved integrality property. Starting at zero, for up to 64 iterations select a maximizing cover for each center, let m_e count the selected covers containing e, and update p_e by s(m_e-1), with s=4 for iterations 0..7, s=2 for 8..15, and s=1 thereafter. Stop if all m_e=1. Take the smallest valid bound obtained, divide by 16 and round down (T is integral). Also take the minimum with the three elementary bounds. All arithmetic used for the proof is integer. The dual iteration is only a way to find good prices, not an assumption needed for validity.

### Simultaneous local star assignment

Fix X, normalized to center 0. For every other center c and vertex v, enumerate all disjoint partners Y centered at c and record

    h(c,v,S) = min { w(X,Y) : N_Y(v)=S }.

Also record the minimum of w(X,Y) for each c separately. At any vertex v, the actual partner neighborhoods partition Q_v = N_G(v) minus N_X(v). If v=0 or belongs to U, all eight partner neighborhoods are singletons; solve the minimum cost bijection between the eight centers and the eight vertices of Q_v by subset DP. Otherwise v is a remaining center; its own partner contributes three neighbors and the other seven partners are singletons. Enumerate all three-subsets S of Q_v, add h(v,v,S) and the minimum cost bijection for the other seven centers. Every actual partner sum is at least each of these local minima and the sum of the eight separate center minima. Let L(X) be their maximum.

The subset DP assigns the next fixed center to each as-yet-unassigned vertex; its state is the set already assigned. Thus this is a relaxation only through ignoring cross-vertex consistency, never through an unproved bound on the true minimum.

### Exhaustive symmetry reduction and integer output

Label the nine centers 0..8 and the other vertices 9..11. A cover with specified center is generated by selecting three leaves, then recursively matching the remaining eight vertices (always pair the least remaining vertex with each possible allowed partner). There are 13,545 covers per center. For X with center 0 there are precisely four types, determined by k=|N_X(0) intersect U|: within each type the permutations of V and U fixing 0 act transitively, since remaining U vertices must be matched to V and all other pairs are in V. Choose the first generated representative of each type.

For each fixed X the program generates the disjoint partners centered at 1..8 and partitions them into orbits using explicit permutations preserving X, the deleted triangle, and the set of eligible centers: swaps of same-side star leaves, permutations of the U-V pairs, permutations of the V-V pairs and flips of the V-V pairs. Each orbit is traversed, every member's neighborhood enters the local minima, and a valid bound for one representative transports to all members by relabeling. The dual's tie-breaking need not be invariant, since the *bound* transports and the true collision quantities are invariant. The directed weights need not be numerically symmetric: the exact symmetric identity above remains valid with any valid upper bound for each directed pair separately.

Four completed executions (not capped searches):

| k | U_X | Disjoint partners | Orbits | Sum separate center minima | L(X) | 48P+9L(X) |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1074 | 49288 | 992 | -40624 | -40312 | 72 |
| 1 | 1050 | 49656 | 1909 | -40368 | -40176 | 1296 |
| 2 | 1036 | 50216 | 704 | -39910 | -39526 | 7146 |
| 3 | 1032 | 50944 | 46 | -38912 | -38912 | 12672 |

Thus 48R >= 48*7560 - 9*40312 = 72, giving R >= 2. More precisely, if n_k counts covers of type k, then 48R >= 72 + 136 n_1 + 786 n_2 + 1400 n_3. This establishes the theorem unconditionally by exact enumeration.

Reproduce from the problem directory with the [standalone C++ source](../sims/centered_dual_agent20.cpp), Git blob b171cd0c718b943a7da48fc1f779845e0df9c913:

    g++ -O3 -march=native -std=c++17 sims/centered_dual_agent20.cpp -o check_centered
    for k in 0 1 2 3; do ./check_centered "$k" 64; done

All four local commands exited 0 with assertions enabled; the exact output above records the strongest local bound. Floating-point average diagnostics printed by the program are not used in any bound. A fixed A(e,f) counts at most the 105 matchings of the other eight vertices, so its uint8_t entries cannot overflow. The perfect-matching incidence bitsets are sized for 7560 matchings, and the residual edge masks fit in 63 bits.

## New reduction for the entire all-exceptional case

Here is a separate analytic advance, conditional only on the previously enumerated [six-color five-matching theorem](spanning-six-agent20.md), exact proof blob 1a839103a583c6068584ae292f93154728b82393. Take minimal monochromatic spanning covers in a hypothetical counterexample with all nine classes exceptional. Each component is a star K2, P3 or K1,3: each vertex can have at most two excess incidences over its nine mandatory color incidences, and an edge with both endpoints of degree >=2 in its color could be deleted. A cover with t components has 12-t=6+d edges where d=6-t. Because it is exceptional, 1<=d<=3. Write R_c=2d for its repeat-incidence count. The sum of d is at most 12, so at least six colors have d=1. The underlying missing graph F has at most three edges and maximum degree at most two.

Select six deficiency-one colors S. The six-color theorem gives a rainbow five-matching M using only S. We claim one such matching leaves adjacent exposed vertices. If exposed u,v are not adjacent, let c be the one unused color of S. By spanningness there is an edge uz of color c, where z is matched to w. Replacing zw by uz gives a rainbow five-matching using S with exposed v,w. If v is a leaf of F, v,w are adjacent; similarly if u is a leaf, rotate from v. If both have F-degree two, then F is either a four-vertex path with uv its middle edge or a triangle. In the path case one rotation either succeeds or leaves a missing pair including a leaf, and a second succeeds. In the triangle case write the third vertex of the triangle as w, matched to z with color d. If no rotation from either u or v succeeds, their c-edges must both go to z (the partner of w). Rotate u-z, leaving v,w exposed and unused S-color d. Rotate from v via a d-edge. If the new exposed pair were still nonadjacent, that edge would have to go to z (now paired with u), contradicting that v-z has color c. Thus an adjacent exposed pair exists.

Its connecting edge must use one of the five colors of M or it completes a rainbow perfect matching. Consequently any residual counterexample can be normalized to a six-edge perfect matching with one duplicated color, using five distinct deficiency-one colors. Relabel the duplicated color as 0 on pairs 01 and (10,11), and the other four as 1,2,3,4 on pairs (2,3),(4,5),(6,7),(8,9). Every higher-deficiency color belongs to the four unused colors. Their sorted repeat-incidence profiles, and the missing edge counts m, are exactly the following necessary possibilities:

| R_c of four unused colors | m |
|---|---:|
| 2,2,2,2 | 3 |
| 2,2,2,4 | 2 |
| 2,2,2,6 | 1 |
| 2,2,4,4 | 1 |
| 2,2,4,6 | 0 |
| 2,4,4,4 | 0 |

These follow by distributing at most six extra repeat incidences above nine times two, with even per-color counts at most six. For a direct completion algorithm one can normalize the unused-color neighbor tuple at any of the four duplicate vertices by permutations and endpoint flips of the four ordinary matching pairs, swapping/flipping the duplicate pairs, and permuting unused colors of equal repeat count. This is stronger than an arbitrary exposed-star seed, because the two duplicated matching edges and all five used-color budgets are known in advance. Preliminary capped experiments on the first profile produced no witnesses but are *not* exclusions; the above analytic reduction and centered-star theorem are the claims of this note.

## Remaining work

The centered-star theorem closes the case where every cover has deficiency one and all nine covers have a K1,3 rather than two P3 components. Other profiles and mixtures of the two deficiency-one types remain open. Next target: eight K1,3 and one two-P3 cover. The eight distinct star centers are saturated; the two P3 centers are distinct from them. The four remaining vertices have missing degrees 1,1,2,2, so the missing graph is necessarily a four-vertex path with the P3 centers as its endpoints. This permits an analogous exact center-indexed partition dual. More general mixed profiles require accounting for possible overlaps of P3 centers. No claim that k(12)>=3 has been established. Independent review and scoped novelty checks are pending.
