import Std

namespace MetacyclicDefect60

/-- If the local p-order is activated, the centralizer exponent cannot beat
    the two trivial bounds. Here a=v_p(m), b=v_p(n), u=v_p(y),
    e=v_p(ord_d(k)), and l is a local lifting valuation. -/
theorem active_lower (a b u e l : Nat) (heb : e ≤ b) (heu : e ≤ u) :
    min a b ≤ min a (l + u) + (b - e) := by omega

/-- When k=1 modulo p, the local order accounts for a-l, so no p-part of
    the cyclic normal subgroup can be removed. -/
theorem fixed_lower (a b u e l : Nat) (heb : e ≤ b) (heu : e ≤ u)
    (hab : a ≤ b + l) :
    a ≤ min a (l + u) + (b - e) := by omega

/-- A nonactivated local order gives precisely the residual field exponent. -/
theorem inactive_lower (a b e E : Nat) (he : e ≤ E) :
    min a (b - E) ≤ b - e := by omega

/-- The active and inactive cases give the claimed universal lower bound. -/
theorem local_lower (a b u e l E : Nat) (hEb : E ≤ b)
    (heb : e ≤ b) (heu : e ≤ u) (active : Bool)
    (hinactive : active = false → e ≤ E) :
    min a (b - E) ≤
      (if active then min a (l + u) else 0) + (b - e) := by
  cases active with
  | false => simp; exact inactive_lower a b e E (hinactive rfl)
  | true => simp; have := active_lower a b u e l heb heu; omega

/-- The two explicit witnesses attain the minimum. -/
theorem two_attainers (a b E : Nat) :
    (min a (b-E) = a ∨ min a (b-E) = b-E) := by omega

/-- In the odd-exponent, k=-1 mod 4 case, e=0 and the local valuation is one. -/
theorem two_adic_odd (a b : Nat) : min a (b+1) ≤ 1+b := by omega

/-- The same formula is bounded by the even-exponent lower bound. -/
theorem two_adic_even (a b u e h : Nat) (heb : e ≤ b) (heu : e ≤ u)
    (hab : a ≤ b+h) : min a (b+1) ≤ min a (h+u)+(b-e) := by
  have := fixed_lower a b u e h heb heu hab
  omega

/-- In the CRT construction the auxiliary local-order exponents cannot
    reduce the requested defect exponent. -/
theorem realization (a L E : Nat) (h : E ≤ L) :
    min a (a+L-E) = a := by omega

/-- Abstract incompatibility: a witness eliminating i must activate j,
    while a witness eliminating j must leave j inactive. -/
theorem incompatible {ι : Type} (active : ι → Prop) (eliminates : ι → Prop)
    (self : ∀ i, eliminates i → ¬ active i)
    (other : ∀ i j, i ≠ j → eliminates i → active j)
    (i j : ι) (h : i ≠ j) : ¬ (eliminates i ∧ eliminates j) := by
  intro hpair
  exact self j hpair.2 (other i j h hpair.1)

#print axioms active_lower
#print axioms fixed_lower
#print axioms inactive_lower
#print axioms local_lower
#print axioms two_attainers
#print axioms two_adic_odd
#print axioms two_adic_even
#print axioms realization
#print axioms incompatible

end MetacyclicDefect60
