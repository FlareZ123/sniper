import Std

/-- The nonnegative lower bound on local excess charged to a single pair. -/
def pairCost (p : Nat) : Nat := if p = 6 then 2 else p - 8

theorem pair_cost_table :
    ([2,3,4].flatMap fun x => [2,3,4].map fun y => pairCost (x*y)) =
      [0,2,0,2,1,4,0,4,8] := by decide

theorem pair_net_floor :
    ([2,3,4].flatMap fun x => [2,3,4].map fun y => decide (4 ≤ x*y-pairCost (x*y))).all id = true := by decide

def cases92 : List (Nat × Nat × Nat) := [(20,26,8),(21,25,13),(22,24,16),(23,23,17)]

def badThree (A B E n m : Nat) : Bool :=
  decide (3*n ≤ A ∧ 3*m ≤ B ∧ n+m > 0 ∧ B*n+A*m ≤ E+5*n*m)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem no_three_counts :
    cases92.all (fun (A,B,E) => (List.range 10).all (fun n =>
      (List.range 10).all (fun m => !(badThree A B E n m)))) = true := by decide

theorem parseval_10_13 : 64*10 > 10^2 + 63*2^2 := by decide

def defectSq : List Nat := [16,10,8,6,4]

theorem defect_square_cases :
    (defectSq.filter fun f => (List.range 7).any fun k => decide (f = 10+2*k)) = [16,10] := by decide

theorem two_doubles_conflict : 2*2*2 > (2:Nat) := by decide

#print axioms pair_cost_table
#print axioms pair_net_floor
#print axioms no_three_counts
#print axioms parseval_10_13
#print axioms defect_square_cases
#print axioms two_doubles_conflict
