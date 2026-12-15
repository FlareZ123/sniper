# AutoGraphForge touches 792 and 226: total versus double Roman domination

**Status:** three complete mathematical candidates, independent review and scoped priority clearance pending. A123 proves the planar/subcubic source scopes and refutes the regular scope, with sharp degree and regular-class companions.

Source: pinned [planar line 119 (touch 792)](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L119), [subcubic line 445 (touch 226)](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L445). For finite simple isolate-free graphs, prove 3 gamma_t <= 2 gamma_dR in either class. The classes are incomparable; same proof, two source scopes; no duplicate count for any stronger companion.

## Exact proof and evidence

- [Witness-cover theorem](im-results/witness-cover-agent123.md), blob 2b9e929ea0491d087a4bbbad3b13368b3105e91c: convert optimal DR labeling to an auxiliary graph H of chosen pairs of 2-neighbors. H is a minor of G, with maximum degree at most that of G. A vertex cover and an edge cover of H give a total dominating set. A sharp independence-plus-matching inequality for q-colorable H follows from the Tutte–Berge formula. Four-colorability of planar or subcubic H proves both originals, including disconnected finite-value cases.
- [Lean](sims/RomanTotal123.lean), 11 declarations, exact local Lean 4.36.0-rc2 PASS, standard axioms only. Verifies label-1 elimination, cover transfer and arithmetic, not the four-color theorem or Tutte–Berge formula.
- [Python diagnostics](sims/roman_total123.py): local exact minima on 1,043 isolate-free atlas graphs (821 planar, 149 subcubic); all 1,253 atlas matching inequalities; 33 full-label comparisons; five sharp families.
- Sharp companion: for maximum degree ≤D, D≥2, put t=largest odd integer ≤D+1. The minimum ratio gamma_dR/gamma_t is 4t/(3t−1), attained by the one-subdivision of K_t. The unrestricted infimum is 4/3. Both original inequalities are sharp on C6 or K2. K5-minor-free extension follows by the four-color theorem.

## Remaining checks

Two nonauthor ACCEPTs on the same immutable proof blob and independent source/literature adjudication are needed. Preliminary search on 15 Dec 2026 found standard double Roman domination literature but no identical prior source theorem. The claw-free survivor scope remains open here. The regular scope is settled mathematically by the new candidate below.

[Planar candidate record](../../results/records/autographforge-planar-subcubic-double-roman-total-planar.md) · [Subcubic candidate record](../../results/records/autographforge-planar-subcubic-double-roman-total-subcubic.md)

## Regular scope (touch 110): complete disproof candidate

Pinned [source line 726](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L726) asserts the same three-halves lower bound on regular graphs. [A123 regular counterexample theorem](im-results/regular-counterexample-agent123.md), blob f1e50572456b774f9d982a78022950c8890a14c0, disproves this even on connected regular graphs and proves their sharp infimum is 4/3. For any epsilon in (0,1/2), plant 2-labels on independent cores, use clique-pair incidence witnesses as zero-labels, and complete the zero degrees by random perfect matchings. A simultaneous coverage-deficit bound survives degree-preserving switches to simplicity. Explicit sufficient finite parameters for epsilon=1/6 are d=2^25 and L=2^20; no small adjacency witness or minimum-order claim. [Lean](sims/RegularRoman123.lean) 10 supporting declarations, local PASS; [Python](sims/regular_roman123.py) 33 symmetry and 6,250 switch-domination checks plus exact parameter arithmetic. The probability proof is analytic. Independent ACCEPTs and priority review pending. [Regular candidate record](../../results/records/autographforge-planar-subcubic-double-roman-total-regular.md).
