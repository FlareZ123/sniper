import Lean

/-- The six local masks used in each four-coordinate block. -/
def localMasks28 : List Nat := [3, 7, 11, 12, 13, 14]

/-- XOR sums of unordered pairs of distinct local masks. -/
def localPairSums28 : List Nat :=
  localMasks28.flatMap fun a =>
    localMasks28.filterMap fun b =>
      if a < b then some (Nat.xor a b) else none

/-- Every nonzero four-bit vector occurs exactly once as a pair sum. -/
theorem local_mask_pair_sums28_exact :
    localPairSums28 = [4, 8, 15, 14, 13, 12, 11, 10, 9, 7, 6, 5, 1, 2, 3] := by
  decide

theorem local_mask_pair_sums28_nodup : localPairSums28.Nodup := by
  decide

theorem local_mask_pair_sums28_complete :
    localPairSums28.Nodup ∧ localPairSums28.length = 15 := by
  decide
