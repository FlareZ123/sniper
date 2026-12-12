import Std
set_option warningAsError true
open Lean.Grind
namespace CuspBranching16
variable {F : Type} [Field F]

-- Exact local product perturbation in multiplicative child coordinates.
theorem product_error (u v : F) (hu : 1+u ≠ 0) (hv : 1+v ≠ 0) :
    1-1/((1+u)*(1+v))=(u+v+u*v)/((1+u)*(1+v)) := by
  have h : (1+u)*(1+v) ≠ 0 := by grind
  grind

-- Denominator-cleared identity underlying exact transformed addition.
theorem chart_addition_polynomial (S D u v : F) :
    (u+v+u*v)*((D+(S+D)*u)*(D+(S+D)*v)-S*(S+D)*u*v) =
    (D+(S+D)*(u+v+u*v))*(u*(D+(S+D)*v)+v*(D+(S+D)*u)-(2*S+D)*u*v) := by
  grind

-- Exact rerooted reciprocal relation, useful for descent and local limits.
theorem reroot_reciprocal (A C : F) (hA : A ≠ 0) (hC : C ≠ 0)
    (hD : 1-A+A*C ≠ 0) :
    1/(A*C/(1-A+A*C)) = 1+((1-A)/A)*(1/C) := by
  grind

variable [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- Potential-adjusted local expansion is enough for strict descent.
theorem one_child_decreases (p x y r s : F) (_hp : 0 < p)
    (hx : 0 <= x) (hy : 0 <= y) (hr : 1 <= r) (hs : 1 <= s)
    (h : (3/4)*(r*x+s*y) <= p) : x <= (2/3)*p ∨ y <= (2/3)*p := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hr hx
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hs hy
  have h3 : x+y <= r*x+s*y := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h3 (show (0:F) <= 3/4 by grind)
  by_cases hx' : x <= (2/3)*p
  · exact Or.inl hx'
  · by_cases hy' : y <= (2/3)*p
    · exact Or.inr hy'
    · exfalso
      have he : (3/4:F)*((2/3)*p+(2/3)*p)=p := by grind
      have hl : (2/3)*p+(2/3)*p < x+y := by grind
      have hh := OrderedRing.mul_lt_mul_of_pos_left hl (show (0:F) < 3/4 by grind)
      grind

-- A finite binary expression cannot have every reached node below a
-- positive threshold when its empty leaves are excluded.
inductive Tree where
  | empty
  | node (left right : Tree)

theorem descendBad (good : Tree -> Prop) (h0 : ¬good .empty)
    (hstep : ∀ l r, good (.node l r) -> good l ∨ good r) :
    ∀ t, ¬good t := by
  intro t
  induction t with
  | empty => exact h0
  | node l r ihl ihr =>
    intro ht
    exact (hstep l r ht).elim ihl ihr

#print axioms product_error
#print axioms chart_addition_polynomial
#print axioms reroot_reciprocal
#print axioms one_child_decreases
#print axioms descendBad
end CuspBranching16
