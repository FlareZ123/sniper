import Std

namespace OrbitBranch5

-- All certificates below concern rational scalar inequalities. The stochastic
-- embedding and the gamma-integral estimate are proved in the manuscript.

theorem mulMono (x y X Y : Rat) (hx : 0 ≤ x) (hY : 0 ≤ Y)
    (hxy : x ≤ X) (hyy : y ≤ Y) : x*y ≤ X*Y := by
  have h1 := Rat.mul_nonneg hx (by grind : 0 ≤ Y-y)
  have h2 := Rat.mul_nonneg hY (by grind : 0 ≤ X-x)
  grind

theorem squareMono (x X : Rat) (hx : 0 ≤ x) (hxx : x ≤ X) : x*x ≤ X*X := by
  apply mulMono x x X X hx (by grind) hxx hxx

theorem threshold57 (a u : Rat) (ha : 57 ≤ a) (hu : 0 ≤ u) (hu1 : u ≤ 1/57) :
    (88/7 : Rat)*(1+3*u/2)*((1+2*u)*(1+2*u))*((2+u)*(2+u)) < a := by
  have h1 : 0 ≤ 1+3*u/2 := by grind
  have h2 : 1+3*u/2 ≤ 1+3*(1/57:Rat)/2 := by grind
  have h3 : 0 ≤ 1+2*u := by grind
  have h4 : 1+2*u ≤ 1+2*(1/57:Rat) := by grind
  have h5 : 0 ≤ 2+u := by grind
  have h6 : 2+u ≤ 2+(1/57:Rat) := by grind
  have h7 := squareMono _ _ h3 h4
  have h8 := squareMono _ _ h5 h6
  have hp := mulMono (1+3*u/2) ((1+2*u)*(1+2*u)) (1+3*(1/57:Rat)/2) ((1+2*(1/57:Rat))*(1+2*(1/57:Rat))) h1 (by decide +kernel) h2 h7
  have hp0 : 0 ≤ (1+3*u/2)*((1+2*u)*(1+2*u)) := Rat.mul_nonneg h1 (Rat.mul_nonneg h3 h3)
  have hq := mulMono _ _ _ _ hp0 (by decide +kernel) hp h8
  have hr := mulMono (88/7:Rat) _ (88/7:Rat) _ (by decide +kernel) (by decide +kernel) (by decide +kernel) hq
  have hn : (88/7:Rat)*( (1+3*(1/57:Rat)/2)*((1+2*(1/57:Rat))*(1+2*(1/57:Rat)))*((2+(1/57:Rat))*(2+(1/57:Rat)))) < 57 := by decide +kernel
  grind

theorem transformPositive (a S : Rat) (h : 2*(a+2)*(2*a+1) < S*a*a*a) :
    (a*a)*(2*(a+2)+S*a) > ((a+1)*(a+1))*(2*(a+2)) := by grind

theorem normalizedCutoff :
    (88/7:Rat)*(1+3*(1/57:Rat)/2)*((1+2*(1/57:Rat))*(1+2*(1/57:Rat)))*((2+(1/57:Rat))*(2+(1/57:Rat))) < 57 := by decide +kernel

theorem exactPolyMargin : (57:Rat)^6 - (88/7)*(57+3/2)*(57+2)^2*(2*57+1)^2 = 3080644443/7 := by decide +kernel

#print axioms mulMono
#print axioms squareMono
#print axioms threshold57
#print axioms transformPositive
#print axioms normalizedCutoff
#print axioms exactPolyMargin
end OrbitBranch5
