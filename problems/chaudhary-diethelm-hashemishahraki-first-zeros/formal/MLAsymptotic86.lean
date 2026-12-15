import Std

namespace MLAsymptotic86

/-- The order-M Taylor polynomial of (1-u)^(-2). -/
def geomDerivative (u : Rat) : Nat → Rat
  | 0 => 0
  | m+1 => geomDerivative u m + ((m+1 : Nat) : Rat)*u^m

/-- Exact, all-order remainder identity, with no division by 1-u. -/
theorem geomDerivative_identity (u : Rat) (m : Nat) :
    (1-u)^2 * geomDerivative u m =
      1 - ((m+1 : Nat) : Rat)*u^m + (m : Rat)*u^(m+1) := by
  induction m with
  | zero => simp [geomDerivative]; decide +kernel
  | succ m ih =>
    rw [geomDerivative, Rat.pow_succ u (m+1), Rat.pow_succ u m]
    rw [Rat.mul_add, ih, Rat.pow_succ]
    grind

/-- Numerator of the remainder: nonnegative, bounded by (M+1)u^M. -/
theorem geomDerivative_remainder (u : Rat) (m : Nat)
    (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    0 ≤ 1 - (1-u)^2 * geomDerivative u m ∧
      1 - (1-u)^2 * geomDerivative u m ≤ ((m+1 : Nat) : Rat)*u^m := by
  rw [geomDerivative_identity, Rat.pow_succ]
  have hm : 0 ≤ (m : Rat) := Rat.natCast_nonneg
  have hp : 0 ≤ u^m := Rat.pow_nonneg hu
  have hm1 : 0 ≤ (m : Rat)*(1-u) := Rat.mul_nonneg hm (by grind)
  have hfac : 0 ≤ 1+(m : Rat)*(1-u) := by grind
  have ha := Rat.mul_nonneg hfac hp
  have hmu := Rat.mul_nonneg hm hu
  have hb := Rat.mul_nonneg hmu hp
  grind

/-- Coefficients of the logarithm of the low-frequency Laplace expansion. -/
theorem logCoefficients (p : Rat) :
    let c₁ := 2*p
    let c₂ := 3*p*(p+1)
    let c₃ := 4*p*(p+1)*(p+2)
    c₂ - c₁*c₁/2 = p*p+3*p ∧
      c₃-c₁*c₂+c₁*c₁*c₁/3 = 2*p*p*p/3+6*p*p+8*p := by
  dsimp
  grind

/-- Exact formal coefficient equations through inverse-log order three.
    l stands for log L, not a formalized transcendental function. -/
def a₁ (p l : Rat) := p*p*l-2*p
def a₂ (p l : Rat) := -p*p*p*l*l/2+(p*p*p+2*p*p)*l-3*p*p-3*p
def a₃ (p l : Rat) := p*p*p*p*l*l*l/3-(3*p*p*p*p/2+2*p*p*p)*l*l+
    (p*p*p*p+8*p*p*p+6*p*p)*l-11*p*p*p/3-13*p*p-8*p

theorem inversionCoefficients (p l : Rat) :
    a₁ p l = p*(p*l)-2*p ∧
    a₂ p l = p*(a₁ p l-(p*l)^2/2)+2*p*(p*l)-(p*p+3*p) ∧
    a₃ p l = p*(a₂ p l-(p*l)*a₁ p l+(p*l)^3/3)
      -2*p*((p*l)^2-a₁ p l)+2*(p*p+3*p)*(p*l)
      -(2*p*p*p/3+6*p*p+8*p) := by
  unfold a₁ a₂ a₃
  grind

/-- Strict endpoint disproof bound after Jensen; the analytic Jensen
    argument and classical pi bounds are not part of this theorem. -/
theorem slopeLower : (157 : Rat)/200 + ((157 : Rat)/50)^3 /
    (((22 : Rat)/7)^2+2)^2 > 1 := by decide +kernel

#print axioms geomDerivative_identity
#print axioms geomDerivative_remainder
#print axioms logCoefficients
#print axioms inversionCoefficients
#print axioms slopeLower
end MLAsymptotic86
