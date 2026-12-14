import Std

namespace Agent5CentralProductOffsets

/-- The factor cost in a product of r cyclotomic blocks. -/
theorem blockOffsetIdentity (r extra : Nat) (hr : 1 ≤ r) :
    r*r + extra = (r-1)*(r-1) + (2*r+extra+1)-2 := by
  cases r with
  | zero => omega
  | succ r =>
    simp only [Nat.succ_sub_one]
    change (r+1)*(r+1)+extra = r*r+(2*(r+1)+extra+1)-2
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

/-- The order exponent of the sharp square-plus-two construction is exactly
    the first order after the even envelope.  Parameter m = k-1. -/
theorem squarePlusTwoConstruction (m : Nat) :
    2*(m+1)+2+1 = 2*m+5 ∧
    (m+1)*(m+1)+1 < (m+1)*(m+1)+2 ∧
    (m+1)*(m+1)+2 < (m+2)*(m+2) := by
  constructor
  · omega
  constructor
  · omega
  · simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

/-- Integer Bernoulli lower bound, sufficient to separate the odd envelope
    from the non-extraspecial interval. -/
theorem bernoulliNat (a r : Nat) : 1 + r*a ≤ (1+a)^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.pow_succ]
    have h := Nat.mul_le_mul_right (1+a) ih
    apply Nat.le_trans _ h
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

/-- For p>=3 the coarse linear normalized upper is strictly smaller than
    p^(2r), r>=1. -/
theorem strictGapScale (p r : Nat) (hp : 3 ≤ p) (hr : 1 ≤ r) :
    1+r*(p+1) < p^(2*r) := by
  have hpp : p+1 < p*p-1 := by
    have h3 := Nat.mul_le_mul_right p hp
    omega
  have hmul := Nat.mul_lt_mul_of_pos_left hpp (by omega : 0 < r)
  have hb := bernoulliNat (p*p-1) r
  have he : 1+(p*p-1)=p^2 := by
    have hpp' : 1 ≤ p*p := by
      have h := Nat.mul_le_mul_left p (by omega : 1 ≤ p)
      rw [Nat.mul_one] at h
      omega
    rw [Nat.pow_succ, Nat.pow_one]
    omega
  rw [he, ← Nat.pow_mul] at hb
  omega

/-- The exponent identity for the forbidden top offset. -/
theorem gapExponentIdentity (r : Nat) :
    (r+1)*(r+1)+2+2*r = (r+2)*(r+2)-1 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- Abstract last step: a magnitude bound by the linear factor excludes the
    penultimate odd-order valuation. -/
theorem magnitudeGap (p r c : Nat) (hp : 3 ≤ p) (hr : 1 ≤ r)
    (hc : c ≤ p^((r+1)*(r+1)+2) * (1+r*(p+1))) :
    c < p^((r+2)*(r+2)-1) := by
  have hs := strictGapScale p r hp hr
  have hpos : 0 < p^((r+1)*(r+1)+2) := Nat.pow_pos (by omega)
  have h := Nat.mul_lt_mul_of_pos_left hs hpos
  rw [← Nat.pow_add, gapExponentIdentity] at h
  exact Nat.lt_of_le_of_lt hc h

/-- The exponent shift in the normalized odd recurrence. -/
theorem oddRecurrenceExponents (r : Nat) :
    r*r+2+(2*r+1) = (r+1)*(r+1)+2 ∧
    r*r+1+(2*r+3) = (r+1)*(r+1)+3 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- The exponent shift in the normalized even recurrence. -/
theorem evenRecurrenceExponents (r : Nat) :
    r*r+(2*r+2) = (r+1)*(r+1)+1 ∧
    r*r+1+(2*r) = (r+1)*(r+1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

#print axioms blockOffsetIdentity
#print axioms squarePlusTwoConstruction
#print axioms bernoulliNat
#print axioms strictGapScale
#print axioms gapExponentIdentity
#print axioms magnitudeGap
#print axioms oddRecurrenceExponents
#print axioms evenRecurrenceExponents
end Agent5CentralProductOffsets
