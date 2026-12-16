import Std
namespace Primary16Cap70

/-- Coefficient L1 operator bound for the 16-element primary join:
    46 types and 16 decompositions, followed by exterior summation,
    subtraction and clamp. -/
theorem joinBound : 2 * 2945 * 736 < 2 ^ 23 := by decide

theorem fiveLeafBound : 5 * 50 + 4 * 23 = 342 := by decide

theorem radixHeadroom : 342 + 1 < 352 := by decide

theorem signedAccumulatorBound : (16 : Nat)^10 * 2^20 < 2^63 := by decide

/-- Partitions of 4 give the five abelian 2-primary types of order 16.
    t(2^k)=2^(sum_i min(k,e_i)). -/
def exponents (i : Fin 5) : List Nat :=
  match i.val with
  | 0 => [4]
  | 1 => [3,1]
  | 2 => [2,2]
  | 3 => [2,1,1]
  | _ => [1,1,1,1]

def torsion (i : Fin 5) (k : Nat) : Nat :=
  2 ^ ((exponents i).map (fun e => min k e)).sum

theorem order16TypesDistinguished : ∀ i j : Fin 5,
    i ≠ j → torsion i 1 ≠ torsion j 1 ∨ torsion i 2 ≠ torsion j 2 := by decide

#print axioms joinBound
#print axioms fiveLeafBound
#print axioms radixHeadroom
#print axioms signedAccumulatorBound
#print axioms order16TypesDistinguished
end Primary16Cap70
