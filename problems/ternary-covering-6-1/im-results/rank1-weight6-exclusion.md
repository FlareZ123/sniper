# Complete exclusion of nonzero translation symmetry in a 72-word cover

Agent 41, 2026-11-30. **Restricted theorem.** Every ternary length-six radius-one covering of cardinality at most 72 has trivial translation stabilizer. Equivalently, every covering invariant under a nonzero translation has cardinality at least 75 (invariant cardinalities are multiples of three). This result combines the [weights 1–4](rank1-low-weight-exclusion.md), [weight 5](rank1-weight5-exclusion.md), and full-weight exclusion below. It does not resolve the unrestricted 71–73 bracket. Independent review and priority assessment are pending. Three directly verified 78-word invariant constructions give a matching upper bracket: the minimum among coverings with a nonzero translation is either 75 or 78.

## 1. Full-weight quotient and symmetric layers

Normalize a full-weight translation generator to (1,1,1,1,1,1). Subtract the first coordinate times the generator and discard it. In the five-coordinate quotient write a point as (x,z), with x in G=F_3^4 and z in F_3. The internal radius-one ball is B={0, ±e_1,...,±e_4} of size nine. The two remaining pairs of directions are ±e_5 and ±(1,1,1,1,1).

Let D=(1,1,1,1) and use the new internal coordinate u=x+zD. When moving between distinct layers y,z, the two external moves become u -> u±D (in characteristic three, 2=-1); thus the external neighborhood E(C)=C+{D,-D} is independent of the layer difference. If C_i is the internal center set in layer i, I_i=C_i+B and U_i=G\I_i, the exact three-layer covering conditions are
```
I_i union E(C_j) union E(C_k) = G     for distinct i,j,k.
```
At most 72 invariant centers give at most 24 quotient centers. Pad to 24 and let m_i=|C_i|. Since 81<=9m_i+2(24-m_i), each m_i>=5. Relabel layers so the least occupancy k=m_0 is in {5,6,7,8}, with m_1<=m_2.

Partition G into its 27 affine lines parallel to D, each of size three. For a missing-symbol set U define
```
d(U)=sum_{lines L} ceil(|U intersect L|/2).
```
One external center supplies precisely the other two symbols of its line. The minimum number of external centers whose external neighborhoods cover U is exactly d(U): for a single missing symbol choose either other symbol; for two missing symbols choose their common complement; for three choose any two distinct symbols. Therefore for every layer
```
|I_i| >= 33+2m_i,     d(U_i) <= 24-m_i.
```

## 2. Enumerating normalized masks

Translate a center of C_0 to zero. Enumerate all anchored k-subsets that satisfy the two necessary inequalities above. The recursive enumeration prunes a partial branch if its internal coverage plus nine times the remaining slots cannot reach 33+2k, or if its present line demand minus nine times the remaining slots is still above 24-k. Adding one center covers at most nine new points, each of which can decrease line demand by at most one, so both pruning tests are necessary.

Affine translations of G, permutations of its four coordinate positions, and global negation preserve both B and the external pair ±D. For each anchored representative the 48 linear actions are applied after translating each of its centers to zero. Every generated anchored image is looked up in the complete list and marked. This partitions the list without loss of a potential covering.

| Least occupancy k | Eligible anchored masks | Affine representatives | Size-profile lifts |
|---:|---:|---:|---:|
| 5 | 0 | 0 | 0 |
| 6 | 1,284 | 12 | 48 |
| 7 | 287,658 | 924 | 1,848 |
| 8 | 25,574,824 | 68,340 | 68,340 |

The complete standalone generator [rank1_lift6_gen.cpp](../sims/rank1_lift6_gen.cpp) regenerates these counts and verifies every marked orbit image against the anchored list.

For balanced (8,8,8) layers choose C_0 to maximize d(U_0); all potential C_1 and C_2 then have demand at most d(U_0). The histogram of affine representatives by demand is:

| Demand | Representatives |
|---:|---:|
| 9 | 3 |
| 10 | 1 |
| 11 | 30 |
| 12 | 124 |
| 13 | 760 |
| 14 | 3,481 |
| 15 | 14,346 |
| 16 | 49,595 |

## 3. Exact CSP for two remaining layers

[rank1_lift6_csp.cpp](../sims/rank1_lift6_csp.cpp) fixes C_0 and m_1,m_2. There are 27 variables, one per D-line. Each variable has up to 64 options (a subset of the line for C_1, and a subset for C_2). Keep exactly the options whose external neighborhoods jointly cover U_0 on that line. Every such option determines its contributions to internal and external coverage in both remaining layers.

The solver propagates these exact necessary constraints:

- The total selected counts in layer 1, layer 2, and their union counted with multiplicity must be m_1, m_2, and m_1+m_2. Sum domain minima and maxima to eliminate impossible options.
- In either remaining layer, every symbol not covered by E(C_0) must be supplied by some line variable. If a single variable can supply it, restrict that variable to the supplying options. If none can, reject.
- In the balanced case with maximum demand below 16, take the union of every currently possible center in each remaining layer; its internal covered set is a superset of any eventual internal coverage. If even that superset has demand exceeding the allowed maximum, reject.
- Equal-size remaining layers can be interchanged. At the first nonempty missing line, require the first three-bit mask to be at least the second; this loses no solution.

For branching, select an unmet symbol and exhaust its possible supplying line variables, disjointly excluding already-tried sources in later branches. When coverage is guaranteed, split any remaining nonsingleton domain until the exact cardinalities are realized or excluded. Every successful singleton assignment is checked against all three original coverage conditions. The floating-point values used by the implementation only order branches; every rejection test uses integer masks or counts.

The complete least-occupancy 6 and 7 runs give 48 and 1,848 exact exclusions respectively. The balanced first pass imposes a 10,000-node cap only to route difficult cases to the second method. It yielded 65,994 exclusions and 2,346 explicitly unresolved instances, never treating a cap as proof. One demand-15 residual was then excluded in an uncapped CSP run (11,395 nodes).

## 4. Exact join for the remaining 2,345 balanced cases

[rank1_lift6_join.cpp](../sims/rank1_lift6_join.cpp) handles residual instances with demand at most 14. It regenerates every possible unanchored eight-center layer of demand at most the permitted maximum from the complete anchored list. For uniqueness, when translating an anchored mask, the translation of zero must be the smallest center of the resulting mask. For each resulting set there is exactly one such anchored mask and translation. At maximum demand 14 the library contains 16,408,008 masks, derived from 1,620,544 anchored masks. The program checks the relation between these totals (all sets have eight centers).

For fixed C_0 and each possible C_1 of demand <=d(U_0), the exact missing external requirement for C_2 is
```
R = (U_0\E(C_1)) union (U_1\E(C_0)).
```
Its internal requirement is
```
T = G\(E(C_0) union E(C_1)).
```
Reject if d(R)>8. Otherwise each D-line has up to eight possible subsets for C_2, retaining precisely those whose external neighborhood covers R on that line. The remaining task is a multiple-choice covering problem: cover T internally with at most eight centers across those domains. Use the sum of minimum option sizes to propagate the budget and force unique supplying variables for uncovered symbols, then branch exhaustively on the first supplying variable. When all required symbols are guaranteed covered, choosing each variable's minimum-size option suffices. A set of fewer than eight centers could be padded, so the at-most-eight formulation is safe. Any successful leaf is explicitly checked against the three original covering conditions.

The two residual batches exhausted every one of the 2,345 cases:
```
Candidate C_1 masks examined: 26,086,343,868
Candidates satisfying d(R)<=8: 192
Exact final-layer completion nodes: 880
Coverings: 0
```
Together with the 65,994 bounded-pass exclusions and the one uncapped exclusion, this covers all 68,340 balanced representatives.

## 5. Reproduction

Run from the repository root (Python 3.10+, GCC with unsigned 128-bit integers; allow at least 1 GB RAM and temporary disk space):
```sh
python3 problems/ternary-covering-6-1/sims/rank1_lift6.py --jobs 4
```
The driver compiles all three standalone C++ files, regenerates the anchored masks and representatives, verifies every case ID and result, and routes every capped search to an exact solver. It does not require external solver packages or prior search data. The full enumeration was performed locally; the newly consolidated generator independently regenerated the same representative list, including all 68,340 balanced masks. No case remained unresolved.

## 6. Interpretation

All six possible nonzero translation weights are excluded. A 72-word covering must be aperiodic under addition in F_3^6. This is a substantial restriction on constructions, distinct from the previous rank-two and order-nine symmetry exclusion; it eliminates every translation-invariant search family of size <=72, including full-weight orbits. It does not exclude other order-three isometries with coordinate permutation components and does not supply an unrestricted lower bound of 73. The exact K_3(6,1) remains open in this repository.

### Explicit restricted upper bound

[translation78_witness.py](../sims/translation78_witness.py) supplies 26 distinct quotient centers for each of translation weights 4, 5, and 6. Each lifts to 78 distinct original words; the verifier checks the prescribed nonzero translation on every word and independently computes all 729 minimum Hamming distances, obtaining covering radius one for each witness. Thus the minimum cardinality among all nontrivially translation-invariant length-six covers is in {75,78}. The existence or nonexistence of a 75-word invariant covering remains open in this work.

### Local 75-word repair exclusions and next symmetry classes

The exact [translation25_repair.cpp](../sims/translation25_repair.cpp) solver enumerates all subsets removed from a seed and uses exhaustive residual set covering with at most 25 quotient centers. For any target within the removal radius, choose precisely the seed centers absent from the target; the required new centers are all outside the original seed. Thus excluding original seed centers from additions loses no target. Branch on an uncovered point, trying all available centers that cover it, partitioning by the first chosen center; a remaining center covers at most 13 points. These are local, not global, bounds.

The old weight-five 24-center seed from [near-cover-repair.md](near-cover-repair.md) was tested through five removals (55,455 removal sets, 146,295,541 cumulative nodes). The three explicit 26-center seeds in translation78_witness.py were tested through six removals each (313,911 removal sets per seed, cumulative nodes 51,016,498 / 65,860,593 / 57,958,446 for weights 4 / 5 / 6). No repair to 25 centers exists in those neighborhoods. Randomized 25-center search also failed to find a witness in this run; this is not evidence of global nonexistence.

For the unrestricted size-72 problem, the translation theorem leaves exactly five conjugacy types of order-three Hamming isometries to consider: a single 3-cycle of coordinate positions with 0, 1, 2, or 3 fixed coordinates carrying nonzero alphabet translations, or two coordinate 3-cycles. Indeed, an order-three isometry projects to a coordinate permutation of order dividing three. On each 3-cycle the product of the alphabet permutations is identity, so conjugation by independent alphabet permutations removes all labels along that cycle. Each fixed coordinate carries either identity or an alphabet 3-cycle, and the latter can be normalized by conjugation to +1. Coordinate permutation then gives the five types; a trivial coordinate permutation was already excluded by the translation theorem. For the pure single 3-cycle, if f fixed centers, a almost-uniform orbit centers and b all-distinct orbit centers are present, then f+3a+3b=72, 7f+a>=81 (fixed words), and 2a+7b>=54 (all-distinct orbits). The 162 almost-uniform orbits give the additional necessary inequality 2f+9a+6b>=162: a fixed center reaches two such orbits; an almost-uniform orbit reaches at most nine (seven from changes in the other coordinates, two from changing its first triple); an all-distinct orbit reaches six. Together the three inequalities leave 9<=f<=36 in multiples of three, with 57 integer triples (f,a,b). Further structural or exact covering arguments are needed.
