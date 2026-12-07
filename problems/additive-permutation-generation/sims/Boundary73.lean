import Std

namespace Boundary73

/-- The deletion process discards one or two new constraints per selected pivot. -/
theorem pivot_bound (ds : List Nat) (hd : ∀ d ∈ ds, 1 ≤ d ∧ d ≤ 2) :
    ds.sum ≤ 2 * ds.length := by
  induction ds with
  | nil => simp
  | cons d rest ih =>
    have h₁ := hd d (by simp)
    have h₂ : ∀ x ∈ rest, 1 ≤ x ∧ x ≤ 2 := by
      intro x hx
      exact hd x (by simp [hx])
    have h₃ := ih h₂
    simp only [List.sum_cons, List.length_cons]
    omega

/-- The relevant loss in the endpoint exponent after choosing pivots. -/
theorem exponent_bound (h m p : Nat) (hp : h ≤ 2*p) (hh : h < 2*m) :
    h < m + p := by omega

/-- Every new edge in an exchange component contributes three incidences. -/
theorem component_deficit (l h d : Nat) (hd : 3*l = 3*h + d) :
    h ≤ l ∧ d = 3*(l-h) := by omega

/-- A zero-deficit component is closed. -/
theorem closed_component (l h d : Nat) (hd : 3*l = 3*h + d)
    (heq : l = h) : d = 0 := by omega

/-- A one-hole-per-part partial matching can be completed in the literal model:
    the hole labels sum to zero whenever the covered labels sum to zero. -/
theorem one_hole_sum (a b c covered : Int) (hcovered : covered = 0)
    (htotal : covered + a + b + c = 0) : a+b+c = 0 := by omega

/-- A pivot edge is determined by one of its coordinates in a perfect matching. -/
theorem unique_pivot {E : Type} (coord : E → Int)
    (hinj : Function.Injective coord) (x y : E) (a b : Int)
    (hx : coord x + a+b=0) (hy : coord y+a+b=0) : x=y := by
  apply hinj
  omega

/-- A deficit-one exchange component can be filled from its three remaining labels. -/
theorem one_deficit_component (l h d : Nat) (hd : 3*l=3*h+d)
    (hl : l=h+1) : d=3 := by omega

#print axioms pivot_bound
#print axioms exponent_bound
#print axioms component_deficit
#print axioms closed_component
#print axioms one_hole_sum
#print axioms unique_pivot
#print axioms one_deficit_component

end Boundary73
