import Std

namespace Rank4Witness

def bit5 (m i : Nat) : Nat := (m / (2 ^ i)) % 2

def weight5 (m : Nat) : Nat :=
  ((List.range 5).map (fun i => bit5 m i)).sum

def pWeight (m : Nat) : Nat := bit5 m 0 + bit5 m 1

def xWeight (m : Nat) : Nat := bit5 m 2 + bit5 m 3 + bit5 m 4

def allowedMask (m : Nat) : Bool :=
  decide (pWeight m ≤ 1) &&
  ((decide (weight5 m ≤ 2) && decide (xWeight m ≤ 1)) ||
   (decide (weight5 m ≥ 3) && decide (pWeight m = 1) && decide (xWeight m ≥ 2)))

def allowedMasks : List Nat := (List.range 32).filter allowedMask

theorem allowedMasks_count : allowedMasks.length = 19 := by decide

theorem allowedMask_weight_le_four (m : Fin 32)
    (h : allowedMask m.val = true) : weight5 m.val ≤ 4 := by
  fin_cases m <;> decide

theorem rank4_double_vertex_bound (d : Nat) (h : d ≤ 2 * 4 - 4) : d ≤ 4 := by omega

theorem rank4_vertices_bound_when_at_least_two_doubles
    (n d : Nat) (hd : 2 ≤ d) (h : n + 2 * d + 5 ≤ 20) : n ≤ 11 := by omega

end Rank4Witness
