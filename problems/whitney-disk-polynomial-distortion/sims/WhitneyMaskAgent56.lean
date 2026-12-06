import Std

/-! Rational algebra and arithmetic for Agent56's Whitney disk review and
normalized masked dual synthesis. Analytic steps (root-factor sublevel measure,
FTC, Kantorovich duality and real differentiation) are in the manuscript. -/
namespace Whitney56

def chord (h s : Rat) : Rat := -(s^2)/2 + 2*h*s - h^2

def elim (H U s : Rat) : Rat := (U^2 + chord 1 s - chord H s)^2 - 4*U^2*chord 1 s

theorem chord_difference (H s : Rat) :
    chord 1 s - chord H s = (1-H)*(2*s-1-H) := by
  unfold chord
  grind

theorem elimination_factor (H U s l k : Rat)
    (hl : l^2 = chord 1 s) (hk : k^2 = chord H s) :
    elim H U s = (U+l+k)*(U+l-k)*(U-l+k)*(U-l-k) := by
  unfold elim
  rw [← hl, ← hk]
  grind

theorem elimination_expansion (H U s : Rat) :
    elim H U s = (4*(1-H)^2+2*U^2)*s^2
      +(4*(1-H)*(U^2+H^2-1)-8*U^2)*s+(U^2+H^2-1)^2+4*U^2 := by
  unfold elim chord
  grind

theorem leading_coefficient (H U : Rat) :
    2*(U^2+(H-1)^2) <= 4*(1-H)^2+2*U^2 := by
  by_cases hh : 0 <= H-1
  · have hp := Rat.mul_nonneg hh hh
    grind
  · have hh' : 0 <= 1-H := by grind
    have hp := Rat.mul_nonneg hh' hh'
    grind

-- Numerators of the two derivative identities after clearing denominators.
theorem mixed_derivative_numerator (H s : Rat) :
    chord H s - (H-s/2)*(s-H) = H*s/2 := by
  unfold chord
  grind

theorem second_derivative_numerator (H s : Rat) :
    chord H s / 2 + (H-s/2)^2 = H^2/2 := by
  unfold chord
  grind

theorem chord_completed_square (H s : Rat) :
    chord H s = H^2 - (s-2*H)^2/2 := by
  unfold chord
  grind

theorem stationary_profile (H : Rat) (h : H + 1 ≠ 0) :
    chord H (4*H/(1+H)) = H^2 * chord 1 (4*H/(1+H)) := by
  have h' : (1+H) ≠ 0 := by grind
  unfold chord
  grind

theorem band_lower (s : Rat) (hs : 3/4 <= s) (ht : s <= 1) :
    7/32 <= chord 1 s := by
  have h1 : 0 <= (s-3/4)*(13/4-s) := by
    apply Rat.mul_nonneg <;> grind
  unfold chord
  grind

theorem narrow_height_lower (H s : Rat) (h1 : 15/16 <= H) (h2 : H <= 17/16)
    (hs : 3/4 <= s) (ht : s <= 1) : 1/9 <= chord H s := by
  have hb := band_lower s hs ht
  have q : -1 <= 2*s-H-1 := by grind
  have r : 2*s-H-1 <= 1 := by grind
  have e : -1/16 <= H-1 := by grind
  have f : H-1 <= 1/16 := by grind
  have hp : (H-1)*(2*s-H-1) >= -1/16 := by
    by_cases hsg : 0 <= H-1
    · have hmul : 0 <= (H-1)*(2*s-H) := Rat.mul_nonneg hsg (by grind)
      grind
    · have hmul : 0 <= (1-H)*(2-2*s+H) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have eq := chord_difference H s
  grind

-- Check the exact global mask union, surviving normalizer and Lipschitz budget.
theorem mask_constants :
    (2:Rat)*2048 / 2^18 = 1/64 ∧
    (1:Rat)/128 - (1/8)*(1/64) > 1/256 ∧
    (32:Rat)+256+65536 < 2^17 ∧
    (6144:Rat) <= 65536 ∧ (64000:Rat) <= 65536 := by decide +kernel

theorem original_constants :
    (2:Rat)*2048 / 2^16 = 1/16 ∧
    (2:Nat)^32 * 16 * 16 = 2^40 ∧
    (31:Rat)/200 > 1/9 := by decide +kernel

theorem comparable_height_constants :
    ((8192:Rat)+8)/2^20 <= 1/64 ∧
    (2:Nat)^17 * 2^20 = 2^37 ∧
    (2:Nat)^17 * 2^36 = 2^53 := by decide +kernel

#print axioms chord_difference
#print axioms elimination_factor
#print axioms elimination_expansion
#print axioms leading_coefficient
#print axioms mixed_derivative_numerator
#print axioms second_derivative_numerator
#print axioms chord_completed_square
#print axioms stationary_profile
#print axioms band_lower
#print axioms narrow_height_lower
#print axioms mask_constants
#print axioms original_constants
#print axioms comparable_height_constants
end Whitney56
