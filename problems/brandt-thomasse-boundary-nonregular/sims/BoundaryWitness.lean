import Std

namespace BoundaryWitness

/-- The graph is C6 on 0,...,5, with 6+i joined to i and i+3,
    and extra edges 6--7--8. -/
def adj (u v : Fin 9) : Bool :=
  let a := u.val
  let b := v.val
  if a < 6 && b < 6 then
    (a + 1) % 6 == b || (b + 1) % 6 == a
  else if a < 6 then a % 3 == b - 6
  else if b < 6 then b % 3 == a - 6
  else (a == 7 && (b == 6 || b == 8)) ||
       (b == 7 && (a == 6 || a == 8))

def degree (v : Fin 9) : Nat :=
  (List.finRange 9).countP (adj v)

def cycleCount (v : Fin 9) : Nat :=
  (List.finRange 9).countP (fun u => u.val < 6 && adj v u)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness :
    (∀ v : Fin 9, adj v v = false) ∧
    (∀ u v : Fin 9, adj u v = adj v u) ∧
    (∀ u v w : Fin 9, ¬ (adj u v = true ∧ adj v w = true ∧ adj w u = true)) ∧
    (∀ u v : Fin 9, u ≠ v → adj u v = false →
        ∃ w : Fin 9, adj u w = true ∧ adj v w = true) ∧
    (∀ v : Fin 9, 3 ≤ degree v) ∧
    degree 7 = 4 ∧
    (∀ v : Fin 9, cycleCount v = 2) := by
  decide

#print axioms witness

end BoundaryWitness
