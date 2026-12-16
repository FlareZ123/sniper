import Std

/-! Scalar algebra used in the weighted radial-pole and subspace argument.
    No analytic estimate is asserted in this file. -/
namespace WeightedCollinear46

theorem poleSquareIdentity (x b y a : Rat) :
    (x-b)^2 + (y+a)^2 = (x-b)^2 + (y-a)^2 + 4*y*a := by
  grind

theorem homogeneousCoefficient (j h : Nat) (hlo : h <= j) (hhi : j <= 2*h) :
    (2*h-j) + 2*(j-h) = j := by omega

theorem clearedMultipoleDegree (j h J : Nat) (hlo : h <= j)
    (hhi : j <= 2*h) (hJ : j <= J) :
    (2*h-j) + 2*(J-h) = 2*J-j := by omega

theorem clearedMultipoleBound (j h J : Nat) (hlo : h <= j)
    (hhi : j <= 2*h) (hJ : j <= J) :
    (2*h-j) + 2*(J-h) <= 2*J := by omega

-- The real-variable high-pass estimate uses r+n <= 2*R*L*r,
-- when R>=1, r>=L>=1 and n<=R*L^2.
theorem highPassCleared (R L r n : Nat) (hR : 1 <= R)
    (hL : 1 <= L) (hr : L <= r) (hn : n <= R*L*L) :
    r+n <= 2*R*L*r := by
  have h₁ : 1 <= R*L := Nat.le_trans hR (by
    simpa using Nat.mul_le_mul_left R hL)
  have h₂ : r <= R*L*r := by
    simpa using Nat.mul_le_mul_right r h₁
  have h₃ : R*L*L <= R*L*r := Nat.mul_le_mul_left (R*L) hr
  have h₄ : n <= R*L*r := Nat.le_trans hn h₃
  calc
    r+n <= R*L*r + R*L*r := Nat.add_le_add h₂ h₄
    _ = 2*R*L*r := by grind

-- Dyadic peak is the square-root scale. This is the exact integer
-- analogue of min(r,n/r)^2 <= n for positive real r.
theorem minPeak (r n : Nat) : min r (n/r) * min r (n/r) <= n := by
  have h₁ := Nat.min_le_left r (n/r)
  have h₂ := Nat.min_le_right r (n/r)
  have h₃ := Nat.mul_le_mul h₂ h₁
  exact Nat.le_trans h₃ (Nat.div_mul_le_self n r)

-- Let d=k+m, sigma=s/d. At the top frequency R=n the
-- longitudinal and transverse exponents give s/2+k*sigma/2.
theorem topFrequencyExponent (k m s sigma : Rat)
    (hcrit : s = (k+m)*sigma) :
    m/4 + k*sigma/2 + s/2 - m/4 = s - m*sigma/2 := by
  grind

-- Clearing denominators by 2*d expresses the target exponent without
-- any floating-point arithmetic: d*s+k*s = (d+k)*s.
theorem targetExponentCleared (d k s : Rat) :
    d*s+k*s = (d+k)*s := by grind

-- The coarse-scale exponent s/2 never exceeds the compact subspace
-- exponent for k,sigma nonnegative.
theorem coarsePowerBelow (k s sigma : Rat) (hk : 0 <= k)
    (hs : 0 <= sigma) : s/2 <= s/2 + k*sigma/2 := by
  have h : 0 <= k*sigma := Rat.mul_nonneg hk hs
  grind

#print axioms poleSquareIdentity
#print axioms homogeneousCoefficient
#print axioms clearedMultipoleDegree
#print axioms clearedMultipoleBound
#print axioms highPassCleared
#print axioms minPeak
#print axioms topFrequencyExponent
#print axioms targetExponentCleared
#print axioms coarsePowerBelow
end WeightedCollinear46
