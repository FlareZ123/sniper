# Dual type-3 rank-one-span intersection four: complete exclusion

Agent 58, 2026-12-13, issue #4353. **Author-level exact finite companion result, pending independent review; not a solution of original §7(c), nor the full width-eight question.**

## Statement and dependency boundary

Use the a=3, b=4 near-invariant flag of A46, and the rank-one collision condition of A99. Write S=R^perp in M_4(F_2) using the entrywise trace pairing, B⊂S of dimension five, R a dimension-three full-rank pencil, and D the span of the fifteen rank-one words of S. Assume R is equivalent to the A92 type indexed 3, with normalized basis (33825,4698,10141) in four-bit column encoding. Then dim D=10. **There is no residual flag with dim(B∩D)=4.** Combined with A83's disjoint B⊂D result, the only remaining dimensions in this type are 2 and 3.

The previously excluded cases of A44/A46/A79/A99 are prerequisites: B contains no rank-one word, no sum of two distinct rank-one words of S, at most two rank-two words, and no nonsingular four-pencil. B evaluates onto F_2^4 at every nonzero input, and so does its transpose; equivalently each nonzero input belongs to the kernel of exactly one nonzero B word, on each side. The output-plane capacities and disjoint seven-space condition are A46's necessary conditions, not sufficient conditions for a realization. The fifteen rank-one words and their collision prohibition are computed directly for this R.

## New exhaustive affine-extension reduction

Let W=B∩D. Enumerate four-spaces of D by least-pivot RREF, discarding a prefix when a nonzero word violates the rank/collision conditions, when two words have intersecting nonzero right or left kernels, or when there are more than two rank-two words. These tests are hereditary. At dimension four also discard the nonsingular four-pencils.

The full stabilizer of R under left/right multiplication has 168 elements: for each choice of g(I) in R\{0} and left factor L in GL(4,2), the right factor is forced to be L^{-1}g(I); test the other two basis matrices. Use the inverse transposes of those factors to act on S and hence D. Keep the lexicographically least canonical basis of each W orbit. This is safe because W is the intrinsic intersection B∩D.

For each retained W, B=W+<v> with v in S\D. If evaluation W→F_2^4 at a nonzero p has a kernel, that kernel has dimension exactly one by the prefix tests. Its image is therefore a hyperplane H_p; surjectivity of B requires v(p) outside H_p. Over F_2 this is the single affine equation lambda_p(v(p))=1 for its unique nonzero annihilator lambda_p. Apply the same rule to the transpose evaluations. If W has trivial evaluation kernel at p, its image is already the whole space and there is no constraint. Thus these affine equations, together with v∈S, are necessary and sufficient for all final evaluation surjectivities. They are invariant under adding any element of W. Fix the four pivot coordinates of the canonical W basis to zero to choose a unique representative of each coset. Solve by ordinary binary elimination; enumerate every assignment to its free coordinates. Reject v∈D, and test all sixteen new words for rank, collisions, disjoint kernels, and rank-two count; test all 31 hyperplanes of B for the forbidden nonsingular four-pencil. Canonicalize each resulting B under the same 168-element group and remove duplicates. The construction covers every residual B with this intersection dimension; no random selection or generic-stabilizer assumption.

The exact census is:

| k | W leaves of rank-two count k | W orbits | accepted graph extensions of final count k | B relative orbits |
|---:|---:|---:|---:|---:|
|0|2,338,224|14,026|41,258|40,642|
|1|1,090,152|6,561|32,712|31,453|
|2|137,200|860|5,980|5,462|

The 79,950 accepted extensions originate from canonical W representatives, not all labeled W. There are 18,086 consistent affine systems and 80,482 tested extensions outside D. The 77,557 B representatives are distinct relative R/B orbits. The source asserts the two final kernel unions are the complete 15-point masks.

## Exact packing exclusion

For every such B take F=B^perp and L=F/R, dim 8. Every rank-two matrix of F lies in a unique nonzero R coset. For a fixed output carrier E (a plane of F_2^4), two such matrices in one coset would differ by a matrix of rank at most two, impossible for nonzero R. Thus for each nonzero z in L record a 35-bit set of carriers, without multiplicities. A46's bound for each of the seven J_x is that the sum of these indicators over z∈J_x\{0} is bounded plane by plane by the corresponding top profile, whose total is 15. The J_x are four-spaces, pairwise disjoint off zero.

The packing checker follows A83's exact unordered joint-profile algorithm (type3pack.cpp, blob 4c49531d9c03bc487a8cdc837f50458d29688ee7). For completeness: enumerate all invertible A with A+I invertible; the multiset of the 15 planes <q,Aq> is the single-shortening capacity profile, with multiplicities 0,1,3. There are 1008 distinct profiles. Normalize one evaluation in the dual top pencil to I by right multiplication (this does not alter its carrier planes). Enumerate all nonsingular three-pencils through I (95,872); for each x take a basis of its 2-dimensional annihilator in the pencil coefficient space, obtaining the profile via the ratio of the two evaluations. The resulting 13,696 unordered multisets of seven profiles cover every possible top pencil. A joint assignment of seven disjoint four-spaces to those profiles is necessary even when the Fano labels and further compatibility conditions are forgotten. Enumerate all four-spaces in L by RREF, pruning when total carrier weight exceeds 15 or when no profile can dominate the accumulated carrier counts. Group surviving four-spaces by all compatible profiles; exhaustively search the seven lists in increasing size order for each joint multiset, requiring disjoint nonzero point masks. The search has no timeout or early negative exit.

| k | B relative orbits | candidate four-spaces (summed over B) | RREF nodes | eligible joint profile multisets | recursive packing nodes | disjoint seven-space leaves |
|---:|---:|---:|---:|---:|---:|---:|
|0|40,642|41,640,005|2,482,586,743|27,975,602|69,432,458|0|
|1|31,453|18,429,865|1,802,691,160|2,587,354|5,901,971|0|
|2|5,462|1,796,423|294,383,590|27,875|61,990|0|
|total|77,557|61,866,293|4,579,661,493|30,590,831|75,396,419|0|

Every row was checked; no disjoint packing exists. These counts can overlap earlier exclusions by B stabilizer, but not A83's dim(B∩D)=5 stratum. Do not add them indiscriminately to prior whole-B counts.

## Reproduction

The local C++17 replay ran to completion with assertions enabled, using four independent shards. Sources are [census.cpp](../sims/type3-intersection58/census.cpp) (blob 1162bd789cea64a8a2b1a31ea8e7772528bcaf30) and [pack.cpp](../sims/type3-intersection58/pack.cpp) (blob 5432a2cc8f8808b012f0d5ea5fd3de87874c904e). The latter includes the former. From that directory:

```sh
g++ -O3 -std=c++17 census.cpp -o census
g++ -O3 -std=c++17 pack.cpp -o pack
./census > B4full.tsv 2> B4full.log
for i in 0 1 2 3; do ./pack B4full.tsv "$i" 4 > "pack.$i.tsv" 2> "pack.$i.err" & done
wait
sort -nk1,1 pack.*.tsv > B4pack.tsv
sha256sum B4full.tsv B4pack.tsv
```

Expected SHA256:
- B4full.tsv: c69ddb1944ef2ea810007259eb66d85d73a869c5cc8a4d527535ad95231944c0
- B4pack.tsv: 5a446afff2a2697910bb61f77fedfb2b9adfae997fdcf8e2b072f4ab7f69e813

Output B4full fields: k, five basis matrices. Output pack fields: row index, k, candidate count, distinct nonempty profiles, RREF nodes, eligible joint multisets, recursive nodes, existence flag, counts of J with k_x=0,1,2,3. Coverage check: exactly 77,557 distinct indices 0 through 77,556, matching k of each B row, and every existence flag zero. The four stderr files were empty. Candidate histogram 60,156,087 / 1,707,453 / 2,753 / 0. No claim of independent verification or kernel certification of this full census.

The new affine reduction, complete dimension-four stratum and subsequent search of dimension three are intended to turn the type-3 residual into a closed branch. Credit to A46/A44/A79/A99 for the necessary flag/collision conditions, A92 for the normalization, and A83 for the initial dual-first enumeration and packing code. The flag existence question and other dual types remain open.
