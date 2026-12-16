import Std
namespace FFKResidual76
def tc : List Nat -> Nat -> Nat
  | [], 0 => 1
  | [], _ + 1 => 0
  | _ :: _, 0 => 1
  | a :: as, k + 1 => tc as (k + 1) + a * tc as k
theorem canonical_values :
    tc [2,2,1,1,1] 3 = 25 ∧ tc [1,1,1,0] 2 = 3 ∧
    tc [1,1,0] 1 = 2 ∧
    tc [2,2,1,1,1] 4 = 16 ∧ tc [1,1,1,0] 3 = 1 ∧
    tc [1,1,0] 2 = 1 := by decide
theorem canonical_gaps : 7 - 7 / 5 > 3 ∧ 3 - 3 / 4 > 2 ∧ 2 ≥ 1 := by decide
theorem ffk_arithmetic :
    tc [2,2,1,1,1] 3 + tc [1,1,1,0] 2 + tc [1,1,0] 1 = 30 ∧
    tc [2,2,1,1,1] 4 + tc [1,1,1,0] 3 + tc [1,1,0] 2 = 18 := by decide
theorem residual_contradiction (a b t A B C D : Nat)
    (htri : a+b+t = 30) (hfour : A+B+C+D = 55)
    (ha : A ≤ a) (hb : B ≤ b) (hc : C ≤ t+1) (hd : D ≤ 18) : False := by omega
#print axioms canonical_values
#print axioms canonical_gaps
#print axioms ffk_arithmetic
#print axioms residual_contradiction
end FFKResidual76
