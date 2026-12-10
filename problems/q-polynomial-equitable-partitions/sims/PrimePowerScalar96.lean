import Std

set_option warningAsError true

namespace PrimePowerScalar96

def PairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

/-- At a length-increasing shifted prefix, the new word contains an
upgraded axis factor; its excess is at most one. A scalar original
prefix remains scalar at the new minimum. -/
theorem separated_prefix (a b c r s : Nat)
    (hr : r ≤ 2) (hs : s ≤ 1) (hscalar : r = 0 → s = 0)
    (hab : a ≠ b)
    (hp : PairEq a (if r = 0 then a else if r = 1 then b else c)
      b (if s = 0 then b else c)) :
    r = 1 ∧ s = 1 ∧ a = c := by
  have hrc : r = 0 ∨ r = 1 ∨ r = 2 := by omega
  have hsc : s = 0 ∨ s = 1 := by omega
  rcases hrc with hr0 | hr1 | hr2 <;>
    rcases hsc with hs0 | hs1 <;>
    subst r <;> subst s <;> simp [PairEq] at hp hscalar ⊢ <;>
    omega

/-- Cancellation for equal minimum lengths, including the deficient
first-line case. -/
theorem adjacent_cancellation (a b c : Nat)
    (h : PairEq a b a c) : b = c := by
  rcases h with h | h <;> omega

/-- A deficient first block and a unit-coordinate lift have the same
minimum once a length increase is excluded. Its top degree falls to 2. -/
theorem deficient_unit_lift (l h : Nat)
    (hl : 1 ≤ l) (hnoincrease : l ≤ 1)
    (hh : h + 1 ≥ 3) (hunit : h ≤ l + 1) :
    l = 1 ∧ h = 2 := by omega

/-- In a unit-coordinate slab, top degree at least 3 implies length at
least 2. Raising a nonunit anchor can reduce top degree by at most one. -/
theorem anchor_raise (l h : Nat)
    (hh : h + 1 ≥ 4) (hunit : h ≤ l + 1) :
    l ≥ 2 ∧ h ≥ 3 := by omega

/-- Scalar/mixed states are ordered by the sum of their two grade
indices; a top-degree cut of t is rank >= 2t-1. -/
theorem top_cut (l h t : Nat) (hl : l ≤ h) (hh : h ≤ l+1) :
    (h ≥ t) ↔ (l+h ≥ 2*t-1) := by omega

/-- A length cut of t is rank >= 2t on scalar/mixed states. -/
theorem length_cut (l h t : Nat) (hl : l ≤ h) (hh : h ≤ l+1) :
    (l ≥ t) ↔ (l+h ≥ 2*t) := by omega

/-- Once a unit anchor is present, all high-cut states dominate both
low cuts. Raising the anchor from rank >= 6 costs at most two ranks. -/
theorem staged_low_cut (l h l' h' : Nat)
    ( _hl : l ≤ h) ( _hh : h ≤ l+1) (hhigh : l+h ≥ 6)
    ( _hl' : l' ≤ h') ( _hh' : h' ≤ l'+1)
    (hdl : l ≤ l'+1) (hdh : h ≤ h'+1) :
    l'+h' ≥ 4 := by omega

/-- When raising an exceptional anchor, a scalar is unchanged and a
mixed state stays mixed. This guarantees the rank >= 5 needed for the
first low top-degree cut, if any. -/
theorem exceptional_anchor_raise (l h l' h' : Nat)
    ( _hl : l ≤ h) ( _hh : h ≤ l+1) (hhigh : l+h ≥ 6)
    (hshape : (h=l ∧ l'=l ∧ h'=h) ∨ (h=l+1 ∧ h'=l'+1))
    (hd : l ≤ l'+1) : l'+h' ≥ 5 := by omega

/-- The nonunit-anchor case with deficient blocks: after raising to a
unit, the low top-degree cut implies the low length cut. -/
theorem low_top_to_length (l h : Nat) (hunit : h ≤ l+1)
    (hcut : h ≥ 3) : l ≥ 2 := by omega

#print axioms separated_prefix
#print axioms adjacent_cancellation
#print axioms deficient_unit_lift
#print axioms anchor_raise
#print axioms top_cut
#print axioms length_cut
#print axioms staged_low_cut
#print axioms exceptional_anchor_raise
#print axioms low_top_to_length
end PrimePowerScalar96
