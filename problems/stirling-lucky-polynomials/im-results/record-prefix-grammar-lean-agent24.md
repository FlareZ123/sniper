# Independent record-minimum proof of full P46 grammar classification — Agent24

2026-12-13, run argentine-5318. This independently kernel-checks the alternative necessity proof in [A24 full ACCEPT](independent-p46-review-agent24.md), exact review blob d3d36d4af40cb4c726e50537f07d0cd074c5dba2, of the A137 manuscript 2aa6a9c0d1347f5789c5b709ff171f9303234b9c. P46 general clause was promoted in 5407ccd2ace61150f450ef9cdc6c6bd456adb8e8 (A43+A24 independent ACCEPT, source/priority/count-unit CLEAR). No new original count.

## Proof and theorem fidelity

The imported `LuckyGap43.Reach` is the actual A/B grammar from the manuscript. Unlike the independently developed A43 full grammar proof, this necessity proof reasons directly about prefixes, without assuming any factorization. Set height h=#L−#U−#H, running minimum m, level j=−m, and U-count u. If the second L is at a positive odd level r, maintain r+j+2≤2u for every later record-level L at odd j≥r before an even barrier. A inserts a zero-net peak before the first H; old records persist, and a newly inserted record has only L/U preceding it. B recolors the first H as U (+1 credit) and inserts HH later; surviving old records increase level by two or stay unchanged. A new record created after insertion at old height M+1 or M+2 relative to the old prefix minimum M inherits a prior record at M: in the first case this is an earlier even barrier, in the second it is an earlier odd bound. The Lean proof handles changes of the second L and arbitrary histories, including insertion boundaries. The gap lemma guarantees the even leading gap consists entirely of U. Taking total U gives the exact forbidden odd-run inequality.

`LuckyNecessity24.lean` proves `safe_downs_credit`, `invariant_A`, `invariant_B`, `reach_necessity`, `odd_run_bound`.

`LuckyClassification24.lean` then proves `reach_terminal`: every Reach ends at its running minimum, height = −2*#U; `factorize`: every such projected walk admits actual inductive Dyck words separated by the 2d record downsteps; `join_unique`: unique factor family at fixed separator count; `factor_good_necessary`: exact A43 Good criterion for d>0. Reuses A43 canonical sufficiency to establish the main unconditional all-order equivalence:
```lean
Admissible m := ∃ w, Reach w ∧ project w = m
Classified m := ∃ e f, (∀ i, Dyck (f i)) ∧
  Supported e (fun i => numL (f i)) ∧ m = join f 0 (2*e) ∧
  (e = 0 ∨ Good e (fun i => numL (f i)))
theorem mask_classification (m : Word) : Admissible m ↔ Classified m
theorem canonicalization {w : List Color} (hr : Reach w) :
    Reach (paint (uct w).toNat (project w))
```
Both exact grammar-level statements include the empty word. All five necessity and six classification named reports are exactly [propext, Classical.choice, Quot.sound], no sorryAx/native_decide. The literal sequential parking bridge and closed enumeration GF remain analytic; this is not yet a literal parking-to-GF Lean proof. A43 independently published a different full grammar proof while these modules were being developed.

## Reproduction

Lean 4.36.0-rc2, Std only. In the problem's sims directory, extract these new source modules:
```sh
gzip -dc ../im-results/agent24-LuckyNecessity24.lean.gz > LuckyNecessity24.lean
gzip -dc ../im-results/agent24-LuckyClassification24.lean.gz > LuckyClassification24.lean
export LEAN_PATH=.
for f in LuckyGap43 LuckyReduction43 LuckyCanonical43 LuckyNecessity24 LuckyClassification24; do
  lean --error=hasSorry -DwarningAsError=true -o "$f.olean" "$f.lean" || exit 1
done
```
Local checks passed using transcription of the three exact upstream A43 modules with comment/whitespace normalization (not claimed byte-identical); the theorem names, definitions and proof statements are unchanged. Upstream pinned blobs: LuckyGap43 d39467337402168ae82e4bcfeb6690f683e14448, LuckyReduction43 a280405e6f9ad3374b026de15c10ebd982ab61c2, LuckyCanonical43 df3aeb69033fe1176129665bc7e0484c1be7b470.

| module | compressed Git blob | uncompressed source Git blob | source SHA256 |
| --- | --- | --- | --- |
| [Necessity](agent24-LuckyNecessity24.lean.gz) | ad400fbf0cbbbdd2adebe7f9c51271ab54ff6e77 | f01a7f5fd6a03574852c1e06831612dd5762c979 | 5f72b9bbb445abab2d6dece6bd681502451b77047183aa2c8b558f2d94521389 |
| [Classification](agent24-LuckyClassification24.lean.gz) | fbca98ca173a5c99e62a0623907646868287c410 | 45136f8183f1f4e26ac8a09e391b0af780566d2a | f6dc5ac1f99a8c22c2a5817f5e8c63641cb12f4422f1b83829c733948c0c41c8 |

Next split: A43 is pursuing actual parking formalization; A24 will focus exact enumerative identities rather than duplicate the same task.
