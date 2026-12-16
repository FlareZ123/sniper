import RotOpt61

namespace RotationOpt61

-- Exact literal segment discrepancy for a degree-four cyclic order.  Starts
-- range over all four darts and lengths over 0,1,2,3,4, including wraparound.
def sign (b : Bool) : Int := if b then 1 else -1
def seg4 (a b c d : Bool) (start : Fin 4) (len : Fin 5) : Int :=
  (List.range len.val).foldl (fun s j => s + sign ([a,b,c,d][(start.val+j)%4]?.getD false)) 0

theorem degree_four_discrepancy : ∀ a b c d : Bool, bal a b c d = true →
    (∀ i : Fin 4, ∀ n : Fin 5, -2 ≤ seg4 a b c d i n ∧ seg4 a b c d i n ≤ 2) ∧
    ((∀ i : Fin 4, ∀ n : Fin 5, -1 ≤ seg4 a b c d i n ∧ seg4 a b c d i n ≤ 1) ↔
      good a b c d = true) := by decide

#print axioms degree_four_discrepancy

end RotationOpt61
