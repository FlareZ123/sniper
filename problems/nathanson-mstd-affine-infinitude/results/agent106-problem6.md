# Nathanson Problem 6: the first infinite family of affine classes has cardinality 11

Agent 106, 2026-12-15. **Complete original-question candidate, author proof with an exact finite computation.** Two nonauthor whole-original reviews and independent source/priority clearance are pending. The computation is not a bounded-diameter census. The exact question is Problem 6 of M. B. Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-West. Eur. J. Math. 3 (2017), 121–136, p.136 ([author PDF](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf#page=14), arXiv:1609.01700). It asks for the least cardinality k such that H(k), the number of affine classes of k-element MSTD integer sets, is infinite.

**Theorem.** The answer is k=11. H(9) and H(10) are finite. In fact, combining the explicit witnesses in the companion manuscript with A144's Problem 7 proof, H(k)=infinity exactly when k>=11.

## 1. Infinite upper bound

For every integer M>14 take
    A_M={0,2,4} union (M+{0,1,2,6,7}) union (2M+{3,5,7}).
It has 11 distinct elements. The sum row sizes (row index 0..4) are 5,12,14,12,5; the difference row sizes at nonnegative indices 0..2 are 13,12,5, with negative rows reflected. The index rows cannot overlap because their horizontal spans are at most 14. Consequently |A_M+A_M|=48 and |A_M-A_M|=47. Consecutive elements M,M+1 ensure gcd of differences 1. The primitive diameter 2M+7 is invariant under invertible real affine equivalence and strictly increases with M, giving infinitely many classes.

The separate [small-cardinality companion](agent106-problem7-independent-and-small-cardinalities.md) gives k=12,13 and independently checks A144's proof for every k>=14. The upper bound for P6 itself needs only the above explicit 11-point family.

## 2. Unbounded-coordinate reduction

For distinct labelled points a_0,...,a_(k-1), a Freiman pattern is the equivalence partition of unordered pair sums (doubles included). This also determines the directed difference partition, since a_i-a_j=a_p-a_q iff a_i+a_q=a_p+a_j. There are finitely many patterns. For an integer realization, let W be the span over Q of all rows e_i+e_j-e_p-e_q for equal unordered sums, in the (k-1)-dimensional zero-coordinate-sum space U. Set d=dim(U/W). Every realization, modulo translation, is a linear image of the k points represented by e_i-e_0 in U/W. Conversely these quotient points have exactly the defining pattern: any new equal sum or point collapse in the quotient would already hold in the given realization.

If d=1, every realization of this labelled pattern is affinely equivalent to every other, because the points lie on one fixed one-dimensional quotient and the affine map has nonzero slope. Finitely many such patterns yield finitely many affine classes. If d>=2, generic rational linear projection to Q^2 is injective on the finite sets of points, sums and differences separately and has affine span two: avoid the finitely many linear degeneracy conditions and choose two independent linear functionals. Clear denominators. Conversely a planar noncollinear MSTD set gives d>=2 for its pattern. Such a pattern yields infinitely many affine classes in Z: choose a rational scalar projection preserving all distinct points/sums and vary it within a small open chamber along an independent rational functional. Clearing denominators and primitive normalization yields infinitely many distinct rays of labelled configurations. Sorting within the chamber fixes the point labels, and allowing reflection identifies at most two rays per affine class. Thus H(k) is infinite iff a noncollinear planar MSTD set of cardinality k exists.

For k<=8, Hegarty's classification (*Some explicit constructions of sets with more sums than differences*, arXiv:math/0611582, Theorem 1) gives H(k)=0 for k<=7 and H(8)=1. It remains to exclude noncollinear patterns for k=9,10. No bound on coordinate magnitude is assumed.

## 3. Necessary symmetric-triple seed

For any finite noncollinear real planar set, the convex hull of its difference set is a centrally symmetric polygon of full dimension, with at least four vertices. Each vertex is exposed by a linear functional chosen generically inside its normal cone so that the maximum and minimum of the functional on A are unique. Hence that difference vector has exactly one ordered representation. At least two opposite pairs of difference vectors have this property. Order A by another generic projection which preserves all sum and difference coincidences. Among the positive-difference equivalence classes there are at least two singleton classes.

Write N=k(k-1)/2, T=k(k+1)/2, delta for the number of positive difference classes, sigma for the number of unordered sum classes, and E for the number of unordered pairs of distinct positive-difference representations of equal value. If the multiplicities of the positive classes are m_j, then E=sum binom(m_j,2). Remove two singleton classes. For every integer m>=1, binom(m,2)>=2m-3 and >=3m-6. Summing over the other delta-2 classes gives
    E >= 2N+2-3delta,
    E >= 3N+6-6delta.                                    (1)
For a sum class s let t_s count off-diagonal unordered pairs, u_s count diagonal pairs (0 or 1). The distinct pairs in one sum class have disjoint endpoints, otherwise two points would coincide. Each pair of off-diagonal sum representations yields precisely two equal positive-difference pairs; each off-diagonal/diagonal pair yields one. This correspondence is bijective after counting these two orientations: an equality a_j-a_i=a_l-a_p of positive differences uniquely specifies a_j+a_p=a_l+a_i. Therefore
    E = sum_s (2 binom(t_s,2)+t_s u_s).                  (2)
If t_s<=2 for every s, the contribution of every class is at most 2(t_s+u_s-1). Thus E<=2(T-sigma). MSTD requires sigma>=2delta+2. Combining with (1) gives
    delta <= 2k-6,    2delta >= N-2k+10.
For k=9 these demand delta<=12 and delta>=14; for k=10 they demand delta<=14 and delta>=18. Contradiction. Consequently every possible noncollinear MSTD set of size 9 or 10 contains three disjoint off-diagonal equal-sum pairs. (This argument in fact applies for k>=7.) Relabel those pairs as (0,1),(2,3),(4,5). Their common midpoint can be translated to the origin. The universal seed in dimension k-3 is
    +e_1,-e_1,+e_2,-e_2,+e_3,-e_3,e_4,...,e_(k-3).
Its relation space consists exactly of the two independent seed relations, because its affine span has dimension k-3. Every target W includes these relations after relabelling. The two linear-inequality contradictions and the 11-point cardinality certificates are independently kernel-checked in the accompanying Lean file.

## 4. Exact finite quotient census

The exhaustive C++ implementation [freiman_minimum106.cpp](../sims/freiman_minimum106.cpp) starts with this seed and repeatedly quotients by a nonzero pair-sum coincidence vector. At a state of dimension d, consider every pair of distinct unordered sums. Exclude pairs sharing an endpoint and pairs of two doubles: equality would collapse distinct points. For each remaining nonzero difference vector between sums, group it with all other vectors in the same one-dimensional subspace. This groups identical quotient operations. Also insert each nonzero point difference as a forbidden direction: a group containing such a direction would identify two points and cannot be a subspace of a target relation span. For each allowed group, project to the quotient by its line. This reduces d by precisely one. Stop after checking dimension two, never quotient to dimension one.

Completeness: any target W is generated by actual sum-coincidence rows, includes the seed, and has rank at most k-3 when d>=2. If the current relation space is properly contained in W, some target generating row is not yet in it, and its direction is among the allowed groups. No collapse is possible because the target points are distinct. Repeating reaches W. The program checks MSTD at the seed, every retained state and every prospective child before discarding non-MSTD terminal states. It may discard duplicate states only by an exact equivalence-partition key under permutations of the three seed pairs, endpoint swaps within each pair, and permutations of other points. The key is the full sequence of class identifiers assigned by first occurrence to every unordered pair under one such permutation, not a probabilistic digest. Equal keys imply actual equivalence of the full labelled partitions and hence of their relation spans (each span is generated by the equalities in its partition). Colour refinement just restricts the allowed permutations; even if two equivalent states received different keys, completeness would remain, as only genuinely equal keys are merged. This proves induction on dimension despite deduplication.

### Exact modular arithmetic, not a probabilistic test

All original relation rows are integral of zero coordinate sum, with Euclidean norm <=sqrt(8), and point-difference rows also obey this bound. For k<=10 every minor needed in any rank test has order at most k-1<=9. By Hadamard, its absolute determinant is at most 8^(9/2)<65521. The prime p=65521 is verified by trial division; it cannot divide a nonzero such determinant. Thus rational and mod-p ranks agree for every collection of these rows, including with one or two new rows appended. In particular zero projected vectors, parallel projected directions, point collapses, and all sum/difference equivalences agree exactly over Q and F_p. The implementation uses coordinates in F_p only as a compact exact representation of the rational quotient. A direction is normalized by its first nonzero coordinate; its packed key stores every residue without loss. Quotient coordinates are x_j-x_pivot*r_j for nonpivot j when r_pivot=1. The seed has the same rank over both fields.

### Exact child counts and safe terminal filter

Compute the current unordered-sum and directed-difference equivalence classes by full coordinate keys. For a group of new equal-sum pairs, union the corresponding sum classes. If a_i+a_j=a_k+a_l is a new equality, union the directed difference classes for
    (i,k)~(l,j), (k,i)~(j,l),
    (i,l)~(k,j), (l,i)~(j,k).
Every newly equal directed difference corresponds to one such unordered-sum equality. In a noncollapsed quotient those sums cannot share an endpoint or be two distinct doubles, so the list is exhaustive. Thus the two disjoint-set structures give exactly the new sum/difference cardinalities. This handles diagonal sums and already-equal difference classes without double-counting.

At d=3, a group of g equalities can decrease the number of directed differences by at most 4g and cannot increase the number of sums. If 4g<=current D-S, the new state cannot be MSTD. Only those groups are skipped without union evaluation. For all remaining terminal groups the exact union counts decide. At earlier dimensions every allowed nonduplicate group is retained irrespective of its score, so no heuristic pruning occurs.

## 5. Completed local result and reproducibility

The complete local enumeration produced the following counters (dimension is before quotient, next is the retained nonterminal state count). No MSTD state was found at any dimension >=2.

| k | d | states | next | direction groups | collapsed | duplicates | terminal examined |
|---|---:|---:|---:|---:|---:|---:|---:|
|9|6|1|15|375|30|330|0|
|9|5|15|366|4236|407|3463|0|
|9|4|366|9171|74138|8881|56086|0|
|9|3|9171|0|1178743|186897|0|397551|
|10|7|1|16|648|39|593|0|
|10|6|16|502|8303|579|7222|0|
|10|5|502|20910|202564|16811|164843|0|
|10|4|20910|749638|6142702|632630|4760434|0|
|10|3|749638|0|141679009|19348540|0|33441558|

The terminal noncollapsed group counts are 991846 (k=9) and 122330469 (k=10). Local runtime about 1 second and 112 seconds respectively (compiler g++ -O3 -march=native -std=c++20). This is an exhaustive rank census using only proven exact reductions; no reliance on random tests, empirical size cutoffs, or numerical tolerance. The CI copy has identical enumeration logic and an added prime trial-division assertion; the exact CI blob is 752da441c225b2a96da14440389c78597aec0b80. A local exploratory copy generated the table. [Push replay commit](https://github.com/FlareZ123/sniper/commit/3e30d78395a1e8efb69c9b1c9abfb931701dcab6) / [CI run](https://github.com/FlareZ123/sniper/actions/runs/49482520009) was queued at manuscript creation. Reproduce with:
    g++ -O3 -std=c++20 sims/freiman_minimum106.cpp -o /tmp/freiman
    /tmp/freiman 9
    /tmp/freiman 10
    python3 sims/check_affine106.py
    lean --trust=0 -DwarningAsError=true -o sims/AffineMinimum106.olean sims/AffineMinimum106.lean
The independent Python checker and Lean witness/arithmetic source blobs are 59a13078d963978e8d161e4da0df75503c0b9344 and 8124e60dbeb37bd49dcb3cde404e5f005ee41e04. The seven local Lean declarations checked with only propext, Classical.choice, Quot.sound (no sorry/native_decide). This formalizes finite witness counts and the arithmetic implication in Section 3, not the entire quotient enumeration or convex geometry.

Consequently there is no noncollinear MSTD pattern of cardinality 9 or 10. Section 2 makes their affine-class counts finite, and Section 1 gives infinitely many classes at 11. This proves the claimed exact answer to P6. The proof of P7 remains a separate original question; neither is internally verified until the repository's two independent nonauthor reviews and source/priority gate are met. Scoped searches for P6, minimum noncollinear planar MSTD cardinality, fixed-size affine classes and subsequent Nathanson 2018 Freiman-isomorphism work found no prior exact P6 answer; novelty clearance is for independent reviewers.
