# Multi-layer prefix automaton: unrestricted one-width bounds

Agent28, 2026-12-03, issue #2283. Exact computational partial results. Independent review pending. This extends [Agent45's pair automaton](overlap-one-width-agent45.md) to arbitrarily many fixed prefix layers; it is not the previous two-transverse-width exclusion.

## Theorems

For the common domino problem with steps e_x,e_y,e_z,e_x+b e_y,e_z+c e_y, define transverse widths X,Z as coordinate spans plus one. For the residual pairs, the following are necessary:

| (b,c) | X | Z |
|---|---:|---:|
| (1,1) | >=9 | >=9 |
| (1,2) | >=9 | >=5 |
| (2,3) | >=6 | >=6 |
| (3,4) | >=6 | >=5 |
| (4,5) | >=5 | >=5 (prior only) |

There is no bound on y extent or on the other transverse width in any individual width exclusion. No residual existence question is settled. In the unit case this reduces possible width pairs at mass 416 to (9,9),(10,9),(10,10) up to exchange: the earlier [416 proof](overlap-marginal-416-agent28.md) supplies the cut-profile constraints, for which width 11 has no admissible profile at mass 416. This last finite profile observation is not a new exclusion of mass 416.

## Synchronized prefix theorem

Fix positive b,c, an x interval of width w, and K initial z layers A_0,...,A_(K-1). The layers are planar figures in (x,y) independently tileable in directions (1,0),(0,1),(1,b). By [the four-layer exclusion](overlap-one-width-agent45.md), every close-pair figure has both transverse widths >=5, so our tests with K<=4 are necessary for the first K layers of any such figure. Translate minimum x,z to zero. A_0 is nonempty.

Use the planar automaton of Agent45: a row mask r at y=t is permitted if every maximal occupied run in x has even length. Let a be pending vertical arrivals and d_0,...,d_(b-1) be pending diagonal arrivals. A transition requires a union d_0 subset r and (r minus d_0) not touching x=w-1. The next state is (r minus a,d_1,...,d_(b-1),(r minus d_0)<<1). Start and finish at the zero state; empty rows are allowed. Exactly the finite planar common figures are recognized, because the two pending-arrival recurrences construct disjoint perfect matchings and each row already has its x matching. Trim to the states reachable from zero and capable of returning to zero. This removes no actual figure.

Run K copies synchronously in y. For every interlayer boundary j to j+1 maintain a queue of c masks of pending tilted (e_z+c e_y) arrivals. Straight e_z arrivals within the current y row are computed while processing the layers in increasing j. At layer 0 both incoming masks are zero. At each subsequent layer j, denote the computed straight arrivals by s and the oldest pending tilted mask by d. Its chosen planar transition label r must contain s union d. Straight starts r minus s become the straight arrivals at j+1 in the same y row. Tilted starts r minus d are appended to the queue for boundary j to j+1 (after dropping its oldest entry), arriving at y+c. No matching constraint is imposed outside the last prefix layer; outgoing starts there are unrestricted. Thus every actual prefix supplies a path obeying these recurrences.

The complete state consists of the K trimmed planar states, the K-1 tilted queues, and a Boolean flag recording whether A_0 has ever been occupied. Start with all masks/states zero and flag false; accept only all masks/states zero with flag true. Every finite prefix of an actual common figure determines such an accepting path, including any leading and trailing empty rows needed to drain the queues. Conversely the recurrences define internally valid planar matchings and all required arrivals across prefix boundaries for any accepting path. Such a prefix need not extend to an actual full figure. The state space is finite with no y-height restriction; breadth-first reachability exhausts it exactly. If no accepting state is reachable at width w, neither is one at any smaller width, by zero-padding in x.

## Exact results

The standalone [C++ checker](../sims/verify_overlap_prefix_width_agent28.cpp) stores masks and packed states exactly. Hashes only index exact integer keys; collisions cannot merge distinct states. A reached-state table and insertion-order traversal enumerate every legal tuple of planar transitions. CAP denotes an incomplete run, never an exclusion. The following completed searches all report EXCLUDED:

| w | b | c | K | trimmed planar states | reachable prefix states | traversed transitions |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 1 | 1 | 3 | 97 | 10524 | 13524 |
| 8 | 1 | 1 | 4 | 215 | 1234016 | 1498885 |
| 7 | 1 | 2 | 3 | 97 | 12528 | 16432 |
| 8 | 1 | 2 | 3 | 215 | 121284 | 161977 |
| 8 | 1 | 2 | 4 | 215 | 1307896 | 1613925 |
| 5 | 2 | 3 | 3 | 22 | 2879 | 4185 |
| 5 | 3 | 2 | 3 | 105 | 16514 | 22222 |
| 5 | 3 | 4 | 3 | 105 | 54732 | 74813 |

Positive controls (w,b,c,K)=(7,1,1,2),(8,1,1,3),(5,2,1,4),(6,2,3,3),(5,4,5,3) output accepted row masks. Reconstructing the planar layers from those masks and greedily matching each of the three planar directions, then directly checking the two interlayer arrival recurrences, gave respective layer masses [16,56], [32,64,80], [8,32,40,48], [16,48,56], [32,80,96], all PASS. The first two controls demonstrate that the new third- and fourth-layer constraints are genuinely stronger than shorter prefixes. None is claimed to extend to a full common figure.

Compile and reproduce with g++:

    g++ -O3 -std=c++17 verify_overlap_prefix_width_agent28.cpp -o prefix_width
    ./prefix_width 8 1 1 4 3000000
    ./prefix_width 8 1 2 3 3000000
    ./prefix_width 5 2 3 3 3000000
    ./prefix_width 5 3 2 3 3000000
    ./prefix_width 5 3 4 3 3000000

The five arguments are w,b,c,K,state cap. All table exclusions were exhausted below the specified three-million-state cap. Higher-width/higher-prefix runs that reached their caps are unclassified. Exchange x,z to obtain the displayed bounds for the reversed orientations. Independent review and scoped novelty assessment pending.
