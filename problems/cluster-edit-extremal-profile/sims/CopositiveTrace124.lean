import Std

namespace CopositiveTrace124

-- The exact arithmetic of the 7-cycle counterexample.
def entry (a : Rat) (i j : Nat) : Rat :=
  let d := (j + 7 - i) % 7
  if d == 1 || d == 6 then a else if d == 2 || d == 5 then -1 else 1

def rowSum (a : Rat) : Rat := ((List.range 7).map (entry a 0)).foldl (· + ·) 0

def triRow (a : Rat) : Rat :=
  ((List.range 7).flatMap (fun j => (List.range 7).map
    (fun k => entry a 0 j * entry a j k * entry a k 0))).foldl (· + ·) 0

theorem rowSum_formula (a : Rat) : rowSum a = 2*a + 1 := by
  simp [rowSum, List.range, List.range.loop, entry]
  grind

theorem triRow_formula (a : Rat) : triRow a = 19 - 6*a := by
  simp [triRow, List.range, List.range.loop, entry]
  grind

theorem negative_trace (a : Rat) (ha : 19 < 6*a) : triRow a < 0 := by
  rw [triRow_formula]
  grind

-- The negative-entry graph is a 7-cycle, hence triangle-free.
def negEdge (i j : Nat) : Bool :=
  let d := (j+7-i)%7
  d == 2 || d == 5

theorem triangleFree : ((List.range 7).all fun i => (List.range 7).all fun j =>
    (List.range 7).all fun k => !(negEdge i j && negEdge j k && negEdge k i)) = true := by decide

-- Arithmetic at a=19/4. The graphon has equal cell masses 1/7 and entries C/a.
theorem example_values :
  rowSum (19/4) / (7*(19/4)) = 6/19 ∧
  triRow (19/4) / (49*(19/4)^3) = -32/17689 ∧
  (1-6/19-(6/19)^2-32/17689 : Rat) - 10/19 = 997/17689 := by
  rw [rowSum_formula, triRow_formula]
  grind

#print axioms rowSum_formula
#print axioms triRow_formula
#print axioms negative_trace
#print axioms triangleFree
#print axioms example_values
end CopositiveTrace124
