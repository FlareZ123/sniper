import Std

namespace CubicUniversal99

-- In the two-length argument, a large unscaled gap cannot disappear
-- at both lengths.  The integer statement is scale invariant.
theorem two_length_gap (x y d : Int) (hd : 0 < d)
    (hx : x >= 3*d ∨ x <= -3*d) :
    x+y >= d ∨ x+y <= -d ∨ x+2*y >= d ∨ x+2*y <= -d := by
  omega

-- At most one integer exponent lies inside a window narrower than a step.
theorem one_forbidden_exponent (a b c d z : Int)
    (hab : a < b) (hd : 0 < d) (hc : 2*d <= c) :
    ¬ ((-d < z+a*c) ∧ (z+a*c < d) ∧ (-d < z+b*c) ∧ (z+b*c < d)) := by
  intro h
  have hstep : c <= b*c-a*c := by
    have h1 : 0 <= (b-a-1)*c := Int.mul_nonneg (by omega) (by omega)
    grind
  omega

-- A back step for a recurrence with nonzero constant coefficient.
theorem recurrence_backstep (a b : Int) (ha : a = 0 → False) (h : a*b = 0) : b = 0 := by
  exact (Int.mul_eq_zero.mp h).resolve_left ha

-- The dipole radial perturbation bound (R >= 2).
theorem dipole_inverse_margin (r : Nat) (hr : 2 <= r) :
    3*(r+2) <= 2*r*(r+1) := by
  obtain ⟨s, hs⟩ : ∃ s : Nat, r = s+2 := ⟨r-2, by omega⟩
  subst r
  rw [show 2*(s+2)*(s+2+1) = 3*(s+2+2) + (2*s*s+7*s) by grind]
  omega

-- Coefficient height identity for the quadratic radial parameter.
theorem dipole_quadratic (r q y : Int)
    (hq : q = r+1) (hy : y*y + r*r*y = r*q*q) :
    (y*y) + r*r*y - r*q*q = 0 := by omega

-- Uniformly enough retained terms for the one-mark graded truncation.
theorem graded_cutoff (d n : Nat) (hn : 2 <= n) :
    4*(6*n + 9*d + 9) < (100*d+100)*n + 1 := by
  have hdn : d*2 <= d*n := Nat.mul_le_mul_left d hn
  grind

-- Degree and mark size bounds for a retained coefficient.
theorem positive_power_count (d k j b : Nat) :
    (2*b+1)*(d*(k+1)) + 2*j <= (2*b+1)*(d*(k+j+1)) + 2*(k+j) := by
  have hk : k+1 <= k+j+1 := by omega
  have h1 := Nat.mul_le_mul_left d hk
  have h2 := Nat.mul_le_mul_left (2*b+1) h1
  omega

-- Sum of integer copies in the robust projection construction.
theorem cube_copy_budget (t : Nat) (ht : 2 <= t) :
    (t-1)*(t*(t-1)/2+1) <= t^3 := by
  have h1 : t*(t-1) <= t*t := Nat.mul_le_mul_left t (by omega)
  have hc : 2 <= t*(t-1) := by
    calc
      2 = 2*1 := by decide
      _ <= t*(t-1) := Nat.mul_le_mul ht (by omega)
  have h2 : t*(t-1)/2+1 <= t*t := by omega
  have h3 := Nat.mul_le_mul_left (t-1) h2
  have h4 := Nat.mul_le_mul_right (t*t) (show t-1 <= t by omega)
  calc
    (t-1)*(t*(t-1)/2+1) <= (t-1)*(t*t) := h3
    _ <= t*(t*t) := h4
    _ = t^3 := by grind [Nat.pow_succ]

#print axioms two_length_gap
#print axioms one_forbidden_exponent
#print axioms recurrence_backstep
#print axioms dipole_inverse_margin
#print axioms dipole_quadratic
#print axioms graded_cutoff
#print axioms positive_power_count
#print axioms cube_copy_budget
end CubicUniversal99
