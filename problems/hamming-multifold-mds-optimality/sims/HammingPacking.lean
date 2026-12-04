import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def witness : List Nat := [2, 4, 13, 14, 16, 21, 25, 26, 35, 36, 39, 41, 50, 51, 58, 61, 65, 71, 72, 73, 79, 80, 90, 94, 97, 98, 102, 105, 112, 118, 119, 124, 127, 129, 130, 131, 136, 149, 155, 156, 158, 159, 163, 164, 166, 168, 181, 182, 187, 188, 198, 199, 200, 206, 208, 213, 215, 219, 232, 237, 238, 239, 241, 250, 251, 253]

def dist (a b : Nat) : Nat :=
  (if a % 4 = b % 4 then 0 else 1) +
  (if a / 4 % 4 = b / 4 % 4 then 0 else 1) +
  (if a / 16 % 4 = b / 16 % 4 then 0 else 1) +
  (if a / 64 % 4 = b / 64 % 4 then 0 else 1)

def ballCount (v : Nat) : Nat :=
  (witness.filter (fun c => dist v c ≤ 1)).length

theorem certificate_size : witness.length = 66 := by decide
theorem certificate_nodup : witness.Nodup := by decide
theorem certificate_range : ∀ c ∈ witness, c < 256 := by decide
theorem certificate_all : ∀ v : Fin 256, ballCount v.val ≤ 4 := by decide

#print axioms certificate_size
#print axioms certificate_nodup
#print axioms certificate_range
#print axioms certificate_all
