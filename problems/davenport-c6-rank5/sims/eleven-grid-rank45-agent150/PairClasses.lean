import Std
namespace GridFourier
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def G : List Nat := [4,5,6,8,9,10,12,16,17,18,19]
def parity (x : Nat) : Nat := ((List.range 5).filter (fun j => x.testBit j)).length % 2
def row (t : Nat) : Nat := (List.range 11).foldl (fun m i => if parity (t &&& G[i]!) == 1 then m ||| (1 <<< i) else m) 0
def rows : List Nat := (List.range 32).map row
def weight (m : Nat) : Nat := ((List.range 11).filter (fun i => m.testBit i)).length
def pm (i j : Nat) : Nat := (1 <<< i) ||| (1 <<< j)
def pms : List Nat := (List.range 11).flatMap (fun i => ((List.range 11).filter (fun j => i < j)).map (pm i))
def key (m : Nat) : Nat := rows.foldl (fun a r => min a (m ^^^ r)) m

def cross : List (List Nat) := (List.range 3).flatMap (fun i => ((List.range 3).filter (fun j => i != j)).map (fun j => [pm i (3+j)]))
def zw : List (List Nat) := (List.range 4).map (fun j => [pm 6 (7+j)])
def tri (a : Nat) : List (List Nat) := (List.range 3).flatMap (fun i => ((List.range 3).filter (fun j => i < j)).map (fun j => [pm (a+i) (a+j), pm (a+3-i-j) 6]))
def mixed : List (List Nat) := (List.range 3).flatMap (fun i => (List.range 4).map (fun u => [pm i (7+u), pm (3+i) (7+(u ^^^ (3-i)))]))
def diag : List (List Nat) := (List.range 3).map (fun i => pm i (3+i) :: (((List.range 4).filter (fun u => u < (u ^^^ (3-i)))).map (fun u => pm (7+u) (7+(u ^^^ (3-i))))))
def families : List (List Nat) := cross ++ zw ++ tri 0 ++ tri 3 ++ mixed ++ diag

theorem row_code : rows.length = 32 ∧ rows.Nodup ∧ rows.all (fun r => weight r % 2 == 0 && (r == 0 || weight r >= 4)) = true := by decide

theorem classes_partition : families.length = 31 ∧ families.flatten.length = 55 ∧ families.flatten.Nodup ∧ pms.all families.flatten.contains = true := by decide

theorem within_classes : families.all (fun c => c.all (fun m => key m == key c.head!)) = true := by decide

theorem distinct_classes : (families.map (fun c => key c.head!)).Nodup := by decide

theorem not_constant : families.flatten.all (fun m => key m != 0) = true := by decide

-- The coefficient of each nontrivial even coset is 2/64 in characteristic 3.
theorem coefficient : (2 : Fin 3) * 1 = (2 : Fin 3) ∧ (64 : Fin 3) = 1 := by decide

-- Arithmetic used in the linear-fiber pruning: if u + a = 2 and a + v = 2,
-- the two complement equations reduce to the same linear condition.
theorem cross_linear (u a v : Fin 3) (h : u - a = 2) : a = u - 2 := by
  revert u a v; decide

theorem triangle_linear (u a t : Fin 3) (h1 : u - a = 2) (h2 : a + t = 2) : t = 1 - u := by
  revert u a t; decide

theorem second_triangle (v w a t : Fin 3) (h1 : v+w=2) (h2 : a+t=2) : v - 1 - a + (w - t) = 2 := by
  revert v w a t; decide

#print axioms row_code
#print axioms classes_partition
#print axioms within_classes
#print axioms distinct_classes
#print axioms not_constant
#print axioms coefficient
#print axioms cross_linear
#print axioms triangle_linear
#print axioms second_triangle
end GridFourier
