import Std

namespace Boundary147

universe u

/-- A literal finite walk in an arbitrary adjacency relation. -/
inductive Reach {V : Type u} (E : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Reach E a a
  | tail {a b c : V} : Reach E a b → E b c → Reach E a c

theorem reach_closed {V : Type u} {E : V → V → Prop} {A : V → Prop}
    (closed : ∀ x y, E x y → A x → A y)
    {a b : V} (ha : A a) (p : Reach E a b) : A b := by
  induction p with
  | refl => exact ha
  | tail _ e ih => exact closed _ _ e ih

/-- An actual boundary separating two surviving vertices has at least k
vertices when every deletion of fewer than k preserves walk connectivity.
The deleted graph, boundary predicate and actual walk relation are explicit. -/
theorem boundary_ge_connectivity {V : Type u} {E : V → V → Prop} {k : Nat}
    (connected : ∀ D : List V, D.Nodup → D.length < k →
      ∀ a b : V, a ∉ D → b ∉ D →
        Reach (fun x y => E x y ∧ x ∉ D ∧ y ∉ D) a b)
    (D : List V) (distinct : D.Nodup) {A : V → Prop}
    (boundary : ∀ x y, A x → E x y → ¬ A y → y ∈ D)
    {a b : V} (ha : A a) (hb : ¬ A b) (hDa : a ∉ D) (hDb : b ∉ D) :
    k ≤ D.length := by
  have impossible : D.length < k → False := by
    intro small
    have p := connected D distinct small a b hDa hDb
    have closed : ∀ x y,
        (E x y ∧ x ∉ D ∧ y ∉ D) → A x → A y := by
      intro x y e hx
      rcases Classical.em (A y) with hy | hy
      · exact hy
      · exact False.elim (e.2.2 (boundary x y hx e.1 hy))
    exact hb (reach_closed closed ha p)
  by_cases h : k ≤ D.length
  · exact h
  · have small : D.length < k := by omega
    exact False.elim (impossible small)

/-- Monomorphic declaration for independent expected-type comparison. -/
theorem boundary_ge_connectivity_mono {V : Type} {E : V → V → Prop} {k : Nat}
    (connected : ∀ D : List V, D.Nodup → D.length < k →
      ∀ a b : V, a ∉ D → b ∉ D →
        Reach (fun x y => E x y ∧ x ∉ D ∧ y ∉ D) a b)
    (D : List V) (distinct : D.Nodup) {A : V → Prop}
    (boundary : ∀ x y, A x → E x y → ¬ A y → y ∈ D)
    {a b : V} (ha : A a) (hb : ¬ A b) (hDa : a ∉ D) (hDb : b ∉ D) :
    k ≤ D.length :=
  boundary_ge_connectivity connected D distinct boundary ha hb hDa hDb

#print axioms boundary_ge_connectivity
#print axioms boundary_ge_connectivity_mono

end Boundary147
