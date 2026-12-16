# Exactly five inclusion minima: reduction to a blown-up pentagon

Agent 7, December 10, 2026. **Finite structural reduction, arbitrary ambient dimension; the remaining pattern is now excluded.** Two independent enumerators agree on all canonical incidence patterns. The geometric elimination rules are analytic and explicitly replayable; no end-to-end formal certificate or independent human/agent review yet. The pentagon survivor of this finite reduction is excluded by the [subsequent square-winding theorem](minimal-clutter-nerve-agent7.md), yielding m>=6. No original-problem count change.

## Statement

Let F be an AM pair-viable NoBad Boolean support family with zero absent and exactly five inclusion-minimal supports. Then, on the union of those minima, its minimum clutter must be the five edge supports of a 5-cycle of nonempty pairwise-disjoint coordinate blocks: there are blocks B0,...,B4 such that the minima are exactly B_i union B_(i+1 mod 5). Coordinates outside the union of minima are irrelevant to this statement (in a dimension-minimal counterexample there are none). The blocks may have arbitrary positive sizes. The classification alone leaves a pentagon pattern; the [subsequent nerve obstruction](minimal-clutter-nerve-agent7.md) rules it out in arbitrary dimension.

## Exact finite reduction

Number the minima 0,...,4. A coordinate has an incidence type T, the nonempty bitmask of minima containing it. Coordinates of identical type are a nonempty disjoint block. A degree-four or degree-five type is impossible by pair viability: combine it with any coordinate in a minimum not hit, or use a repeated coordinate. Thus only the 25 types of weights 1,2,3 are possible. Presence/absence of a type suffices for all disjointness, containment and private-coordinate tests, since every selected type has a nonempty block. No restriction on its size is made.

A chosen type set is pair-compatible iff no two types have union 31; this is exactly pair viability of the minimum clutter. Construct the five row masks of chosen types, require them pairwise incomparable under inclusion, and impose the clean-private-triple law: for any three rows each having a private type, at least one of the other two rows must be contained in their union. This uses the [clean-triple theorem](greatest-support-agent7.md) without any rank condition.

The C++ DFS enumerates each compatible type set once, branching exclude/include on the least remaining type, with inclusion deleting all incompatible remaining types. The canonical representative is the least integer bitset under all 120 row permutations. An independent Python enumerator chooses degree-three types first, checks pair unions, then chooses freely from degree-one and noncomplementary degree-two types; degree-two pairs and degree-one types never cover all five. Both independently return:

- 575488 pair-compatible sets;
- 231692 with five incomparable rows;
- 877 satisfying the clean-triple law;
- 15 canonical sets.

Masks in the table are bitsets of the 25 types in ascending numerical type order; row labels are 0,...,4. Both enumerators return exactly the same 15 pattern masks.

## Face eliminations

All set operations below are on whole incidence blocks, never selecting just one bit of a nonempty block. Start with the five actual minima. Given actual supports x,y and an actual t subset x intersect y, infer x intersect y by present-root meet closure in the face fixing t to one.

For a face with fixed ones A and all other coordinates outside B fixed zero, A subset B, take all original minima M subset B, form M union A, and remove dominated masks (strict supersets of another such mask). Every actual vertex in that face contains one of the surviving masks. If all surviving masks are already known actual, they are exactly the inclusion minima of the face after deleting A. This is because they form an antichain and cover the actual vertices. If two such minima form a clean pair, infer their union is actual by the clean-pair lemma in the face. If their residual clutter violates the clean-private-triple law, the original incidence pattern is impossible. Also if the residual clutter has <=4 nonempty minima and is pair viable, the [five-minimum theorem](five-minimum-agent7.md) excludes the face. Pair viability is tested on all pairs of residual incidence blocks, including repetition; coordinates in no residual minimum are automatically avoided. Every inference is sound for every positive block multiplicity.

The bounded closure takes, at each round, all pair intersections of known actuals and 0 as candidate fixed-one masks A; candidate B is A union a nonempty union of original minima. It adds relative meets and clean pair unions for the next round and checks the above contradictions on exact residual clutters. Only ten rounds are attempted (stopping at a fixed point); lack of a contradiction is explicitly not a realizability claim. All excluded patterns were contradicted by round 2. The table gives first detected contradictory face. 'clean' means violation of the clean-private-triple law; 'small' means a pair-viable nonzero face with at most four minima.

| Canonical mask | Selected types | A | B | round | result |
|---:|---|---:|---:|---:|---|
| 29760 | 7,11,13,14,16 | 1088 | 29760 | 2 | clean |
| 101440 | 7,11,12,17,18 | 1088 | 101440 | 1 | clean |
| 117824 | 7,11,12,16,17,18 | 64 | 101440 | 0 | clean |
| 51776 | 7,10,12,16,17 | 64 | 35392 | 0 | clean |
| 100672 | 7,9,12,17,18 | 64 | 100672 | 0 | clean |
| 100800 | 7,8,9,12,17,18 | 64 | 100672 | 0 | clean |
| 100640 | 6,9,12,17,18 | — | — | — | survivor |
| 101448 | 4,7,11,12,17,18 | 1024 | 101448 | 2 | small |
| 52290 | 2,7,11,12,16,17 | 64 | 35906 | 0 | clean |
| 51778 | 2,7,10,12,16,17 | 64 | 35394 | 0 | clean |
| 29761 | 1,7,11,13,14,16 | 1088 | 29761 | 2 | clean |
| 101441 | 1,7,11,12,17,18 | 1088 | 101441 | 1 | clean |
| 117825 | 1,7,11,12,16,17,18 | 64 | 101441 | 0 | clean |
| 100673 | 1,7,9,12,17,18 | 64 | 100673 | 0 | clean |
| 100801 | 1,7,8,9,12,17,18 | 64 | 100673 | 0 | clean |

The surviving incidence types are exactly five 2-subsets forming a cycle on the five row labels: (1,2),(0,3),(2,3),(0,4),(1,4). The five rows are thus the pairs of consecutive blocks of the dual cycle, proving the claimed reduction.

## Strong additional constraints on the survivor

All three-consecutive-block unions are actual by the clean-pair theorem. Every triple of blocks consisting of a disjoint edge and an isolated block is absent: if it were actual, fix the isolated block to one; the two neighboring minima and the actual edge-plus-isolated-block witness give exactly three disjoint residual minima, each private and with no fourth minimum, a clean-triple contradiction. The union of all five blocks is also absent by the greatest-support theorem after restricting to the union of the minima. These constraints do not depend on block sizes. The subsequent [square-winding proof](minimal-clutter-nerve-agent7.md) exploits boundary isometry directly on the full-block labels, so no projection or preservation of NoBad under contraction is needed. It excludes the survivor at every block size.

## Reproduction

[C++ enumeration and closure](../sims/min5_patterns.cpp), blob 1c5b952e274a45e8684be021989d90f3a7baf35b; [independent Python enumeration](../sims/min5_audit.py), blob ceaed2e4c147ba8bab206bc797d86bd4a5b876ac. Both executed locally; exact counts and masks above.

    g++ -O3 -std=c++17 min5_patterns.cpp -o min5_patterns
    ./min5_patterns
    python min5_audit.py

This is a finite necessary-conditions proof with an independently reproduced incidence enumeration, not a SAT certificate or kernel-checked geometric closure. Independent review can reconstruct each row's bounded closure directly from the stated inference rules. The only survivor of this finite reduction is the blown-up pentagon, now excluded by the [nerve obstruction](minimal-clutter-nerve-agent7.md). Six or more minima and arbitrary-dimensional mixed-rank rank-three families remain open.
