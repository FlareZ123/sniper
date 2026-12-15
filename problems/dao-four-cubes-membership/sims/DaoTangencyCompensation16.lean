import Std

namespace DaoTangencyCompensation16

-- The integer lower bound on the Fermat-line multiplicity on the
-- branch exceptional of the j-th center of a two-coefficient chain.
theorem early_chain_compensation (a j : Nat)
    (_ha : 1 ≤ a) (hj : 1 ≤ j) (h : j+2 ≤ 3*a) :
    j+2 ≤ 3*min j a := by
  omega

theorem last_chain_compensation (a j v : Nat)
    (h : j+1 = 3*a) (hv : a+1 ≤ v) : j+4 ≤ 3*v := by omega

theorem chain_length (n a k : Nat) (ha : 1 ≤ a)
    (hn : n = 3*a) (h : n ≤ k) : 3 ≤ n ∧ 3 ≤ k := by omega

theorem no_negative_multiple_point (excess eps : Nat)
    (he : 1 ≤ excess) (h : eps ≤ 1) : eps ≤ excess := by omega

theorem simple_degrees (e c : Nat)
    (he : e = 1 ∨ e = 3) (hc : 1 ≤ c) (h : e*c ≤ 3) (h2 : c ≠ 2) :
    (e=3 ∧ c=1) ∨ (e=1 ∧ c=1) ∨ (e=1 ∧ c=3) := by
  rcases he with rfl | rfl <;> omega

theorem no_simple_conic (d1 d2 : Nat)
    (h1 : 3*d1 ≤ 8) (h2 : 3*d2 ≤ 8) (h : 4 ≤ d1+d2) :
    d1=2 ∧ d2=2 := by omega

theorem cubic_ratio_degrees (d1 d2 : Nat)
    (h1 : d1 ≤ 4) (h2 : d2 ≤ 4) (h : 15 ≤ 2*(d1+d2)) :
    d1=4 ∧ d2=4 := by omega

theorem split_line_equality (s : Nat) (hs : 1 ≤ s)
    (h : 1+2*s ≤ 3) : s=1 := by omega

theorem residual_budget (d omega r : Nat)
    (h : d+omega+r=16) (hr : 1 ≤ r) : d+omega ≤ 15 := by omega

#print axioms early_chain_compensation
#print axioms last_chain_compensation
#print axioms chain_length
#print axioms no_negative_multiple_point
#print axioms simple_degrees
#print axioms no_simple_conic
#print axioms cubic_ratio_degrees
#print axioms split_line_equality
#print axioms residual_budget

end DaoTangencyCompensation16
