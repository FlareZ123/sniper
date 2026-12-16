import Std
namespace LengthEightGadget

def xtime (a : Nat) : Nat :=
  let b := a * 2
  if b < 8 then b else Nat.xor b 11

def mul8 (a b : Nat) : Nat :=
  let a2 := xtime a
  let a4 := xtime a2
  Nat.xor (Nat.xor (if b % 2 = 1 then a else 0)
                   (if (b / 2) % 2 = 1 then a2 else 0))
          (if (b / 4) % 2 = 1 then a4 else 0)

def coord (w : Fin 32) (j : Fin 8) : Nat :=
  let a := w.val / 4
  let b := w.val % 4
  if j.val = 0 then a else Nat.xor (mul8 a j.val / 2) b

def agreement (u v : Fin 32) : Nat :=
  (List.finRange 8).foldl (fun c j => c + if coord u j = coord v j then 1 else 0) 0

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem pair_range : ∀ u v : Fin 32, u ≠ v → 1 ≤ agreement u v ∧ agreement u v ≤ 2 := by
  decide

def projCount (i j : Fin 8) : Nat :=
  (((List.finRange 32).map (fun w => (coord w i, coord w j))).eraseDups).length

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem pair_projection_count : ∀ i j : Fin 8, i < j →
    projCount i j = if i.val = 0 then 32 else 16 := by
  decide

theorem efficiency : 5 * (28 * 32) = 8 * (21 * 16 + 7 * 32) := by decide

#print axioms pair_range
#print axioms pair_projection_count
#print axioms efficiency
end LengthEightGadget
