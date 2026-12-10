import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace TomoFour70

def pow12 (x : Fin 17) : Fin 17 := x*x*x*x*x*x*x*x*x*x*x*x
-- The two cross-ratio powers in the 4-net theorem cannot both be one.
theorem no_order_four_net_ratio (x : Fin 17) :
    ¬ (pow12 x = 1 ∧ pow12 (x-1) = 1) := by
  revert x
  decide

-- Three nonzero slopes cannot have vanishing first and second power sums.
theorem no_three_slopes (a b c : Fin 17) :
    a ≠ 0 → b ≠ 0 → c ≠ 0 →
    a+b+c = 0 → a*a+b*b+c*c = 0 → False := by
  revert a b c
  decide

-- In two four-point covers, residual mass k after common part removal
-- satisfies 4*k-delta <= k*k, forcing complete equality or disjointness.
theorem near_cover_separation (k delta : Nat) (hk : k <= 4)
    (hd : delta <= 2) (h : 4*k <= k*k+delta) : k = 0 ∨ k = 4 := by
  have hkCases : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases hkCases with h0 | h1 | h2 | h3 | h4
  · exact Or.inl h0
  · subst k; omega
  · subst k; omega
  · subst k; omega
  · exact Or.inr h4

-- The 14-line pair of crowded covers has one excess incidence on each side.
theorem crowd_budget (n e f : Nat) (hn : 14 <= n)
    (he : 1 <= e) (hf : 1 <= f) (h : n+e+f <= 16) :
    n = 14 ∧ e = 1 ∧ f = 1 := by omega

end TomoFour70
#print axioms TomoFour70.no_order_four_net_ratio
#print axioms TomoFour70.no_three_slopes
#print axioms TomoFour70.near_cover_separation
#print axioms TomoFour70.crowd_budget
