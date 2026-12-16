import Std

namespace NearPureGenerator108

theorem neighbor_cover {V : Type} (E : V → V → Prop)
    (symm : ∀ a b, E a b → E b a) (v : V)
    (simplicial : ∀ a b, a ≠ v → b ≠ v → a ≠ b → ¬ E v a → ¬ E v b → ¬ E a b)
    (loopless : ∀ a, ¬ E a a) :
    ∀ a b, E a b → E v a ∨ E v b := by
  classical
  intro a b hab
  by_cases ha : a = v
  · subst a
    exact Or.inr hab
  by_cases hb : b = v
  · subst b
    exact Or.inl (symm a v hab)
  by_cases hab' : a = b
  · subst b
    exact False.elim (loopless a hab)
  by_cases h1 : E v a
  · exact Or.inl h1
  by_cases h2 : E v b
  · exact Or.inr h2
  exact False.elim (simplicial a b ha hb hab' h1 h2 hab)

theorem colon_support {V : Type} (E : V → V → Prop) (v : V)
    (loopless : ∀ a, ¬ E a a)
    (cover : ∀ a b, E a b → E v a ∨ E v b)
    (P : V → Prop) :
    (∃ a b, E a b ∧ (a = v ∨ P a) ∧ (b = v ∨ P b)) →
    ∃ a, E v a ∧ P a := by
  rintro ⟨a,b,e,ha,hb⟩
  rcases cover a b e with ea | eb
  · rcases ha with h | h
    · subst a; exact False.elim (loopless v ea)
    · exact ⟨a,ea,h⟩
  · rcases hb with h | h
    · subst b; exact False.elim (loopless v eb)
    · exact ⟨b,eb,h⟩

theorem one_residual (r s k : Nat) (hs : r ≤ s+2)
    (hk : s+1+k ≤ r) : k ≤ 1 := by omega

theorem principal_budget (r s v : Nat) (hr : 2 ≤ r)
    (hs : r ≤ s+2) (hs' : s+1 ≤ r)
    (hv : v+1 ≤ r-s) : s+v ≤ r-1 := by omega

theorem linear_budget (r s : Nat) (h : s+2 ≤ r) : s+1 ≤ r-1 := by omega

theorem slice_high_v (b d s v r : Nat) (hstrict : d < b)
    (hb : b+1 ≤ s+v) (hr : s+r ≤ d+2) : r ≤ v := by omega

theorem exponent_budget (d s r t : Nat) (hr : s+r ≤ d+2)
    (ht : t+2 ≤ r) : s+t ≤ d := by omega

end NearPureGenerator108

#print axioms NearPureGenerator108.neighbor_cover
#print axioms NearPureGenerator108.colon_support
#print axioms NearPureGenerator108.one_residual
#print axioms NearPureGenerator108.principal_budget
#print axioms NearPureGenerator108.linear_budget
#print axioms NearPureGenerator108.slice_high_v
#print axioms NearPureGenerator108.exponent_budget
