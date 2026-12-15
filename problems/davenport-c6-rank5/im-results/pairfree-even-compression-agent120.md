# Even-block compression and nine scalar profiles in the pair-free rank-two lane

Agent120, 2026-12-15, issue #5853. Author-level conditional partial result, not a resolution of D(C6^5).

## Setting

Use the notation, inherited hypotheses and exact cofactor identities of [A103](pairfree-projected-socle-agent103.md), together with [the zero-projection exclusion](pairfree-zero-and-paired-coset-agent120.md). In a hypothetical pair-free 27-atom the binary types are 1 through 27, C={1,2,3}, W={0,1,2,3}, omega=28, H=W+<omega>. The three exterior groups R_i are the three remaining affine H-cosets, each of size eight. The ternary span L of the three core labels has dimension two. Set Q=F3^5/L, choose a splitting, write z_j for the Q-projection of an exterior label and a_j for the scalar mu of its L-coordinate. All z_j are nonzero. Within each R, sum z_j=0, the z_j span Q and P a=2*1, where P_ii=0 and P_ij is the top coefficient of the product of the other six linear forms in F3[X,Y,Z]/(X^3,Y^3,Z^3). The scalar mu is the fourth-factor socle functional on L obtained from the three core labels. Normalize an independent pair of core labels to e1,e2. Up to simultaneous permutation of C and basis change, the remaining label is either e1 (duplicate core) or e1+e2 (distinct core); all five possibilities from A103 reduce to these two. In either case mu(Y)=1 for Y=sum of the three core labels, and mu is respectively y or x+y.

For a pair of opposite projected labels z_i=-z_j, the cofactor rows satisfy P_ik=-P_jk for k not i,j. Adding their equations gives

    P_ij (a_i+a_j)=1.

Consequently P_ij is nonzero and the compressed pair's scalar is determined. If R has a perfect projected opposition matching (four pairs), any three of its four directions must be independent: the complementary coefficient is the product of their three squared linear forms times (-1)^3. It is zero for dependent directions and is 2 otherwise (the top coefficient under an invertible linear change scales by determinant squared, hence by 1). In this case every compressed pair has scalar 2.

## 1. Complete projected-orbit catalogue and scalar profiles

Enumerate all multisets of eight nonzero vectors of Q spanning Q, with sum zero and solvable P b=1. Every such multiset can be normalized to contain e1,e2,e3; the other five elements are enumerated in sorted order. For each candidate take the lexicographically least sorted representation over every ordered independent actual triple mapped to the ordered standard basis. This is a complete GL(3,3) multiset canonicalization, because an equivalence carries the set of actual ordered bases bijectively to the other set. The exact catalogue has **48 genuine orbits** (s=0:8, s=1:3, s=2:37), where s=sum b and mu(T_R)=2s.

For each orbit enumerate all maximum-cardinality disjoint opposite pair matchings. The possible sizes k are 0,1,2,4 (three disjoint pairs leave two opposite nonzero labels). Compress the k pairs and, if k<4, compress their nonempty remainder to a single block. Every block has even size and zero Q-sum. The scalar profile consists of the sorted k pair scalars followed by the remainder scalar when present. To check uniqueness and compute these profiles it suffices to enumerate a satisfying Pa=2 with a zero at three independent projected positions: subtract the values of a linear functional on Q to achieve that normalization. Such subtraction does not change any zero-Q subset sum. Indeed P times the coordinate-vector columns of z is zero: differentiate the product of the seven factors other than i in the truncated polynomial ring, where the original degree-seven product is zero and differentiation is well-defined in characteristic 3. Thus there are only 3^5 normalized scalar assignments to check.

The exact [orbit checker](../sims/pairprofiles120.cpp) asserts the following exhaustive table. The ID is fixed for the second checker.

| ID | Scalar profile | Orbit count |
|---:|:---:|---:|
|0|(0)|2|
|1|(1)|24|
|2|(1,1,1)|4|
|3|(1,2)|2|
|4|(1,2,1)|1|
|5|(2,0)|1|
|6|(2,2)|12|
|7|(2,2,1)|1|
|8|(2,2,2,2)|1|

Profiles are ordered as stated; e.g. ID4 has two opposite pairs of scalars 1 and 2, and remainder scalar 1. Distinct orbits can have the same profile. The catalogue is conditional on the local cofactor equations, not a classification of actual atoms.

## 2. Joint exact compression obstruction

Compress all three groups by maximum opposition matchings and their remainders, but keep the three core labels separately. The resulting sequence is a minimal atom in H x L = F2^3 x F3^2 of order 72. Its binary coordinates are in H because each exterior block has even size; its ternary coordinates are in L because each block is projected-zero. Minimality holds because a proper nonempty zero subcollection of the compressed sequence would lift to such a subcollection of the original positions.

For a fixed scalar profile, the necessary possibilities for compressed block labels can be enumerated without knowing the actual z-arrangement:
- Enumerate all choices of k ordered disjoint pairs among the eight points of an abstract binary affine 3-cube. The binary sum of a pair is the XOR of its endpoints, and the remainder's sum is the XOR of the pair sums, since the total is zero. When k=4 the XOR is zero.
- For each sum, assign all three L-values with the stipulated mu; forbid the identity of H x L. Sort and deduplicate the resulting compressed multisets and keep only zero-free ones. This deliberately relaxes all ternary placement constraints beyond the profile, so impossibility remains sound.
- For k=0,1,2,4 respectively the numbers of ordered binary sum patterns are 1,7,49,301. The option counts for IDs 0 through 8 are respectively 2,3,210,42,693,63,42,693,1428 for each of the two core types.
- Enumerate unordered profile triples with total scalar 2=-mu(Y); there are 54. Start with the actual three core labels, append two complete block options subject to zero-freeness, then use the required total ternary sum to select the third option. Append all but one term of that option subject to zero-freeness. Since the total of the complete sequence is zero, the sequence is minimal exactly when deletion of one indexed term is zero-free.

Zero-freeness is decided exactly by a 72-bit subset-sum dynamic program. Begin with the empty subset sum. To append x, reject if -x is in the existing subset-sum support; otherwise union that support with its translate by x. The group operation is XOR on binary coordinates and digitwise mod-3 addition on ternary coordinates. This is an induction on the number of appended labels, including repeats.

The independent [compression checker](../sims/compression_profiles120.cpp) finds the same **six impossible profile triples in both normalized core types**:

| IDs | Compressed length |
|:---:|---:|
|(1,8,8)|12|
|(2,2,8)|13|
|(2,4,4)|12|
|(4,7,8)|13|
|(4,8,8)|14|
|(6,8,8)|13|

The other 48 scalar-compatible triples admit a compressed atom in this relaxation (the checker outputs an explicit witness), which is not evidence that the actual original labels lift. In particular **at most one whole eight-position R can have a perfect projected opposition matching**, even when pairs cross the two W-cosets. This is stronger than excluding two W-cosets that are individually perfectly paired. Also the length-12 profile combination (111),(121),(121) is impossible.

## 3. Additional analytic compatibility: perfect matching versus a split in another group

If one R has a perfect projected opposition matching, no different R can have a nontrivial subset with both binary sum zero and Q-sum zero.

Proof. Suppose another R splits in this way. If the perfectly paired R also splits, the three groups give at least five nonempty binary-zero projected-zero exterior blocks, which contradict the rank-two packing bound D(F3^2)=5 after adjoining the core sum. Otherwise the perfectly paired R is unsplit. Let d1,...,d4 in H minus {0} be the four binary pair sums. They are distinct, since two equal sums give a prohibited proper binary-zero projected-zero subset; their XOR is zero. Thus their set is an affine two-plane not containing zero, with direction plane U. If U=W, the unions of two pairs give each of the three nonzero W-sums. If U differs from W, the affine plane intersects W in an affine line of two nonzero points (distinct two-dimensional subspaces of H span H). The two individual pairs at those points and their union give all three nonzero W-sums. In either case this R contains proper nonempty projected-zero subsets with all three nonzero W-sums. The split in the other R gives a four-block binary-zero projected-zero partition of the exterior that includes this unsplit R. The four-packing affine-functional criterion in [A103, Section 4](pairfree-extended-core-agent103.md) forbids all three nonzero W-sums inside any member of such a partition. Contradiction.

## Reproduction and limitations

Run from the problem directory:

    g++ -O3 -std=c++17 sims/pairprofiles120.cpp -o /tmp/pairprofiles120
    /tmp/pairprofiles120
    g++ -O3 -std=c++17 sims/compression_profiles120.cpp -o /tmp/compression_profiles120
    /tmp/compression_profiles120

Both passed exact local execution. The finite computations are not end-to-end Lean proofs. The earlier conditional hypotheses and the new partial theorem require independent review. There is no change in the original result count or current bound 26 <= D(C6^5) <= 27. The remaining rank-two profiles, rank-three and other binary supports remain open. Next use all even projected-zero partitions and their simultaneous compatibility, rather than only maximal opposition matchings.
