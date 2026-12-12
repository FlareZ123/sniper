# Residual bottom flags: exact fixed-bottom exclusions and type-3 pencil census (A40)

## Scope and conclusion
Use the near-invariant a=3,b=4 setup in the dossier (A46, A92, A99). Here B is a five-dimensional subspace of the 4-by-4 binary matrices, both point evaluations and transpose point evaluations surjective, with no rank-one words, k at most two rank-two words, and no nonsingular four-pencil. The dual R is a nonsingular three-pencil contained in B-perp. This is a companion width-eight problem, not the original width-six question. The method is a necessary-condition packing test, not a sufficient construction.

Two concrete residual bottom codes and every left-right equivalent of either are excluded:
| basis of B (16-bit column encoding) | k | raw R | collision | tested | disjoint seven-space leaves |
|---|---:|---:|---:|---:|---:|
|33825,11590,47323,14501,51942|0|8160|0|8160|0|
|33825,43598,32380,19609,18204|1|10476|1252|9224|0|

The numerical totals over tested R are respectively (candidates, nonempty profiles, subnodes, packnodes) = (6149973,4284118,494372996,34222806) and (4126383,3345290,526542183,4233169). Every R index occurs once; collision rows violate the A99 distinct rank-one quotient class condition. No coherent leaf, ground test or new pair-carrier test was needed in these two cases. These are exhaustive fixed-code exclusions, not a census of all B.

## Complete normalization of extensions containing a fixed nonsingular three-pencil
Take P0=span(I,A,B) where I=33825, A=4698 and B=10141 in column encoding (A92 type index 3). Every projected bottom containing a left-right equivalent pencil is equivalent to an extension containing P0. Such extensions correspond exactly to two-spaces in the 13-dimensional quotient M4/P0. Enumerate a<b<a+b using binary integer coordinates in a fixed complement. A nonzero coset C has at most one element annihilating any input point, because evaluation on P0 is injective. For each point, evaluation of P0 is a hyperplane of the 4-space. The annihilator's value on a coset is a linear functional in the two quotient generators. Surjectivity on the extension is equivalent to not both values being zero, or to the kernel-point sets of the first two cosets being disjoint. In this case exactly one of the three cosets contributes a kernel point. The transpose condition follows because the kernel-point annihilator of P0 defines a bijection of the two sets of 15 projective points: its inverse is obtained by transpose evaluation. Thus the same forbidden pair-of-zero conditions apply on the transpose side. Filter each coset by rank at least two; count k; test the 31 hyperplanes of B for nonsingularity.

To quotient by the stabilizer, enumerate u invertible and w nonzero in P0, set v=w^{-1}u^{-1}, and retain u P0 v=P0. This is complete since every stabilizer pair sends some nonzero w to I. The 168 pairs act on the two-spaces of M4/P0. The orbit program marks every member, asserts invariance and disjointness, and checks that all raw retained extensions are covered. Counts:
| k | raw residual extensions | removed for nonsingular four-pencil | distinguished-pencil orbits |
|---:|---:|---:|---:|
|0|36960|0|228|
|1|87808|0|555|
|2|23548|84|155|
These are distinguished-pencil orbits, not asserted to be distinct unmarked bottom equivalence classes.

## Exact packing computation
For fixed B, scan its orthogonal complement F (2048 matrices) for invertibles. Enumerate bases of every nonsingular R by successive least elements of the span, requiring the seven nonzero words invertible. This gives one representative of every R with no quotienting assumptions. Apply A99 collision filter. Extend the basis of R by least available elements of F to coordinates on L=F/R, and record for each nonzero coset all rank-two words, their output carriers and input carriers. Differences in R are invertible, so no coset repeats an input or output rank-two carrier. Enumerate all four-spaces J in L in RREF order with the A46 bound of at most 15 rank-two words and per-output-plane profile capacity. Intersect the permitted profiles for each new coset. The top list is formed by enumerating normalized nonsingular three-pencils through I (95872 distinct ordered seven-profile arrays; 13696 sorted arrays). The disjoint packing search selects each of seven profile positions, with only necessary filters before disjointness. If a disjoint leaf exists, additionally test the A92 Fano and input-carrier conditions and A40 pair-carrier obstruction. A positive row exports a witness; it stops at the first positive leaf and is not an exhaustive listing of all positive leaves. A zero-survivor row exhausts the search.

The type-3 k=0 family is reduced to all R over the 228 representatives, and is ready for an exact 32-shard workflow. No complete exclusion of this family is claimed before full aggregate coverage and zero surviving rows. All computations are reproducible from b0orbit40.cpp, flag_b01_40.cpp, replay_b0flag40.py and the workflow flag-b0type3-k0-agent40.yml. The two fixed-code sweeps above were run locally.
