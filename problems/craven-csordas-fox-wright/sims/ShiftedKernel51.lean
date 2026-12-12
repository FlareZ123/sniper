import Std

/-! Rational bounds in the positive shifted gamma-kernel theorem. The analytic
    gamma/trigamma identities, convexity, Bessel ODE, and complex estimates
    are in the manuscript, not formalized here. -/
namespace ShiftedKernel51

private theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.nonneg_total x with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have h := Rat.mul_nonneg hx hx
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at h
    exact h

/-- Completing the square: scale the remaining quadratic by m>0. -/
theorem quadratic (x : Rat) : 60*x - 100*x*x ≤ 9 := by
  have h := square_nonneg (10*x-3)
  grind

/-- The uniform rational bound on the quadratic contribution after subtracting
    the log(1-1/(m+1)) contribution; this is cross-multiplied by 20*m*(m+1). -/
theorem rationalMargin (m : Rat) (hm : 1 ≤ m) :
    9-m ≤ 4*m*(m+1) := by
  have h0 : 0 ≤ m := Rat.le_trans (by decide) hm
  have h1 := Rat.mul_le_mul_of_nonneg_right hm h0
  grind

/-- The explicit weighted mass upper bound holds for every rational m>=1. -/
theorem massEnvelope (m h : Rat) (hm : 1 ≤ m) :
    7/20 - 1/(2*(m+1)) + 3*h - 5*m*h*h ≤ 11/20 := by
  have hm0 : 0 < m := by grind
  have hm1 : 0 < m+1 := by grind
  have hs := quadratic (m*h)
  have hq : (3*h-5*m*h*h)*(20*m) ≤ 9 := by grind
  have hq' := Rat.mul_le_mul_of_nonneg_right hq (Rat.le_of_lt hm1)
  have hr := rationalMargin m hm
  have hp : 0 < 20*m*(m+1) := Rat.mul_pos (Rat.mul_pos (by decide) hm0) hm1
  have hne : 2*(m+1) ≠ 0 := by grind
  have hc := Rat.div_mul_cancel (a := 1) hne
  have hc' : (1/(2*(m+1)) : Rat) * (20*m*(m+1)) = 10*m := by
    calc
      _ = ((1/(2*(m+1)))*(2*(m+1)))*(10*m) := by grind
      _ = _ := by rw [hc, Rat.one_mul]
  apply Rat.le_of_mul_le_mul_right (c := 20*m*(m+1)) _ hp
  grind

/-- e^(11/20) < 9/5: terms through degree 4 plus geometric tail,
    with all ratios after degree 5 at most (11/20)/6 = 11/120. -/
theorem exponentialBound :
    (5 : Nat)*3627353251 < 9*2092800000 := by decide

/-- The normalized Bessel sample amplitude is at least sqrt(4/5)>4/5. -/
theorem besselMargin : (4 : Nat)^2 < 4*5 := by decide

#print axioms quadratic
#print axioms rationalMargin
#print axioms massEnvelope
#print axioms exponentialBound
#print axioms besselMargin
end ShiftedKernel51
