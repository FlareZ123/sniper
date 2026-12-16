import Std

namespace Bier66

-- The flags a,b,c,d describe membership of {},{1},{2},{1,2}.
def Down (a b c d : Bool) : Prop :=
  (b = true -> a = true) ∧ (c = true -> a = true) ∧
  (d = true -> b = true) ∧ (d = true -> c = true)

def weights (a b c d : Bool) : Int × Int × Int :=
  if !a then (2,2,-1)
  else if d then (2,2,5)
  else if b && c then (2,2,3)
  else if b then (2,4,3)
  else if c then (4,2,3)
  else (2,2,1)

def Good (a b c d : Bool) : Prop :=
  let (u,v,q) := weights a b c d
  0 < u ∧ 0 < v ∧ q ≠ 0 ∧ q ≠ u ∧ q ≠ v ∧ q ≠ u+v ∧
  (a = true ↔ 0 < q) ∧ (b = true ↔ u < q) ∧
  (c = true ↔ v < q) ∧ (d = true ↔ u+v < q)

-- All six monotone two-variable predicates are strictly positive weighted.
-- Finite kernel reduction, no native_decide or external solver.
theorem twoVariableThreshold (a b c d : Bool) : Down a b c d -> Good a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> unfold Down Good weights <;> decide

-- The height recipe has the desired pair sum and signed contribution.
theorem doubleHeight (w q : Int) : (w-q)+q = w ∧ (w-q) - 0 = w-q ∧ -q = 0-q := by omega
theorem localHeight (s : Bool) (w q : Int) :
  (if s then w-q else -q) = (if s then w else 0)-q := by
  cases s <;> simp

#print axioms twoVariableThreshold
#print axioms doubleHeight
#print axioms localHeight
end Bier66
