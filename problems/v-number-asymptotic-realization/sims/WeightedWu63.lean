import Lean

namespace WeightedWu63

-- All quantities are integer-valued because they are monomial degrees.
theorem high_budget (s f t : Int) (hs : 24 <= s)
    (hf : 2*f <= s) (ht : 4*t <= s) :
    25*(13+2*f) <= 37*(s+7-t) := by omega

theorem high_equality (s f t : Int) (hs : 24 <= s)
    (hf : 2*f <= s) (ht : 4*t <= s)
    (he : 25*(13+2*f) = 37*(s+7-t)) :
    s = 24 ∧ 2*f = s ∧ 4*t = s := by omega

theorem low_edge_strict (s t : Int) (hs : 0 <= s) (ht : 4*t <= s) :
    25*(s+10) < 37*(s+7-t) := by omega

theorem middle_budget_strict (s f t : Int) (h1 : 12 <= s) (h2 : s < 24)
    (hf : 2*f < s) (ht : 4*t < s) :
    25*(13+2*f) < 37*(s+7-t) := by omega

theorem low_support (s h : Int) (hs : s < 12) (hh : 2*h <= s) : h <= 5 := by omega

theorem middle_uniform (s u : Int) (h1 : 12 <= s) (h2 : s < 24)
    (he : s = 12*u) : u = 1 := by omega

theorem cap_loss (a r g : Int) (ha : a <= r) (hg : g+2 <= a+1)
    (he : g+2 = r+1) : a = r := by omega

#print axioms high_budget
#print axioms high_equality
#print axioms low_edge_strict
#print axioms middle_budget_strict
#print axioms low_support
#print axioms middle_uniform
#print axioms cap_loss
end WeightedWu63
