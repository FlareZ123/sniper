import BoundedRemainder68

namespace StationaryBias68
open BoundedRemainder68

/-- The literal min-plus stationary residual at positive bias. -/
theorem biasedResidual (b F K D : Rat) (hD : D = F*F-K) :
    2*((1-b)/2*D-b*F*(1-F)) =
      (1+b)*F*F-2*b*F-(1-b)*K := by
  grind

/-- Exact normalization of the stationary polynomial, with the
    convolution scaled quadratically. No division at zero. -/
theorem normalizedResidual (b F K c C t : Rat)
    (hc : b*c = (1+b)*F)
    (hC : b*b*C = (1+b)*(1+b)*K)
    (ht : (1+b)*t = 1-b) :
    b*b*(1+b)*(c*c-2*c-t*C) =
      (1+b)*(1+b)*((1+b)*F*F-2*b*F-(1-b)*K) := by
  grind

/-- A positive supersolution cannot use the small quadratic root. -/
theorem positiveBranch (b F D : Rat) (hb : 0 < b) (hb1 : b <= 1)
    (hF : 0 < F) (hD : D <= F*F)
    (hs : b*F*(1-F) <= (1-b)/2*D) :
    2*b <= (1+b)*F := by
  have h := Rat.mul_le_mul_of_nonneg_left hD (show 0 <= (1-b)/2 by grind)
  by_cases hn : 2*b <= (1+b)*F
  · exact hn
  · have hp := Rat.mul_pos hF (show 0 < 2*b-(1+b)*F by grind)
    grind

/-- All-order biased comparison, including the coefficient of convolution. -/
theorem weightedStationaryComparison (f g : Nat → Rat) (t : Rat)
    (ht : 0 <= t)
    (hf : ∀ i j, i <= j → f i <= f j)
    (hg : ∀ i j, i <= j → g i <= g j)
    (hzero : f 0 = 0 ∧ g 0 = 0)
    (hfq : ∀ n, f (n+1)*f (n+1)-2*f (n+1) <= t*conv f n)
    (hgq : ∀ n, t*conv g n <= g (n+1)*g (n+1)-2*g (n+1))
    (hpos : ∀ n, 2 <= g (n+1)) : ∀ n, f n <= g n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => grind
    | succ n =>
      have hfg : ∀ i, i <= n → f i <= g i := fun i hi => ih i (by omega)
      have hconv := convolutionMonotone f g n hf hg (by grind) (by grind) hfg
      have hw := Rat.mul_le_mul_of_nonneg_left hconv ht
      exact positiveRootComparison _ _ _ _ (hpos n) hw (hfq n) (hgq n)

/-- Stationary sine profile in inverse coordinates, clearing division. -/
theorem inverseResidual (a b F g g0 chi : Rat)
    (hg : g0 = chi*g) (h0 : a*g0*g0 = b*F*(1-F)) :
    a*g*g-b*F*(1-F) = a*g*g*(1-chi*chi) := by
  grind

/-- Exponential right patch: the survival-to-CDF ratio decreases. -/
theorem tailRatioMonotone (F F0 : Rat) (h : F0 <= F) :
    (1-F)*F0 <= (1-F0)*F := by
  grind

/-- Matched right-tail inequality with denominator D^2 cleared. -/
theorem tailReserve (aD b D F F0 : Rat)
    (hF : F0 <= F) (hF0 : 0 <= F0) (hF1 : F0 <= 1)
    (hb : 0 <= b) (hD : 0 <= D)
    (hstart : aD*(1-F0) <= b*D*D*F0)
    (hFmax : F <= 1) : aD*(1-F) <= b*D*D*F := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hstart (show 0 <= 1-F by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (tailRatioMonotone F F0 hF)
    (Rat.mul_nonneg (Rat.mul_nonneg hb hD) hD)
  by_cases he : F0 = 1
  · grind
  · have hpos : 0 < 1-F0 := by grind
    by_cases hn : aD*(1-F) <= b*D*D*F
    · exact hn
    · have hp := Rat.mul_pos (show 0 < aD*(1-F)-b*D*D*F by grind) hpos
      grind

/-- A positive limiting stationary mass cannot be defective. -/
theorem properMass (b l : Rat) (hb : 0 < b) (hl : 0 < l)
    (h : b*l*(1-l) = 0) : l = 1 := by
  have hp := Rat.mul_pos hb hl
  grind

#print axioms biasedResidual
#print axioms normalizedResidual
#print axioms positiveBranch
#print axioms weightedStationaryComparison
#print axioms inverseResidual
#print axioms tailRatioMonotone
#print axioms tailReserve
#print axioms properMass
end StationaryBias68
