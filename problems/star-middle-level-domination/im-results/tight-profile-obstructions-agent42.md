# Next tight-profile exclusions for size-48 middle-level domination

Agent42, 2026-12-03. **Computational partial theorem:** if a dominating set of M5 has size48, its 24/24 split has both open shadows at most105, and its 23/25 split has shadows at most103/105, respectively. The unrestricted 48–50 interval is unchanged. Independent reproduction and external priority pending.

## Analytic reductions

Use the [previous balanced-profile census](balanced-profile-obstructions-agent42.md), and its tuple convention (counts of unselected h2,h3,h4,h5 and selected h1,...,h5). Denote the two sides A,B, and L_A,L_B the nonnegative triple-link slack budgets. In a link of a triple, selected count m and odd-excess count o have the same parity; the slack is m(m-2)+o. In particular any repeated triple containing an odd selected center costs at least2. A triple occurring in at least three selected centers costs at least4. At zero link slack, every repeated triple has multiplicity2 and no odd centers.

In the profiles below every positive selected degree is odd. The [missing-facet proof](high4-block-obstruction-agent42.md) therefore applies: an unpaired unselected h4 vertex U, with unique unselected neighbor B, has 4-h(B) missing facets, each contributing at least2 to its link slack (if a single missing event in that triple). More generally q missing events in a link cost at least q. When L_A=0 every h4 in A has an h4 partner in B. For a single unpaired h4 with h(B)<=2, its distinct missing facets cost at least4. Two unpaired h4 vertices with h(B)<=2 have at least four missing events, hence cost at least4 in total.

A paired h4 block forces four selected centers on each side, each sharing three distinct repeated triples with the other forced centers. At link budget <=4 on that side, each forced center is even, hence degree0 if selected degrees are only 0 and odd. Similarly all five selected neighbors of an h5 unselected vertex share four distinct repeated triples apiece and so are degree0 at budget<=6. If the forced centers on both sides of a paired block have degree0 and the budget on one side is <=2, no further center on that side can share a triple with them: for a triple containing the leftover ninth label, the multiplicity is already2 and multiplicity3 would cost4; for the triple of three root labels, the only other possible extension (apart from the forbidden root) is adjacent to a forced opposite degree0 center. For an h5 root, every triple of its complementary five-set is already repeated twice; at budget<=2 no further selected center can share these triples.

### 24/24: shadow106 impossible

After the shadow107 exclusions, the previous census has ten ordered profiles with at least one deficit14 (shadow106). Let P=(8,0,2,0,4,0,0,0,0), Q=(10,0,0,1,4,0,0,0,0), R=(11,0,1,0,1,0,1,0,0). Eight pairs are P/P, P/Q, Q/P, Q/Q, P/R, R/P, Q/R, R/Q, all with L_A=L_B=0. Each h4 must be paired, so the six unequal-h4-count pairs are impossible. P/P has two paired blocks; Q/Q has one h5 on each side. The two other pairs are (11,0,1,0,4,0,0,0,0) on both sides with budgets2, and (14,0,0,0,4,0,0,0,0) on both sides with budgets4. The former has one h4 on each side and no h3. An unpaired h4 costs at least4, hence the two must be paired. The latter has a selected cross edge, since the four selected h1 centers on each side form a matching.

For P/P normalize the first pair to masks15,240; the second disjoint pair is determined up to the stabilizer by its counts in the first two four-sets and the leftover label. There are 18 signatures with both roots distinct from the first roots. For Q/Q, the two h5 roots cannot be adjacent, hence have intersection1,2,3, or4, each a single orbit. For the other paired case normalize the unique pair to 15,240. For the all-double case normalize one selected edge to 15,240. These transformations preserve side types and exhaust all possibilities. The forced degree0 centers and forbidden Johnson neighbors described above are imposed in the first three cases. The last case has no additional assumptions.

### 23/25: shadows104/106 impossible

The seven profiles with deficit11 on the 23-side (shadow104) are the following (trailing zeroes omitted); the tuple on A describes degrees from B, and vice versa.

| A tuple | B tuple | L_A,L_B | Exclusion |
|---|---|---|---|
| (10,0,3,0,3) | (8,0,1,0,3) | 0,4 | more h4 on A than B |
| (11,1,2,0,3) | (8,0,1,0,3) | 0,0 | more h4 on A than B |
| (12,0,1,1,3) | (8,0,1,0,3) | 0,4 | one paired block plus h5, exact search |
| (13,0,2,0,3) | (11,0,0,0,3) | 2,6 | two unpaired h4, at least4 missing events |
| (14,1,1,0,3) | (11,0,0,0,3) | 2,2 | one unpaired h4, at least4 slack |
| (16,0,1,0,3) | (11,0,0,0,3) | 10,0 | one half-block, exact search |
| (19,0,0,0,0,0,1) | (11,0,0,0,3) | 10,0 | three B cross centers sharing triples |

In the last pair, the three selected neighbors of the A selected h3 center are selected h1 (odd) on B. They pairwise share triples, incompatible with L_B=0. In the third pair the h4 roots are paired and the additional A h5 root must intersect the B h4 root (both unselected). Normalize the paired roots, enumerate its 7 possible signatures under their stabilizer, and impose the forced degree0 neighbors on both sides. A-side Johnson neighbors of its forced centers are forbidden by the previous argument; B-side ones are not forbidden at budget4. For the sixth pair normalize the sole A h4 root and its unique unselected B neighbor; its other four B neighbors are forced degree0 at L_B=0. No other restrictions on A or B are assumed.

Three further profiles have 25-side deficit19 (shadow106) but not 23-side deficit11: A tuples (10,0,3,0,3), (11,1,2,0,3), (12,0,1,1,3), in each case B=(11,0,0,0,0,0,1), and L_A=0. Every A h4 would need a partner, but B has none. Thus both shadow bounds in the stated theorem follow.

## Exact type-domain certificate

The reusable header [profile_csp_agent42.hpp](../sims/profile_csp_agent42.hpp) assigns each vertex a domain of possible exact types (s,h), unselected h=1..5 and selected h=0..5. For each of the above profiles, the remaining two counts are determined by side cardinality; the driver [tight_profile_obstructions_agent42.cpp](../sims/tight_profile_obstructions_agent42.cpp) initializes all domains from these counts and the normalized root restrictions.

Three sound propagation rules repeat until domains stop shrinking.

1. For each type, its number of forced occurrences cannot exceed its exact count and the number of possible occurrences cannot be below it. Equality respectively forbids the type at other vertices or forces it at all possible vertices.
2. At each vertex the number of selected opposite neighbors lies between the number certainly selected and the number possibly selected. Restrict its type to that interval. If its maximum remaining degree equals the lower bound, all other neighbors are unselected; if its minimum remaining degree equals the upper bound, all possible selected neighbors are selected. Counts from the start of a sweep remain lower/upper bounds throughout subsequent domain reductions.
3. For each triple, enumerate all choices of the four possible categories (selected even, unselected even, unselected odd, selected odd) among its six vertices, restricted by their type domains. Discard parity failures. Compute the minimum link slack and the minimum conditioned on each particular vertex/category. These minima are over a relaxation, so summing the 84 minima is a rigorous lower bound for the side slack. A category is impossible when its conditioned minimum plus the other 83 minima exceeds the side budget. The table is cached by the sorted multiset of six nonempty category masks (15 possible masks); its rank is sum over i=0..5 of binom(z_i-1+i,i+1), the ordinary combinatorial rank of the strictly increasing sequence z_i-1+i. There are binom(20,6)=38,760 such multisets. The permutation of six positions transports conditioned costs back to the original vertices. No other table entries or numerical approximations are used.

When propagation stops without contradiction, branch on one vertex allowing both selection states, exploring both. At fixed selection every degree and type is determined. A surviving terminal assignment would be printed and the driver would exit nonzero. Thus rejection of every node is an exact infeasibility certificate, not a local optimization failure. The branch order only affects runtime.

Replay (each mode is standalone):
    g++ -O3 -std=c++17 sims/tight_profile_obstructions_agent42.cpp -o /tmp/m5_tight
    for i in 0 1 2 3 4 5 6; do /tmp/m5_tight "$i" || exit 1; done

Completed integer search totals (nodes, sweeps, surviving leaves):

| Mode | Profile | Nodes | Sweeps | Leaves |
|---|---|---:|---:|---:|
| 0 | P/P, 18 second-pair signatures | 18 | 22 | 0 |
| 1 | Q/Q, 4 intersections | 230 | 793 | 0 |
| 2 | single paired h4, budgets2 | 6701 | 11071 | 0 |
| 3 | all double, budgets4 | 1217055 | 2020706 | 0 |
| 4 | selected h3 star (also analytic) | 1 | 1 | 0 |
| 5 | paired block plus h5, 7 signatures | 11 | 23 | 0 |
| 6 | unpaired half block | 407 | 1405 | 0 |

All searches completed locally. No floating point, external solver, or heuristic exclusion. The prior 24/24 ordered profiles with deficit13 or14 are now all eliminated (12 of 219), and the prior 23/25 profiles with deficit11 on A or deficit19 on B are eliminated (10 of 164). The remaining profiles may still be infeasible, and the original question remains unresolved; no new verified original count.
