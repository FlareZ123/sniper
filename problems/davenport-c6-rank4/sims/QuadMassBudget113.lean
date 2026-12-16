import Std
namespace QuadMassBudget113

def choose : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem sphere_budget : (List.range 5 |>.map (choose 15) |>.sum) = 1941 ∧ 16*1941 < 2^15 := by decide

theorem chunk_denominators : (List.range 5).all (fun n => (List.range (n+1)).all (fun k => choose n k % 5 != 0)) = true := by decide

def table : List (List Nat) := [[0,1,1,1,1],[6,7,7,7,7],[25,25,25,25,25],[65,66,66,66,66],[142,143,143,143,143],[272,273,273,273,273]]
def fiberCount (m r : Nat) : Nat :=
  let n := 2*m+1
  ((List.range (n+1)).flatMap (fun a => (List.range (n-a+1)).flatMap (fun b => (List.range (n-a-b+1)).flatMap (fun c => (List.range (n-a-b-c+1)).filter (fun d => a != n && (b+2*c+3*d+4*(n-a-b-c-d))%5 == r))))).length
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem fiber_table : (List.range 6).map (fun m => (List.range 5).map (fiberCount m)) = table := by decide

def f (m r : Nat) : Nat := (table[m]!).getD r 0

def rawCount : Nat := ((List.range 6).flatMap (fun a => (List.range (6-a)).flatMap (fun b => (List.range (6-a-b)).map (fun c =>
  let d := 5-a-b-c
  ((List.range 5).flatMap (fun i => (List.range 5).flatMap (fun j => (List.range 5).map (fun k => f a i * f b j * f c k * f d ((15-i-j-k)%5))))).sum)))).sum
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem raw_census : rawCount = 15262768 := by decide
#print axioms sphere_budget
#print axioms chunk_denominators
#print axioms fiber_table
#print axioms raw_census
end QuadMassBudget113
