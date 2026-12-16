import Std

/-! Independent arithmetic and finite-list checks for the trimmed NBC bound.
The representation, probability and broken-circuit arguments are analytic. -/
namespace TrimmedSelfDual112

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The right-block emptiness rank cap gives the missing cost constraint.
theorem pair_cost (m l s d e rA : Nat)
    (hright : s + d + e = m) (hsize : rA = l + s + 2*d)
    (hindep : rA + e <= 2*m) : l+d <= m := by omega

-- Integer, denominator-cleared form of t^(c-R) >= 1 when 0 <= t <= 1.
theorem tilt_term (a b C R c : Nat) (hab : a <= b)
    (hc : c <= R) (hR : R <= C) :
    a^R * b^(C-R) <= a^c * b^(C-c) := by
  have h1 : a^R = a^c * a^(R-c) := by
    rw [<- Nat.pow_add]; congr 1; omega
  have h2 : b^(C-c) = b^(R-c) * b^(C-R) := by
    rw [<- Nat.pow_add]; congr 1; omega
  rw [h1,h2, <- Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hab _))

-- A list contains one item per configuration (or a grouped multiplicity).
def cutMass (R : Nat) : List (Nat × Nat) -> Nat
  | [] => 0
  | (c,w)::xs => (if c <= R then w else 0) + cutMass R xs

def tiltedMass (a b C : Nat) : List (Nat × Nat) -> Nat
  | [] => 0
  | (c,w)::xs => a^c * b^(C-c) * w + tiltedMass a b C xs

-- Weighted configuration bound; costs above R may appear on the right.
theorem list_tilt (a b C R : Nat) (hab : a <= b) (hR : R <= C)
    (xs : List (Nat × Nat)) :
    a^R * b^(C-R) * cutMass R xs <= tiltedMass a b C xs := by
  induction xs with
  | nil => simp [cutMass, tiltedMass]
  | cons x xs ih =>
    obtain ⟨c,w⟩ := x
    by_cases hc : c <= R
    · simp only [cutMass, tiltedMass, ite_eq_left hc, Nat.mul_add]
      exact Nat.add_le_add (Nat.mul_le_mul_right w (tilt_term a b C R c hab hc hR)) ih
    · simp only [cutMass, tiltedMass, ite_eq_right hc, Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

-- (42/29)*(58/21)=4 and the naive extension of the cubic test passes.
theorem exact_boundary_product : 42*58 = 4*29*21 := by decide

theorem naive_cubic_pass : 81*13*37 < 64*29*21 := by decide

-- Rational tilt v=25/16, t=(a-1)*v=325/464.
theorem legal_tilt : 0 < 325 ∧ 325 <= 464 := by decide

-- D_a=(1+v)(a+1+v)/(9v)=76301/104400.
-- D_b=b^3/(9(b-1))=195112/146853.
theorem exact_da : 41*(71*16+25*29)*104400 = 76301*(16*29*25*9) := by decide

theorem exact_db : 58^3 * 146853 = 195112 * (9*37*21^2) := by decide

theorem exact_product : 76301*195112*66083850 = 64169141*104400*146853 := by decide

theorem improved_product_lt_one : 64169141 < 66083850 := by decide

-- Admissible bases: central coefficient of (2+5z+2z^2)^m.
-- At beta=2^(4m), coefficients sum to 9^m < beta, so no digit carries.
def central (m : Nat) : Nat :=
  let beta := 2^(4*m)
  ((2+5*beta+2*beta^2)^m / beta^m) % beta

theorem digit_capacity_360 : 9^360 < 2^(4*360) := by decide +kernel

-- Bad connectivity probability <= 2^-360 + 360/(2^180-360) < 1/3000.
theorem delta_first : 6000 < 2^360 := by decide +kernel

theorem delta_second : 6000*360 < 2^180-360 := by decide +kernel

theorem good_base_fraction : 4*3000*100 > 21*(100+19*3000) := by decide

-- 10000 (81*rho)^360 / (361 * I_360^2) < 71/100.
-- Thus some connected self-dual two-base matroid on 1440 elements
-- has T(a,0) T(0,b) / B^2 < 0.71 at ab=4, even though cubic passes.
theorem finite_ratio_360 :
    1000000*(81*64169141)^360 <
      71*361*(central 360)^2*66083850^360 := by decide +kernel

#print axioms pair_cost
#print axioms tilt_term
#print axioms list_tilt
#print axioms exact_boundary_product
#print axioms naive_cubic_pass
#print axioms legal_tilt
#print axioms exact_da
#print axioms exact_db
#print axioms exact_product
#print axioms improved_product_lt_one
#print axioms digit_capacity_360
#print axioms delta_first
#print axioms delta_second
#print axioms good_base_fraction
#print axioms finite_ratio_360

end TrimmedSelfDual112
