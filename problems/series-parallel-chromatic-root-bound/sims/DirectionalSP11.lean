import Std
namespace DirectionalSP11
set_option maxHeartbeats 1500000

theorem sub_nn {a b : Rat} (h : a ≤ b) : 0 ≤ b-a := (Rat.le_iff_sub_nonneg a b).mp h

theorem disk_equiv (x y : Rat) : x*x+y*y ≤ x ↔ (x-1/2)*(x-1/2)+y*y ≤ 1/4 := by
  constructor <;> intro h <;> grind

theorem inverse_denom {s a b : Rat} (hs : 0 ≤ s) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    1-s*(a*b-1) ≤ (1-s*(a-1))*(1-s*(b-1)) := by
  have p := Rat.mul_nonneg (Rat.mul_nonneg hs (show 0 ≤ 1+s by grind))
    (Rat.mul_nonneg (sub_nn ha) (sub_nn hb))
  grind

theorem inner_budget {y z E K : Rat} (hy : 1 ≤ y) (hz : 1 ≤ z)
    (hp : y*z ≤ E) (hk : 0 ≤ K) :
    (y+K)*(z+K) ≤ (1+K)*E+K+K*K := by
  have h := Rat.mul_nonneg (sub_nn hy) (sub_nn hz)
  have hs : y+z ≤ E+1 := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left hs hk
  grind

theorem bounded_outer_slack {A delta c w : Rat} (hA : 2 < A*delta)
    (hc : 1 < c) (hw : 1 ≤ w) : w+1 < A*delta+c*(w-1) := by
  have h := Rat.mul_nonneg (sub_nn (Rat.le_of_lt hc)) (sub_nn hw)
  grind

theorem blended_same (x y z w s : Rat) :
    (1-s)*x*z+s*y*w-((1-s)*x+s*y)*((1-s)*z+s*w)=s*(1-s)*(y-x)*(w-z) := by grind

theorem blended_opposite1 (x y z w s : Rat) :
    (1-s)*x*z+s*y*w-((1-s)*x+s*y)*((1-s)*w+s*z)=(z-w)*((1-s)*(1-s)*x-s*s*y) := by grind

theorem blended_opposite2 (x y z w s : Rat) :
    (1-s)*y*w+s*x*z-((1-s)*x+s*y)*((1-s)*w+s*z)=(y-x)*((1-s)*(1-s)*w-s*s*z) := by grind

#print axioms disk_equiv
#print axioms inverse_denom
#print axioms inner_budget
#print axioms bounded_outer_slack
#print axioms blended_same
#print axioms blended_opposite1
#print axioms blended_opposite2
end DirectionalSP11
