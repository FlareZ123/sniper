import Std
namespace AngularCyclicEndpoint35
theorem triple_endpoints :
  6-(2:Rat)=4 ∧ 6-(-2:Rat)=8 ∧ 6+2*(-2:Rat)=2 ∧ 6+2*(2:Rat)=10 := by decide +kernel
theorem range_scale : (2/3 : Rat)*(3/2)=1 ∧ (4:Rat)*4=16 := by decide +kernel
theorem same_row_contradictions : (10:Rat)*6 > 12 ∧ (10:Rat)*10 > 36 := by decide +kernel
theorem singleton_count : ∀ p s : Nat, p+s ≤ 6 → 3*p+s=16 → p=5 ∧ s=1 := by omega
theorem kernel_support : ∀ h n : Nat, h≤6 → n≤h+1 → n>6 → h=6 ∧ n=7 := by omega
theorem multiplicity_budget : 2*4>6 := by decide
theorem equal_value_coeff : (30:Nat)+2=32 ∧ 2*16=32 := by decide
#print axioms triple_endpoints
#print axioms range_scale
#print axioms same_row_contradictions
#print axioms singleton_count
#print axioms kernel_support
#print axioms multiplicity_budget
#print axioms equal_value_coeff
end AngularCyclicEndpoint35
