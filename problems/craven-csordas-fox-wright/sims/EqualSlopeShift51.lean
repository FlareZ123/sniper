import Std

/-! Exact rational identities and universal scalar inequalities for the equal
    numerator slope positive-shift theorem. The analytic gamma, Bessel and
    contour arguments, logarithmic concavity and real AM-GM are in prose. -/
namespace EqualSlopeShift51

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.nonneg_total x with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have h := Rat.mul_nonneg hx hx
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at h
    exact h

/-- The m=1 base kernel numerator. -/
theorem baseFactor (q : Rat) :
    1-q-q^2+q^3 = (1-q)*(1-q^2) := by grind

/-- Exact numerator after combining the three unshifted geometric sums. -/
theorem gapFactor (r : Rat) :
    r^3*(1-r^6)*(1-r^4)+r^6*(1-r^3)*(1-r^4)
      -2*r^4*(1-r^3)*(1-r^6) =
    r^3*(1-r)^4*(1+r)*(1+r+r^2) := by grind

/-- Algebra for E(4)/R, before cancelling the strictly positive factors. -/
theorem ratioIdentity (q : Rat) :
    (1-q^3)*(1+q^4)*(1+q^8)*(1-q^4+q^8)*(1+q^4+q^8)*
      (1+q)^2*(1+q^2)^2 =
    (1-q^4)*(1+q^3+q^6+q^9)*(1+q^8)*(1+q^12)*(1+q+q^2)^2 := by grind

/-- Rational bound for the quadratic-looking ratio factor. -/
theorem ratioMargin (q : Rat) (h0 : 0 ≤ q) (h1 : q ≤ 1) :
    3*(1+q)*(1+q^2) ≤ 4*(1+q+q^2) := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 h0
  grind

/-- AM-GM constant (1+q^8)/q^3 >= (8/5)^(5/8)(8/3)^(3/8)>9/5. -/
theorem amgmMargin : (8 : Nat)^8 * 5^3 > 9^8 * 3^3 := by decide

theorem ratioStrict : (9 : Nat)*9 > 16*5 := by decide

/-- Positive rational lower envelope for the uniform weighted log mass. -/
theorem massPolynomial (t : Rat) (ht : 0 ≤ t) :
    0 < 240*t^3+406*t^2-367*t+105 := by
  have h := sq_nonneg (812*t-367)
  have h2 := Rat.mul_nonneg ht ht
  have h3 := Rat.mul_nonneg ht h2
  grind

/-- Clearing the denominator 120(1+2t) in the exact lower envelope. -/
theorem massExpansion (t : Rat) :
    120*((1+2*t)*((16/15)*t+(1-t)*(7/8-t))-4*t*(1-t)) =
    240*t^3+406*t^2-367*t+105 := by grind

/-- Elementary comparison after using exp(-x) <= 1/(1+x).
    (1-x)/(1+x) <= 1/sqrt(1+4x) for 0<=x<=1. -/
theorem amplitudeMargin (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    (1-x)^2*(1+4*x) ≤ (1+x)^2 := by
  have h2 := Rat.mul_nonneg h0 h0
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 h2
  grind

#print axioms baseFactor
#print axioms gapFactor
#print axioms ratioIdentity
#print axioms ratioMargin
#print axioms amgmMargin
#print axioms ratioStrict
#print axioms massPolynomial
#print axioms massExpansion
#print axioms amplitudeMargin
end EqualSlopeShift51
