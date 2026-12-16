# A92: exact normal forms for the residual two-rank-two bottom flag

## Scope

This is a computer-assisted classification and a finite reduction for the width-eight matrix companion of binary AU(3,7), not a new original. We use A44's [near-invariant packing theorem](near-invariant-singular-packing-agent44.md), pinned manuscript blob d81de6ad26202378020de899767966f5c5a9f5d2, its output-capacity checker, and the previous A46/A79 exclusion of nonsingular four-pencils. The flag is a=3,b=4; B is the resulting five-dimensional subspace of 4-by-4 binary matrices, with each nonzero input and each nonzero dual output vector having a one-dimensional evaluation kernel. There are exactly two rank-two words and no rank-one words. Their nonzero right kernel point sets and their nonzero left kernel point sets are disjoint. Thus the two words have complementary kernels and complementary images. Their sum is nonsingular; after left-right normalization of the sum to I and a conjugation they are precisely E=diag(I_2,0), F=diag(0,I_2). They sum to I.

The remaining nine nonzero input points must each be the kernel point of a unique rank-three word; similarly on the left. The rank distribution is therefore (1,0,2,9,20). Conversely these disjoint kernel conditions and the stated ranks are sufficient for the two evaluation-kernel conditions (they do not imply an AU representation).

## Exhaustive bottom classification

Encode matrices by column-packed four-bit blocks. E=33, F=33792, I=33825. Put S=<E,F>. The quotient M_4(F_2)/S has dimension 14. For each nonzero quotient element use the smallest packed integer among its four representatives. A coset is admissible if all four matrices have rank at least three, and all their nonzero right and left kernels are disjoint, including from the axes already consumed by E,F. Its right and left kernel masks encode just the nine residual points. There are 4429 admissible cosets, grouped by the number of rank-three members: 0:280, 1:1296, 2:1926, 3:792, 4:135.

The residual equivalence group is exactly the conjugation group preserving the unordered pair {E,F}, of order 72. Indeed any left-right equivalence of normalized B spaces sends the pair to the pair, hence sends I to I, hence is conjugation. Its matrices are block diagonal or block antidiagonal, with two independently invertible 2-by-2 blocks. Its action on the admissible quotient points has 85 orbits.

B/S must be a three-dimensional quotient subspace, all seven nonzero points admissible with pairwise disjoint masks on each side. At least one of its nonzero points can be moved to one of the 85 orbit representatives. For each such point a, enumerate b as the least representative of its coset modulo <a>; then c as least representative modulo <a,b>, with c>b. This covers all three-spaces containing a: choose the least point outside <a> as b, then the least outside <a,b> as c. Check masks for all seven points and require nine covered residual points on each side (the implementation asserts this condition, which follows from the rank distribution of each linear evaluation). Deduplicate by the lexicographically least **sorted image of the original seven-point tuple** under all 72 group elements. Testing all 31 hyperplanes of each lifted B detects whether it contains a nonsingular four-pencil.

The exact census is 29179 partial two-space extensions, 37549 normalized three-space leaves (not an orbit count), 3342 distinct B equivalence classes, 165 containing a nonsingular four-pencil, **3177 residual classes**. An earlier provisional orbit count was inflated by applying transforms to the evolving minimum rather than the fixed tuple; the published corrected algorithm uses the fixed tuple and reproduces the final counts. The ordered residual basis file has SHA-256 cc11c9ec31de5be3c6f3838a2bfafe7ab8471fba05955bd793427d5e393c5794.

## Relative dual-pencil enumeration

For each remaining B, enumerate all three-dimensional full-rank pencils R in B-perp under the entrywise trace pairing. There are exactly 664 nonsingular elements in each B-perp (verified exhaustively by the generator). Enumerate ordered a<b<c in that set, taking b=min(b,a+b), c=min(c,a+c,b+c,a+b+c) and require all seven nonzero words nonsingular. This is the unique basis made by successively taking the least point outside the preceding span. If B has stabilizer G_B within the order-72 group, its action on the dual matrices is g^{-T} r g^T, so retain the least sorted seven-point tuple under that group. For every retained orbit compute |G_B|/|Stab(R)|; the sum of those sizes is asserted equal to the raw enumerated count for each B.

The seven equivalence types of normalized nonsingular three-pencils are obtained as in [the earlier five-dimensional lift census](near-invariant-input-plane-five-agent92.md). Representatives with first generator I, followed by (a,b), and numbers of normalized spaces containing I in their left-right equivalence orbit are:

| Index | (a,b) | Normalized orbit |
|---:|---|---:|
|0|(4698,9135)|7840|
|1|(4698,9149)|23520|
|2|(4698,9644)|35280|
|3|(4698,10141)|840|
|4|(4698,10158)|5880|
|5|(4699,9189)|2352|
|6|(4699,9686)|20160|

The generator normalizes at each of seven nonzero words and conjugates by every GL(4,2) element to obtain each exact type orbit. To classify a candidate R it suffices to normalize at its first nonzero word and test that orbit. The orbits have the checked sizes above. Type 3 has 351075 raw pencils and 346069 relative cases; type 5 has 973700 raw and 959630 relative cases. These counts do not exclude any flag until the corresponding packing sweep has completed.

## Packing reduction and reproducibility

The earlier A44 packing necessity uses the eight-dimensional quotient L=B-perp/R. Seven four-spaces J_x, indexed by nonzero x in F_2^3, must be pairwise disjoint away from zero. The rank-two matrices of R_x (the inverse image of J_x) are counted by their output carrier planes; this profile must be bounded by the profile for a compatible rank-three full-rank top pencil. A single such bound has total weight 15, with each carrier capacity 0,1,3; there are 1008 possible single profiles. All ordered seven-profile tuples from normalized top pencils are generated by the A44 machinery (95872 tuples, 13696 unordered multisets). Each nonzero quotient coset has at most five rank-two lifts, no two with the same output or input carrier since their difference would have rank at most two and belong to the full-rank R. Exact least-bit-pivot RREF enumeration retains each four-space whose rank-two carrier vector is dominated by some profile. Then for each compatible ordered tuple, exhaustively search seven disjoint four-spaces, using the least candidate count first. A44's Fano gluing conditions and our new input-plane conditions are applied only after disjointness. No positive result is a representation: even a survivor remains only a necessary packing.

Sources (C++20, exact binary/integer arithmetic):
- [bk2_census92.cpp](../sims/bk2_census92.cpp), blob baac63ee329ab171ad22b7d886441cd13c3e22e0.
- [bk2_rorbits92.cpp](../sims/bk2_rorbits92.cpp), blob 8b363882525e9e2c88ed56286b5ef779839ec316.
- [bk2_pack92.cpp](../sims/bk2_pack92.cpp), blob 77340127de9d50252fa11fe3b0ea4526316aefc7, derived from A44's flag_singular_pack44.cpp (blob 4654cba99e2ca2f6533d0d4095f846e46ee7d477). New exact input-plane filtering uses [A92 four-space theorem](near-invariant-input-plane-agent92.md) and [five-space theorem](near-invariant-input-plane-five-agent92.md); optional AVX512 acceleration has a scalar fallback. The kernel-basis change preserves the same quotient enumeration; first 1000 type-3 rows exactly matched the earlier executable.

Compile each with g++ -O3 -march=native -std=c++20. Run census with output basis filename, rorbits with basis filename, start/end B indices and type 0..6 (or -1 all), then pack with case filename and start/end case indices. The case rows are k,B index,R index,orbit size,stabilizer size,three R basis integers,five B basis integers. Pack prints a row per case and optional eight-line witness blocks. Its numerical row fields are row index,k,B index,R index,orbit size,number of retained four-spaces,nonempty profile count,RREF nodes,packing nodes,disjoint leaves,Fano leaves,input-plane leaves,survivors. The manually dispatched workflow .github/workflows/flag-k2-agent92.yml partitions B indices into 32 disjoint ranges, checks all source blobs and the basis-file hash, verifies each case row against its source case, aggregates coverage, retains compressed row evidence. An independent reviewer should reconstruct the geometric reductions and audit the finite loops before accepting a complete branch.

**Status at this checkpoint:** classification complete, sweeps not yet certified complete. k=0,1 and the other flag cases remain open. No original ledger change.
