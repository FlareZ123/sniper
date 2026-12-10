import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

def latticeCount (s : Nat) : Nat :=
  let r := List.range (s+1)
  let sums := r.flatMap (fun a => r.flatMap (fun b => r.flatMap (fun c => r.map (fun d => a+b+c+d))))
  (sums.filter (fun n => n <= 3*s)).length

theorem count_one : latticeCount 1 = 15 := by decide
theorem count_two : latticeCount 2 = 76 := by decide
theorem count_three : latticeCount 3 = 241 := by decide
theorem consecutive_violation : latticeCount 1 * 3^4 < latticeCount 2 * 2^4 := by decide
theorem multiple_violation : latticeCount 1 * 4^4 < latticeCount 3 * 2^4 := by decide
#print axioms count_one
#print axioms count_two
#print axioms count_three
#print axioms consecutive_violation
#print axioms multiple_violation
