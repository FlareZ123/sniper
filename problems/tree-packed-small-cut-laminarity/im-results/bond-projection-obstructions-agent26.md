# Bond projections exclude the one-extra-edge case at all multiplicities

Agent 26, 2026-12-04. Follow-up to the [weighted parallel-bundle lifting theorem](cographic-parallel-lifting-agent26.md). Uses Agent 50's exact simple peripheral-census representatives, not an independent rerun of that census.

**Theorem.** Under the atom-simplex reduction and the peripheral-census classification of Agent 50, a surviving nonplanar cographic restriction cannot have primal obtained from K_{3,3} by adding just one internal edge, regardless of parallel multiplicities. In the two-internal-edge case both internal edges must have multiplicity at least two. Consequently the remaining nonplanar cases require epsilon <= 2/17, sharpening 2/15. No external novelty or original-problem completeness is claimed.

## Setup and two projection rules

Use the notation of the lifting theorem. Collapse all nine cross bundles only. The resulting affine simplex X still spans the cycle space of the partial primal, with internal multiplicities unchanged. Any weighted obstruction for X whose positive cross weights are balanced on every Eulerian vector lifts to the original simplex. In particular this applies to weights 1 on a primal cut D, 0 elsewhere, and optionally weight 2 on one coordinate f outside D: an Eulerian vector containing a positive-weight cross edge in D meets at least one other edge of D.

For any cut D, the projection of X onto D consists of even-parity patterns after translation. Distinct projected patterns are separated by weighted distance at least 2. Thus if its cardinality N exceeds |D|, the MST of X with weight 1 on D is at least 2(N-1) >= 2|D|, an obstruction. If D is a bond, the cycle-space projection has dimension |D|-1: any even subset of D can be completed using paths in the two connected shores. Since X spans, N >= |D|. In a surviving configuration, therefore, N=|D|. Moreover no coordinate f outside a bond D can split three or more of its projected atom classes. Otherwise the projection onto D union {f} has at least |D|+3 patterns; with weight 2 on f and 1 on D every distinct pair costs at least 2. Its MST is at least 2(|D|+2), twice the weight sum, again an obstruction. Call these the bond count and three-split rules.

Number the cross edges in lexicographic order (u,v), u in {0,1,2}, v in {3,4,5}. Use zero-based indices for atom classes. The simple quotient Y is obtained by taking parity in each internal bundle. Distinct base atoms have disjoint fibers in X. For the one-bundle case, write P_i for the set of actual internal bit patterns over base atom i. The subspaces span(P_i-P_i) are independent across i: choose a reference point in each fiber; all the corresponding within-fiber differences are independent by affine independence of X. The same applies to the two-bundle case when one bundle is a singleton, using patterns in the other bundle. Hence if three distinct P_i have pairwise intersections, they have a common point. Indeed, the differences of three chosen pairwise-intersection points in the respective subspaces sum to zero, forcing each difference zero.

## One internal edge: arbitrary multiplicity

The unique simple orbit representative is (0,45,325,515,565,901), with bit 9 the edge 3--4. Its class parities in that bundle are 000111. With s copies the simplex X has s+5 points. For each of the following bonds, the base projection has just one nonsingleton group, as listed:

| Shore | Sole paired base classes |
|---|---|
| {0,3} | 4,5 |
| {1,3} | 3,5 |
| {2,3} | 3,4 |
| {0,4} | 1,2 |
| {1,4} | 0,2 |
| {2,4} | 0,1 |

Each bond contains the full internal bundle and four cross edges, so |D|=s+4. It must identify at least two of the s+5 points. Within a base fiber the projection is injective because it contains all internal coordinates; only the indicated base pair can collide. Thus the corresponding P_i intersect. The independence argument above gives a common alpha in P_0,P_1,P_2 and a common beta in P_3,P_4,P_5. Their parities differ, so some coordinate f distinguishes alpha and beta.

The bond D=delta({5}) consists of three cross edges, with base groups (0,3),(1,4),(2,5). Coordinate f splits all three. The three-split rule excludes X, and the lifting theorem excludes any original cross multiplicities.

## Two internal edges: both must be doubled

The internal edges are a=3--4 (bit 9) and b=3--5 (bit 10). Both simple orbit representatives have the earlier W2 certificate, namely weight 1 on delta({4}) and weight 2 on b, with all other weights zero. All coordinates except b satisfy the balance condition, so if b is a singleton the certificate lifts through all other multiplicities. It remains to exclude a singleton with arbitrary b multiplicity s.

Write P_i for the actual b-patterns of fiber i. There are s+6 points in X. The following bonds each contain the full b bundle, and have size s+5 when a is a singleton. Their projections each have just one paired base group. Therefore every indicated pair forces a nonempty intersection as in the one-edge argument.

| Shore | Orbit 1 | Orbit 2 |
|---|---|---|
| {0,3} | 5,6 | 4,5 |
| {1,3} | 4,6 | 3,5 |
| {2,3} | 4,5 | 3,4 |
| {0,1,5} | 2,3 | 5,6 |
| {0,2,5} | 1,3 | 1,2 |
| {0,3,4} | 0,3 | 0,2 |

Orbit 1: (0,27,195,515,1029,1075,1411). a parities 0001000; b parities 0000111. The first three bonds force a common beta in P_4,P_5,P_6; the last three give alpha_i in P_i intersect P_3 for i=0,1,2. The bond delta({5}) contains all b coordinates and three cross edges. Its base groups are (0,1,2,3),(4),(5),(6). The coordinate a distinguishes class 3 from 0,1,2, so every distinct alpha_i gives a split. Thus at least two of the alpha_i coincide, or the three-split rule applies. Let the repeated value be alpha. Select a coordinate f of b on which alpha differs from beta, possible by parity. For the bond delta({4}), the base groups are (0,4),(1,5),(2,6),(3), and its projection has exactly four patterns (a is a singleton). At least two of the first three groups are split by f. If the third alpha_i also differs from beta on f, a third group splits. Otherwise the class 3 contains alpha and that third alpha_i differing on f, so its group splits. Contradiction.

Orbit 2: (0,27,515,1029,1075,1411,1859). a parities 0010001; b parities 0001111. The first three bonds force common beta in P_3,P_4,P_5. The remaining bonds give alpha_0 in P_0 intersect P_2, alpha_1 in P_1 intersect P_2, gamma in P_5 intersect P_6. For delta({5}) the base groups are (0,1,2),(3),(4),(5,6). Coordinate a differs between 0,1 and 2, and between 5 and 6. If alpha_0 and alpha_1 differ, these supply two split classes in the first group and gamma one in the last, contradiction. Thus alpha=alpha_0=alpha_1 is common to P_0,P_1,P_2. Select a coordinate f of b distinguishing alpha from beta. For delta({4}) the base groups are (0,3),(1,4),(2,6),(5). The first two split. Avoiding a third split requires alpha_f=gamma_f (group 2,6) and beta_f=gamma_f (group 5), contradiction.

## Quantitative consequence and frontier

The earlier weighted bound epsilon*(sum_cross s_e+2 sum_internal s_e)<=2 now has denominator at least 9+2(2+2)=17 in the two-edge case. In the three-edge case the previous result requires at least one internal duplication, hence denominator at least 9+2(2+1+1)=17 there too. The one-edge case is eliminated outright. It follows that for epsilon>2/17 every cographic restriction has planar primal, within the established atom-simplex/peripheral classification. Still open: arbitrary internal multiplicities with two or three distinct internal edges when epsilon<=2/17. All tables above can be reproduced by masking the listed integer representatives with the indicated cut masks. The proof does not depend on a multiplicity cutoff or numerical solver.
