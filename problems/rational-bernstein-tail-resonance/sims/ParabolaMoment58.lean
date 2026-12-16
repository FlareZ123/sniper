import Std

namespace ParabolaMoment58

/-- Each atom stores (weight, x-coordinate, y-coordinate). -/
abbrev Atom := Int × Int × Int

/-- Six rational-normal-curve points (j,j^2), with 120 times their
    divided-difference weights. -/
def atoms : List Atom :=
  [(-1, 0, 0), (5, 1, 1), (-10, 2, 4), (10, 3, 9), (-5, 4, 16), (1, 5, 25)]

def moment (a b : Nat) : Int :=
  (atoms.map (fun p => p.1 * p.2.1 ^ a * p.2.2 ^ b)).sum

theorem weights_nonzero : ∀ a ∈ atoms, a.1 ≠ 0 := by decide
theorem centers_nodup : (atoms.map (fun p => (p.2.1, p.2.2))).Nodup := by decide
theorem atoms_on_parabola : ∀ a ∈ atoms, a.2.2 = a.2.1 * a.2.1 := by decide

theorem moment_00 : moment 0 0 = 0 := by decide
theorem moment_10 : moment 1 0 = 0 := by decide
theorem moment_01 : moment 0 1 = 0 := by decide
theorem moment_20 : moment 2 0 = 0 := by decide
theorem moment_11 : moment 1 1 = 0 := by decide
theorem moment_02 : moment 0 2 = 0 := by decide

theorem all_moments_degree_le_two (a b : Nat) (h : a + b ≤ 2) :
    moment a b = 0 := by
  have ha : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hb : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases ha with rfl | rfl | rfl <;>
    rcases hb with rfl | rfl | rfl <;>
    simp_all [moment_00, moment_10, moment_01, moment_20, moment_11, moment_02]

theorem next_moment_nonzero : moment 1 2 = 120 := by decide

/-- The first three centers (0,0), (1,1), (2,4) have nonzero
    2x2 affine determinant, so the support is not collinear. -/
theorem three_points_noncollinear :
    (1 - 0 : Int) * (4 - 0) ≠ (2 - 0) * (1 - 0) := by decide

#print axioms all_moments_degree_le_two
#print axioms next_moment_nonzero
#print axioms three_points_noncollinear

end ParabolaMoment58
