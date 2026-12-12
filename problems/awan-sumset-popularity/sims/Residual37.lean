import Lean

namespace Residual37

-- The t!=0 triple branch after bounded-height coefficient separation.
-- In the independent M,L basis, both coefficients must vanish.
theorem triple_coefficient (a b t m n : Int)
    (ht : t ≠ 0) (hn : n ≠ 0)
    (h1 : 4*a - t*m = 0) (h2 : (4*b - t*n)*t = 0) :
    t*m = 4*a /\ t*n = 4*b /\ b ≠ 0 := by
  have h3 := (Int.mul_eq_zero.mp h2).resolve_right (by simpa using ht)
  have hb : b ≠ 0 := by
    intro hb
    have hb' : b = 0 := by simpa using hb
    have he : t*n = 0 := by omega
    rcases Int.mul_eq_zero.mp he with hz | hz
    · simp [hz] at ht
    · simp [hz] at hn
  exact ⟨by omega, by omega, hb⟩

-- A nonzero mixed Hessian entry contradicts PSD with a zero diagonal.
-- The test vector (2*b,-a-1) has quadratic value -4*b^2.
theorem zero_diag_test (a b : Int) :
    a*(2*b)*(2*b) + 2*b*(2*b)*(-a-1) = -(4*b*b) := by grind

theorem zero_diag_psd (a b : Int) (h : ∀ x y : Int, 0 ≤ a*x*x + 2*b*x*y) : b = 0 := by
  have ht := h (2*b) (-a-1)
  rw [zero_diag_test] at ht
  by_cases hb : b = 0
  · exact hb
  · exfalso
    have hb2 : 0 < b*b := by
      rcases (show b < 0 ∨ 0 < b by omega) with hn | hp
      · exact Int.mul_pos_of_neg_of_neg hn hn
      · exact Int.mul_pos hp hp
    have he : 4*b*b = 4*(b*b) := by grind
    omega

#print axioms triple_coefficient
#print axioms zero_diag_test
#print axioms zero_diag_psd
end Residual37
