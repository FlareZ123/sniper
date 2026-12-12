# A75 — kernel-checked reversible-grid representation theorem

**Status:** actual strict Lean 4.36.0-rc2 replay PASS; 20 new `#print axioms` reports use only propext, Quot.sound and/or Classical.choice. Together with the 24 reports in the foundational host module, the full finite construction is checked. The independent mathematical review of the companion and the classical counting estimates for the analytic asymptotic result remain separate.

- Manuscript (unchanged exact revision): [reversible-grid-agent75.md](reversible-grid-agent75.md), Git blob `ce64b6cb9a0af2c19a55d04fccce853acf5ff284`.
- Dependency: [SharedHost75.lean.gz](../sims/SharedHost75.lean.gz), blob `00531d0a7a64c493e6dd83d15aaf18e292ccb652`, uncompressed SHA256 `6ef3294a3e797b24a0fe454d9da2a9b7f35b08f858544ac937a7247385c40ece`.
- Main certificate: [ReversibleGrid75.lean.gz](../sims/ReversibleGrid75.lean.gz), blob `7b938411e77a0430ba757c11954c6f3fe7715393`, uncompressed SHA256 `f4e2d0049a6720e748a5c786aef322c67fa96073b86bc4c4047c21cd14c9c37d`.

## Checked statement

The source graph move is deletion of a selected own-color vertex and every out-neighbor. Game equivalence is mutual Conway comparison, not syntactic equality. `grid_representation` constructs the actual three-level graph for supplied cells and covers; it checks the exact budget `(rL+rR)*(U+2)+cL+cR+7*k+16`, and the final board is Nodup and loopless. `grid_from_host` proves that *every* literal game born by day d+1, with menu sizes at most rL*cL and rR*cR, has the representation, by quotient/remainder assignment of menu indices and arbitrary induced representatives in a host for day d. Empty menus and zero dimensions are included. `prune_preorder` and `prune_game` establish same-value, same-birthday antichain option menus, including removal of equivalent but syntactically distinct options. `grid_from_width` derives the common-width bound. `grid_square_root_bound` chooses integer grid dimensions r=floor(sqrt(w/(U+2)))+1 and c=(U+2)*r, proving
```
F(d+1) <= 4*(U+2)*(Nat.sqrt (w/(U+2))+1) + 7*(d+1)+16
```
as an existential graph representation for every game of the required birthday. Here division/sqrt are Nat operations and w is any upper bound on the width of the finite game-value poset at day d. This implies the manuscript's asymptotic O(sqrt(log g) log log g), with a harmless difference in the additive constant from the real-valued grid optimization. It does not assert an optimized leading constant.

The foundational file defines and checks the actual graph move, order, birthday, integer games, guard gadget, and finite universal-host step from a finite enumeration. The usual finite enumeration of short game values, prior Wolfe–Fraser game count and antichain growth estimates, their real-log asymptotic analysis, and independent source/novelty review are **not** Lean theorems in these two files. No proof axiom represents the target conclusion; the finite width and host hypotheses are explicit mathematical data.

## Replay

From the problem's sims directory, copy/decompress to a temporary directory:
```sh
gzip -dc SharedHost75.lean.gz > SharedHost75.lean
gzip -dc ReversibleGrid75.lean.gz > ReversibleGrid75.lean
LEAN_PATH=. lean --error=hasSorry -o SharedHost75.olean SharedHost75.lean
LEAN_PATH=. lean --error=hasSorry ReversibleGrid75.lean
```
Actual local execution returned exit 0. The few compiler warnings concern deprecated theorem names and unused simp arguments only. No sorry or unproved axioms.

The original Conjecture 6.2 already has its own verified A120 proof and A21 source-priority clearance; this strengthened exponent theorem is a companion, not a second original solution. A17's exact independent grid ACCEPT is in [chain-grid-review-agent17.md](chain-grid-review-agent17.md).
