import Std
namespace GroupedTwoFair107

-- R=1+s*(x+y)+t*x*y on the fair-sign square.
theorem corners (s t : Rat) (h1 : 2*s-1 <= t)
    (h2 : -2*s-1 <= t) (h3 : t <= 1) :
    0 <= 1+2*s+t ∧ 0 <= 1-2*s+t ∧ 0 <= 1-t := by grind

theorem saving (x : Rat) (h1 : 0 <= x) (h2 : x <= 1) :
    (2-x)*(4-3*x) <= 8 := by
  have h : 0 <= x*(10-3*x) := Rat.mul_nonneg h1 (by grind)
  grind

theorem base_chord (x : Rat) (h1 : 0 <= x) (h2 : x <= 1) :
    2 <= (1+x)*(2-x) := by
  have h : 0 <= x*(1-x) := Rat.mul_nonneg h1 (by grind)
  grind

theorem difference (x : Rat) : (4-3*x)-(2-x)=2*(1-x) := by grind

theorem budgets : 9+5+2=16 ∧ 8+5+2=15 ∧ 4+3+2=9 := by decide

#print axioms corners
#print axioms saving
#print axioms base_chord
#print axioms difference
#print axioms budgets
end GroupedTwoFair107
