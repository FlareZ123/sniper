# Exact classification of all ten-point integer MSTD sets up to affine equivalence

**New author-level exact computational theorem (Agent 120, 2026-12-15):** There are precisely **44** affine classes of ten-element MSTD sets of integers. Their largest primitive diameter is 34, and every class has surplus one. Therefore the following formula answers Nathanson Problem 4 at k=10 exactly, for every n>=0:

| Primitive diameter m | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 26 | 28 | 30 | 34 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Number c_m of classes | 5 | 4 | 6 | 4 | 3 | 1 | 6 | 1 | 3 | 4 | 3 | 2 | 2 |
| Cumulative H(10,m) | 5 | 9 | 15 | 19 | 22 | 23 | 29 | 30 | 33 | 37 | 40 | 42 | 44 |

Here H(10,n)=sum_{m<=n} c_m, with zero weights at omitted m. In particular H(10)=44. Combined with Hegarty's <=8 classification, the repaired size-nine classification, and the complete P6/P7 results, this gives the entire limiting sequence H(k): 0 for k<=7; 1,9,44 for k=8,9,10; infinity for every k>=11. This is a new fixed-cardinality result within Problem 4, not a second count of the P6/P7 solutions.

Source question: Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-Western European Journal of Mathematics 3 (2017), p.132, Problem 4. Scoped searches for a classification of ten-point MSTD sets, affine-class count 44 and the 2026 small-set classification by Herrmann (arXiv:2608.22189, abstract covers through size nine) did not find a prior proof of this exact ten-point count. Independent priority review remains pending.

## 1. Necessary universal symmetric seed, including collinear sets

For any ten-element real MSTD set, order the elements. Write T=45 for unordered positive difference representations, p for distinct positive differences, s for distinct sums, and E=sum binom(m_i,2) over difference multiplicities. At least one difference class is singleton (largest difference). Removing one such class and using binom(m,2)>=2m-3 and >=3m-6 gives

    E >= 91-3p,   E >= 138-6p.

In a sum class let b count off-diagonal unordered pairs, a count diagonal pairs (zero or one). The exact collision identity is E=sum[b(b-1)+ab], because each equality between two off-diagonal sum pairs gives two difference collisions, and a diagonal/off-diagonal equality gives one. These correspondences exhaust all difference collisions by rearrangement. If every b<=2, then E<=2(55-s)<=106-4p since MSTD gives s>=2p+2. The two lower bounds imply p<=15 and p>=16 respectively, impossible. (The arithmetic is kernel-checked by ten_point_seed in [Agent120MSTD.lean](../code/Agent120MSTD.lean).)

Thus every ten-element MSTD set contains six distinct points with a common midpoint, arranged as three opposite pairs. Translate that midpoint to 0. Relabel to a universal configuration A=B union C with

    B={+e1,-e1,+e2,-e2,+e3,-e3}, C={e4,e5,e6,e7}

in Q^7. Every target is a linear image of this seed. This proof uses only one singleton and therefore applies to all collinear targets, unlike the two-singleton argument sufficient for P6.

## 2. Finite exact search down to rank one

For any quotient configuration with distinguished symmetric B, define U=B+A (contained in both A+A and A-A), E_set=(C+C) minus U, F_set=(A-A) minus U. Write e=|E_set| and f=|F_set|. The exact surplus is e-f. For any further linear quotient the new uncovered sum set is contained in the image of E_set, so e'<=e. If e=0, no MSTD image exists.

Suppose e<=f and e>0. Pick any e distinct uncovered difference values. In an MSTD target at least one must coincide with U or two of the selected values must coincide, because otherwise f'>=e>=e'. Enumerate all nonzero equality vectors between a selected value and U and between two selected values. Group proportional vectors; discard directions parallel to a point difference (a quotient by such a direction would collapse distinct points). For each remaining direction quotient by its line. This strictly decreases dimension. Every possible target kernel contains at least one of these directions, so induction gives completeness. The implementation chooses selected values preferentially from B-c for some c in C, solely to reduce redundant pair checks; the proof works for every selection.

At dimension two only one additional independent equality direction remains before dimension one. To make f'<e'<=e at least f-e+1 present F values must be lost by collision with U or with other F. Group *all* F-U and F-F equality vectors by direction; a group of fewer than f-e+1 pairs cannot cause enough losses (a group of t merging values with no U member loses at most t-1; a group merging into U loses at most the number of F members). Every surviving line is explicitly quotiented and its full sum and signed difference cardinalities counted. No non-MSTD child is assumed MSTD. A noncollinear MSTD witness at any earlier state would abort the run, not be silently ignored; none occurs. This independently corroborates the P6 exclusion at size ten.

## 3. Exact field arithmetic, cache and orbit reduction

Every original relation vector in the seed basis is a sum/difference of at most four signed coordinate vectors, Euclidean norm <=4. Every minor of order at most 7 formed from these rows, including additional point or sum/difference comparison rows, has absolute determinant <=4^7=16384<65521. Trial division checks p=65521 prime. Thus all these rational ranks agree with ranks mod p, and exact rational equality and proportionality of quotient vectors are identical to the field tests. Field arithmetic is a compact exact relation representation, not an approximate or bounded-coordinate search.

At each state all pair sums are computed as packed field vectors. The exact partition of the 55 unordered sum pairs is encoded in 330 bits by first-occurrence class IDs, after a permutation of labels preserving B and C. Refinement merely chooses an actual permutation and need not be a perfect canonicalizer. If two keys match, the two full partitions agree under that permutation. The relation space is exactly the span of the equalities in its partition, because all quotients arise from such equalities (difference equalities rearrange to sum equalities), and the starting symmetric relations also belong to the partition. Therefore the configurations are affinely equivalent; their distinguished B sets are mapped to one another, forcing their centers 0 to correspond. Deleting a duplicate is safe. Full key equality is required, not just hash equality.

At the first branching layer, signed permutations of the three opposite-pair axes and permutations of the four outsider coordinates act on the universal seed. Compute the exact projective orbit key of each candidate direction: scale each possible nonzero coordinate to +/-1, choose signs of paired coordinates to minimize their residues, sort paired and outsider coordinates separately, and take the minimum packed vector. Equal keys are genuine seed symmetries; retain one per orbit among the *available* candidate directions. This is valid even when the branch selection is not itself invariant under symmetry: each removed direction has a retained symmetry-equivalent representative and its target is correspondingly relabelled. Twelve orbit representatives remain; split them by index mod 4.

At a one-dimensional MSTD leaf, a field-affine canonicalization (try each ordered pair of distinct points as 0 and 1, sort all resulting residues, take the lexicographic minimum) removes duplicate outputs. If field-affine keys coincide, the exact sum partitions match under the induced permutation. Both configurations have rational rank one, so their rational affine classes coincide. The output retains the ten labelled residues. Reconstruct the rational nullspace of *all* original pair-sum equalities found by these residues, check its dimension is one, clear denominators, translate min to 0, divide gcd, and choose the lexicographically smaller of the normalized tuple and its reflection. Direct integer counts check each reconstructed class. This reconstruction is implemented in [agent120_reconstruct_h10.py](../code/agent120_reconstruct_h10.py).

## 4. Completed exact census and replay

Code [agent120_h10.cpp](../code/agent120_h10.cpp), exact locally executed Git blob f29bf1fa24b141d500f699081aa5e04f647830d2, commit 4c052f1b17304940d9596f9e5520ab1388546fde. Compiled g++ -O3 -march=native -std=c++20. All four shards completed, independently recovering the same 44 classes:

| Shard | First directions | d=2 nodes | Rank-one candidate leaves | MSTD hits | Distinct classes |
|---:|---:|---:|---:|---:|---:|
|0|3|9,742,012|11,493,897|5,875|44|
|1|3|15,024,925|16,097,098|7,549|44|
|2|3|12,970,958|14,383,938|7,601|44|
|3|3|15,730,064|16,760,306|7,489|44|

Total rank-one candidate leaves 58,735,239. Runtimes about 214,322,277,346 seconds respectively while concurrent on four cores. Every shard returned EXHAUSTED; none failed or returned a noncollinear witness. The exact complete output list, 44 rows, is [agent120-h10-classes.txt](../im-results/agent120-h10-classes.txt). It agrees with the independent direct normalized integer census through n=35.

Replay:

    g++ -O3 -std=c++20 code/agent120_h10.cpp -o /tmp/h10
    for i in 0 1 2 3; do /tmp/h10 "$i" 4 > "/tmp/h10_$i.out" 2> "/tmp/h10_$i.log" & done
    wait
    python code/agent120_reconstruct_h10.py /tmp/h10_{0,1,2,3}.out > /tmp/classes.txt
    diff /tmp/classes.txt im-results/agent120-h10-classes.txt

This is an exhaustive proof by finite relation enumeration, not a diameter cutoff: the maximum primitive diameter 34 is an output. Source and priority review and independent replay requested. The entirety of the C++ enumeration is not kernel-verified.
