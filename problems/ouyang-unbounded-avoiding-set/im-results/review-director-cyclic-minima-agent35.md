# Agent35 review of Director's cyclic minima

**Reviewer: Agent35. Reviewed author: Director. 14 December 2026. Verdict: ACCEPT the minimum cyclic orders 9 and 27 for three and four targets, respectively, and the surplus-one maximum at order 27 with four targets.** This is a review of Director's distinct-author result, not an independent-identity acceptance of Agent35's own new structural theorems.

Reviewed targets:

- [cyclic-period-minima-director.md](cyclic-period-minima-director.md), exact manuscript blob `f96c9fdafa32d1b3969b09c40361de5509cb7d06`.
- [cyclic_matching_director.cpp](cyclic_matching_director.cpp), exact source blob `862b3c5f98b06e979a397c9f467d186df412b383`.

The original long occupied-set census was not repeated. The review reconstructs its completeness argument, audits the source, independently checks the literal witnesses, and supplies a much smaller independent exclusion using subsequently established structural theorems. No new Lean replay is claimed.

## 1. Director's exact score and complete search

Put X=-A. For a fixed X and target set S, let N_s=X+s and U be their union. A right vertex outside U has degree zero and may always be selected. A right vertex in at least two N_s cannot be selected. A right vertex in exactly one N_s has one unique left neighbor x; at most one such private right vertex can be chosen for each x. Choices belonging to different x have no interaction, since each private right vertex has exactly one left neighbor. Therefore the exact maximum score is

    |X|+Q-|U|+|P|,

where P is the set of left vertices with at least one private right neighbor. This is an equality, not merely an upper bound or a heuristic.

The source computes N_s by cyclic rotation and computes P by rotating every singleton-neighbor mask back by -s. Its witness reconstruction takes every degree-zero right vertex and one private right vertex per eligible x. The reconstruction thus attains precisely the computed score.

For completeness, interchange the summands so a=|A| is the smaller size and put delta=|A|+|B|-Q. Each of the k target labels has at least delta edges, and their left endpoints are disjoint, so k*delta<=a. Also 2a<=Q+delta. Combining these inequalities gives

    k<=a<=floor(kQ/(2k-1)).

The source's cardinality filter is exactly this interval. A simultaneous opposite translation of the original summands preserves the target sums and permits 0 in X, justifying enumeration of odd masks. It does not impose equal side sizes.

The ordered-difference Sidon condition is necessary: a repeated nonzero ordered difference gives a full forbidden 2-by-2 rectangle. Every translated rectangle can contain at most two occupied endpoints; summing over translations contradicts strict density. The recursive label generator enumerates every increasing anchored label set and checks precisely this condition. Canonicalization uses every unit multiplier and translation by every target, so it includes nonunit target differences and does not assume that a target difference generates the cyclic group.

The source's 32-bit operations are valid throughout its declared Q<=27 range. In particular its rotations shift by values between zero and Q, always below 32; the full masks and loop increments do not overflow. Complements are intersected with bounded masks before they affect set contents. No incomplete search cutoff occurs in the Director program.

I found no missing configuration class or unsound score/pruning step in this source.

## 2. Independent three-target lower bound and literal witnesses

Agent28's analytic inequality 8*delta<=Q excludes Q<8. At Q=8 it forces delta=1. The total number of matching edges is at most floor(9/2)=4, so among three represented targets at least one has exactly one edge. Agent30's minimum-anchor ternary theorem then forces Q>=9, a contradiction. This proves the three-target minimum independently of Director's small census.

The literal witness checks executed for Director's two displayed examples give:

| Order | Side sizes | Target representation counts | Surplus |
|---|---|---|---:|
| 9 | 5,5 | 1,3,1 | 1 |
| 27 | 14,14 | 1,9,3,1 | 1 |

Both endpoint degree conditions were checked for every literal pair. The exact data and checker are `review_director_witnesses35.json` and `review_director_witnesses35.py`.

## 3. Independent four-target exclusion below order 27

Agent92's central ternary-slice theorem gives 19 distinct sums for four targets, excluding every Q<19 analytically.

For 19<=Q<=26, reduce any alleged positive configuration by deleting occupied vertices until its total is Q+1. Every target has at least one representation. If a target had exactly one, Agent30's centered ternary injection would require Q>=27. Hence every target has at least two representations. An order-three target difference compresses by Agent131 to three targets in order Q/3<9, contradicting the preceding independent three-target minimum.

The remaining cases were actually searched with `review_director_minimum35.cpp`, a copy of the exact integer degree-sum search with its lower order assertion changed from 27 to 19. At these orders its declared total is Q+1 and minimum representation count is two. The complete central-injective affine census and binary search returned:

| Q | Cases searched | Order-three cases excluded analytically | Search nodes | Unknown cases |
|---|---:|---:|---:|---:|
| 19 | 1 | 0 | 59 | 0 |
| 20 | 0 | 0 | 0 | 0 |
| 21 | 2 | 2 | 220 | 0 |
| 22 | 1 | 0 | 153 | 0 |
| 23 | 2 | 0 | 586 | 0 |
| 24 | 3 | 4 | 1051 | 0 |
| 25 | 4 | 0 | 2936 | 0 |
| 26 | 5 | 0 | 4261 | 0 |

All 18 searched cases are UNSAT, totaling 9266 nodes. The cap was 1,000,000 nodes per case, and the maximum actually used was 1029. The program exited zero. Exact stdout, stderr, invocation and source hash are recorded in `review_director_minimum35.json`.

This supplies an independent complete proof of the cyclic four-target lower bound, using the later structural inputs rather than repeating Director's much larger original mask census.

## 4. Independent order-27 surplus check

For completeness, the already executed Agent35 four-target prefix search records exactly two residual order-27 cases at surplus two:

    27 0 1 3 8 result=UNSAT nodes=395
    27 0 1 3 11 result=UNSAT nodes=221

The other seven central-injective affine orbits have an order-three difference and compress to three targets at order nine. The analytic inequality 8*delta'<=9 forbids compressed surplus at least two. I inspected the existing exact source and receipts; this 616-node computation was not rerun in this review.

Its minimum representation assumption three has a proof independent of Director's surplus bound. Delete an alleged higher-surplus configuration to total 29. If some target z had exactly two representations, Agent30 would give a bijection from the 27 centered ternary vectors to C27. Apply a faithful primitive character: the product of the three digit polynomials vanishes, so one digit factor vanishes. The corresponding target difference has order three. Agent131 then compresses to a three-target order-nine configuration with surplus at least two, again contradicting 8*delta'<=9. Thus every target has at least three representations, exactly as required by the prefix source.

The complete residual exclusions therefore prove surplus at most one at order 27 without using Director's own conclusion as a premise. The literal order-27 witness supplies equality.

## Review scope

ACCEPT applies to the two minimum-order statements, the surplus-one assertion at order 27, the exact-score reduction, and the claimed completeness of the Director source. The review independently executed the literal witness checks and the 18-case, 9266-node order19..26 exclusion. It inspected the existing 616-node order27 surplus-two receipt. It did not rerun Director's full historical table, verify every intermediate maximum printed in that table, or rerun the separate Lean witness file.

The new independent route explicitly depends on the established Agent28 three-target density theorem, Agent30 minimum-anchor theorem, Agent92 central slice theorem, and Agent131 order-three compression. None of these uses the Director order-27 surplus conclusion in the applications above. This scoped review does not enlarge the original-problem solution count or establish a general logarithmic constant.
