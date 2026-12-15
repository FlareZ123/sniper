import Lean

namespace TwoCutScalar41

def H (a b : Rat) : Rat := (1+a)^2*(2+b)^2*(2+a+b)^2
def PA (a b : Rat) : Rat := (1+b)*(1+a)*(2+b)^2*(2+a+b)
def QA (a b : Rat) : Rat := (1+b)*(3+2*a+b)*(2+b)^2
def PB (a b : Rat) : Rat := a*(1+a)^2*(2+b)*(2+a+b)
def QB (a b : Rat) : Rat := a*(4+a+2*b)*(1+a)^2
def Z (a b : Rat) : Rat := 2*a*(1+b)*(a-b*(2+b))*(1+a)^2

def P (a b : Rat) : Rat :=
  2*a^4 + 4*a^3*b + 12*a^3 + a^2*b^2 + 12*a^2*b + 22*a^2 +
  2*a*b^3 + 12*a*b^2 + 28*a*b + 24*a + b^4 + 8*b^3 +
  24*b^2 + 32*b + 16

set_option maxHeartbeats 1000000 in
theorem universal_numerator (a b : Rat) :
  H a b - 3*PA a b*(a^2+a) + QA a b*(3*a^2+2*a^3)
    - 3*PB a b*(b^2+b) + QB a b*(3*b^2+2*b^3) - 3*Z a b = P a b := by
  unfold H PA QA PB QB Z P
  grind

set_option maxHeartbeats 1000000 in
theorem universal_positive (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 < P a b := by
  unfold P
  have h0 : 0 ≤ 2*a^4 := (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 4) ha))
  have h1 : 0 ≤ 4*a^3*b := (Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 3) ha)) hb)
  have h2 : 0 ≤ 12*a^3 := (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 3) ha))
  have h3 : 0 ≤ a^2*b^2 := (Rat.mul_nonneg (Rat.pow_nonneg (n := 2) ha) (Rat.pow_nonneg (n := 2) hb))
  have h4 : 0 ≤ 12*a^2*b := (Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 2) ha)) hb)
  have h5 : 0 ≤ 22*a^2 := (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 2) ha))
  have h6 : 0 ≤ 2*a*b^3 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide) ha) (Rat.pow_nonneg (n := 3) hb))
  have h7 : 0 ≤ 12*a*b^2 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide) ha) (Rat.pow_nonneg (n := 2) hb))
  have h8 : 0 ≤ 28*a*b := (Rat.mul_nonneg (Rat.mul_nonneg (by decide) ha) hb)
  have h9 : 0 ≤ 24*a := (Rat.mul_nonneg (by decide) ha)
  have h10 : 0 ≤ b^4 := (Rat.pow_nonneg (n := 4) hb)
  have h11 : 0 ≤ 8*b^3 := (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 3) hb))
  have h12 : 0 ≤ 24*b^2 := (Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n := 2) hb))
  have h13 : 0 ≤ 32*b := (Rat.mul_nonneg (by decide) hb)
  have h := (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg h0 h1) h2) h3) h4) h5) h6) h7) h8) h9) h10) h11) h12) h13)
  grind

theorem cleared_transfer_gap (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
  0 < H a b - 3*PA a b*(a^2+a) + QA a b*(3*a^2+2*a^3)
    - 3*PB a b*(b^2+b) + QB a b*(3*b^2+2*b^3) - 3*Z a b := by
  rw [universal_numerator]
  exact universal_positive a b ha hb

#print axioms universal_numerator
#print axioms universal_positive
#print axioms cleared_transfer_gap
end TwoCutScalar41
