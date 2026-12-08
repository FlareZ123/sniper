import Std

namespace UniformFourQuota29

/- A quota witness can be spread from a label with at least two
   heavy classes to an unused positive label. This applies to every
   uniform block size, not only triple blocks. -/
theorem spread (b q A C : Int) (hb : b ≥ 2) (hq : q ≥ 2)
    (hA : A ≥ b*q) (hC : C ≥ 1) :
    A-(b-1) ≥ b*(q-1) ∧ C+(b-1) ≥ b ∧ A-(b-1) ≥ b := by
  have h := Int.mul_nonneg (show 0 ≤ b by omega) (show 0 ≤ q-2 by omega)
  rw [Int.mul_sub] at h
  have he : b*2 = 2*b := Int.mul_comm _ _
  rw [he] at h
  rw [Int.mul_sub, Int.mul_one]
  omega

/- The exact repeated-baseline gains used by the no-singleton
   high-quota graph when there are one or three odd counts. -/
theorem evenGain (z : Nat) (hz : z ≤ 3) :
    (2+2*z)/3 ≤ z ∧ ((2+2*z)/3=z ↔ z≤2) := by omega

theorem oddGain (z : Nat) (hz : z ≤ 3) :
    (3+2*z)/3-1 ≤ z ∧ ((3+2*z)/3-1=z ↔ z=0) := by omega

theorem oddTwo (z : Nat) (hz : z ≤ 2) :
    ((3+2*z)/3≥2 ↔ z=2) := by omega

theorem evenTwo (z : Nat) (hz : z ≤ 2) :
    ((2+2*z)/3≥1 ↔ z≥1) := by omega

/- Reserve one heavy and one unit on distinct labels. The remainder
   tests are on the residual counts before reserving the merge. -/
theorem reserveQuota (A C : Nat) (hA : A≥3) (hC : C≥1) :
    (A-3)/3=A/3-1 ∧ (C-1)/3=C/3-(if C%3=0 then 1 else 0) := by
  by_cases h : C%3=0 <;> simp [h] <;> omega

theorem gainTwo (C : Nat) (hC : C%3>0) : (C+2)/3=C/3+1 := by omega

theorem loseTwo (A : Nat) (hA : A≥3) :
    (A-2)/3=A/3-(if A%3=2 then 0 else 1) := by
  by_cases h : A%3=2 <;> simp [h] <;> omega

theorem reserveFour (D : Nat) (hD : D/3≥1) (hr : D%3>0) :
    D≥4 ∧ (D-4)/3=D/3-1 := by omega

theorem reserveTwo (D : Nat) (hr : D%3≥2) :
    D≥2 ∧ (D-2)/3=D/3 := by omega

#print axioms spread
#print axioms evenGain
#print axioms oddGain
#print axioms oddTwo
#print axioms evenTwo
#print axioms reserveQuota
#print axioms gainTwo
#print axioms loseTwo
#print axioms reserveFour
#print axioms reserveTwo
end UniformFourQuota29
