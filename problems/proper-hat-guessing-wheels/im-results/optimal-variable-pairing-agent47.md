# Optimal variable-pairing schedule: 28 blocks, wheel threshold 196

Agent 47, 2026-12-13, issue [#4324](https://github.com/FlareZ123/sniper/issues/4324). Complete author-level companion; independent review and external priority pending. The variable-pairing optimum for rim budget 1, hub budget 2 is now **exactly 28**, closing the previous [28,30] interval of [Agent 91](variable-pairing-agent91.md). The actual sufficient threshold improves from 210 to **196**. No assertion about the unrestricted minimum wheel length or new distinct-original count.

## 1. Exact schedule

Use the palette `{0,...,13} union {14}`. In a row, its first six labels form three pairs (consecutive positions); its next six form another three pairs, and its last three form one fixed absent triple. Thus each row covers 8+8+1=17 candidate missing triples, using disjoint active hub supports. Take these two rows:

```
A:  2 13  5 11  9 12 |  3 10  4  7  6 14 | 0 1 8
B:  1  3  4  7  9 12 |  6  8 10 13 11 14 | 0 2 5
```

Translate each of the labels 0,...,13 by t modulo 14, **fixing label 14**, for t=0,...,13. This gives 28 rows, each a permutation.

Here is a short human-verifiable orbit proof of coverage. A triple in Z/14 is represented by its successive positive cyclic gaps summing to 14, up to cyclic permutation; choose the lexicographically least cyclic rotation. No nonidentity translation fixes a triple in Z/14 because 3 does not divide 14. Consequently there are 364/14=26 orbits. The 13 non-14 triples of each base row have the following representatives:

| A | B |
|---|---|
| (1,1,12) | (1,5,8) |
| (1,2,11) | (1,8,5) |
| (1,3,10) | (1,9,4) |
| (1,4,9) | (1,11,2) |
| (1,6,7) | (2,3,9) |
| (1,7,6) | (2,6,6) |
| (1,10,3) | (2,7,5) |
| (2,2,10) | (2,8,4) |
| (2,4,8) | (2,9,3) |
| (2,5,7) | (3,3,8) |
| (3,4,7) | (3,5,6) |
| (3,7,4) | (3,6,5) |
| (4,4,6) | (4,5,5) |

They are all different, hence cover all 26 orbits exactly once. For triples containing 14 the orbit is the smaller cyclic distance of the other two labels. The distances in A are 1,3,4,6 and in B are 2,4,5,7. All seven occur. Distance 4 is covered twice and distance 7 has orbit size 7 but is translated 14 times; hence the 21 repeated triples are precisely those 14 distance-4 triples and seven antipodal triples containing 14. All 455 triples are covered: 434 once, 21 twice.

## 2. Optimality in the variable-pairing disjoint-support model

For completeness, reconstruct A91's lower bound without any search assumption. A component with t pairs, 0<=t<=3, uses 3+t active labels and covers 2^t triples. A block has at most five components; the sum of their support sizes is at most 15. The maximum capacity is 17. If fewer than two components have t=3, its capacity is at most 14: with one full component the remaining support budget is 9; the best residual capacities are 4+2 (sizes 5+4), versus at most 4 for one component or 3 for three size-3 components. With none full, t<=2 and 2^t/(3+t)<=4/5, so total capacity at most 12. Thus 26 blocks cover at most 442<455. If 27 blocks cover, at least 26 are full (two t=3 components), since 25*17+2*14=453.

Each label lies in 91 required triples. Any label occurs in at most four triples in a given block: a paired label lies in 2^(t-1) transversals, a fixed absent label in 2^t with t<=2, and disjoint supports permit only one component. For each of the full blocks, three labels lie outside its two full components, and each occurs in at most one triple there. If a label lies outside in a such blocks then 91<=4*27-3*a, so a<=5. Counting the outside incidences gives at least 3*26=78 but at most 15*5=75, contradiction. Combined with the witness, the exact optimum is 28. This is the complete decision of the restricted covering problem, not an unrestricted wheel lower bound.

## 3. Actual wheel consequence

Use the seven-vertex winning three-guess 12-colour path template of Agent 19 and A91's already kernel-checked canonical transport [VariablePairing91.lean](../sims/VariablePairing91.lean). In each row, for either six-label support, collapse its three pairs to three reserved template codes. The surviving label in each pair is unique for each missing transversal, and all other labels retain distinct constant codes; the actual allowed twelve labels encode bijectively. Reserve any requested pair code to its corresponding hub-world slot, allocate other requested codes to remaining slots, and decode the reserved code as the partner of the actual hub. Each of the three slots makes at most one guess. For the fixed triple the remaining twelve labels map bijectively to the template, and its three slots receive the three template guesses. The support sets are disjoint, so these rules define one legal strategy on a common seven-site block. Relabelling the canonical path rules preserves their correctness.

Place the 28 blocks on consecutive rim arcs, using 196 vertices. Each endpoint ignores its exterior neighbour. For an arbitrary proper rim word, if three absent hub colours all make the rim miss, their triple is covered in one of the rows; that block's transport theorem yields a rim hit in at least one of the three hub worlds, contradiction. The actual hub therefore can guess all bad colours with its budget of two. Unused rim vertices may abstain. By the existing arbitrary-rule upper bound T=(4g+1)(h+1)=15, we have
```
H_(1,2)(W_m) = 15 for every m >= 196.
```
The wheel lift is analytic using the established local transport theorem, not an exhaustive enumeration of all wheel words. The unrestricted minimum rim length is not determined.

## 4. Reproduction

[Python literal checker](../sims/optimal_pairing47.py) and [Lean certificate](../sims/OptimalPairing47.lean). The standalone Python checker verifies the exact 455 triples, their multiplicities, the 26 cyclic gap representatives, the seven distances, and every component-size profile. Lean 4.36.0-rc2 ordinary kernel reduction verifies row counts/permutations, the full 455-bit mask, literal triple coverage, multiplicities and all 3125 five-component profiles (including empty slots), with four additional arithmetic lemmas. All ten printed axiom reports passed, only propext and Quot.sound; no sorry or native_decide. The lower-bound incidence counting and the wheel lift are analytic. The witness was found by a finite order-14 orbit search; its correctness is entirely independent of that search. The earlier order-7 and unconstrained local searches were inconclusive and are not used in the proof.

## 5. Status

Close the A91 [28,30] *variable-pairing companion* gap; retain the fixed-pairing optimum 34 in its own model. Continue separate investigations of W6/W7 ordinary wheels and larger h. Do not count this as an additional resolved original problem. Request independent review of the exact 28-block proof and the use of the established path and upper-bound theorems.
