import Std
import Lean

namespace PrescribedNormals96

-- Algebraic substitute for taking the second ray scale to zero.
theorem scale_support (a b : Rat) (h : ∀ r : Rat, 0 < r → 0 ≤ r*a-b) : 0 ≤ a := by
  by_cases ha : 0 ≤ a
  · exact ha
  have han : a < 0 := by grind
  by_cases hb : 0 ≤ b
  · have hh := h 1 (by grind)
    grind
  · have hbn : b < 0 := by grind
    let r := (1-b)/(-a)
    have hr : 0 < r := by
      dsimp [r]
      rw [Rat.div_def]
      exact Rat.mul_pos (by grind) (Rat.inv_pos.mpr (by grind))
    have hmul : r*a = b-1 := by
      dsimp [r]
      grind
    have hh := h r hr
    grind

-- For unit vectors a prescribed dot product at least one implies zero
-- squared distance. The analytic input is the Euclidean squared norm.
theorem unit_dot_rigidity (b d : Rat) (hb : 1 ≤ b) (hd : 0 ≤ d)
    (he : d = 2-2*b) : d=0 := by grind

theorem approximate_unit_dot (b d eps : Rat) (hb : 1-eps ≤ b)
    (he : d=2-2*b) : d ≤ 2*eps := by grind

-- Finite multiplicative inequalities telescope through any cyclic chain.
theorem cycle3 (r1 r2 r3 a1 a2 a3 b1 b2 b3 : Rat)
    (hr1 : 0 < r1) (hr2 : 0 < r2) (hr3 : 0 < r3)
    (ha1 : 0 ≤ a1) (ha2 : 0 ≤ a2) (ha3 : 0 ≤ a3)
    (hb1 : 0 ≤ b1) (hb2 : 0 ≤ b2) (_hb3 : 0 ≤ b3)
    (h1 : r2*a1 ≤ r1*b1) (h2 : r3*a2 ≤ r2*b2) (h3 : r1*a3 ≤ r3*b3) :
    a1*a2*a3 ≤ b1*b2*b3 := by
  have hp1 : 0 ≤ r2*a1 := Rat.mul_nonneg (by grind) ha1
  have hp2 : 0 ≤ r3*a2 := Rat.mul_nonneg (by grind) ha2
  have hp3 : 0 ≤ r1*a3 := Rat.mul_nonneg (by grind) ha3
  have h12 := Rat.mul_le_mul_of_nonneg_right h1 hp2
  have h13 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg (by grind : 0 ≤ r1) hb1)
  have h4 : (r2*a1)*(r3*a2) ≤ (r1*b1)*(r2*b2) := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 hp3
  have h6 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ r1) hb1) (Rat.mul_nonneg (by grind : 0 ≤ r2) hb2))
  have h7 : (r1*r2*r3)*(a1*a2*a3) ≤ (r1*r2*r3)*(b1*b2*b3) := by grind
  have h8 : 0 < r1*r2*r3 := Rat.mul_pos (Rat.mul_pos hr1 hr2) hr3
  exact Rat.le_of_mul_le_mul_left h7 h8

-- Exact differential relation between gauge and radial log derivative:
-- rho=lambda*b and derivative=lambda*gdot imply the required cross product.
theorem gauge_cross (rho lam b dr gdot : Rat)
    (h1 : rho=lam*b) (h2 : dr=lam*gdot) : dr*b=rho*gdot := by grind

#print axioms scale_support
#print axioms unit_dot_rigidity
#print axioms approximate_unit_dot
#print axioms cycle3
#print axioms gauge_cross
end PrescribedNormals96
