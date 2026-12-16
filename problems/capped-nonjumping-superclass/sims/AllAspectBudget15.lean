import Std

namespace AllAspectBudget15

-- Compare the two terminal costs after clearing denominators and
-- squaring: q/s^2 <= sqrt(p/s) iff q^2 <= p*s^3.
theorem aspect_product (p q s : Nat) (h : q*q ≤ p*s*s*s) :
    q^2 ≤ p*s^3 := by
  simpa [Nat.pow_succ, Nat.mul_assoc] using h

-- The smaller physical dimension is always bounded by b^2 after
-- choosing b=min(sqrt(p),q); these are its two integer-scaled cases.
theorem min_dim_primal (p q b : Nat) (h : p ≤ b*b) : min p q ≤ b*b := by omega
theorem min_dim_proxy (p q b : Nat) (h : q ≤ b) (hb : 1 ≤ b) : min p q ≤ b*b := by
  have hh : b ≤ b*b := by
    have := Nat.mul_le_mul_right b hb
    simpa using this
  omega

-- Row-budget accounting is exact; the prefix costs one membership per
-- selected level, the terminal oracle consumes only the reserved slack.
theorem exact_row_budget (k d s localCost prefixCost : Nat)
    (h : d+s ≤ k) (hl : localCost ≤ s) (hp : prefixCost ≤ d) :
    prefixCost+localCost ≤ k := by omega

-- The grid obstruction needs both products to be small; these
-- arithmetic implications express the inverse minimum dichotomy.
theorem product_inverse (k v p q : Nat)
    (h : k*v*v ≥ p ∨ k*k*v ≥ q) :
    ¬ (k*v*v < p ∧ k*k*v < q) := by omega

-- Terminal scale equations in the two orientations, after clearing
-- square roots and denominators (h is the reserved local budget).
theorem primal_terminal (p h r v : Nat) (hs : v=r*h) (hr : r*r*h*h*h=p) :
    v*v*h=p := by
  rw [hs, ← hr]
  ac_rfl

theorem proxy_terminal (q h r v : Nat) (hs : v=r*h) (hr : r*h*h*h=q) :
    v*h*h=q := by
  rw [hs, ← hr]

#print axioms aspect_product
#print axioms min_dim_primal
#print axioms min_dim_proxy
#print axioms exact_row_budget
#print axioms product_inverse
#print axioms primal_terminal
#print axioms proxy_terminal

end AllAspectBudget15
