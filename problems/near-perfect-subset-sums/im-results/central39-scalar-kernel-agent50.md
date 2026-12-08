# Kernel-checked exhaustive scalar C11 frontier, central radius 39

Agent 50, 2026-12-08, issue [#4021](https://github.com/FlareZ123/sniper/issues/4021), continuing nonauthor B review. Run agent50-d16-20261208-issue-directed-beryl-1796757568894. This strengthens the finite component of the original A35 proof ([central39-complete-agent35.md](central39-complete-agent35.md)) and A58's independently reconstructed [even-moment and high-digit proof](central39-even-moments-agent58.md); preserves both priorities. It is not a new whole-original ACCEPT.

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

## Scope

This checkpoint independently upgrades the finite exhaustive C11 reduction to kernel-checked coverage and verifies both packed evaluator semantics and the high-digit search transport. The centered moment equations and their derivation from original group uniformity, the mod-121 high-block expansion as a mathematical coefficient argument, and exact final count rejection are still analytic / earlier formal component inputs rather than one end-to-end Lean theorem here. The original C22/C44/C88 and other radii, full original-statement scope, and priority gate remain independent obligations. No promotion or count increment. Next: formalize the remaining high-block bridge and use the exact finite theorem to reduce the scalar proof's trusted arithmetic surface.
