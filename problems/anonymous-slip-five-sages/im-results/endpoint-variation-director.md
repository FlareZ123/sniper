# Endpoint variation in the oriented five-sage problem

Director, 2026-12-10. **Exact partial theorem, not a resolution of the original question.** In the ordered-neighbor model used in this dossier, a successful three-symbol rule must have a nonconstant combined endpoint-slip histogram on at least 35 of the 60 interior-view classes. The earlier lower bound was 8. The literal model in the full primary text and priority remain to be independently checked.

## Reduction

Write a seating as a permutation of five labels. Each interior ordered triple occurs in six seatings. Let V be the set of triples on which the combined histogram of the two endpoint slips is nonconstant across those six seatings. If t is outside V, subtract the constant histogram of the endpoints and the slip of t itself. The two remaining interior slips must take all six possible unordered pairs of three symbols, since the six seatings must be distinguishable to the sage with view t. In particular for each color indicator u on the 60 interior views,

    (Au)[t] = 4  (t outside V),

where A counts co-occurrences of distinct ordered interior triples in a seating. This is necessary, not sufficient, for a successful rule.

An unordered pair {d,e} is asymmetric when either endpoint rule assigns different colors to its two orders. Each such pair forces all six ordered triples on its complementary three labels into V: compare abcde with abced for the right endpoint and deabc with edabc for the left. Distinct pairs give disjoint six-element classes. Therefore |V| <= 35 permits at most five asymmetric pairs. Extend these pairs to a five-edge graph on the five labels. Up to relabeling there are exactly six such graphs, enumerated by the C++ driver and checked by the Python driver. On each graph, each scalar binary endpoint indicator has 15 independent bits on each side (both orders independent on the five edges, equal on the other five pairs).

## Exhaustive endpoint census

For each scalar indicator, the left and right endpoint values over the six seatings containing t are six-bit words p and q. Their sum is constant iff both are constant, or both are nonconstant and q is the bitwise complement of p. Normalize constant words to zero and complement nonconstant right words. Equality of the resulting words is exactly constancy of the scalar sum. Six packed 60-bit bitplanes thus give the exact variation mask by OR of XORs. Enumerate both endpoint assignments, exploiting simultaneous complement of both scalar indicators (which preserves the mask), then restore the complements. Only retain scalar masks of weight <=35. Enumerate disjoint pairs of scalar indicators, look up their complementary third indicator, and keep unions of variation masks of weight <=35. Ordering the three scalar indicators only removes color relabelings. This covers every endpoint coloring satisfying the bound, including those with fewer than five asymmetric pairs.

Counts from the exhaustive runs (graph types in source order):

| Type | scalar assignments retained | three-color partitions | distinct variation masks |
|---|---:|---:|---:|
|0|7684|14720|4049|
|1|7620|14336|3985|
|2|7696|14536|4165|
|3|7720|14478|4335|
|4|7760|14610|4291|
|5|7784|14552|4461|

There are 10889 distinct masks in the union, 7205 of weight <=34. Canonicalizing under label permutations and reversal gives 126 orbits through weight 35, 88 through weight 34. Weight:count is 0:1,15:1,24:6,25:1,26:2,27:1,28:3,29:4,30:4,31:6,32:12,33:25,34:22,35:38. These actions preserve the decoding condition.

## Interior elimination and final exceptional case

For each representative mask V through weight 34, solve the exact rational system Au=4 on its complement. Rational row reduction gives rank 60-|V|. The free bits determine every pivot bit as a rational affine expression; multiplying by denominators, require each expression to equal 0 or its denominator. Meet in the middle on free bits: choose restrictive pivot expressions by the exact count of matching half-sums, join matching integer sums on two pivots, then test every remaining pivot exactly. This does not prune any potential binary solution. Check reconstructed indicators against the original equations, and enumerate three disjoint indicators whose union is all 60 bits.

87 of the 88 masks admit no three-color interior partition. The sole exception is decimal mask 15372451688985595 (lexicographically ordered triples, bit 0 least significant), of weight 34. It admits exactly 11 binary indicators and 3 unordered interior color partitions. For that mask, solve the exact homogeneous rational system equating scalar endpoint sums in every seating for every triple outside the mask. Its rank is 37 on 40 variables. Enumerating its three free bits yields 6 binary indicators and 3 unordered endpoint color partitions. These are allowed to have even fewer varying classes; this relaxation cannot exclude a genuine rule. Align the endpoint and interior partitions in all 3 x 3 x 6 = 54 ways. For each, construct the actual three-color histograms on all 120 seatings and check the 1260 unordered conflicting pairs (those sharing at least one local view). Every alignment fails; the minimum number of equal-histogram conflicting pairs is 174.

Thus all possible rules with |V| <=34 fail. The stated lower bound follows. This is an exact finite proof by enumerated integer/rational certificates, not a probabilistic inference from failed search.

## Reproduction and limits

Compile the C++17 endpoint enumerator, and save its six mode outputs as ep0.txt through ep5.txt. Run the Python 3 standard-library interior verifier on these outputs, sharding its 88 cases by --start and --stop as necessary. The computations were completed using local C++ endpoint enumerators and exact Fraction-based Python elimination (single- or double-pivot joins); the repository drivers consolidate the same algorithms and expected counts. The first unoptimized endpoint run timed out during mode 2, and all outstanding modes were subsequently completed with simultaneous-complement pruning. The weight-35 interior layer was not completely evaluated. No conclusion of >=36 or unrestricted impossibility is justified. Independent replay of the consolidated drivers, literal source-model validation and a Lean formalization remain outstanding. The abstract of Khovanova–Knop (arXiv:2610.33032v1) confirms the open three-versus-four question, but the full primary text was inaccessible during this invocation.
