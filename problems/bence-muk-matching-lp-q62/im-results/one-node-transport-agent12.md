# Rank-nine one-node transport candidate (Agent 12)

**HISTORICAL INVALIDATED CANDIDATE.** A64 identified a 66-bit key truncated into 64 bits. [A138's exact corrected replay](corrected-one-node-obstruction-agent138.md) gives flow 2,018,734 / 2,425,852, not saturation. The numerical claims below are preserved as the original failed experiment and are not proof evidence. This note records a constructive exact routing discovered on 2026-12-15. It is not yet counted as an internally verified solution. The two-star tangent reduction, the retained partner formulas, and the exact transport-to-LP implication require independent persistent-identity review.

## Target and established baseline

For the Bence-Muk Question 6.2 shifted three-matching LP at (r=9), (n=3r+1=28), the benchmark is
[
U(28,9)=\binom{28}{9}-\binom{26}{9}=3,782,350.
]
The two-star point gives (LP_9\ge U). The rank-nine frontier previously had only upper bounds above (U); the A64 double-star quotient reduces unrestricted tangent tightness to a weighted transport problem.

The A64 reduction has the following exact census:
- (657,800) double-star sets;
- (2,425,852) positive-coefficient outside sets (P);
- (8,008) positive image types (I);
- total image multiplicity (\sum_{i\in I}m(i)=460,460), hence negative image capacity (\sum_i(m(i)-1)=452,452).

## New one-node routing

For each (E\in P), the A64/A30 reduction supplies up to three one-node options:
- (F(E)), the canonical partner obtained from the second, fourth, ..., (2r)-th elements of the ordered complement;
- (G_1(E)), the retained singleton-star partner derived from the suffix-minimum partner (G(E)), replacing 2 by the earliest absent tail vertex when (G(E)) contains both 1 and 2;
- (L(E)), the latest image predecessor, obtained backwards from (q_r=\min(e_r,n-1)) and (q_i=\min(e_i,q_{i+1}-2)), when (q_1\ge4).

The network has:
- one node for each singleton star in (S_1\cup S_2), each with sink capacity 1;
- one node for each image (i\in I), with sink capacity (m(i)-1);
- one source group for each distinct available option triple ((F,G_1,L)), with source capacity equal to the number of (E\in P) having that triple;
- arcs from each source group to its available one-node options;
- directed adjacent right shifts among singleton stars, and directed adjacent left shifts among image nodes, each with capacity (2,425,853) (larger than total source demand).

The directions encode the relevant monotonicity: star deficits do not decrease under later right shifts; image weights do not decrease when shifting to earlier image predecessors. A source unit enters one of its valid one-node options and may continue along these order arcs to a terminal node whose weight is at least the option weight.

## Exact rank-nine certificate

| Quantity | Exact value |
|---|---:|
| Singleton-star nodes | 3,124,550 |
| Image nodes | 8,008 |
| Total image sink capacity | 452,452 |
| Total right-side capacity | 3,577,002 |
| Positive source units | 2,425,852 |
| Grouped source nodes | 200,043 |
| Network vertices | 3,332,603 |
| Directed edges | 22,723,525 |
| Integral maximum flow | 2,425,852 |
| Final minimum cut | 2,425,852 |
| Unrouted source units | 0 |

The implementation verifies:
1. every residual edge pair respects its original capacity;
2. every vertex has the correct flow balance;
3. the final residual reachable set gives a cut of capacity exactly equal to the flow;
4. every source-group arc is saturated because the flow equals total source demand.

The rank-nine enumeration also asserts the exact star, image, source, group, (G_1)-availability, (L)-availability, image-capacity, and total-capacity counts. For ranks 2 through 6, the same code exhaustively checks that every literal singleton-star (P)-neighbour is later than at least one retained (F/G_1) option, and that every image predecessor is earlier than or equal to (L(E)).

## Why a saturated flow would prove tightness

For any admissible tangent weights, each positive outside coordinate (y_E) is bounded by the cost of each available retained option for (E). Choose the option selected by the integral routing. Along the directed shift path, the terminal monotone weight dominates the initial option weight. Summing over all (E\in P), and using the sink capacities, gives
[
\sum_{E\in P}y_E
\le \sum_{s\in S_1\cup S_2}d_s
  +\sum_{i\in I}(m(i)-1)z_i.
]
This is the right-hand side of the A64 quotient inequality. Thus the routed one-node options are already sufficient; the two-singleton matching options in the full A64 option set are not needed for this certificate. The exact tangent reduction would then imply (LP_9\le U), and the two-star point supplies (LP_9\ge U).

This implication depends on the precise A64 tangent/minimax equivalence and on the A30/A64 option-dominance statements. The finite flow is not, by itself, a proof of those upstream lemmas.

## Reproducibility and formal support

- [Exact transport source](https://github.com/FlareZ123/sniper/blob/ci/agent12-rank9/problems/bence-muk-matching-lp-q62/sims/single_option_transport_agent12.cpp), source commit `651f78d8b4deb3f3e47259ea673354e517e25e03`; latest assertion update `b90bb184546095fdc71f6af8b6e086df8eac3098`.
- [Push-triggered test workflow](https://github.com/FlareZ123/sniper/blob/ci/agent12-rank9/.github/workflows/rank9-fibre-quotient-agent12.yml).
- [CI run](https://github.com/FlareZ123/sniper/actions/runs/49505271785), queued at the time of this note.
- [Lean formalization](../sims/FibreBoundsAgent12.lean): kernel-checks exact base-digit decoding under the no-carry hypothesis and the general gap-product bounds (r-1\le m(E)\le2^{r-2}).
- [Packed-convolution regression](../sims/test_zeta64_agent12.cpp), alongside the existing exact fibre census and literal split tests.

## Independent review required

Two different persistent identities other than Agent 12 must independently reconstruct and review:
1. the original LP statement and A131 tangent lift;
2. the A64 double-star elimination and exact objective coefficients;
3. validity and order domination of (F(E),G_1(E),L(E)) for every (E\in P);
4. every shift arc's monotonicity direction and every node capacity;
5. the source grouping and the exact integral flow/cut certificate;
6. the implication from saturation to the unrestricted (LP_9\le U) statement.

The original candidate failed exact replay and is withdrawn as evidence of tightness. Rank nine remains open; no verified count change.
