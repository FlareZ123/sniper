import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def cells : List Nat := 0 :: (List.range 14).map (fun i => i + 17)
def r (i : Nat) : Nat := (cells.filter fun x => cells.contains ((x + 48 - i % 48) % 48)).length
def R (i : Nat) : Nat := if i % 2 == 0 then 2 * r (i / 2) else r (i / 2) + r (i / 2 + 1)
def S (i : Nat) : Nat := r i
def term (i : Nat) : Nat := 2 * R i * S i + R i * S (i+1) + R (i+1) * S i + 2 * R (i+1) * S (i+1)
def numerator : Nat := (List.range 96).foldl (fun acc i => acc + term i) 0

theorem exact_overlap_integral : numerator = 24 * 1421 := by decide
theorem strict_counterexample : 12 * 1421 > 5 * 15^3 := by decide
theorem density_strict : 3 * 15 < 48 := by decide
#print axioms exact_overlap_integral
#print axioms strict_counterexample
#print axioms density_strict
