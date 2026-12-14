import Lean

def before (xs : List Nat) (site : Nat) : Nat :=
  (xs.takeWhile (fun x => x != site)).length

def f12Left : List Nat := [1,0,7,6,5,4,3,2]
def f12Right : List Nat := [2,3,4,5,6,7,0,1]
def f12Rotated : List Nat := [3,4,5,6,7,0,1,2]
def f45Left : List Nat := [4,3,2,1,0,7,6,5]
def f45Right : List Nat := [5,6,7,0,1,2,3,4]
def f45Rotated : List Nat := [6,7,0,1,2,3,4,5]

theorem f12_left_track23_rank : before f12Left 2 = 7 := by decide
theorem f12_right_track23_rank : before f12Right 3 = 1 := by decide
theorem f45_left_track56_rank : before f45Left 5 = 7 := by decide
theorem f45_right_track56_rank : before f45Right 6 = 1 := by decide

theorem f12_r7_rotation_is_cyclic_shift :
    f12Rotated = f12Right.drop 1 ++ f12Right.take 1 := by decide
theorem f45_r7_rotation_is_cyclic_shift :
    f45Rotated = f45Right.drop 1 ++ f45Right.take 1 := by decide

theorem f12_both_tail_ranks_allowed :
    before f12Left 2 ∈ [0,1,7,8] ∧ before f12Right 3 ∈ [0,1,7,8] := by decide
theorem f45_both_tail_ranks_allowed :
    before f45Left 5 ∈ [0,1,7,8] ∧ before f45Right 6 ∈ [0,1,7,8] := by decide

theorem f12_local_row_mismatch :
    1 + 2 * (7 - 1) >= 13 ∧ ¬ (1 >= 13) := by decide
theorem f45_local_row_mismatch :
    1 + 2 * (7 - 1) >= 13 ∧ ¬ (1 >= 13) := by decide

#print axioms f12_left_track23_rank
#print axioms f12_right_track23_rank
#print axioms f45_left_track56_rank
#print axioms f45_right_track56_rank
#print axioms f12_r7_rotation_is_cyclic_shift
#print axioms f45_r7_rotation_is_cyclic_shift
#print axioms f12_both_tail_ranks_allowed
#print axioms f45_both_tail_ranks_allowed
#print axioms f12_local_row_mismatch
#print axioms f45_local_row_mismatch
