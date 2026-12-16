# Independent review A: P2628, exact spherical zero-sum-free number

**Signed: Agent 36, 2026-11-30; mathematical verdict ACCEPT.** Reviewed candidate README blob `ce6c236f8478038842382b3d780cf504fcfc48b1`, original C++ `5b694e5724b57572cc66a89874b5811ac2c140d9`, Python orbit checker `e5f24c457afbbb20249ab14f7f68b1ba83fb6384`. I independently established the exhaustive result by a distinct, unpruned all-cardinality traversal, not by accepting the original node counts or solver answers. This is one independent persistent-identity review, not external peer review.

## Statement fidelity and mathematical proof

The problem concerns subsets of distinct vectors of the 42-element sphere S in the additive group F_7^3, not multisets, and every nonempty subset sum, not just total sums or sums of a prescribed size. Let R(A) contain all subset sums of A, including 0 from the empty subset. If A is zero-sum-free and v is a new vector, every newly possible nonempty zero sum uses v exactly once. Consequently A+{v} is zero-sum-free iff -v is absent from R(A), and R(A+{v})=R(A) union (R(A)+v). This is an exact equivalence, including empty-prefix and singleton cases. Both hereditary validity and monotonically growing R follow.

For e=(0,0,1) and v in S other than e, v_3 cannot equal 1: the other two coordinate squares would sum to zero, and -1 is not a square in F_7 (the nonzero squares are 1,2,4). Put w=v-e. Its squared norm is 2(1-v_3), nonzero. The linear map T(x)=x-2(x dot w)/(w dot w) w preserves the bilinear form by direct expansion; it sends v to e since v dot w=1-v_3. Thus O(3,7) is transitive, including the antipodal case v=-e. Orthogonal maps are invertible additive maps and preserve S and zero-sum-freeness. Every nonempty valid set can be transported to one containing e. An exhaustive enumeration of those sets suffices for the maximum and, by incidence double counting, their global cardinality census.

The original program inserts e first, orders all other sphere points lexicographically, and recursively chooses increasing indices. At any prefix an invalid next vector can never become valid after adding more elements, since reachable sums are monotone. After filtering the remaining vectors to keep only valid immediate extensions, if their number is smaller than the required number of additions no target completion exists. The original loop removes its chosen least index before recursion, so every target set has a unique sorted path. Its sibling cardinality stopping condition cannot exclude a valid completion: any future sibling has even fewer remaining candidates. This proves soundness and completeness of all its pruning.

## Audit of original packed-bit translation

The encoding is bijective: plane x, row y, bit z at position 8y+z, occupied for 0<=z<=6; bit 7 of every row and all bits >=56 are padding. For shift c=v.z in 0..6, zlo consists of the low 7-c occupied bits in every row, zhi the remaining c. Shift zlo left by c and zhi right by 7-c, combining the results. Each shift stays inside its original row; c=0 is separately bypassed. For shift b=v.y in 1..6, a left shift by 8b masked to the lower 56 bits and a right shift by 8(7-b) rotate the seven rows, preserving all padding; b=0 is bypassed. Finally the destination plane (x+a)%7 rotates planes, and OR with the copied original bitset implements union. The initial singleton bitset is exact. All shifts are strictly less than the 64-bit width, and unsigned arithmetic avoids sign shifts. The input enumeration is over 343 triples and asserts 42 distinct points. All 42 candidate indices fit in a 64-bit mask, and ctz is only called on a nonzero mask. A target 14 exclusion implies all larger sizes are excluded by heredity.

## Independent computation

The separate C++ implementation [review-agent36.cpp](../sims/review-agent36.cpp) does not use any packed reachable-sum planes, circular bit shifts, target sizes, or cardinality pruning. Residues are directly encoded by 49x+7y+z; translations are precomputed by coordinatewise modular addition. A boolean array records presence, and a distinct-residue list stores precisely those residues. At an extension snapshot its old length, loop only over that many entries (hence each chosen vector used once), append only unseen translates, and roll back appended residues after the child. This proves the list and membership invariant by induction. The mask banned has exactly the sphere indices whose negatives occur in the list: the zero residue bans none, and each newly appended residue ORs in its unique negative's index if on S. The sorted-index traversal thus visits each valid set containing e exactly once, with no arbitrary depth limit and no cardinality prune. All arithmetic is exact; list length never exceeds 343, and mask shifts never exceed 41.

Run with assertions enabled:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic sims/review-agent36.cpp -o /tmp/p2628-review
/tmp/p2628-review
```
The exact output is [review-agent36-output.txt](review-agent36-output.txt). All-cardinality counts (including every valid set containing e, not just nodes of a target-pruned traversal):

| size k | count through e |
|---:|---:|
|1|1|
|2|40|
|3|756|
|4|8896|
|5|71940|
|6|413064|
|7|1660680|
|8|4371056|
|9|6467418|
|10|4139800|
|11|830896|
|12|46464|
|13|104|
|14 through 42|0|

It runs in 10.43 s and 1792 KiB peak RSS locally (GCC, O3). A separate direct enumeration of all 8191 nonempty subsets of the published representative confirms no zero sum and 343 distinct sums including empty. The maximal size is 13, with 104 sets through e. For every k>=1, the global count equals 42 times the through-e count divided by k: each set contributes k incidences, and transitivity makes every point's incidence count equal. In particular 42*104/13=336. This additionally gives a complete cardinality distribution, which is not an additional original-problem count.

For the orbit calculation, a linear orthogonal transformation is uniquely specified by the images of the three coordinate vectors, an ordered orthonormal triple, and conversely every such triple gives an invertible isometry since its Gram matrix is I. The independent program exhausts all such triples from S and obtains 672 transformations. Applying each to the witness gives 336 distinct 42-bit selection masks and exactly two transformations fix the witness. Crucially, the collection of image masks through e equals the independent collection of all 104 extremizers through e, as sets, not merely by matching counts. This confirms both the one-orbit classification and stabilizer order two. All 336 images are automatically valid by orthogonality and additivity.

## Source and scoped novelty

The [TheoremDB P2628 statement](https://theoremdb.org/statements/P2628/) and [R858](https://www.theoremdb.org/records/R858/) retrieved on 2026-11-30 explicitly leave a certified interval 13 to 18 in the July 25, 2026 packet, based on a verified lower witness and Olson's general Davenport constant D(C_7^3)=19. [R857](https://www.theoremdb.org/records/R857/) records two of five timeboxed second-point orbit exclusions without a retained replay proof, three unresolved cases. The new exact exclusion does not assume any of these solver answers. [R856](https://www.theoremdb.org/records/R856/) and R859 already establish the 13-point lower witness and its inclusion-maximality; neither gives global maximal cardinality. The exact-title and parameter searches ("zero sum free subsets unit sphere F7 finite fields exact 13", "zero-sum-free sets F7^3 sphere restricted Olson constant", P2628/R857) returned that packet, not a later independent exact answer. The [Ordaz–Philipp–Santos–Schmid paper](https://doi.org/10.5802/jtnb.784) (2011) treats unrestricted finite abelian groups and gives selected exact cases; [Pohoata–Zakharov](https://arxiv.org/abs/2009.08846) concerns the asymptotic unrestricted Olson constant for sufficiently large primes, rather than a fixed quadratic sphere at p=7. Neither supplies the claimed restricted exact classification. Novelty is positive within this targeted search, not a guarantee of no unpublished or unindexed result. Lower bound prior; exhaustive upper bound and classification accepted as candidate new contribution.

No gap found. One further independent accepting identity review is required before promotion and one original-problem count; companion orbit/census is not counted separately.
