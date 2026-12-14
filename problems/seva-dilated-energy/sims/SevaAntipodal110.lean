import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def r (i : Nat) : Nat :=
  let t := min (i % 66) (66 - i % 66)
  (20 - t) + (2 - t) + 2 * min 2 (t - 22)
def R (i : Nat) : Nat := if i % 2 == 0 then 2 * r (i / 2) else r (i / 2) + r (i / 2 + 1)
def term (i : Nat) : Nat := 2 * R i * r i + R i * r (i+1) + R (i+1) * r i + 2 * R (i+1) * r (i+1)
def numerator : Nat := (List.range 132).foldl (fun acc i => acc + term i) 0

theorem exact_antipodal_limit : 363 * numerator = 155 * 24 * 22^3 := by decide
theorem strict_antipodal_limit : 12 * 155 > 5 * 363 := by decide
#print axioms exact_antipodal_limit
#print axioms strict_antipodal_limit
