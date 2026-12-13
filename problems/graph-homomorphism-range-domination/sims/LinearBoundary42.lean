import Std
namespace LinearBoundary42

def gamma (x : Rat) : Rat := (3*x-1)/(2*x^2)

def pc (c : Rat) : Rat := 2*c^8+2*c^7+8*c^6+11*c^5+14*c^4+6*c^3+6*c^2-3*c+2

def pe (c : Rat) : Rat := 2*c^14+2*c^13+29*c^12+31*c^11+136*c^10+131*c^9+237*c^8+170*c^7+326*c^6+156*c^5+243*c^4+23*c^3+48*c^2-c+3

def p3 (c : Rat) : Rat := c^13+c^12-c^11-10*c^10+17*c^9+23*c^8+49*c^7+40*c^6+44*c^5+13*c^4+16*c^3-2*c^2+2*c-1

theorem cherry_margin_polynomial (c : Rat) :
  (1-c^3)*(1+c^2)^4 - ((1-c^2)*(1+2*c^2))^2 - c^3*((1-c^2)*(2+c^2))^2 = c^2*(1-c)*pc c := by
  unfold pc
  grind

theorem even_even_margin_polynomial (c : Rat) :
  let U := (1+c^2)^2
  let V := 1+6*c^2+c^4
  let W := (1-c^2)^2
  let D := 4*c*(1+c^2)
  let A := c+c^2
  4*U^2*V^2*(1-c^3) - (4*U^2-V^2)*V^2*(1+c^3) -
     W^2*(V^2*(1+c^3)+A*D*V+A*(2*c*(1+c^2))^2) = 4*(1+c^2)*c^2*(1-c)*pe c := by
  dsimp
  unfold pe
  grind

theorem triple_branch_margin_polynomial (c : Rat) :
  (1-c^3)*(1+c^2)^6 - (1+c)*((1-c^2)*(1+2*c^2))^3 = c*(1-c)*p3 c := by
  unfold p3
  grind

theorem pc_positive (c : Rat) (h0 : 0 ≤ c) : 0 < pc c := by
  unfold pc
  have hq : 0 ≤ (2*c-1)^2 := by
    rcases (Rat.le_total : (0 : Rat) ≤ 2*c-1 ∨ 2*c-1 ≤ 0) with h | h
    · exact Rat.pow_nonneg h
    · have hpos : 0 ≤ 1-2*c := by grind
      have hs : 0 ≤ (1-2*c)^2 := Rat.pow_nonneg hpos
      grind
  have h2 : 0 ≤ c^2 := Rat.pow_nonneg h0
  have h3 : 0 ≤ c^3 := Rat.pow_nonneg h0
  have h4 : 0 ≤ c^4 := Rat.pow_nonneg h0
  have h5 : 0 ≤ c^5 := Rat.pow_nonneg h0
  have h6 : 0 ≤ c^6 := Rat.pow_nonneg h0
  have h7 : 0 ≤ c^7 := Rat.pow_nonneg h0
  have h8 : 0 ≤ c^8 := Rat.pow_nonneg h0
  grind

theorem pe_positive (c : Rat) (h0 : 0 ≤ c) (h1 : c ≤ 1) : 0 < pe c := by
  unfold pe
  have h2 : 0 ≤ c^2 := Rat.pow_nonneg h0
  have h3 : 0 ≤ c^3 := Rat.pow_nonneg h0
  have h4 : 0 ≤ c^4 := Rat.pow_nonneg h0
  have h5 : 0 ≤ c^5 := Rat.pow_nonneg h0
  have h6 : 0 ≤ c^6 := Rat.pow_nonneg h0
  have h7 : 0 ≤ c^7 := Rat.pow_nonneg h0
  have h8 : 0 ≤ c^8 := Rat.pow_nonneg h0
  have h9 : 0 ≤ c^9 := Rat.pow_nonneg h0
  have h10 : 0 ≤ c^10 := Rat.pow_nonneg h0
  have h11 : 0 ≤ c^11 := Rat.pow_nonneg h0
  have h12 : 0 ≤ c^12 := Rat.pow_nonneg h0
  have h13 : 0 ≤ c^13 := Rat.pow_nonneg h0
  have h14 : 0 ≤ c^14 := Rat.pow_nonneg h0
  grind

theorem p3_positive (c : Rat) (h0 : 1/3 ≤ c) (h1 : c ≤ 1) : 0 < p3 c := by
  unfold p3
  have hnon : 0 ≤ c := by grind
  have h2 : 0 ≤ c^2 := Rat.pow_nonneg hnon
  have h3 : 0 ≤ c^3 := Rat.pow_nonneg hnon
  have h4 : 0 ≤ c^4 := Rat.pow_nonneg hnon
  have h5 : 0 ≤ c^5 := Rat.pow_nonneg hnon
  have h6 : 0 ≤ c^6 := Rat.pow_nonneg hnon
  have h7 : 0 ≤ c^7 := Rat.pow_nonneg hnon
  have h8 : 0 ≤ c^8 := Rat.pow_nonneg hnon
  have h9 : 0 ≤ c^9 := Rat.pow_nonneg hnon
  have h10a := Rat.mul_le_mul_of_nonneg_right h1 h9
  have h10 : c^10 ≤ c^9 := by grind
  have h10b : 0 ≤ c^10 := Rat.pow_nonneg hnon
  have h11a := Rat.mul_le_mul_of_nonneg_right h1 h10b
  have h11 : c^11 ≤ c^9 := by grind
  have h12 : 0 ≤ c^12 := Rat.pow_nonneg hnon
  have h13 : 0 ≤ c^13 := Rat.pow_nonneg hnon
  have hsmall : 0 < 16*c^3-2*c^2+2*c-1 := by
    have hx : 0 ≤ 3*c-1 := by grind
    have hx2 : 0 ≤ (3*c-1)^2 := Rat.pow_nonneg hx
    have hx3 : 0 ≤ (3*c-1)^3 := Rat.pow_nonneg hx
    have he : 27*(16*c^3-2*c^2+2*c-1) = 16*(3*c-1)^3+42*(3*c-1)^2+54*(3*c-1)+1 := by grind
    grind
  grind

#print axioms cherry_margin_polynomial
#print axioms even_even_margin_polynomial
#print axioms triple_branch_margin_polynomial
#print axioms pc_positive
#print axioms pe_positive
#print axioms p3_positive
end LinearBoundary42
