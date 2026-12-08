import GTReview50
open GTReview50
namespace GTTrace50

def independent (a b : Nat) : Bool := a != b && (a+1)%5 != b && (b+1)%5 != a

def canMove (w : List Nat) (i : Nat) : Bool := (w.take i).all (independent (w[i]?.getD 0))
def choices (w : List Nat) : List Nat := (List.range w.length).filter (canMove w)
def removeAt (w : List Nat) (i : Nat) : List Nat := w.take i ++ w.drop (i+1)
def traceWords : Nat → List Nat → List (List Nat)
  | 0,w => if w.isEmpty then [[]] else []
  | n+1,w => (choices w).flatMap fun i => (traceWords n (removeAt w i)).map fun t => w[i]?.getD 0 :: t

def trace (w : List Nat) : List (List Nat) := (List.range 5).map fun a => w.filter fun x => x==a || x==(a+1)%5

def seedCheck (w : List Nat) (k : Nat) : Prop :=
  obstruction 5 w ∧ (traceWords 15 w).length=k ∧ (traceWords 15 w).Nodup ∧
  (traceWords 15 w).all (fun t => trace t == trace w) = true
instance (w : List Nat) (k : Nat) : Decidable (seedCheck w k) := by unfold seedCheck; infer_instance
def seed0 : List Nat := [0,1,2,3,4,0,3,2,1,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed0_ok : seedCheck seed0 8 := by decide +kernel
def seed1 : List Nat := [0,1,2,3,4,0,3,2,1,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed1_ok : seedCheck seed1 8 := by decide +kernel
def seed2 : List Nat := [0,1,2,4,0,3,4,3,2,1,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed2_ok : seedCheck seed2 8 := by decide +kernel
def seed3 : List Nat := [0,1,2,4,0,3,4,3,2,1,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed3_ok : seedCheck seed3 8 := by decide +kernel
def seed4 : List Nat := [0,1,4,0,3,2,1,2,3,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed4_ok : seedCheck seed4 8 := by decide +kernel
def seed5 : List Nat := [0,1,4,0,3,2,1,2,3,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed5_ok : seedCheck seed5 8 := by decide +kernel
def seed6 : List Nat := [0,4,3,2,1,0,2,1,3,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed6_ok : seedCheck seed6 8 := by decide +kernel
def seed7 : List Nat := [0,4,3,2,1,0,2,1,3,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed7_ok : seedCheck seed7 8 := by decide +kernel
def seed8 : List Nat := [0,1,2,4,0,3,2,1,3,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed8_ok : seedCheck seed8 39 := by decide +kernel
def seed9 : List Nat := [0,1,2,4,0,3,2,1,3,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed9_ok : seedCheck seed9 39 := by decide +kernel
def seed10 : List Nat := [0,1,2,4,0,3,3,2,1,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed10_ok : seedCheck seed10 39 := by decide +kernel
def seed11 : List Nat := [0,1,2,4,0,3,3,2,1,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed11_ok : seedCheck seed11 39 := by decide +kernel
def seed12 : List Nat := [0,1,4,0,3,2,2,1,3,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed12_ok : seedCheck seed12 39 := by decide +kernel
def seed13 : List Nat := [0,1,4,0,3,2,2,1,3,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed13_ok : seedCheck seed13 39 := by decide +kernel
def seed14 : List Nat := [0,1,4,0,3,2,3,2,1,4,0,1,2,3,2]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed14_ok : seedCheck seed14 39 := by decide +kernel
def seed15 : List Nat := [0,1,4,0,3,2,3,2,1,4,0,4,3,2,3]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed15_ok : seedCheck seed15 39 := by decide +kernel
def seeds : List (List Nat) := [seed0, seed1, seed2, seed3, seed4, seed5, seed6, seed7, seed8, seed9, seed10, seed11, seed12, seed13, seed14, seed15]
theorem tracesDistinct : (seeds.map trace).Nodup := by decide +kernel
#print axioms seed0_ok
#print axioms seed1_ok
#print axioms seed2_ok
#print axioms seed3_ok
#print axioms seed4_ok
#print axioms seed5_ok
#print axioms seed6_ok
#print axioms seed7_ok
#print axioms seed8_ok
#print axioms seed9_ok
#print axioms seed10_ok
#print axioms seed11_ok
#print axioms seed12_ok
#print axioms seed13_ok
#print axioms seed14_ok
#print axioms seed15_ok
#print axioms tracesDistinct
end GTTrace50
