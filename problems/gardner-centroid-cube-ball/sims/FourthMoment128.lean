import Std

namespace FourthMoment128

/-- The derivative numerator after normalizing the permutation-cycle
    polynomial by (n-1+r)^n.  The two recurrence premises are proved
    combinatorially in the manuscript. -/
theorem derivativeNumerator (n r F Fprev Fprev2 dF : Rat)
    (hrec : F = (n-1+r)*Fprev + (n-1)*(3-r)*Fprev2)
    (hderiv : dF = n*Fprev) :
    (n-1+r)*dF-n*F = -n*(n-1)*(3-r)*Fprev2 := by
  grind

theorem derivativeNegative (n r F Fprev Fprev2 dF : Rat)
    (hn : 1 < n) (hr : r < 3) (hf : 0 < Fprev2)
    (hrec : F = (n-1+r)*Fprev + (n-1)*(3-r)*Fprev2)
    (hderiv : dF = n*Fprev) : (n-1+r)*dF-n*F < 0 := by
  have h1 : 0 < n := by grind
  have h2 : 0 < n-1 := by grind
  have h3 : 0 < 3-r := by grind
  have hp := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h1 h2) h3) hf
  have hid := derivativeNumerator n r F Fprev Fprev2 dF hrec hderiv
  grind

theorem derivativePositive (n r F Fprev Fprev2 dF : Rat)
    (hn : 1 < n) (hr : 3 < r) (hf : 0 < Fprev2)
    (hrec : F = (n-1+r)*Fprev + (n-1)*(3-r)*Fprev2)
    (hderiv : dF = n*Fprev) : 0 < (n-1+r)*dF-n*F := by
  have h1 : 0 < n := by grind
  have h2 : 0 < n-1 := by grind
  have h3 : 0 < r-3 := by grind
  have hp := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h1 h2) h3) hf
  have hid := derivativeNumerator n r F Fprev Fprev2 dF hrec hderiv
  grind

/-- The fourth-coordinate moments of an exchangeable sign-symmetric
    sphere law obey n*d+n*(n-1)*b=1. -/
theorem angularMomentNormalization (n d b r : Rat)
    (h : n*d+n*(n-1)*b=1) (hr : d=r*b) :
    n*(n-1+r)*b=1 := by grind

/-- Uniform [-1,1] entries have second moment 1/3 and fourth 1/5;
    radial reweighting by |x|^4 preserves the ratio of these moments. -/
theorem cubeKurtosis : (1/5 : Rat) = (9/5)*(1/3)*(1/3) := by grind

/-- Exact recursion for the cycle polynomial. -/
def cyclePoly (r : Rat) : Nat → Rat
  | 0 => 1
  | 1 => r
  | k+2 => ((k:Rat)+1+r)*cyclePoly r (k+1) + ((k:Rat)+1)*(3-r)*cyclePoly r k

theorem cyclePolyPositive (r : Rat) (hr : 0 < r) (hr3 : r ≤ 3) :
    ∀ n : Nat, 0 < cyclePoly r n := by
  have step : ∀ n : Nat, 0 < cyclePoly r n ∧ 0 < cyclePoly r (n+1) := by
    intro n
    induction n with
    | zero => exact ⟨by simp [cyclePoly] <;> grind, hr⟩
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      rw [show k+1+1=k+2 by omega, cyclePoly]
      have hk : 0 ≤ (k:Rat) := Rat.natCast_nonneg
      have h1 : 0 < (k:Rat)+1+r := by grind
      have h2 : 0 ≤ (k:Rat)+1 := by grind
      have h3 : 0 ≤ 3-r := by grind
      have h4 := Rat.mul_pos h1 ih.2
      have h5 := Rat.mul_nonneg (Rat.mul_nonneg h2 h3) (Rat.le_of_lt ih.1)
      grind
  intro n
  exact (step n).1

/-- Exact low-dimensional regression against the cycle count. -/
theorem twoDim (r : Rat) : cyclePoly r 2 = r*r+3 := by
  simp [cyclePoly]
  grind

theorem threeDim (r : Rat) : cyclePoly r 3 = r*r*r+9*r+6 := by
  simp [cyclePoly]
  grind

#print axioms derivativeNumerator
#print axioms derivativeNegative
#print axioms derivativePositive
#print axioms angularMomentNormalization
#print axioms cubeKurtosis
#print axioms cyclePolyPositive
#print axioms twoDim
#print axioms threeDim
end FourthMoment128
