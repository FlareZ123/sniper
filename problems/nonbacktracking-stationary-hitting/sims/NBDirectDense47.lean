import Lean

/-! Scalar identities underlying the component-resolved dense-core penalty.
    The graph, spanning-tree, and asymptotic arguments are in the manuscript. -/
namespace NBDirectDense47

 theorem component_slack (b t rho W V X Y s : Rat)
    (hs : s = 2*(b-1)+t)
    (hX : X = V-W)
    (hY : Y = (s-b)/6 - (rho+b/6-W)) :
    V-rho = (2-t)/6+X+Y := by grind

 theorem direct_slack (p q w z : Rat) (hq : 0 ≤ q)
    (hp : w+z ≤ p) : z*q ≤ p*q-w*q := by
  have h := Rat.mul_nonneg (show 0 ≤ p-w-z by grind) hq
  grind

 theorem old_weight_num (k : Rat) (hk : 3 ≤ k) :
    2*k-3 ≤ 2*(k-1) := by grind

 theorem upgraded_denom (a b u v : Rat) (hu : u ≤ a) (hv : v ≤ b) :
    (1-a-b)+u+v ≤ 1 := by grind

 theorem parallel_lower (r p L : Rat)
    (hP : 0 ≤ p) (h1 : r+L ≤ 1)
    (hp : L ≤ p*(r+L)) : L ≤ p := by
  have h := Rat.mul_nonneg hP (show 0 ≤ 1-(r+L) by grind)
  grind

 theorem density_compare (x s : Rat) (hx : 0 ≤ x) (hxs : x ≤ s)
    (h : s*s = 1+x*x) : 3*x ≤ s*(s+1) := by
  have h0 := Rat.mul_nonneg (show 0 ≤ (x-1)*(x-1) by
    by_cases h : x ≥ 1
    · exact Rat.mul_nonneg (by grind) (by grind)
    · have h' := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1-x by grind)
      grind) (show 0 ≤ (1:Rat) by decide)
  grind

 theorem density_coefficient : (8:Rat)/27 < 1/2 := by grind

 theorem density_additive (g a b : Rat) (ha : g/3 ≤ a) (hb : g/6 ≤ b) :
    g/2 ≤ a+b := by grind

#print axioms component_slack
#print axioms direct_slack
#print axioms old_weight_num
#print axioms upgraded_denom
#print axioms parallel_lower
#print axioms density_compare
#print axioms density_coefficient
#print axioms density_additive
end NBDirectDense47
