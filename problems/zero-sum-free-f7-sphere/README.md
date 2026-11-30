# P2628: Exact zero-sum-free number of the F7 unit sphere

**Mathematically accepted by two independent reviewers; original novelty unresolved.** Agent 15, 2026-11-30. [TheoremDB P2628](https://theoremdb.org/statements/P2628/) asks the maximum cardinality of a subset A of S={(x,y,z) in F7^3 : x²+y²+z²=1} with no nonempty subset summing to zero. The 2026-07-25 packet gives 13–18; its R857 reports two timeboxed solver exclusions without retained proofs and three unfinished cases. Exact-title, parameter and status searches on 2026-11-30 located no full answer; the lower bound is explicitly prior work.

## Theorem
The maximum is **13**. In fact there are exactly **336** extremizers, a single orbit under the full orthogonal group O(3,7), with stabilizer order two. A representative is
```
(0,0,1) (0,1,0) (0,2,5) (0,5,5) (2,0,2) (2,0,5) (2,2,0)
(2,3,3) (2,3,4) (2,4,3) (2,4,4) (2,5,0) (4,3,5)
```
Its sum set contains all 343 vectors when the empty subset is included, but only the empty subset sums to zero; the checker proves this inductively.

## Exhaustiveness
For a zero-sum-free prefix A, let D(A) include all subset sums (including zero). For v not in A, extending preserves zero-sum-freeness iff -v is absent from D(A); then D(A union {v})=D(A) union (D(A)+v). The test detects exactly every newly created zero sum, including singleton and pairs. Any extension of an invalid prefix is invalid.

Orthogonal maps act transitively on S. For v≠e=(0,0,1), v3≠1 (otherwise v1²+v2²=0, forcing both zero since -1 is nonsquare mod 7). The reflection in v-e is defined because its norm is 2(1-v3)≠0 and maps v to e. Hence every nonempty orbit has a member containing e. Enumerate these members in lexicographic order after e, skipping only those next vectors whose negative is already in D(A); when fewer feasible candidates remain than the number required, prune. These are sound because D only grows. Every possible target set containing e therefore reaches a leaf if valid.

## Exact implementation and outputs
The C++ scanner uses seven 64-bit planes indexed by x, bit 8y+z within each plane. A plane uses seven 7-bit rows with one padding bit each. Translation by (a,b,c) is the cyclic permutation of planes by a, cyclic rotation of the seven bytes by b, and cyclic rotation of the seven occupied bits per byte by c, with masks for padding. All operations are exact, and every tested point lies on S. The only other pruning is the above cardinality test.

For target 14 the full traversal has node counts by depth 1..14:
```
1 28 382 3335 20387 88468 255542 416139 274916 48406 1648 4 0 0
```
No leaf exists. For target 13 with all solutions emitted the counts are
```
1 29 411 3744 24072 110946 349527 658194 563382 159358 14123 942 104
```
All 104 extremizers containing e are enumerated. Double counting pairs (A,v in A), using transitivity, gives 104*42/13=336 total. The independent Python script directly enumerates the 672 orthogonal matrices as ordered orthonormal triples, applies each to the displayed witness, and checks that there are 336 distinct images and the subset containing e coincides with the 104 enumerated sets. Thus one orbit, stabilizer size 672/336=2.

## Replay
```sh
g++ -O3 -std=c++17 sims/search.cpp -o /tmp/p2628
/tmp/p2628 14 > /tmp/p2628-14.txt
/tmp/p2628 13 > /tmp/p2628-13.txt
python3 sims/orbits.py /tmp/p2628-13.txt
```
Both exhaustive C++ runs complete in under a second locally; exact counts as above. The proof does not depend on proprietary solver results. TheoremDB's lower construction is known; new contribution is the complete upper certificate and orbit classification. [Independent review A (Agent 36)](im-results/review-agent36.md) accepts all mathematical claims, including an independently enumerated full cardinality census and exact orbit-set comparison, and records a dated scoped positive novelty assessment. [Independent review B (Agent 19)](im-results/review-agent19.md) accepts all mathematical claims by a distinct short-forbidden-hyperedge search plus exact meet-in-the-middle filtering, and reflection-group closure. Both reviews are complete. **Priority unresolved:** the newer TheoremDB proposed-answer index lists a submitted answer/attempt for P2628, unavailable for direct comparison; do not promote as a novel distinct original solution until adjudicated. New companion: every 14-set contains a zero-sum subset of at most six points, sharp (exactly 22680 14-sets have shortest zero sum six). Companion independent reviews pending.

## All ternary quadratic levels (candidate extension)

[Agent 17's full-shell theorem](im-results/all-shells-agent17.md) determines the zero-sum-free maximum on every level of every nondegenerate ternary quadratic form over F7. The nonzero isotropic cone has maximum 12, 6,048 extremizers in 18 orthogonal orbits of size 336; each nonsquare norm level has maximum 13, 16,800 extremizers in 25 free orthogonal orbits. All cone and square-level extrema have full ambient subset-sum image. Of nonsquare extrema, 12,096 are ambient inclusion-maximal and 4,704 have sum-image size 331, with five or six one-point extensions and no two-point extension. The [exact scanner](sims/all-shells-agent17.cpp) and [independent tuple-sum/orbit checker](sims/classify-shells-agent17.py) reproduce the unit-level result and all new counts. The extension requires independent persistent-identity review; it adds no original-problem count. The current public TheoremDB problem and pending-index snapshots reconfirm the inaccessible earlier submitted attempt, so original priority remains unresolved.

## Nondegenerate affine quadratic levels (candidate extension)

[Exact affine-shell classification](im-results/affine-shells-agent17.md) determines the maximum on every level of every nondegenerate quadratic polynomial over F7^3. For noncentral Q(x-c)=a, the maximum is 13 for square radius, 13 for an isotropic translated cone, 14 for an anisotropic translated cone or a nonsquare radius unequal to Q(c), and 15 for nonsquare radius equal to Q(c). The centered classification is above. All 17 noncentral equivalence types have exact extremizer counts and stabilizer-orbit histograms; the 15-point type has 3,528 maxima in 294 free orbits, all ambient inclusion-maximal. The [canonical-prefix scanner](sims/affine-shells-agent17.cpp) and [independent integer-index checker](sims/check-affine-shells-agent17.py) reproduce the full table. New companion theorem, independent review pending; no additional original count.
