import Std

/-! Exact finite-field obligations for seven-line concurrent mixed pencils.
    Geometry, Laurent interpolation, and Newton/log-ratio reductions are analytic. -/
namespace Concurrent117Agent60
abbrev F := Fin 13

def elems : List F := List.finRange 13

def rootCount (B D c q : F) : Nat :=
  (elems.filter (fun z => decide ((z-c)*(z*z-B*z+q)+D=0))).length

def allowedCount (B D c : F) : Nat :=
  (elems.filter (fun q => decide (rootCount B D c q=3))).length

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cubic_range_gap : ∀ B D : F, D≠0 → allowedCount B D 0≤2 ∨ allowedCount B D 1≤2 := by decide

-- A second characterization of the same small obstruction: at least three
-- cubic splitting parameters with fixed nonzero constant force zero root sum.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cubic_three_forces_sum_zero : ∀ B D : F, D≠0 → 3≤allowedCount B D 0 → B=0 := by decide

-- The discriminant of a common quadratic must be a nonzero constant if
-- it is a nonzero square at every input (including zero).
def nonzeroSquare (a : F) : Bool := elems.any (fun t => decide (t≠0 ∧ t*t=a))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem square_everywhere_constant : ∀ A B C : F,
    (∀ s : F, nonzeroSquare (A*s*s+B*s+C)=true) → A=0 ∧ B=0 := by decide

-- In the central complement argument, X^7+a X+b with four distinct
-- field roots has precisely the zero-plus-one-character-class shape.
def centralRoots (a b : F) : Nat :=
  (elems.filter (fun z => decide (z^7+a*z+b=0))).length

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem central_seven : ∀ a b : F, 4≤centralRoots a b → b=0 ∧ (a=1 ∨ a=12) := by decide

-- Verify the exact root sets are seven distinct field elements.
theorem central_root_counts : centralRoots 1 0=7 ∧ centralRoots 12 0=7 := by decide

-- Nonzero coefficient in a cubic quotient induces the two neighbouring
-- factors used in the exceptional-case reduction. The equations are the
-- literal pointwise identities from the formal-series coefficient comparison.
theorem ratio_cubic (s z r t e1 e2 delta : F) :
  let e3 := -(t*s*e2+t*t*s*s*e1+(t*t*t+delta)*s*s*s)
  let Q := z*z-(e1+t*s)*z+e2+t*s*(e1+t*s)
  let ep1 := e1+r*s
  let ep2 := e2+r*s*(e1+t*s)
  let ep3 := e3+r*s*(e2+t*s*(e1+t*s))
  z*z*z-e1*z*z+e2*z-e3=(z+t*s)*Q+delta*s*s*s ∧
  z*z*z-ep1*z*z+ep2*z-ep3=(z+(t-r)*s)*Q+delta*s*s*s := by
  dsimp; constructor <;> grind

-- The analogous common affine factor in the double-wing case.
theorem ratio_quadratic (s z r t e1 : F) :
  let e2 := -(t*s*e1+t*t*s*s)
  let ep1 := e1+r*s
  let ep2 := e2+r*s*(e1+t*s)
  z*z-e1*z+e2=(z+t*s)*(z-(e1+t*s)) ∧
  z*z-ep1*z+ep2=(z+(t-r)*s)*(z-(e1+t*s)) := by
  dsimp; constructor <;> grind

#print axioms cubic_range_gap
#print axioms cubic_three_forces_sum_zero
#print axioms square_everywhere_constant
#print axioms central_seven
#print axioms central_root_counts
#print axioms ratio_cubic
#print axioms ratio_quadratic
end Concurrent117Agent60
