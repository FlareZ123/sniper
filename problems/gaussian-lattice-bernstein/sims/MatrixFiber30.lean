import Std

namespace MatrixFiber30

-- The z-dependent terms in the conjugated annihilator all collapse
-- to the common factor from the sum of the transverse shifts.
theorem common_transverse_exponent (z b selected omitted : Int) :
    z*(selected+omitted) - z*omitted - (z-b)*selected = b*selected := by
  grind

-- The compensation root is exactly the intersection of the
-- longitudinal fiber and the killing affine hyperplane.
theorem compensated_root (a c b z : Int) (h : c*z = a-b) :
    c*z+b = a := by omega

-- The translation identity in the Gaussian conjugation.
theorem gaussian_shift (x h : Int) :
    h^2 - (x+h)^2 = -x^2-2*x*h := by grind

-- In the bounded-step mixed-difference reduction, an exponential
-- factor times its inverse cancels.  Abstract the shifts by variables.
theorem small_step_identity (Tplus Tbase Aplus Abase Ah : Int)
    (ha : Aplus = Ah*Abase) :
    (Tplus-Aplus)-Ah*(Tbase-Abase)=Tplus-Ah*Tbase := by grind

-- Finite-color cluster bound: at most m nodes per color in a
-- connected subcollection would bound its total size by colors*m.
theorem finite_color_bound (counts : List Nat) (m : Nat)
    (h : ∀ x ∈ counts, x ≤ m) : counts.sum ≤ counts.length*m := by
  induction counts with
  | nil => simp
  | cons a rest ih =>
    have ha : a ≤ m := h a (by simp)
    have hr : ∀ x ∈ rest, x ≤ m := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hr
    simp only [List.sum_cons, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

#print axioms common_transverse_exponent
#print axioms compensated_root
#print axioms gaussian_shift
#print axioms small_step_identity
#print axioms finite_color_bound
end MatrixFiber30
