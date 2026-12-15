import Std

/-
The rigid pendant relay has two core incidence bits b0,b1, a leaf bit t,
and complementary negative-loop indicators n and 1-n.  The residues are
taken modulo four after the odd half-degree normalization.
-/
def bitVal (b : Bool) : Nat := if b then 1 else 0

def relayResidue (b0 b1 t n : Bool) : Nat :=
  (1 + bitVal b0 + bitVal b1 + bitVal t + 2 * bitVal n) % 4

def leafResidue (t n : Bool) : Nat :=
  (bitVal t + 2 * (1 - bitVal n)) % 4

/-- The relay and leaf are properly separated exactly when the two core
incidence bits agree.  This is the local rigidity equation used to reduce
18 physical loop/edge cases to the ten distinct response masks. -/
theorem rigid_relay_iff (b0 b1 t n : Bool) :
    relayResidue b0 b1 t n != leafResidue t n ↔ b0 = b1 := by
  cases b0 <;> cases b1 <;> cases t <;> cases n <;> decide

/-- For a fixed common core bit and loop placement, the two leaf-bit
choices give consecutive relay residues. -/
theorem relay_choices_consecutive (z n : Bool) :
    relayResidue z z true n = (relayResidue z z false n + 1) % 4 := by
  cases z <;> cases n <;> decide

/-- Those two choices are distinct, so the relay exposes exactly two
consecutive possible residues at its finalized vertex. -/
theorem relay_choices_distinct (z n : Bool) :
    relayResidue z z false n != relayResidue z z true n := by
  cases z <;> cases n <;> decide

#print axioms rigid_relay_iff
#print axioms relay_choices_consecutive
#print axioms relay_choices_distinct
