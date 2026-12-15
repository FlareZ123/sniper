import Std

set_option warningAsError true

/-- The arithmetic cases in the induction from rank r to r+1.
    Structural hypotheses are supplied by the quotient proof. -/
theorem rankGapStep (r L b : Nat) (hr : 5 ≤ r)
    (hc : (L + r ≤ r*r ∧ b ≤ 2*r+2) ∨
      (L = r*r+r ∧ (b ≤ 3 ∨ b = 2*r+2)) ∨
      (L = r*r ∧ (b ≤ 3 ∨ b = 2*r+1)) ∨
      (L+2 ≤ r*r ∧ b ≤ 2*r+1)) : L+b ≠ r*r+2*r := by
  rcases hc with h | h | h | h
  · omega
  · rcases h.2 with hb | hb <;> omega
  · rcases h.2 with hb | hb <;> omega
  · omega

/-- The rank-five base after the exact enumeration of rank-four loss 15. -/
theorem rankFiveGap (L b : Nat)
    (hc : (L ≤ 12 ∧ b ≤ 10) ∨
      (L = 20 ∧ (b ≤ 3 ∨ b = 10)) ∨
      (L = 16 ∧ (b ≤ 3 ∨ b = 9)) ∨
      (L ≤ 14 ∧ b ≤ 9) ∨ (L = 15 ∧ b ≤ 8)) : L+b ≠ 24 := by
  rcases hc with h | h | h | h | h
  · omega
  · rcases h.2 with hb | hb <;> omega
  · rcases h.2 with hb | hb <;> omega
  · omega
  · omega

/-- Only the retained rank-three losses are relevant to rank-four loss 15/16. -/
theorem rankFourReduction (L b target : Nat) (ht : target = 15 ∨ target = 16)
    (hb : b ≤ 8) (hs : L+b = target)
    (hl : L ≤ 12) (hg : L = 10 → False) (hg' : L = 11 → False)
    (hf : b = 8 → target = 20) : L = 8 ∨ L = 9 ∨ L = 12 := by
  have hb8 : b ≠ 8 := by
    intro he
    have he2 := hf he
    rcases ht with hh | hh <;> omega
  have hg10 : L ≠ 10 := hg
  have hg11 : L ≠ 11 := hg'
  rcases ht with ht | ht <;> omega

/-- Larger sets cannot have as many free coordinates in the two bins. -/
theorem largerBinStrict (q : Nat) (hq : 5 ≤ q) : 3*q+1 < q*q := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, q = t+5 := ⟨q-5, by omega⟩
  simp [Nat.add_mul, Nat.mul_add]
  omega

def positiveDifferences (a : List Nat) : List Nat :=
  ((a.flatMap fun x => a.filterMap fun y => if y < x then some (x-y) else none)).eraseDups

def literalLoss (a : List Nat) : Nat :=
  a.length * (a.length-1) / 2 - (positiveDifferences a).length

/-- Generic radix realization of the rank-four loss-15 construction. -/
theorem rankFourWitness : literalLoss [0,900,990,999,1001,1010,1100,2000,11000,11011] = 15 := by decide

/-- Generic radix realization of the rank-five loss-23 construction. -/
theorem rankFiveWitness : literalLoss [0,9000,9900,9990,9999,10001,10010,10100,11000,20000,110000,110011] = 23 := by decide

#print axioms rankGapStep
#print axioms rankFiveGap
#print axioms rankFourReduction
#print axioms largerBinStrict
#print axioms rankFourWitness
#print axioms rankFiveWitness
