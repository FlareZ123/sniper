import Std

namespace RationalBicirculant8

-- A signed-digit evaluation of a difference of two trace values after
-- factoring out the power at its first nonzero change.
def evalDigits (p : Int) : List Int → Int
  | [] => 0
  | d :: ds => d + p * evalDigits p ds

theorem first_digit_nonzero (p d : Int) (ds : List Int)
    (hp : 3 ≤ p) (hd : -2 ≤ d ∧ d ≤ 2) (hne : d ≠ 0) :
    evalDigits p (d :: ds) ≠ 0 := by
  simp only [evalDigits]
  intro h
  have hdiv : p ∣ d := ⟨-evalDigits p ds, by rw [Int.mul_neg]; omega⟩
  rcases hdiv with ⟨z, hz⟩
  have hz0 : z ≠ 0 := by intro h0; subst z; simp at hz; exact hne hz
  by_cases hpos : 0 < z
  · have hh : p ≤ p*z := by
      calc
        p = p*1 := by simp
        _ ≤ p*z := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  · have hh : p*z ≤ -p := by
      calc
        p*z ≤ p*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        _ = -p := by simp
    omega

theorem digits_zero_iff (p : Int) (ds : List Int) (hp : 3 ≤ p)
    (hd : ∀ d ∈ ds, -2 ≤ d ∧ d ≤ 2) :
    evalDigits p ds = 0 ↔ ∀ d ∈ ds, d = 0 := by
  induction ds with
  | nil => simp [evalDigits]
  | cons d ds ih =>
    have hb := hd d (by simp)
    have ht : ∀ x ∈ ds, -2 ≤ x ∧ x ≤ 2 := by
      intro x hx; exact hd x (by simp [hx])
    constructor
    · intro he
      have hd0 : d = 0 := by
        by_cases hz : d = 0
        · exact hz
        · exact False.elim (first_digit_nonzero p d ds hp hb hz he)
      have he0 : evalDigits p ds = 0 := by
        simp [evalDigits, hd0] at he
        exact (Int.mul_eq_zero.mp he).resolve_left (by omega)
      have hz := (ih ht).mp he0
      intro x hx
      simp at hx
      rcases hx with rfl | hx
      · exact hd0
      · exact hz x hx
    · intro h
      have hd0 := h d (by simp)
      have ht0 : ∀ x ∈ ds, x = 0 := by
        intro x hx; exact h x (by simp [hx])
      simp [evalDigits, hd0, (ih ht).mpr ht0]

#print axioms first_digit_nonzero
#print axioms digits_zero_iff
end RationalBicirculant8
