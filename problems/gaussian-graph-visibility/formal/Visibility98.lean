import Std
set_option autoImplicit false

-- Rational inequalities from the pinned harmonic proof, with positive
-- denominators cleared. No real analysis or probabilistic bridge is assumed.
theorem derivative_margin :
    ((-8 : Int) + 19*7 - 80)*16 = 9*80 := by decide
theorem arc_margin :
    (16 : Nat) * (25 + 121) < 100 * 25 := by decide
theorem density_exponent :
    (1 : Nat)^2 + 21^2 < 2*100*3 := by decide
theorem density_margin : (25 : Nat)*8*27 = 5400 := by decide
theorem strict_deficit : (4 : Nat)*540000 < 100000000 := by decide
theorem low_frequency_derivative_error :
    (80000 : Nat)*100000000 < 100000000000000 := by decide
theorem probability_margin :
    (10000 : Nat)^2 = 100000000 := by decide

-- Exact numerator identities for the independent decaying-covariance family.
theorem pythagorean_weights (n : Int) :
    (6*n)^2 + (3*(n*n-1))^2 = (3*(n*n+1))^2 := by grind
theorem derivative_weights : (3 : Int)^2 + 4^2 = 5^2 := by decide
theorem positive_weights (n : Int) (hn : 2 ≤ n) :
    0 < 3*(n*n-1) ∧ 0 < 3*(n*n+1) := by
  have hn0 : 0 ≤ n := by omega
  have hm : 2*n ≤ n*n := Int.mul_le_mul_of_nonneg_right hn hn0
  omega
-- Abstract shadow criterion: the IVT is an explicitly supplied hypothesis,
-- not a proved theorem about real-valued continuous paths in this module.
def Hidden {α β : Type} [LT α] (D : α → Prop) (g : α → β) (x : α) : Prop :=
  ∃ y, D y ∧ x < y ∧ g y = g x

theorem hidden_of_sandwich {α β : Type} [LT α] [LT β]
    (D : α → Prop) (g : α → β) (x a b : α)
    (hxa : x < a) (hba : g b < g x) (hax : g x < g a)
    (ivt : ∀ v, g b < v → v < g a → ∃ y, D y ∧ a < y ∧ g y = v)
    (trans : ∀ u v w : α, u < v → v < w → u < w) :
    Hidden D g x := by
  obtain ⟨y, hy, hay, hgy⟩ := ivt (g x) hba hax
  exact ⟨y, hy, trans x a y hxa hay, hgy⟩

theorem visible_of_injective {α β : Type} [LT α]
    (D : α → Prop) (g : α → β) (x : α)
    (inj : ∀ a b, g a = g b → a = b)
    (irrefl : ∀ a : α, ¬ a < a) :
    ¬ Hidden D g x := by
  rintro ⟨y, _, hxy, heq⟩
  have h : y = x := inj y x heq
  subst y
  exact irrefl x hxy

#print axioms derivative_margin
#print axioms arc_margin
#print axioms density_exponent
#print axioms density_margin
#print axioms strict_deficit
#print axioms low_frequency_derivative_error
#print axioms probability_margin
#print axioms pythagorean_weights
#print axioms derivative_weights
#print axioms positive_weights
#print axioms hidden_of_sandwich
#print axioms visible_of_injective
