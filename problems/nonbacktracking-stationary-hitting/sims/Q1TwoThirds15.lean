import Std
set_option autoImplicit false
set_option warningAsError true
namespace Q1TwoThirds15

private theorem square_nonnegative (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- The smaller of two disjoint cut bundles, scaled by the minimum degree.
theorem bundle_margin_identity (v : Rat) :
  (1/3+v)^2*(1-2*v)-2*v*(1-v)*(2/3-v) =
  (1-3*v)*(12*v^2-5*v+1)/9 := by grind

theorem bundle_quadratic_positive (v : Rat) : 0 < 12*v^2-5*v+1 := by
  have h : 0 ≤ (24*v-5)*(24*v-5) := square_nonnegative (24*v-5)
  grind

theorem bundle_margin (v : Rat) (hv : v ≤ 1/3) :
  2*v*(1-v)*(2/3-v) ≤ (1/3+v)^2*(1-2*v) := by
  have h : 0 ≤ (1-3*v)*(12*v^2-5*v+1) :=
    Rat.mul_nonneg (by grind) (Rat.le_of_lt (bundle_quadratic_positive v))
  have he := bundle_margin_identity v
  grind

theorem singleton_margin_identity (D : Rat) :
  (D/3+1)^2*(D-2)-2*(D-1)*(2*D/3-1) =
  (D-3)*(D^2-5*D+12)/9 := by grind

theorem singleton_quadratic_positive (D : Rat) : 0 < D^2-5*D+12 := by
  have h : 0 ≤ (2*D-5)*(2*D-5) := square_nonnegative (2*D-5)
  grind

theorem singleton_margin (D : Rat) (hD : 3 ≤ D) :
  2*(D-1)*(2*D/3-1) ≤ (D/3+1)^2*(D-2) := by
  have h : 0 ≤ (D-3)*(D^2-5*D+12) :=
    Rat.mul_nonneg (by grind) (Rat.le_of_lt (singleton_quadratic_positive D))
  have he := singleton_margin_identity D
  grind

theorem sharp_family (t : Rat) (ht : 3 ≤ t) :
  3*(t+1) > 3*t ∧ 3*(2*t-1)>3*t ∧ 2*(t+1)<3*t := by grind

theorem sharp_cut_deficit (t : Rat) : 2*(t+1)-2*(3*t)/3 = 2 := by grind

-- Explicit separation of the exact-label model from the sharp weak model.
theorem quadratic_minimum (v : Rat) :
  23/48 ≤ 12*v^2-5*v+1 := by
  have h := square_nonnegative (24*v-5)
  grind

theorem perturb_identity (v e : Rat) :
  ((1/3+v-e)^2*(1-2*v)-2*v*(1-v)*(2/3+e-v)) -
  ((1/3+v)^2*(1-2*v)-2*v*(1-v)*(2/3-v)) =
  e^2*(1-2*v)-2*e*(1/3+v)*(1-2*v)-2*e*v*(1-v) := by grind

theorem constants_near_bundle :
  (1:Rat)/10000*(23/48)/9 > 3/1000000 ∧
  (2/3:Rat)+1/1000000-3333/10000 < 1667/5000 ∧
  (2/3:Rat)+1/1000000-2*(3333/10000) < 1/10000 ∧
  (1:Rat)/10000/(1-1667/5000) < 1/5000 := by grind

theorem endpoint_degree_gate :
  (4999/5000:Rat)^3/(1667/5000) > 299/100 ∧
  (1/2500:Rat)/(501/500-3333/10000) +
  2*(2*(1667/5000)-3333/10000)/
    ((501/500-2*(1667/5000))*(501/500-3333/10000)) < 299/100 := by grind

theorem internal_bundle_gate :
  (64*((4999/5000:Rat)*(833/5000)-1667/20000-1/10000)
    -4*(501/500)+4*(3333/10000))/2 > 33/25 ∧
  (501/500:Rat)-3333/10000 < 67/100 ∧
  (33/25:Rat)-67/100=13/20 := by grind

theorem incompatible_label_gate :
  2*((3333/10000:Rat)*2+33/25)>39/10 ∧
  2/(3333/10000:Rat)+2/(13/20)<10 ∧
  (20/13:Rat)*(1-10/67)<2/(501/500)-20/39 := by grind

theorem small_degree_gate : (1:Rat)/(3*10000) > 1/1000000 := by grind

#print axioms bundle_margin_identity
#print axioms bundle_quadratic_positive
#print axioms bundle_margin
#print axioms singleton_margin_identity
#print axioms singleton_quadratic_positive
#print axioms singleton_margin
#print axioms sharp_family
#print axioms sharp_cut_deficit
#print axioms quadratic_minimum
#print axioms perturb_identity
#print axioms constants_near_bundle
#print axioms endpoint_degree_gate
#print axioms internal_bundle_gate
#print axioms incompatible_label_gate
#print axioms small_degree_gate
end Q1TwoThirds15
