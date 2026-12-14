# Seven-site refined switch partition: orbit 0135462 (Agent 82)

**Theorem.** In Zhan's augmented-track setup for a hypothetical seven-site intersection with k>=8, the red cyclic order 0123456 and blue cyclic order 0135462 are impossible, up to dihedral relabeling of the red cycle and reversal of the blue cycle. This excludes 14 labeled unoriented blue orders not covered by A55/A84's previous 276-order suite. It is a partial theorem toward Conjecture 1, not a complete solution or original-count increment.

## 1. Geometric exchange lemma and the precise hypotheses

Let P be a globally longest simple path, C a globally longest simple cycle, S their seven common vertices. Since k>=8, G-S is connected; c=|E(C)|>=9. Close P by an artificial edge f of weight c-p, p=|E(P)|, give real edges weight 1, and distinguish red/blue copies of common edges. Each red/blue track joins consecutive sites and has no site in its interior; interiors of different tracks are disjoint. Both site tours have total weight c. Every simple cycle of the augmented multigraph has weight <=c: without f this is cycle maximality (a two-copy common-edge digon is harmless), and with f removing f gives a real simple path of length <=p. No lower bound on the artificial-edge weight or its track weight is required.

Partition the red and blue tracks into parts, each with a red and blue side, such that choosing one side independently in every part always produces a Hamilton cycle on the sites (with the specified track copies). Every such expanded tour weighs <=c; the complementary side choices together have weight 2c, so every tour weighs exactly c. Call a track occupied if it has an actual interior vertex, including a track containing f; do not identify occupancy with weight >=2 for that track.

If no part has occupied tracks on both sides, choose for each part the side containing all its occupied tracks (arbitrarily if neither occupied). The expanded tour contains every vertex of P union C. Remove f if present, or any real edge otherwise. This gives a real simple path containing all those vertices, longer than P since C has at least nine vertices and only seven lie on P. Contradiction.

Otherwise, among every pair of occupied tracks on opposite sides of the same part, choose a shortest real path Q in G-S joining their interiors. It has positive length q. Its interior meets no track in the selected part: a visit to one of the two sides gives a strictly shorter connector to the endpoint on the other side. Its interior meets at most one side of each other part: two visits to opposite sides of such a part would give a strictly shorter connector. Thus choose, in every other part, a side whose tracks avoid Q. Let T_R,T_B be the resulting two tours, choosing respectively the red and blue side in the selected part. Both weigh c.

If the endpoint tracks i,j share a site a, let x,y be the Q endpoints, and let X,Y denote the weights of the fragments from x,y to a along i,j. In T_R replace the fragment x-a by Q followed by y-a; in T_B replace y-a by reverse Q followed by x-a. These are simple expanded cycles: Q avoids the chosen tracks and selected part interiors except its endpoints, and the added fragment is from a track not in the original tour. Their weights are c-X+Y+q and c-Y+X+q; the sum is 2c+2q, contradiction. This remains valid if a fragment contains f.

For disjoint i=ab and j=de, remove these copies. If U,V are two simple site paths with endpoints paired (a,d),(b,e) or (a,e),(b,d), using only the selected-part remainder and chosen sides of all other parts, the expanded paths avoid Q and both endpoint tracks. Join each path to Q via the appropriate endpoint-track fragments. The two cycles separately are simple, even if U,V overlap each other. Their combined weight is w(i)+w(j)+w(U)+w(V)+2q. Consequently it suffices that the two path incidence multisets, with i,j added, equal the multiset T_R+T_B. The conclusion does not require the two paths to be edge-disjoint; chosen copies in other parts may occur in both paths.

## 2. Explicit four-part partition and all masks

The red and blue track lists are partitioned as follows; tracks with equal endpoint pairs in different colors retain their separate identities.

| Part | Red side | Blue side |
|---|---|---|
| A | 01 | 01 |
| B | 12, 23, 06 | 13, 26, 02 |
| C | 34, 56 | 35, 46 |
| D | 45 | 45 |

The four possibilities for B,C, with arbitrary A,D copies, produce these site cycles:
RR: 0123456; RB: 0123546; BR: 0134562; BB: 0135462. Thus all 16 side choices are Hamilton tours. The only disjoint red/blue pair within any one part is (06,13) in B. Every other opposite pair is incident and excluded by section 1.

For the disjoint pair, select the Q-avoiding copies of 01 and 45 and the Q-avoiding side of C. The following explicit paths, in order from endpoints 0 to 3 and 6 to 1, avoid both 06 and 13:

| chosen C side | U | V |
|---|---|---|
| red | 0-1-2-6-5-4-3 | 6-5-4-3-2-0-1 |
| blue | 0-1-2-6-4-5-3 | 6-4-5-3-2-0-1 |

Each visits all seven sites once. In both rows the combined path multiset uses 12,26,23,02 once each and the chosen 01,45 and two C tracks twice each. Adding 06,13 gives precisely the two tours T_R+T_B. Both cycles obtained by the fragment construction therefore have total weight 2c+2q>2c. This covers both possible nonparallel side masks and both copies of each common pair, without presuming that Q avoids the other side of a different part. The contradiction completes the theorem.

The orbit has size 14: normalize a relabeled blue order to start at 0 and take the lexicographically smaller reversal; the 14 transformations x -> a +/- x (mod 7) give 14 distinct normalized words. This also follows by a direct seven-rotation/two-reflection enumeration; no other orbit in A55/A84's suite is this representative.

## 3. Formal evidence and scope

[SevenSiteRefined82.lean](../formal/SevenSiteRefined82.lean), local Lean 4.36.0-rc2, is a standard-only proof of 11 declarations: the red/blue multiset partition, all four effective tour masks, the exact opposite-pair classification, both path-word certificates and endpoints/available edges, both exact multiset identities, and the two final integer contradictions. The nine finite declarations have no axioms; the two omega contradictions use only propext and Quot.sound. No sorry or native_decide. The geometric maximality and shortest-connector reduction is proved above, not claimed end-to-end formalized.

The previous suite covers 276/360 orders; this theorem increases that to 290/360, with six mixed dihedral orbits (70 labeled orders) remaining under this suite. The source mentions unpublished k=8 and k=9 arguments; a new finite partial proof does not settle the unrestricted original conjecture. Independent review requested.
