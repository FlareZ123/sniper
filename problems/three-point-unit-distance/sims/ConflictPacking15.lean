import Std

-- Scalar packing implication after Cauchy and the triple-codegree bound.
theorem packingScalar (m s u : Rat)
    (hs : 0 < s) (hu : 2*u <= s*s)
    (hcs : s*s <= m*s+u) : s <= 2*m := by
  have h : s*s <= 2*m*s := by grind
  have h' : (s-2*m)*s <= 0 := by grind
  apply Rat.not_lt.mp
  intro hn
  have hp : 0 < s-2*m := by grind
  have hpp : 0 < (s-2*m)*s := by exact Rat.mul_pos hp hs
  grind

theorem retentionScalar (l m r : Rat) (hl : 0 < l)
    (hr : 0 <= r) (hm : m <= l) (hc : l*l <= r*(l+2*m)) : l <= 3*r := by
  have hp : r*(l+2*m) <= r*(3*l) := by
    apply Rat.mul_le_mul_of_nonneg_left _ hr
    grind
  have h : (l-3*r)*l <= 0 := by grind
  apply Rat.not_lt.mp
  intro hn
  have hpos : 0 < l-3*r := by grind
  have hpp : 0 < (l-3*r)*l := Rat.mul_pos hpos hl
  grind

theorem exponentBalance (eta : Rat) :
  3*(2*eta/15) = 2*eta/5 ∧
  (1/2+2*eta/15)/2 = 1/4+eta/15 ∧
  12/5+2/5*(1/4-eta) = 5/2-2*eta/5 := by grind

theorem circularGap (eta : Rat) (_h0 : 0 < eta) (h1 : eta < 1/100) :
    39/16+9*eta/4 < 5/2-2*eta/5 := by grind

#print axioms packingScalar
#print axioms retentionScalar
#print axioms exponentBalance
#print axioms circularGap
