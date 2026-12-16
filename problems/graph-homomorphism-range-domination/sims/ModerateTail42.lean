import Std
namespace ModerateTail42

-- c<=3/4 for rho<=15/16; this clears the positive denominator.
theorem c_rho_endpoint : (24 : Nat)*16 > 15*25 := by decide

theorem rho_half (c : Rat) (h0 : 0 ≤ c) : 2*c ≤ 2*c*(1+c^2) := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ 2*c) (Rat.pow_nonneg (n := 2) h0)
  grind

theorem cherry_margin_bound (c : Rat) (h0 : 0 ≤ c) (h1 : c ≤ 3/4) :
  4*(1+c^2)^2 ≤ 625*(1-c)^3 := by
  have hc2 : 0 ≤ c^2 := Rat.pow_nonneg h0
  have hsq := Rat.mul_nonneg (by grind : 0 ≤ 3/4-c) (by grind : 0 ≤ 3/4+c)
  have hsq' : c^2 ≤ 9/16 := by grind
  have hprod := Rat.mul_nonneg (by grind : 0 ≤ 9/16-c^2) (by grind : 0 ≤ 41/16+c^2)
  have h2 : (1+c^2)^2 ≤ 625/256 := by grind
  have hx : 0 ≤ 3/4-c := by grind
  have hx2 := Rat.pow_nonneg (n := 2) hx
  have hx3 := Rat.pow_nonneg (n := 3) hx
  have h3 : 1/64 ≤ (1-c)^3 := by grind
  grind

theorem ellipse_quadratic (c : Rat) : (13/8 : Rat) ≤ 6*c^2-3*c+2 := by
  rcases (Rat.le_total : c ≤ 1/4 ∨ 1/4 ≤ c) with h | h
  · have hs := Rat.pow_nonneg (n := 2) (by grind : 0 ≤ 1/4-c)
    grind
  · have hs := Rat.pow_nonneg (n := 2) (by grind : 0 ≤ c-1/4)
    grind

theorem interior_gap (c : Rat) :
  (1+c^2)*(1-c^3)-(1-c^2)*(1+c^3)=2*c^2*(1-c) := by grind

theorem error_budget (x : Rat) (h0 : 0 < x) (_h1 : x ≤ 1/65536) :
  (1-31*x)+x*(1-2*x) < 1-2*x := by
  have hs := Rat.pow_nonneg (n := 2) (by grind : 0 ≤ x)
  grind

theorem explicit_constants : (5000 : Nat)*65536 < 2^40 ∧ 69632*65536 < 2^40 ∧ 448*2 < 2^40 := by decide

#print axioms c_rho_endpoint
#print axioms rho_half
#print axioms cherry_margin_bound
#print axioms ellipse_quadratic
#print axioms interior_gap
#print axioms error_budget
#print axioms explicit_constants
end ModerateTail42
