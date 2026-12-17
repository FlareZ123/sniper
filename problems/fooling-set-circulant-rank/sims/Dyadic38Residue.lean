import Std
namespace Dyadic38
theorem residue_pair {A : Type} (zero r s high : A)
    (hne : high ≠ zero)
    (atZero : r = zero ∨ s = zero)
    (atLowHigh : r = zero ∨ s = high)
    (atHighLow : s = zero ∨ r = high) :
    r = zero ∧ s = zero := by
  rcases atZero with hr | hs
  · refine ⟨hr, ?_⟩
    rcases atHighLow with hs | he
    · exact hs
    · exact False.elim (hne (he.symm.trans hr))
  · refine ⟨?_, hs⟩
    rcases atLowHigh with hr | he
    · exact hr
    · exact False.elim (hne (he.symm.trans hs))
theorem mixed_odd_required (u v w : Int)
    (hu : u = 1 ∨ u = -1) (hv : v = 1 ∨ v = -1)
    (hw : w = 1 ∨ w = -1) : w ≠ u + v := by
  rcases hu with hu | hu <;> rcases hv with hv | hv <;>
    rcases hw with hw | hw <;> omega
theorem binary_translation (a b c : Int)
    (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (h0 : a = c) (h1 : b = 1 + c) : c = 0 := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> omega
theorem mismatch_divisibility (q power m : Int)
    (hnd : ¬ q ∣ power) : q * m ≠ -power := by
  intro h
  apply hnd
  refine ⟨-m, ?_⟩
  rw [Int.mul_neg, h, Int.neg_neg]
#print axioms residue_pair
#print axioms mixed_odd_required
#print axioms binary_translation
#print axioms mismatch_divisibility
end Dyadic38
