import Lean

/-! Exact rational inequalities used in the terminal subcubic-component
    analysis. The graph-to-kernel reduction and electrical identities are
    established in the companion manuscript. -/
namespace NBSubcubicSharp47

 theorem path_variance (p q : Rat) (h : q = 1-p) :
    q-q*q/2 = q*(1+p)/2 := by grind

 theorem parallel_variance (p q h : Rat) :
    p*q+(h-1)*(q*(1+p)/2)-h*q/2 = q*((h+1)*p-1)/2 := by grind

 theorem parallel_bound (p q h : Rat) (hq : 0 ≤ q)
    (hp : 1 ≤ (h+1)*p) : h*q/2 ≤ p*q+(h-1)*(q*(1+p)/2) := by
  have h0 := Rat.mul_nonneg hq (show 0 ≤ (h+1)*p-1 by grind)
  grind

 theorem big_kernel (b : Rat) (hb : 6 ≤ b) : b/6+1 ≤ b/4+1/2 := by grind

 theorem residual_2 : (1:Rat) ≤ 28/25+1/2-2/6 := by grind
 theorem residual_4a : (1:Rat) ≤ 137/64+247/256-4/6 := by grind
 theorem residual_4b : (1:Rat) ≤ 37/16-4/6 := by grind
 theorem residual_4c : (1:Rat) ≤ 792/361+1/2-4/6 := by grind

 theorem degree2_bridge_jensen (a b p : Rat) (h : a+b=1-p) :
    (1-p)/2-(a-b)*(a-b)/2 = p*(1-p)/2+2*a*b := by grind

 theorem leaf_tree_cost (v degreeSum L : Rat)
    (h : degreeSum = 2*(v-1)) :
    (2*v-degreeSum)/6+(2/3)*(L-1)+1/2 = (2/3)*L+1/6 := by grind

#print axioms path_variance
#print axioms parallel_variance
#print axioms parallel_bound
#print axioms big_kernel
#print axioms residual_2
#print axioms residual_4a
#print axioms residual_4b
#print axioms residual_4c
#print axioms degree2_bridge_jensen
#print axioms leaf_tree_cost
end NBSubcubicSharp47
