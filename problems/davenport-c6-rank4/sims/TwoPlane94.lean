import Std

namespace TwoPlane94
abbrev F := Fin 5

-- All arithmetic in these finite statements is modulo five.
theorem four_values (a b c d : F) :
    (a - 3*b + 3*3*c - 3*3*3*d = 1) ->
    (a - 4*b + 4*4*c - 4*4*4*d = 1) ->
    (a - 2*b + 2*2*c - 2*2*2*d = 1) ->
    (a - b + c - d = 1) -> a = 1 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  revert a b c d
  decide

theorem overlap_scalars : ∀ b d f : F,
    -b*f = 3*d -> 3*b = -d*f ->
    (b = 0 ∧ d = 0) ∨ (b ≠ 0 ∧ d ≠ 0 ∧ f ≠ 0 ∧ (d = b ∨ d = -b)) := by decide

theorem overlap_constant_zero : ∀ a b e f : F,
    a*e = 0 -> a*(-f) + b*(2*e) = 0 -> f ≠ 0 -> a = 0 := by decide

theorem difference_cases : ∀ x y a d : F,
    x*a = 0 -> y*d = 0 -> a+d=1 -> (x ≠ 0 ∨ y ≠ 0) ->
    (x=0 ∧ y≠0 ∧ d=0 ∧ a=1) ∨ (y=0 ∧ x≠0 ∧ a=0 ∧ d=1) := by decide

theorem difference_forces : ∀ s g t r : F,
    s ≠ 0 -> g ≠ 0 -> r*s=0 -> t*s= -g -> s= -g -> t=1 ∧ r=0 := by decide

end TwoPlane94
#print axioms TwoPlane94.four_values
#print axioms TwoPlane94.overlap_scalars
#print axioms TwoPlane94.overlap_constant_zero
#print axioms TwoPlane94.difference_cases
#print axioms TwoPlane94.difference_forces
