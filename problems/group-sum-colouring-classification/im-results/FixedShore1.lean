import Std

namespace FixedShore1

/-- Coefficients in ascending degree; evaluate modulo a positive modulus. -/
def eval (m : Nat) (cs : List Nat) (x : Nat) : Nat :=
  cs.foldr (fun c acc => (c + x * acc) % m) 0

/-- A nonzero residue of the constant coefficient prevents a root at a
multiple of the modulus. The full chromatic recurrence is in the checker. -/
theorem constant_ne_zero (m h c q : Int) (hm : m ∣ h)
    (hc : ¬ m ∣ c) : c + h * q ≠ 0 := by
  intro he
  obtain ⟨k, hk⟩ := hm
  apply hc
  refine ⟨-(k*q), ?_⟩
  rw [hk] at he
  calc
    c = -(m*k*q) := by omega
    _ = m * -(k*q) := by rw [Int.mul_assoc, Int.mul_neg]

/-- The three residual polynomial certificates, after the exact recurrence. -/
theorem residual_14_7 : ∀ x : Fin 2, eval 2 [1,1,1] x.val ≠ 0 := by decide

theorem residual_19_5 : ∀ x : Fin 2, eval 2 [1] x.val ≠ 0 := by decide

theorem residual_14_17 : ∀ x : Fin 23,
    eval 23 [21,16,4,11,1,3,17,15,13] x.val ≠ 0 := by decide

end FixedShore1

#print axioms FixedShore1.constant_ne_zero
#print axioms FixedShore1.residual_14_7
#print axioms FixedShore1.residual_19_5
#print axioms FixedShore1.residual_14_17
