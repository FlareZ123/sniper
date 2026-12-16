import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def witness : List Nat := [0, 3, 4, 14, 17, 21, 27, 28, 30, 37, 39, 47, 48, 49, 57, 59, 62, 67, 70, 73, 78, 83, 86, 87, 91, 96, 104, 105, 108, 111, 112, 116, 121, 126, 132, 134, 136, 141, 146, 150, 152, 156, 161, 162, 170, 173, 183, 187, 189, 191, 195, 200, 201, 205, 207, 209, 210, 213, 216, 220, 229, 231, 234, 242, 244, 247, 250]

def dist (a b : Nat) : Nat :=
  (if a % 4 = b % 4 then 0 else 1) +
  (if a / 4 % 4 = b / 4 % 4 then 0 else 1) +
  (if a / 16 % 4 = b / 16 % 4 then 0 else 1) +
  (if a / 64 % 4 = b / 64 % 4 then 0 else 1)

def ballCount (v : Nat) : Nat :=
  (witness.filter (fun c => dist v c ≤ 1)).length

theorem certificate_size : witness.length = 67 := by decide
theorem certificate_nodup : witness.Nodup := by decide
theorem certificate_range : ∀ c ∈ witness, c < 256 := by decide
theorem certificate_all : ∀ v : Fin 256, ballCount v.val ≤ 4 := by decide

#print axioms certificate_size
#print axioms certificate_nodup
#print axioms certificate_range
#print axioms certificate_all
