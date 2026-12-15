import Std

/-! Rational algebra for the sharp nonwrapping equal-cost circle bound.
The real-variable geometric proof is separate. This proves the polynomial
inequality for every rational parameter in the indicated region. -/
namespace EqualCircle105

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

private theorem product_le_one (a b : Rat) (ha : 0 ≤ a) (ha1 : a ≤ 1)
    (hb : 0 ≤ b) (hb1 : b ≤ 1) : a*b ≤ 1 := by
  have h := Rat.mul_le_mul_of_nonneg_right ha1 hb
  grind

/-- c = 1/q, X = q*x, u = 1-G, where G = D-(q-1)*x.
Clearing the positive denominator X gives precisely this polynomial. -/
theorem sharp_poly (c X u : Rat)
    (hc : 0 ≤ c) (hc2 : 2*c ≤ 1)
    (hX : 1 ≤ X) (hu : 0 ≤ u) (hua : u ≤ 1-c) :
    0 ≤ X * (X * (2*(1-c)*(1-c*c)-u*c*c)
      + 2*(1-c*c)-u*(5-2*c*c)) + u*u*u := by
  let a := 1-c
  have ha : 0 ≤ a := by dsimp [a]; grind
  have ha1 : a ≤ 1 := by dsimp [a]; grind
  have hc1 : c ≤ 1 := by grind
  have hu1 : u ≤ 1 := by grind
  have hau : 0 ≤ a-u := by dsimp [a]; grind
  have hX0 : 0 ≤ X := by grind
  have hX1 : 0 ≤ X-1 := by grind
  have hc2' : 0 ≤ 1-2*c := by grind
  have hcprod := Rat.mul_nonneg (show 0 ≤ 2*c by grind) hc2'
  have hB0 : 0 ≤ 1+2*c*(1-2*c) := by grind
  have h1 := Rat.mul_nonneg ha hB0
  have hcc : 0 ≤ c*c := sq_nonneg c
  have haa : 0 ≤ a*a := sq_nonneg a
  have huu : 0 ≤ u*u := sq_nonneg u
  have haup : 0 ≤ a*u := Rat.mul_nonneg ha hu
  have hsum : 0 ≤ c*c+a*a+a*u+u*u := by grind
  have h2 := Rat.mul_nonneg hau hsum
  let B := 2*a*(1-c*c)-u*c*c
  have hBdiff : 0 ≤ B-u*u*u := by
    have hid : B-u*u*u = a*(1+2*c*(1-2*c))+(a-u)*(c*c+a*a+a*u+u*u) := by
      dsimp [B,a]; grind
    rw [hid]
    exact Rat.add_nonneg h1 h2
  have hu3 := Rat.mul_nonneg huu hu
  have hB : 0 ≤ B := by grind
  have hXB : 0 ≤ X*B-u*u*u := by
    have h := Rat.mul_le_mul_of_nonneg_right hX hB
    grind
  have hcc1 := product_le_one c c hc hc1 hc hc1
  have haa1 := product_le_one a a ha ha1 ha ha1
  have hau1 := product_le_one a u ha ha1 hu hu1
  have huu1 := product_le_one u u hu hu1 hu hu1
  have hC : 0 ≤ 5-c*c-(a*a+a*u+u*u) := by grind
  have h3 := Rat.mul_nonneg hX1 hXB
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg hX0 hau) hC
  have hid : X * (X * (2*(1-c)*(1-c*c)-u*c*c)
      + 2*(1-c*c)-u*(5-2*c*c)) + u*u*u =
      (X-1)*(X*B-u*u*u)+X*(a-u)*(5-c*c-(a*a+a*u+u*u)) := by
    dsimp [a,B]; grind
  rw [hid]
  exact Rat.add_nonneg h3 h4

/-- The nonuniform last interval contributes at most u*x/12 to
trapezoidal error after division by 12*x; this is the essential cubic bound. -/
theorem cube_error (s x : Rat) (hs : 0 ≤ s) (hsx : s ≤ x) : s*s*s ≤ s*x*x := by
  have hx : 0 ≤ x := Rat.le_trans hs hsx
  have h1 := Rat.mul_le_mul_of_nonneg_right hsx hs
  have h2 := Rat.mul_le_mul_of_nonneg_left hsx hx
  have h3 : s*s ≤ x*x := by grind
  have h := Rat.mul_le_mul_of_nonneg_left h3 hs
  grind

#print axioms sharp_poly
#print axioms cube_error
end EqualCircle105
