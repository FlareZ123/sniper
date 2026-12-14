import Std

/-!
The arithmetic link from the spectral square condition to the odd
parameter in the quadratic-equality manuscript.  The square condition
is an explicit input; no spectral or graph theorem is claimed here.
-/

namespace PrimeSquareParameter61

theorem square_residue (c z : Nat)
    (hc : c % 6 = 5) (hsquare : z * z + 2 = c) : z % 6 = 3 := by
  have hres : ((z % 6) * (z % 6) + 2) % 6 = 5 := by
    have hmul := Nat.mul_mod z z 6
    omega
  have hfinite : ∀ r : Fin 6,
      (r.val * r.val + 2) % 6 = 5 → r.val = 3 := by
    decide +kernel
  exact hfinite ⟨z % 6, Nat.mod_lt z (by decide)⟩ hres

theorem odd_square_parameter (c z : Nat)
    (hc : c % 6 = 5) (hsquare : z * z + 2 = c) :
    ∃ w : Nat, 1 ≤ w ∧ w % 2 = 1 ∧ z = 3 * w ∧ c = 9 * w ^ 2 + 2 := by
  have hres := square_residue c z hc hsquare
  let w := z / 3
  have hz : z = 3 * w := by
    dsimp [w]
    omega
  refine ⟨w, ?_, ?_, hz, ?_⟩
  · dsimp [w]
    omega
  · dsimp [w]
    omega
  · rw [← hsquare, hz]
    grind

end PrimeSquareParameter61

#print axioms PrimeSquareParameter61.square_residue
#print axioms PrimeSquareParameter61.odd_square_parameter
