import Std

/-! Scalar polynomial and divisibility core of the improved rigidity proof. -/
namespace MomentRigidity115

def poly4 (a0 a1 a2 a3 a4 t : Int) : Int := a0 + a1*t + a2*t^2 + a3*t^3 + a4*t^4

theorem extract_quadratic (a0 a1 a2 a3 a4 : Int) :
    16*(poly4 a0 a1 a2 a3 a4 1 + poly4 a0 a1 a2 a3 a4 (-1)) -
      (poly4 a0 a1 a2 a3 a4 2 + poly4 a0 a1 a2 a3 a4 (-2)) -
      30*poly4 a0 a1 a2 a3 a4 0 = 24*a2 := by
  simp [poly4]
  omega

def translatedMoment (a0 a1 a2 b0 b1 b2 b3 c0 c1 c2 c3 c4 z h t : Int) : Int :=
  (a0+a1*t+a2*t^2)*(z+h*t)^2 +
  2*(z+h*t)*(b0+b1*t+b2*t^2+b3*t^3) + poly4 c0 c1 c2 c3 c4 t

-- The quadratic coefficient used in the ordinary second-derivative proof.
theorem translation_coeff (a0 a1 a2 b0 b1 b2 b3 c0 c1 c2 c3 c4 z h : Int) :
    let F := translatedMoment a0 a1 a2 b0 b1 b2 b3 c0 c1 c2 c3 c4 z h
    16*(F 1+F (-1))-(F 2+F (-2))-30*F 0 =
      24*(a0*h^2+2*a1*z*h+a2*z^2+2*(z*b2+h*b1)+c2) := by
  simp [translatedMoment,poly4]
  grind

-- The Lorentz change of coordinates has squared norm exactly twice the
-- squared norm of the four shape parameters.
theorem lorentz_norm (a b c d : Int) :
    (a+b)^2+(a-b)^2+2*c^2+2*d^2 = 2*(a^2+b^2+c^2+d^2) := by grind

-- A nonzero rational-coordinate cross difference is divisible by every
-- common divisor of the reference numerator and denominator.
theorem cross_divisibility (a b n n0 g : Int) (ha : g ∣ a) (hn : g ∣ n0) :
    g ∣ a*n-b*n0 := by
  exact Int.dvd_sub (Int.dvd_mul_of_dvd_left ha) (Int.dvd_mul_of_dvd_right hn)

theorem cross_nonzero (a b n n0 : Int) (h : a*n ≠ b*n0) :
    1 ≤ a*n-b*n0 ∨ 1 ≤ b*n0-a*n := by omega

-- If u,v are nonnegative and u >= 50*r*v, a weighted energy inequality
-- 6*u^2 <= r*(272*u*v+400*v^2) forces v=0 (or a contradiction).
theorem energy_bound (r u v : Nat) (hr : 2 ≤ r)
    (he : 6*u*u ≤ r*(272*u*v+400*v*v)) : u ≤ 50*r*v := by
  by_cases h : u ≤ 50*r*v
  · exact h
  exfalso
  have hu : 0 < u := by omega
  by_cases hv : v=0
  · subst v
    simp at he
    have hp : 0 < 6*u*u := Nat.mul_pos (Nat.mul_pos (by decide) hu) hu
    omega
  · have hvp : 0 < v := Nat.pos_of_ne_zero hv
    have h1 : 50*r*v ≤ u := by omega
    have h2 := Nat.mul_le_mul_right (6*u) h1
    have h3 : 300*r*u*v ≤ 6*u*u := by
      calc
        300*r*u*v = (50*r*v)*(6*u) := by grind
        _ ≤ u*(6*u) := h2
        _ = 6*u*u := by grind
    have h4 : 28*r*u*v ≤ 400*r*v*v := by grind
    have h5 : 100*v ≤ u := by
      have hx := Nat.mul_le_mul_right (50*v) hr
      calc
        100*v = 2*(50*v) := by grind
        _ ≤ r*(50*v) := hx
        _ = 50*r*v := by grind
        _ ≤ u := h1
    have h6 := Nat.mul_le_mul_left (28*r*v) h5
    have h7 : 2800*r*v*v ≤ 28*r*u*v := by
      calc
        2800*r*v*v = (28*r*v)*(100*v) := by grind
        _ ≤ (28*r*v)*u := h6
        _ = 28*r*u*v := by grind
    have h8 : 0 < r*v*v := Nat.mul_pos (Nat.mul_pos (by omega) hvp) hvp
    grind

#print axioms extract_quadratic
#print axioms translation_coeff
#print axioms lorentz_norm
#print axioms cross_divisibility
#print axioms cross_nonzero
#print axioms energy_bound
end MomentRigidity115
