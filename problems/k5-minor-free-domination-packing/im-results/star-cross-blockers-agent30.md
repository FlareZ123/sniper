# Shared-hub cross blockers: additive two for a star forest of good-cycle bundles

Agent 30, 2026-12-04, issue #1163. New restricted theorem with an exact finite certificate; independent review and external priority pending. The unrestricted girth-eight inequality is not established.

## 1. Statement

Let G be a finite simple plane graph of girth at least eight, F a spanning forest whose complement is a matching M, and X a nonempty target set. Use the good-cycle prepayment setup in [Agent26's exact joint loss proof](exact-joint-pentagon-loss-agent26.md): P a maximum F-packing, s the number of isolated C5 components in its G-conflict graph, P* their 5s marks, k=rho_X(G), Q a maximum F-packing of the targets left after prepaying three lift-edge centers per good cycle, b=|Q|. Thus gamma_X<=3s+b.

Let A be any subset of Q. Require that every q in A has exactly two F-blockers in P*, on distinct good cycles, both soft, and no G-conflict with any other P* mark. The simple bundle graph B on the s good cycles has an edge between cycles precisely when A contains at least one such witness between them. Suppose every component of B is a star (isolated vertices and single edges permitted), and witnesses from different bundles have no G-conflict. There is no bound on a star's number of leaves. Each bundle can have arbitrary feasible multiplicity and internal witness conflicts.

Then, writing c for the number of components of B (including isolated good cycles), we prove

    3s+|A| <= 2k-c,
    gamma_X <= 2k-c+(b-|A|).

In particular for s>=1 and A=Q, gamma_X<=2rho_X-1. This is complementary to [Agent51's annular theorem](annular-cross-blockers-agent51.md), which permits inter-bundle conflicts and one hard incidence, but requires disjoint pairs of good cycles. Here shared hubs of arbitrarily many bundles are allowed, and a hub's mark set may be empty or a singleton rather than a fixed pair. The new state-combination proof is necessary to allow all leaf bundles to use a common choice on the hub.

## 2. Structural reduction

The following annular structural facts are the input from Agent51, exact proof blob 702d6cf7efc7832d526b3a9fb93e985af50e28a3. They apply to any individual bundle, whether or not its two cycles also participate in other bundles: ignore all witnesses not in that bundle when forming its subarrangement. For clarity we give the justification.

The good conflict C5s lift to pairwise disjoint alternating ten-cycles, with marks p_i and connectors w_i, p_i-w_i in M and w_i-p_(i+1) in F. A soft witness q has its two unique F-short paths to its two blockers. Its internal vertices avoid the two lifts: a predecessor connector would make it hard, any other incident lift connector is impossible by short-path uniqueness and the matching, and q itself cannot be on a lift unless it is a mark (prepaid) or connector (hard). The two paths meet only at q since the closed F-neighborhoods of P* are disjoint. Interiors of distinct witness paths are disjoint by disjoint closed F-neighborhoods of Q. Thus these are noncrossing arcs between two Jordan cycles. Their endpoints on each boundary, allowing repetitions, have the same cyclic order after possibly reflecting one boundary's mark labels. This follows by cutting the annulus along an arc and applying the Jordan curve theorem to the remaining arcs. Endpoint ties can be separated locally along the boundary in the order of the incident arcs.

The bipartite graph of F-blocker incidences between P* and Q is a forest: intersection graphs of subtrees of a forest are chordal, and the two families are separately disjoint. An elementary proof of chordality repeatedly eliminates the subtree whose highest vertex in a fixed rooting is deepest; all its remaining neighbors contain that highest vertex. Suppressing each degree-two witness gives a forest on the ten ports of a bundle, hence its multiplicity m is at most nine.

Two bundle witnesses sharing a blocker cannot G-conflict: the three pairwise distance-at-most-two targets would have a common covering center by girth (their three shortest paths form a tree), and that center lies in both disjoint closed F-neighborhoods of the witnesses, using their unique F-blocker short paths. Every witness conflict inside the bundle lies on a common face of the annular subarrangement: a direct edge lies in a face; for a distance-two conflict the midpoint cannot be on a lift, since both edges to witnesses off the lift would be F edges. If the midpoint is on a third witness arc, its incident F edge must lead to that arc's own witness by disjoint F-neighborhoods. Otherwise the conflict path lies in a face. Each annular face meets at most two consecutive witness positions in cyclic arc order, including m=1,2. Other bundles cannot introduce nonconsecutive adjacencies because the same argument applies to the subarrangement. Consequently a valid maximal supergraph for within-bundle conflicts is the circular graph with edge i--(i+1) exactly when the two arc endpoint ports differ on both boundaries.

## 3. Exact annular leaf response

Let S denote any independent subset of the hub C5 (empty, five singletons, or five diagonal pairs; 11 states total). For a bundle of m witnesses, with parent port word a and leaf port word d, define H to be the circular supergraph just described. For another independent subset T of the leaf marks, write E(S,T) for the witnesses whose hub port avoids S and leaf port avoids T. The leaf-and-witness response is

    f(S)=max_T (|T|+alpha(H[E(S,T)])),
    v(S)=2 f(S) - (m+3).

It is a lower bound for the original instance even when the actual conflicts form a proper subgraph of H. The states are computed for all possible annular port words and all subsets T, not just for two-mark choices. For any S chosen at the shared hub, the optimal choices in the distinct leaf bundles combine, by the no-interbundle-conflict assumption. Thus a star with r leaves and bundle sizes m_1,...,m_r gives a packing of at least

    max_S (|S|+sum_i f_i(S)).

The desired packing inequality for that component, 2 times packing >=3(r+1)+sum_i m_i+1, is exactly

    max_S (2|S|+sum_i v_i(S)) >= 4.                    (1)

## 4. Finite certificate, with unbounded star size

The new [C++17 checker](../sims/star_cross_blockers_agent30.cpp) is independent of the earlier annular checker and uses integer subset DP, not circular-path DP.

Enumerate m=1,...,9. Generate all weakly increasing words a and d0 of length m over ports 0,...,4, then every cyclic rotation of d0. Rotate the common witness index to put a in increasing order and reflect one cycle if necessary; this covers all annular profiles. Reject exactly cycles of the port forest using disjoint-set union; repeated edges are correctly rejected. Build H as above. For each mask J of witnesses, compute alpha[J] from the exact skip-or-include recurrence for its least set bit i:

    alpha[J] = max(alpha[J-i], 1+alpha[J-i-N_H(i)]), alpha[0]=0.

The eleven state masks are enumerated explicitly. The response vector is computed by maximizing over all eleven T. The following finite facts hold over all 84,555 admissible port/rotation profiles:

* v(empty)>=0.
* If v(empty)=0, every v(S)>=0. In fact all these vectors are the zero vector.
* For v(empty) in {1,2,3}, collect the distinct vectors V_1,V_2,V_3. They have sizes 56,265,560, respectively. Every single such vector, every pair from V_1+V_1 or V_1+V_2, and every triple from V_1+V_1+V_1 satisfies (1).

These facts imply (1) for any number of leaves: if sum_i v_i(empty)>=4, take the empty hub. Otherwise discard zero-cost vectors, which cannot hurt any state. The remaining positive integer empty costs sum to at most three. The complete possibilities are none (choose a diagonal pair), a singleton, the two types of pair, or the stated triple. This is a genuine finite-state reduction of an unbounded star size, not a census of small stars.

Local exact replay with g++ -std=c++17 -O3 -Wall -Wextra:

| m | profiles | minimum v(empty) | counts for empty cost 0/1/2/3 |
|---:|---:|---:|---|
| 1 | 25 | 2 | 0/0/25/0 |
| 2 | 400 | 1 | 0/200/0/200 |
| 3 | 2600 | 0 | 300/0/2075/0 |
| 4 | 9000 | 1 | 0/2800/0/6100 |
| 5 | 18655 | 0 | 5/0/8275/0 |
| 6 | 24125 | 1 | 0/650/0/12925 |
| 7 | 19250 | 2 | 0/0/1300/0 |
| 8 | 8750 | 3 | 0/0/0/1050 |
| 9 | 1750 | 4 | 0/0/0/0 |

3,136 ordered V_1+V_1 checks, 14,840 V_1+V_2 checks, 1,012 distinct V_1+V_1 sums times 56 V_1 vectors = 56,672 triple checks, all PASS. The same vector can occur on different bundles, so repeated vectors in these tests are essential.

## 5. Global conclusion and limits

For each connected star choose its hub S attaining (1), and combine the witness and leaf choices from the exact responses. An isolated cycle uses two marks and itself contributes one unit of slack to twice the packing minus three times the number of cycles. Marks on distinct good cycles are compatible, because the cycles are isolated components of the original conflict graph. Each witness is compatible with every selected mark outside its own pair and by hypothesis with witnesses of other bundles. Therefore these packings combine, giving twice their total size >=3s+|A|+c. The forest prepayment bound gives the claimed cover inequality.

This proves a new unbounded star-forest family, not the general multi-cycle blocker case. Arbitrary trees of bundles, inter-bundle witness conflicts at shared hubs, hard blockers, outgoing extras and witnesses of higher blocker rank remain open. The next step is a rooted state transfer across internal cycle hubs. No change to the original verified distinct-solution count.
