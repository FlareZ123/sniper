import Lean
import Std
namespace SparseThird105
theorem trim_inefficiency (a x : Rat) (ha : 0 ≤ a) (ha4 : a ≤ 1/4)
    (hx : 2*a ≤ x) : x-a*(x+1) ≥ x/4 := by
  have hnon : 0 ≤ x := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right ha4 hnon
  grind
theorem square_nonneg (r : Rat) : 0 ≤ r*r := by
  by_cases h : 0 ≤ r
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ -r := by grind
    have hs := Rat.mul_nonneg hh hh
    grind
theorem limiting_penalty (r : Rat) :
    (8/3)*r+1/9 ≤ (1+r*r)*(1+r*r) := by
  have h1 := square_nonneg (r-2/3)
  have h2 := square_nonneg (r*r)
  have he : (1+r*r)*(1+r*r)-(8/3)*r-1/9 =
      2*(r-2/3)*(r-2/3)+(r*r)*(r*r) := by grind
  grind
theorem expansion_coefficient (b d : Rat) (hb : b*b=2) :
    b*b*b/3-b-2*b+b*d = b*(d-7/3) := by
  grind
theorem coefficient_bound (b d : Rat) (hb : 0 < b)
    (h : b/9 ≤ b*(d-7/3)) : 22/9 ≤ d := by
  by_cases hgood : 22/9 ≤ d
  · exact hgood
  · have hlt : d-7/3 < 1/9 := by grind
    have hm := Rat.mul_lt_mul_of_pos_left hlt hb
    grind
#print axioms trim_inefficiency
#print axioms limiting_penalty
#print axioms expansion_coefficient
#print axioms coefficient_bound
end SparseThird105
