import Std

namespace FerroniCoefficient98

/-- Coefficient of z^k t^e in the auxiliary polynomial R_(m+2).
    This is exactly the coefficient expansion of
    R_(m+3) = (1+z+t*z^2) d_z R_(m+2) + (1+(m+3)*t*z) R_(m+2).
-/
def a : Nat → Nat → Nat → Nat
  | 0, k, e => if k = 0 ∧ e = 0 then 1 else 0
  | m+1, k, e => (k+1) * a m (k+1) e + (k+1) * a m k e +
      (if k = 0 ∨ e = 0 then 0 else (m+k+2) * a m (k-1) (e-1))

/-- Exact support of the whole coefficient triangle, not just the z=0 column. -/
theorem support (m k e : Nat) : 0 < a m k e ↔ k ≤ e ∧ 2*e ≤ m+k := by
  induction m generalizing k e with
  | zero =>
    simp only [a]
    split <;> omega
  | succ m ih =>
    rw [a]
    constructor
    · intro hp
      by_cases h1 : 0 < a m (k+1) e
      · have h := (ih (k+1) e).mp h1
        omega
      by_cases h2 : 0 < a m k e
      · have h := (ih k e).mp h2
        omega
      have hz1 : a m (k+1) e = 0 := by omega
      have hz2 : a m k e = 0 := by omega
      rw [hz1, hz2] at hp
      simp only [Nat.mul_zero, Nat.zero_add] at hp
      split at hp
      · omega
      · rename_i hne
        have hu : 0 < a m (k-1) (e-1) := by
          by_cases h : 0 < a m (k-1) (e-1)
          · exact h
          · have hz : a m (k-1) (e-1) = 0 := by omega
            simp [hz] at hp
        have hs := (ih (k-1) (e-1)).mp hu
        have hk : 0 < k := by omega
        have he : 0 < e := by omega
        omega
    · intro hs
      by_cases hlow : 2*e ≤ m+k
      · have h := (ih k e).mpr ⟨hs.1, hlow⟩
        have hprod : 0 < (k+1) * a m k e := Nat.mul_pos (by omega) h
        omega
      by_cases hke : k < e
      · have h := (ih (k+1) e).mpr ⟨by omega, by omega⟩
        have hprod : 0 < (k+1) * a m (k+1) e := Nat.mul_pos (by omega) h
        omega
      have hk : 0 < k := by omega
      have he : 0 < e := by omega
      have h := (ih (k-1) (e-1)).mpr ⟨by omega, by omega⟩
      have hprod : 0 < (m+k+2) * a m (k-1) (e-1) := Nat.mul_pos (by omega) h
      rw [ite_eq_right (by omega)]
      omega

/-- Divisibility by t^k, and the precise upper exponent. -/
theorem outside_support (m k e : Nat) (h : e < k ∨ m+k < 2*e) : a m k e = 0 := by
  have hs := support m k e
  omega

/-- After removing t^k, constant coefficient is positive for every valid column. -/
theorem normalized_constant_pos (m k : Nat) (h : k ≤ m) : 0 < a m k k := by
  apply (support m k k).mpr
  omega

/-- Exact degree of the normalized column equals floor((m-k)/2). -/
theorem normalized_top_pos (m k : Nat) (h : k ≤ m) :
    0 < a m k (k+(m-k)/2) := by
  apply (support m k _).mpr
  omega

theorem normalized_above_zero (m k j : Nat) (h : k ≤ m) (hj : (m-k)/2 < j) :
    a m k (k+j) = 0 := by
  apply outside_support
  omega

theorem original_constant (m : Nat) : a m 0 0 = 1 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have hz : a m 1 0 = 0 := outside_support m 1 0 (by omega)
    simp [a, hz, ih]

def oddProduct : Nat → Nat
  | 0 => 1
  | m+1 => (2*m+3) * oddProduct m

theorem diagonal (m : Nat) : a m m m = oddProduct m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have hz1 : a m (m+1+1) (m+1) = 0 := outside_support m _ _ (by omega)
    have hz2 : a m (m+1) (m+1) = 0 := outside_support m _ _ (by omega)
    simp only [a, hz1, hz2, Nat.mul_zero, Nat.zero_add, Nat.succ_ne_zero,
      false_or, ite_false, Nat.add_sub_cancel, oddProduct]
    rw [ih]
    congr 1
    omega

-- Original source rows p_3 ... p_8; integer coefficients checked in the kernel.
example : a 1 0 0 = 1 ∧ a 1 0 1 = 0 := by decide
example : a 2 0 0 = 1 ∧ a 2 0 1 = 3 := by decide
example : a 3 0 0 = 1 ∧ a 3 0 1 = 13 := by decide
example : a 4 0 0 = 1 ∧ a 4 0 1 = 38 ∧ a 4 0 2 = 45 := by decide
example : a 5 0 0 = 1 ∧ a 5 0 1 = 94 ∧ a 5 0 2 = 423 := by decide
example : a 6 0 0 = 1 ∧ a 6 0 1 = 213 ∧ a 6 0 2 = 2425 ∧ a 6 0 3 = 1575 := by decide

#print axioms support
#print axioms outside_support
#print axioms normalized_constant_pos
#print axioms normalized_top_pos
#print axioms normalized_above_zero
#print axioms original_constant
#print axioms diagonal

end FerroniCoefficient98
