import Std

set_option linter.unusedSimpArgs false

namespace Agent58

-- Multiplicity thresholds used when merging disjoint affine cosets.
theorem mergeReject (a b : Nat) (ha : a ≤ 3) (hb : b ≤ 3) :
    a + b > 3 ↔ (a ≥ 3 ∧ b ≥ 1) ∨ (a ≥ 2 ∧ b ≥ 2) ∨ (a ≥ 1 ∧ b ≥ 3) := by omega

theorem mergeOne (a b : Nat) :
    a + b ≥ 1 ↔ a ≥ 1 ∨ b ≥ 1 := by omega

theorem mergeTwo (a b : Nat) :
    a + b ≥ 2 ↔ a ≥ 2 ∨ b ≥ 2 ∨ (a ≥ 1 ∧ b ≥ 1) := by omega

theorem mergeThree (a b : Nat) :
    a + b ≥ 3 ↔ a ≥ 3 ∨ b ≥ 3 ∨ (a ≥ 2 ∧ b ≥ 1) ∨ (a ≥ 1 ∧ b ≥ 2) := by omega

theorem newDouble (a b : Nat) :
    (a + b ≥ 2 ∧ a < 2 ∧ b < 2) ↔ (a ≥ 1 ∧ b ≥ 1 ∧ a < 2 ∧ b < 2) := by omega

-- The exact XOR-permutation of a bitset of sixteen coordinate values.
theorem fourBitCases (c : BitVec 4) :
    c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 ∨ c = 5 ∨ c = 6 ∨ c = 7 ∨ c = 8 ∨ c = 9 ∨ c = 10 ∨ c = 11 ∨ c = 12 ∨ c = 13 ∨ c = 14 ∨ c = 15 := by
  have h : c.toNat = 0 ∨ c.toNat = 1 ∨ c.toNat = 2 ∨ c.toNat = 3 ∨ c.toNat = 4 ∨ c.toNat = 5 ∨ c.toNat = 6 ∨ c.toNat = 7 ∨ c.toNat = 8 ∨ c.toNat = 9 ∨ c.toNat = 10 ∨ c.toNat = 11 ∨ c.toNat = 12 ∨ c.toNat = 13 ∨ c.toNat = 14 ∨ c.toNat = 15 := by
    have hb := c.isLt
    omega
  simp only [BitVec.toNat_eq]
  exact h

def swap0 (m : BitVec 16) : BitVec 16 := ((m &&& 21845) <<< 1) ||| ((m &&& 43690) >>> 1)
theorem swap0Correct (m : BitVec 16) (c : BitVec 4) :
    (swap0 m).getLsbD c.toNat = m.getLsbD (c ^^^ 1).toNat := by
  rcases fourBitCases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals simp [swap0, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_ofNat]

def swap1 (m : BitVec 16) : BitVec 16 := ((m &&& 13107) <<< 2) ||| ((m &&& 52428) >>> 2)
theorem swap1Correct (m : BitVec 16) (c : BitVec 4) :
    (swap1 m).getLsbD c.toNat = m.getLsbD (c ^^^ 2).toNat := by
  rcases fourBitCases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals simp [swap1, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_ofNat]

def swap2 (m : BitVec 16) : BitVec 16 := ((m &&& 3855) <<< 4) ||| ((m &&& 61680) >>> 4)
theorem swap2Correct (m : BitVec 16) (c : BitVec 4) :
    (swap2 m).getLsbD c.toNat = m.getLsbD (c ^^^ 4).toNat := by
  rcases fourBitCases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals simp [swap2, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_ofNat]

def swap3 (m : BitVec 16) : BitVec 16 := ((m &&& 255) <<< 8) ||| ((m &&& 65280) >>> 8)
theorem swap3Correct (m : BitVec 16) (c : BitVec 4) :
    (swap3 m).getLsbD c.toNat = m.getLsbD (c ^^^ 8).toNat := by
  rcases fourBitCases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals simp [swap3, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_ofNat]

-- The operational version is proved by splitting the four control bits and
-- composing the exact single-bit permutations.
def shiftSteps (m : BitVec 16) (s : BitVec 4) : BitVec 16 :=
  let m := if s.getLsbD 0 then swap0 m else m
  let m := if s.getLsbD 1 then swap1 m else m
  let m := if s.getLsbD 2 then swap2 m else m
  if s.getLsbD 3 then swap3 m else m

theorem shiftStepsCorrect (m : BitVec 16) (s c : BitVec 4) :
    (shiftSteps m s).getLsbD c.toNat = m.getLsbD (c ^^^ s).toNat := by
  rcases fourBitCases s with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals rcases fourBitCases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals simp [shiftSteps, swap0, swap1, swap2, swap3]

-- The 5+3 intersection/graph partition of all binary four-spaces in eight dimensions.
theorem partitionCount : 31 * 16^3 + 155 * 7 * 8^2 + 155 * 7 * 4 + 31 = (200787 : Nat) := by decide

theorem markCount : 127 * 63 * 31 / (7 * 3 * 1) = (11811 : Nat) := by decide

end Agent58
#print axioms Agent58.mergeReject
#print axioms Agent58.mergeOne
#print axioms Agent58.mergeTwo
#print axioms Agent58.mergeThree
#print axioms Agent58.newDouble
#print axioms Agent58.shiftStepsCorrect
#print axioms Agent58.partitionCount
#print axioms Agent58.markCount
