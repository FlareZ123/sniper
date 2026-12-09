import Std

namespace Sniper.Thinning

-- Algebraic heart of one-coordinate deletion preserving log-concavity.
theorem product_identity (A B b c : Rat) :
  ((A+1)*b+(B-1)*c)*((A-1)*b+(B+1)*c) =
    (A*b+B*c)^2-(b-c)^2 := by
  grind

theorem local_positive (A B a b c d : Rat)
    (hA : 1 ≤ A) (hB : 1 ≤ B)
    (_ha : 0 ≤ a) (hb : 0 < b) (hc : 0 < c) (hd : 0 ≤ d)
    (habc : a*c ≤ b^2) (hbcd : b*d ≤ c^2) :
    ((A+1)*a+(B-1)*b)*((A-1)*c+(B+1)*d) ≤ (A*b+B*c)^2 := by
  let L := (A+1)*a+(B-1)*b
  let R := (A-1)*c+(B+1)*d
  let L' := (A+1)*b+(B-1)*c
  let R' := (A-1)*b+(B+1)*c
  have hL : c*L ≤ b*L' := by
    have H := Rat.mul_le_mul_of_nonneg_left habc (show 0 ≤ A+1 by grind)
    grind
  have hR : b*R ≤ c*R' := by
    have H := Rat.mul_le_mul_of_nonneg_left hbcd (show 0 ≤ B+1 by grind)
    grind
  have hR0 : 0 ≤ b*R := by
    have h1 := Rat.mul_nonneg (show 0 ≤ A-1 by grind) (show 0 ≤ c by grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ B+1 by grind) hd
    exact Rat.mul_nonneg (by grind) (show 0 ≤ R by grind)
  have hL'0 : 0 ≤ b*L' := by
    have h1 := Rat.mul_nonneg (show 0 ≤ A+1 by grind) (show 0 ≤ b by grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ B-1 by grind) (show 0 ≤ c by grind)
    exact Rat.mul_nonneg (by grind) (show 0 ≤ L' by grind)
  have H := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hL hR0)
    (Rat.mul_le_mul_of_nonneg_left hR hL'0)
  have H' : (L*R)*(b*c) ≤ (L'*R')*(b*c) := by grind
  have H'' := Rat.le_of_mul_le_mul_right H' (Rat.mul_pos hb hc)
  have hid : L'*R' = (A*b+B*c)^2-(b-c)^2 := by
    exact product_identity A B b c
  have hs : 0 ≤ (b-c)^2 := by
    by_cases h : 0 ≤ b-c
    · exact Rat.pow_nonneg h
    · have h' : 0 ≤ c-b := by grind
      have hp := Rat.pow_nonneg (n:=2) h'
      grind
  grind

-- Local four-point support conditions follow from a contiguous support.
theorem local_deletion (A B a b c d : Rat)
    (hA : 1 ≤ A) (hB : 1 ≤ B)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (habc : a*c ≤ b^2) (hbcd : b*d ≤ c^2)
    (hzeroB : b = 0 → a = 0 ∨ (c = 0 ∧ d = 0))
    (hzeroC : c = 0 → d = 0 ∨ (a = 0 ∧ b = 0)) :
    ((A+1)*a+(B-1)*b)*((A-1)*c+(B+1)*d) ≤ (A*b+B*c)^2 := by
  by_cases hb0 : b = 0
  · have hs : 0 ≤ (A*b+B*c)^2 := by
      apply Rat.pow_nonneg
      have H1 := Rat.mul_nonneg (show 0 ≤ A by grind) hb
      have H2 := Rat.mul_nonneg (show 0 ≤ B by grind) hc
      grind
    rcases hzeroB hb0 with h | ⟨h1,h2⟩ <;> grind
  · by_cases hc0 : c = 0
    · have hs : 0 ≤ (A*b+B*c)^2 := by
        apply Rat.pow_nonneg
        have H1 := Rat.mul_nonneg (show 0 ≤ A by grind) hb
        have H2 := Rat.mul_nonneg (show 0 ≤ B by grind) hc
        grind
      rcases hzeroC hc0 with h | ⟨h1,h2⟩ <;> grind
    · exact local_positive A B a b c d hA hB ha (by grind) (by grind) hd habc hbcd

end Sniper.Thinning
#print axioms Sniper.Thinning.local_deletion
