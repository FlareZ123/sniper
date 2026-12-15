import Std

namespace SharpThreshold86

/-- Integer-exponent Bernoulli bound, on exact rationals. -/
theorem bernoulli (t : Rat) (ht : 0 ≤ t) (a : Nat) :
    1 + (a : Rat) * t ≤ (1+t)^a := by
  induction a with
  | zero => grind
  | succ a ih =>
    have hp : 0 ≤ 1+t := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right ih hp
    have hn : 0 ≤ (a : Rat) := Rat.natCast_nonneg
    have hnt := Rat.mul_nonneg hn ht
    have hntt := Rat.mul_nonneg hnt ht
    rw [Rat.pow_succ]
    grind

/-- Exact rational algebra for the left-tail domination in the
    rescaled extreme-value expectation proof. -/
theorem leftTail (a : Nat) (x m s r b : Rat)
    (hm : 0 ≤ m) (hmx : m ≤ x) (hs : 0 < s)
    (hsdef : s = 1-x*x) (hb : b*s = 1-m*m)
    (hr : b^a ≤ r) :
    2*(a : Rat)*x*(x-m) ≤ 2*(r-1)*s := by
  have hdiff : 0 ≤ x-m := by grind
  have hx : 0 ≤ x := by grind
  have hprod := Rat.mul_nonneg hm hdiff
  have hprod' := Rat.mul_nonneg hx hdiff
  have hsq : m*m ≤ x*x := by grind
  have hsle : 1*s ≤ b*s := by grind
  have hble : 1 ≤ b := by
    by_cases h : 1 ≤ b
    · exact h
    · have hlt : b < 1 := by grind
      have h := Rat.mul_lt_mul_of_pos_right hlt hs
      grind
  have ht : 0 ≤ b-1 := by grind
  have hbern := bernoulli (b-1) ht a
  have heq : 1+(b-1) = b := by grind
  rw [heq] at hbern
  have ha : 0 ≤ (a : Rat) := Rat.natCast_nonneg
  have hgeom : x*(x-m) ≤ (b-1)*s := by grind
  have hm1 := Rat.mul_le_mul_of_nonneg_right hgeom ha
  have hpow : (a : Rat)*(b-1) ≤ r-1 := by grind
  have hm2 := Rat.mul_le_mul_of_nonneg_right hpow (show 0 ≤ s by grind)
  grind

/-- If u = sqrt(1+z), u ≥ 1, the cap factor satisfies
    1 - 1/u ≤ z/2 after multiplication by 2u. -/
theorem capRootFactor (u z : Rat) (hu : 1 ≤ u)
    (hz : u*u = 1+z) : 2*(u-1) ≤ u*z := by
  have hn : 0 ≤ u-1 := by grind
  have h2 : 0 ≤ u+2 := by grind
  have hsq := Rat.mul_nonneg hn hn
  have hprod := Rat.mul_nonneg hsq h2
  have hid : u*z-2*(u-1) = (u-1)*(u-1)*(u+2) := by grind
  grind

/-- The exact identity behind the local exponential cap ratio.
    Here delta = u/lambda and lambda = 2*a*x/s. -/
theorem shiftedCap (a x s u delta : Rat)
    (hs : s = 1-x*x) (hd : 2*a*x*delta = u*s) :
    a*(1-(x+delta)*(x+delta)) = (a-u)*s-a*delta*delta := by
  grind

#print axioms capRootFactor
#print axioms shiftedCap
#print axioms bernoulli
#print axioms leftTail
end SharpThreshold86
