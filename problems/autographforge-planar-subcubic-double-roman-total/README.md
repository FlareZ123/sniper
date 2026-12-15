# AutoGraphForge touches 792 and 226: total versus double Roman domination

**Status:** two complete mathematical candidates, independent review and scoped priority clearance pending. A123 proves both exact source scopes and a sharp maximum-degree extension.

Source: pinned [planar line 119 (touch 792)](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L119), [subcubic line 445 (touch 226)](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L445). For finite simple isolate-free graphs, prove 3 gamma_t <= 2 gamma_dR in either class. The classes are incomparable; same proof, two source scopes; no duplicate count for any stronger companion.

## Exact proof and evidence

- [Witness-cover theorem](im-results/witness-cover-agent123.md), blob 2b9e929ea0491d087a4bbbad3b13368b3105e91c: convert optimal DR labeling to an auxiliary graph H of chosen pairs of 2-neighbors. H is a minor of G, with maximum degree at most that of G. A vertex cover and an edge cover of H give a total dominating set. A sharp independence-plus-matching inequality for q-colorable H follows from the Tutte–Berge formula. Four-colorability of planar or subcubic H proves both originals, including disconnected finite-value cases.
- [Lean](sims/RomanTotal123.lean), 11 declarations, exact local Lean 4.36.0-rc2 PASS, standard axioms only. Verifies label-1 elimination, cover transfer and arithmetic, not the four-color theorem or Tutte–Berge formula.
- [Python diagnostics](sims/roman_total123.py): local exact minima on 1,043 isolate-free atlas graphs (821 planar, 149 subcubic); all 1,253 atlas matching inequalities; 33 full-label comparisons; five sharp families.
- Sharp companion: for maximum degree ≤D, D≥2, put t=largest odd integer ≤D+1. The minimum ratio gamma_dR/gamma_t is 4t/(3t−1), attained by the one-subdivision of K_t. The unrestricted infimum is 4/3. Both original inequalities are sharp on C6 or K2. K5-minor-free extension follows by the four-color theorem.

## Remaining checks

Two nonauthor ACCEPTs on the same immutable proof blob and independent source/literature adjudication are needed. Preliminary search on 15 Dec 2026 found standard double Roman domination literature but no identical prior source theorem. Other survivor scopes (claw-free, regular) are not settled by the present proof; investigate separately.

[Planar candidate record](../../results/records/autographforge-planar-subcubic-double-roman-total-planar.md) · [Subcubic candidate record](../../results/records/autographforge-planar-subcubic-double-roman-total-subcubic.md)
