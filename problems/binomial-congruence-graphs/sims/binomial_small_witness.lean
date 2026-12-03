import Std
namespace BinomialSmallWitness
abbrev R := Fin 4
abbrev edge (u v : R) : Prop :=
  ∃ y : R, u*v*y = 2 ∧ (u*v)*(u*v) = 3*(u*v)*(u*v)*(u*v)
abbrev triangle (u v : R) : Prop := u ≠ 0 ∧ v ≠ 0 ∧ u ≠ v

theorem exact_triangle : ∀ u v : R, edge u v ↔ triangle u v := by decide

theorem no_diagonal : ∀ u : R, ¬edge u u := by decide

theorem symmetric : ∀ u v : R, edge u v ↔ edge v u := by decide

theorem e12 : edge 1 2 := by decide
theorem e23 : edge 2 3 := by decide
theorem e31 : edge 3 1 := by decide
#print axioms exact_triangle
#print axioms no_diagonal
#print axioms symmetric
#print axioms e12
#print axioms e23
#print axioms e31
end BinomialSmallWitness
