import Std

theorem involution_cover {α : Type} (r : α → α) (h : ∀ x, r (r x) = x)
    (leq : α → α → Prop) (total : ∀ a b, leq a b ∨ leq b a) (x : α) :
    leq x (r x) ∨ leq (r x) (r (r x)) := by
  rcases total x (r x) with h1 | h2
  · exact Or.inl h1
  · exact Or.inr (by rw [h x]; exact h2)

theorem involution_unique_nonfixed {α : Type} (r : α → α) (h : ∀ x, r (r x) = x)
    (leq : α → α → Prop) (antisymm : ∀ a b, leq a b → leq b a → a = b)
    (x : α) (hn : x ≠ r x) (hx : leq x (r x)) : ¬ leq (r x) (r (r x)) := by
  intro hy
  rw [h x] at hy
  exact hn (antisymm x (r x) hx hy)

def pairContribution (gt outgoing incoming : Bool) : Nat :=
  if gt then (if outgoing then 1 else 0) else (if incoming then 1 else 0)

theorem reflection_pair (gt outgoing incoming : Bool) :
    pairContribution gt outgoing incoming +
    pairContribution (!gt) (!incoming) (!outgoing) = 1 := by
  cases gt <;> cases outgoing <;> cases incoming <;> decide

theorem equal_squares (a b : Int) (h : a*a = b*b) : a = b ∨ a = -b := by
  have hz : (a-b)*(a+b) = 0 := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a, h]
    omega
  rcases Int.mul_eq_zero.mp hz with h1 | h2
  · exact Or.inl (by omega)
  · exact Or.inr (by omega)

#print axioms involution_cover
#print axioms involution_unique_nonfixed
#print axioms reflection_pair
#print axioms equal_squares
