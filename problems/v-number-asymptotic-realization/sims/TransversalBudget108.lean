import Lean

/-! Discrete arithmetic in the exact-transversal and six-vertex
    matching-budget theorems. Algebra and the matching injection are analytic. -/
namespace TransversalBudget108

/-- The two tag shifts in a Betti splitting cancel the homological
    shift exactly as required in the regularity maximum. -/
theorem tagShift (outsideDegree homological tags : Nat)
    (ht : tags ≥ 1) :
    (outsideDegree + tags : Int) - (homological + tags - 1 : Nat) =
      (outsideDegree : Int) - homological + 1 := by
  omega

/-- With at most three available edges and the distinguished edge absent,
    there are at most two pairs of edges hitting its two endpoints. -/
theorem twoCrossChoices (n0 n1 : Nat) (h : n0 + n1 ≤ 3) : n0*n1 ≤ 2 := by
  have d : n0 = 0 ∨ n0 = 1 ∨ n0 = 2 ∨ n0 = 3 := by omega
  rcases d with d|d|d|d <;> subst n0 <;> simp_all <;> omega

/-- Three distinct partitions of four vertices require three different
    cross-edge choices, exceeding the three-edge residual budget. -/
theorem matchingBudget (n0 n1 : Nat) (h : n0+n1 ≤ 3)
    (choices : 3 ≤ n0*n1) : False := by
  have h2 := twoCrossChoices n0 n1 h
  omega

#print axioms tagShift
#print axioms twoCrossChoices
#print axioms matchingBudget
end TransversalBudget108
