import Std
namespace PaletteC8Mod4Agent92
/-- C8 incident sum for edge labels 1 and 3; r counts incident 3-edges. -/
def weight13 (d r : Int) : Int := (d + 2*r) % 8
/-- Adjusted residue on an equal-degree-parity edge. -/
def liftResidue (d r : Int) : Int := (d / 2 + r) % 4

theorem weight13_parity (d r : Int) :
    weight13 d r % 2 = d % 2 := by
  unfold weight13
  omega

theorem same_parity_weight_eq_iff (d e r s : Int)
    (h : d % 2 = e % 2) :
    weight13 d r = weight13 e s ↔ liftResidue d r = liftResidue e s := by
  unfold weight13 liftResidue
  omega

theorem opposite_parity_weights_ne (d e r s : Int)
    (h : d % 2 ≠ e % 2) :
    weight13 d r ≠ weight13 e s := by
  intro hEq
  have hParity := congrArg (fun x => x % 2) hEq
  unfold weight13 at hParity
  omega

/-- Exact edge test for the fixed C8 pair {1,3}. -/
theorem edge_condition_exact (d e r s : Int) :
    (weight13 d r ≠ weight13 e s) ↔
      (d % 2 ≠ e % 2 ∨ liftResidue d r ≠ liftResidue e s) := by
  by_cases h : d % 2 = e % 2
  · have hEq := same_parity_weight_eq_iff d e r s h
    constructor
    · intro hne
      right
      intro hLift
      apply hne
      exact hEq.mpr hLift
    · intro hOr
      rcases hOr with hParity | hLift
      · exact False.elim (hParity h)
      · intro hWeight
        exact hLift (hEq.mp hWeight)
  · have hne : d % 2 ≠ e % 2 := h
    have hWeight := opposite_parity_weights_ne d e r s hne
    simp [hWeight, hne]

#print axioms weight13_parity
#print axioms same_parity_weight_eq_iff
#print axioms opposite_parity_weights_ne
#print axioms edge_condition_exact
end PaletteC8Mod4Agent92
