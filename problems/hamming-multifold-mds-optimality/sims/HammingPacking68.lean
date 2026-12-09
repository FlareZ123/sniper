import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def witness : List Nat := [2, 3, 8, 10, 20, 23, 29, 31, 32, 34, 40, 41, 53, 55, 61, 62, 65, 67, 69, 70, 79, 80, 84, 86, 90, 91, 101, 105, 107, 108, 111, 112, 113, 122, 124, 126, 134, 137, 141, 142, 146, 147, 155, 158, 163, 164, 167, 172, 177, 180, 184, 185, 196, 200, 204, 207, 208, 209, 217, 221, 226, 229, 230, 238, 243, 247, 250, 251]

def dist (a b : Nat) : Nat :=
  (if a % 4 = b % 4 then 0 else 1) +
  (if a / 4 % 4 = b / 4 % 4 then 0 else 1) +
  (if a / 16 % 4 = b / 16 % 4 then 0 else 1) +
  (if a / 64 % 4 = b / 64 % 4 then 0 else 1)

def ballCount (v : Nat) : Nat :=
  (witness.filter (fun c => dist v c ≤ 1)).length

theorem certificate_size : witness.length = 68 := by decide
theorem certificate_nodup : witness.Nodup := by decide
theorem certificate_range : ∀ c ∈ witness, c < 256 := by decide
theorem certificate_all : ∀ v : Fin 256, ballCount v.val ≤ 4 := by decide

#print axioms certificate_size
#print axioms certificate_nodup
#print axioms certificate_range
#print axioms certificate_all
