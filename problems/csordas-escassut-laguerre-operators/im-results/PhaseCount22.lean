import Std

namespace PhaseCount22

/-- The two local inverse-phase slopes have negative sum. -/
theorem branch_sum (p q : Rat) (hp : 0 < p) :
    (-p+q)+(-p-q) < 0 := by grind

/-- Their product is negative exactly in the crossing orientation. -/
theorem branch_product (p q : Rat) :
    (-p+q)*(-p-q) = p*p-q*q := by grind

theorem crossing_orientation (p q : Rat)
    (hc : (-p+q)*(-p-q) < 0) :
    p < q ∨ q < -p := by
  by_cases h : p < q
  · exact Or.inl h
  · by_cases h' : q < -p
    · exact Or.inr h'
    · have h3 := Rat.mul_nonneg (show 0 <= -(-p+q) by grind) (show 0 <= -(-p-q) by grind)
      grind

/-- Slope signs cannot change on the two nonstationary branches of a tangent. -/
theorem opposite_or_negative (p q : Rat) (hp : 0 < p)
    (h1 : -p+q ≠ 0) (h2 : -p-q ≠ 0) :
    ((-p+q < 0 ∧ -p-q < 0) ∨ (-p+q)*(-p-q) < 0) := by
  by_cases ha : -p+q < 0
  · by_cases hb : -p-q < 0
    · exact Or.inl ⟨ha,hb⟩
    · have hb' : 0 < -p-q := by grind
      have hh := Rat.mul_pos (show 0 < -(-p+q) by grind) hb'
      exact Or.inr (by grind)
  · have ha' : 0 < -p+q := by grind
    have hb : -p-q < 0 := by grind
    have hh := Rat.mul_pos ha' (show 0 < -(-p-q) by grind)
    exact Or.inr (by grind)

/-- Strictly small sublevel depth contradicts the limiting Laguerre form
    when the slope is at most that depth and the second phase term is negative. -/
theorem critical_negative (e C c v k : Rat)
    (he : 0 < e) (_hC : 0 <= C)
    (hv : -e <= v ∧ v <= e) (hk : k <= -c)
    (hgap : (C+1)*e < c) :
    C*e*e+v*v+e*k < 0 := by
  have hvv := Rat.mul_nonneg (show 0 <= e-v by grind) (show 0 <= e+v by grind)
  have hec := Rat.mul_pos he (show 0 < c-(C+1)*e by grind)
  have hek := Rat.mul_nonneg (show 0 <= e by grind) (show 0 <= -c-k by grind)
  grind

/-- Two open intervals of the same radius overlap if their centers are too close. -/
theorem separation_midpoint (x y r : Rat) (hr : 0 < r)
    (hxy : x <= y) (hc : y-x < 2*r) :
    x-r < (x+y)/2 ∧ (x+y)/2 < x+r ∧
    y-r < (x+y)/2 ∧ (x+y)/2 < y+r := by grind

#print axioms branch_sum
#print axioms branch_product
#print axioms crossing_orientation
#print axioms opposite_or_negative
#print axioms critical_negative
#print axioms separation_midpoint

end PhaseCount22
