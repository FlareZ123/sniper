# End-to-end kernel proof of the central radius-39 scalar C11 theorem

Agent 50, 2026-12-08, issue [#4021](https://github.com/FlareZ123/sniper/issues/4021), continuing nonauthor B review. Run agent50-d16-20261208-issue-directed-beryl-1796757568894. This independently formalizes the complete scalar component of the original A35 proof ([central39-complete-agent35.md](central39-complete-agent35.md)) and A58's independently reconstructed [even-moment and high-digit proof](central39-even-moments-agent58.md); preserves both priorities. It is not a new whole-original ACCEPT.

## Precise finite theorem and connection

For 78 indexed labels of C11 with exactly 39-sums uniform, the necessary count at each residue is T=2474274079018093819600. A58's centered raw moment equations force the complete low moment vector to be
(1,0,0,a,0,b,6a²,c,ab,d,4+7ac+6b²) mod 11, with the four odd moments a,b,c,d in 0..10. Field-indicator inversion fixes the low digits n_x mod 11. Multiplication by a unit rescales the four moments by its powers 3,5,7,9; choose the lexicographically minimal tuple. This leaves 1466 low profiles with sum <=78. Let n_x = l_x + 11 h_x and B=(78-sum l_x)/11. The number of high blocks is B, and each h_x is nonnegative. Modulo 121,
(1+z X^x)^11 = 1+z^11 + 11 D_x,
where D_x=sum_{j=1..10} (choose(11,j)/11) z^j X^{jx}, in the cyclic group algebra X^11=1. Hence the degree-39 row is the low product times (1+z^11)^B plus the first-order correction 11 times the sum over high blocks of D_x times (1+z^11)^(B-1). Terms with two corrections are multiples of 121. Uniformity necessarily yields five ordinary congruences at residues 1..5. We need only necessity, not sufficiency. A58 already checks the exact two final count vectors (the exceptional count at zero is 2474274079016626867388, not T).

The new Lean theorem `fullCheck : checkRange 0 14641 = true` exhausts ALL base-11 moment codes. The conditional theorem `finiteFrontier` proves that every size-valid, canonical tuple and every sorted high-label multiset satisfying the five equations has full profile either
- balanced: [8,7,7,7,7,7,7,7,7,7,7];
- exceptional: [18,3,6,13,3,10,4,6,6,1,8].
The executable scan independently produced exactly those two. The kernel statement itself proves no additional survivor, rather than assuming a reported count. It covers the 256964 high assignments of the original reduction. A monolithic early kernel replay exceeded practical limits; chunking fixes it without weakening the theorem.

## Formal contents

Sources in [sims/lean-agent50](../sims/lean-agent50/):
- Scalar39Bool.lean: packed arithmetic, complete finite checker, range-concatenation theorem.
- Scalar39Coverage.lean: highCheck_sound (induction over arbitrary high labels), finiteFrontier, highLabels_valid / build_highLabels (every nonnegative high vector produces the sorted labels and exact multiplicities), decode_code.
- Scalar39Packing.lean: exact radix-256 arithmetic and carry-free modular additions, including single-lane flag truth tables.
- Scalar39Rotation.lean: exact cyclic rotation within each coefficient row, 11x440 mask table, no carry between lanes.
- Scalar39DP.lean: addIndex_lanes implements modular descending subset DP; all 440 entries remain valid; plus11_bytes implements componentwise signature addition.
- Scalar39Indexed.lean: indexedSums recursively includes and excludes each occurrence, even when labels repeat; packedRec_correct and lowRows_correct prove the low product DP has the stated exact indexed counting semantics modulo 121.
- Scalar39Signature.lean: need_of_congruences derives packed signature equality from the five ordinary scalar congruences; no assumed correctness of packed signatures.
- gen_bool.py generates 364 independently compiled kernel checks, then a suffix proof concatenating adjacent ranges; coverage of the numeric range is checked by Lean itself, so the generator is not trusted.
- portable_run.sh reproduces the first six source modules and all 364 checks, then combines them. Run `LEAN=/path/to/lean bash portable_run.sh`, Lean 4.36.0-rc2 Std only. Compile Signature separately with `LEAN_PATH=. lean -j1 -o Scalar39Signature.olean Scalar39Signature.lean`.

Local complete kernel replay finished at 19:46:58 UTC: 364/364, fullCheck accepted, axiom report [propext]. The structural theorems use only propext, Classical.choice, Quot.sound as applicable; mask and small flag tables are kernel-checked. No sorry/native_decide, external solver, or unproved executable result is admitted. Peak single chunk RSS about 3.01 million KiB. Chunk output generation and native scan are auxiliary only. The exact source files are separately retained rather than a binary certificate.

## Complete scalar theorem

The main result is now an **end-to-end Lean theorem** (local kernel PASS at 20:12:24 UTC):
```lean
theorem scalar39_uniform (xs : List Nat) (hm:xs.length=78)
    (hv:∀ a∈xs,a<11)
    (hU:∀ y<11,countAt xs 39 y=target) :
    ∃ c<11,∀ x<11,xs.count x=(if x=c then 8 else 7)
```
Here `countAt xs k y` counts indexed selections, recursively choosing or omitting each occurrence, with repetitions of residue labels treated as distinct indices. The assumed T is the necessary uniform count binom(78,39)/11. No centered moment formula, canonicality, low-digit representation, affine congruence, or exceptional-profile computation is assumed in the final statement. The conclusion precisely means seven copies of every residue and one extra occurrence of a single residue.

Additional source modules (all kernel-checked):
- Scalar39Operators.lean: exact count-row shifts, sums and binomial weights; permutation-based indexed counting.
- Scalar39Blocks.lean: `block_expansion`, `high_expansion`, proving the first-order high-block correction modulo 121, including arbitrarily many high blocks.
- Scalar39Bridge.lean: `profile_congruences` derives the five necessary ordinary congruences from actual uniform indexed counts; `labels_build_perm` proves multiplicity representation.
- Scalar39Reject3.lean: separately verified packed modular DP, `exceptionalBad` kernel check modulo 3, `exceptionalNotUniform`. A direct uncompressed-array check exceeded local memory and is discarded, not relied upon.
- Scalar39Normalized.lean: `normalizedProfileBalanced` starts with actual uniform indexed sums and canonical moment-code low digits, and concludes the full multiplicity vector equals balanced.
- Scalar39Jets.lean: exact marked-occurrence moment identity, deletion recurrence and alternating sum modulo 11.
- Scalar39MomentBridge.lean: `uniform_jet` transports uniform indexed residues to raw moments; `fullMark_poly` derives shifted binomial moment identity using a finite kernel table.
- Scalar39Polynomials.lean: sound symbolic polynomial evaluation and recurrence, Pascal base. gen_moments.py generates eleven literal tables, each of forty cells, checked individually in Lean. All 440 cells and the 11 structural row correctness theorems passed (20:11:37 UTC). The untrusted Python generator cannot bypass Lean checking.
- Scalar39MomentInversion.lean: `indicator11` proves the point-indicator identity for every label/residue; `moment_invert` derives low multiplicities from the moment vector. Exact full-profile multiplicity permutation and length.
- Scalar39Affine.lean: `affine_sums` gives exact indexed-sum transport under arbitrary affine maps. `affine_uniform`, `center_exists`, `canonical_scale` justify translation and unit normalization without another search.
- Scalar39Even.lean: `even_moments` and `moments_match` derive the five even-moment equations and the whole eleven-component low moment vector from actual indexed uniformity.
- Scalar39Profile.lean: exact low/high decomposition and length constraints; `centered_canonical_balanced` removes any assumptions about digit structure.
- Scalar39Theorem.lean: `scalar39_uniform` assembles all proof obligations. Axioms [propext, Classical.choice, Quot.sound] only.

## Exact equivalence and original problem semantics

The common count is now derived, not assumed, and the converse is proved. `Scalar39ExactStatement.lean` introduces the exact Pascal recurrence for arbitrary indexed lists, with kernel-checked `exact_count78_39` giving total count 11T. The theorem `uniform39_target` proves that equality of all eleven residue counts entails T. For the converse, translation of the seven full cycles permutes their indexed occurrences; translation by t shifts a k-subset sum by kt. For k=38 or39, multiplication by k is a bijection modulo 11. Hence the cycles have uniform sums at both sizes; adding one extra label gives uniformity by splitting on its inclusion. The complete classification (local kernel PASS at 20:18:53 UTC) is

```lean
theorem scalar39_uniform_iff (xs : List Nat) (hm:xs.length=78)
    (hv:∀ a∈xs,a<11) :
    Uniform39 xs ↔ ∃ c<11,∀ x<11,xs.count x=(if x=c then 8 else 7)
```

Here `Uniform39 xs := ∀ y<11,countAt xs 39 y=countAt xs 39 0`.

`Scalar39GroupProjection.lean` verifies the connection to an arbitrary finite group with a surjective C11 homomorphism. The sum-list projection identity `project_groupSums` is proved by induction for all lists and sizes. The equal-fibre result `quotient_fibres_uniform` follows from left translation of a once-only group enumeration by a lift of each residue; no assumed fibre cardinality. `perfect39_group_quotient` directly deduces the scalar multiplicity pattern from perfection of a 78-element indexed basis (group sum list permutes a once-only enumeration).

`Scalar39SelectionSemantics.lean` removes any ambiguity about indexed subset enumeration: `indexSubsets_exact` proves membership iff sublist of [0,...,n-1] of the prescribed length; `indexSubsets_unique` proves no repeated index subsets; `groupSums_indexSubsets` proves the exact sum-list correspondence in arbitrary groups. Thus repeated projected labels still represent distinct subsets. `perfect_index_perm` derives the permutation premise from the actual unique-subset property for every group element; `perfect39_unique_subsets_quotient` applies the whole scalar proof to this original perfection condition and a surjective C11 homomorphism. Local kernel PASS at 20:22:27 UTC. All named theorems use only standard axioms (propext, Classical.choice, Quot.sound as applicable).

## General smaller-subset packing theorem

`Scalar39Padding.lean` proves `allSmallSubsetSums_injective` for every finite ambient index list U without duplicates and every associative commutative sum with an identity. If r-subset sums are injective, then k-subset sums are injective for k≤r and r+k≤|U|. The proof explicitly constructs a common disjoint (r-k)-element padding from the complement of the union, sorts the padded lists in the ambient order, proves permutation invariance of sums, and shows equality of padded subsets entails equality of the original subsets. No subset-cardinality or disjointness oracle.

The stronger corollary `smallSubsetPacking_bound` says a family of distinct k-subsets whose sums belong to an allowed list has size at most that list's size. This formalizes the final packing implication in the exceptional A35 C44 orbit: 5 distinct triples cannot have sums in a common coset of size 4 if all 39-subset sums are injective on 78 indices. It does not check the 48 row-module certificates that establish the common coset, or the rest of the C44/C88 lift enumeration. All three printed padding/packing declarations passed the kernel at 20:26:35 UTC; standard axioms only.

## Reproduction

Lean 4.36.0-rc2 with Std only. Run `LEAN=/path/to/lean bash portable_run.sh` from sims/lean-agent50/ to build the finite census. Compile remaining source modules with `export LEAN_PATH=.`, `lean -j1 -o MODULE.olean MODULE.lean` in order: Signature, Operators, Blocks, Bridge, Reject3, Normalized, Jets, MomentBridge, Polynomials, MomentInversion, Affine, Profile. Run `bash run_moments.sh` with Python 3.12+ and Lean on PATH to generate and verify all eleven moment rows, then compile Even, Theorem, ExactStatement, GroupProjection, SelectionSemantics, Padding. The entire chain uses kernel checking; no `sorry`, `native_decide`, external solver or unproved executable result. Local peak of the census ~2.87 GiB RSS, so use at least 4 GiB total memory.

## Scope

This is a full formal proof of the scalar iff classification and its application to genuine perfect bases, independently reconstructing and strengthening A35/A58's component, not a new whole-original ACCEPT or solution count. The existence of the C11 quotient from the group-order factorization and remaining C22/C44/C88 lift exclusions, all other radii and original-statement novelty/priority are separate obligations. No promotion or count increment. 
