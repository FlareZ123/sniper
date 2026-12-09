import Std

namespace ProjectionFootprint48

-- The arithmetic in the analytic proof, using integers to avoid truncation.
-- Geometry and the two finite-field tangent-product arguments are separate.
theorem triple_deficit (h D x y z : Int) (_hh : 8 ≤ h)
    (hd : D < h-1) (hx : x+y+z ≤ D) : 3*h-(x+y+z) > 2*h+1 := by omega

theorem deficit_ceiling (h : Int) : 3*(2*h-1-(2*h+3)/3) ≤ 4*(h-1) := by omega

theorem cap_four (h D : Int) (hh : 8 ≤ h) (hd : 3*D ≤ 4*(h-1)) : D < 2*h-1 := by omega

theorem common_deficit (h D x : Int) (hx : 2*(h-1) ≤ D+x) : x ≥ 2*(h-1)-D := by omega

theorem common_center_equality (h D x y : Int) (hd : 3*D ≤ 4*(h-1))
    (hx : x ≥ 2*(h-1)-D) (hy : y ≥ 2*(h-1)-D) (hxy : x+y ≤ D) :
    3*D = 4*(h-1) ∧ x+y=D ∧ 3*x=2*(h-1) ∧ 3*y=2*(h-1) := by omega

theorem singleton_budget (k P T s1 : Int) (hs : s1 ≥ k-2*P) (ht : 3*T ≥ s1) (hp : P≥1) :
    P+T ≥ 1+(k+0)/3 := by omega

theorem star_budget (h P T : Int) (hsmall : 2*T ≥ 2*h-P) : P+T ≥ h+(P+1)/2 := by omega

theorem near_full_lift_budget (q a n M z : Int) (hq : q ≥ 17) (han : a-n ≥ q-8)
    (hm : M ≤ q-1) (hz : z ≥ 0) (hprod : (q-1-M)*(a-n)+z ≤ 1) : M=q-1 := by
  by_cases hn : M=q-1
  · exact hn
  have h1 : 1 ≤ q-1-M := by omega
  have h2 : 2 ≤ a-n := by omega
  have h3 : 2 ≤ (q-1-M)*(a-n) := by
    have hb := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ a-n by omega)
    simp only [Int.one_mul] at hb
    exact Int.le_trans h2 hb
  omega

theorem f17_bound : (3*17*17-7*17+2 : Nat)/6=125 := by decide

-- Endpoint quadratic in doubled form, verified symbolically with Std.
theorem large_class_identity (q a : Int) :
    (q+2)*(q-1)+a*(a-1)-2*((q-1)*a+(q+2-a)) =
      2*(q-4)+(a-(q-2))*(a-(q-1)) := by
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub]
  rw [Int.mul_comm a q]
  omega

theorem q_plus_one_identity (q a : Int) :
    q*(q+1)+a*(a-1)-2*((q-2)*a+(q+1)) =
      2*(q-2)+(a-(q-2))*(a-(q-1)) := by
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub]
  rw [Int.mul_comm a q]
  omega

theorem union_numerator (q : Int) :
    4*q*(q+3)-(q+3)*(q+2)+4 = 3*q*q+7*q-2 := by
  simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
  omega

#print axioms triple_deficit
#print axioms deficit_ceiling
#print axioms cap_four
#print axioms common_center_equality
#print axioms singleton_budget
#print axioms star_budget
#print axioms near_full_lift_budget
#print axioms f17_bound
#print axioms large_class_identity
#print axioms q_plus_one_identity
#print axioms union_numerator
end ProjectionFootprint48
