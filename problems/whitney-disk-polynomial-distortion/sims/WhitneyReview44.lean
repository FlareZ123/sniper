import Std

/-! Independent exact algebra for the Whitney disk window. This file checks
coordinate identities and constants, not the analytic integration theorem. -/
namespace Whitney44

def chord (h y : Rat) : Rat := 2*h*y-h*h-y*y/2

-- Multiplying two possible chord lengths out leaves a polynomial of degree 2.
theorem endpoint_polynomial (a b u y l k : Rat)
    (hl : l*l = chord a y) (hk : k*k = chord b y) :
    (u+l+k)*(u+l-k)*(u-l+k)*(u-l-k) =
      (4*(a-b)^2+2*u^2)*y^2 +
      (4*(a-b)*(u^2+b^2-a^2)-8*a*u^2)*y +
      (u^2+b^2-a^2)^2+4*a^2*u^2 := by
  have e : (u+l+k)*(u+l-k)*(u-l+k)*(u-l-k) =
      (u*u+l*l-k*k)^2-4*u*u*(l*l) := by grind
  rw [e, hl, hk]
  unfold chord
  grind

-- Lower bound for every selected chord on the common slice band.
theorem selected_chord (s : Rat) (hlo : 7/10 <= s) (hhi : s <= 1) :
    31/200 <= chord 1 s := by
  have hp := Rat.mul_nonneg (show 0 <= s-7/10 by grind)
    (show 0 <= 33/10-s by grind)
  unfold chord
  grind

-- Exact tangent-profile factor: two distinct circles have no same-side
-- stationary crossing; opposite-side derivative equality forces a+b=4ab.
theorem tangent_factor (a b : Rat) :
    (a-1/2)^2*(-1/2+2*b-b*b) -
      (b-1/2)^2*(-1/2+2*a-a*a) = (a-b)*(4*a*b-a-b)/4 := by grind

-- A negative discriminant of the internal-tangency equation is impossible.
-- In normalized circular coordinates centers are (u,sqrt(2)*h), radii h.
theorem internal_tangency_residual (u a b : Rat) :
    u*u+2*(a-b)^2-(a-b)^2 = u*u+(a-b)^2 := by grind

theorem external_tangency_residual (u a b : Rat) :
    u*u+2*(a-b)^2-(a+b)^2 = u*u+a*a-6*a*b+b*b := by grind

theorem constant_budget :
    (31:Rat)/200 > 1/9 ∧ 8^2*(64000:Rat) < 2048^2 ∧
    2*2048/(2^16:Rat) = 1/16 ∧
    (16:Nat)*2^32*16 = 2^40 ∧
    (2:Nat)^40*2^6 = 2^46 := by decide +kernel

#print axioms endpoint_polynomial
#print axioms selected_chord
#print axioms tangent_factor
#print axioms internal_tangency_residual
#print axioms external_tangency_residual
#print axioms constant_budget
end Whitney44

namespace Whitney44
-- All-real-weight extension: mask budget, interpolation constants, and
-- local tangency-height localization.  d is the local height diversity.
theorem local_mask_budget (d : Nat) (hd : 1 <= d) :
    let alpha : Rat := 1/(256*(d:Rat))
    0 < alpha ∧ alpha <= 1/256 ∧ (1/8:Rat)*4*d*alpha = 1/512 := by
  dsimp
  have hd' : (0:Rat) < (d:Rat) := by exact_mod_cast hd
  have hpos : (0:Rat) < 256*(d:Rat) := Rat.mul_pos (by decide) hd'
  constructor
  · exact (Rat.lt_div_iff hpos).2 (by grind)
  constructor
  · have h1 : (1:Rat) <= (d:Rat) := by exact_mod_cast hd
    apply Rat.not_lt.mp
    intro hn
    have hc := (Rat.lt_div_iff hpos).1 hn
    grind
  · grind

end Whitney44

namespace Whitney44
-- The stationary opposite-slope height is active and its normalized y is
-- 4-s.  Identities are exact rationals with the stated nonzero denominators.
theorem opposite_height_identity (h y : Rat) (hh : h ≠ 0) (hy : y ≠ 0)
    (hz : 4*h-y ≠ 0) :
    let k := y*h/(4*h-y)
    y/k = 4-y/h := by
  dsimp
  grind

theorem local_band_padding :
    (3:Rat)/13 * 127/128 > 1/5 ∧
    (1:Rat)/3 * 128/127 < 2/5 := by decide +kernel

theorem combined_mask_constants :
    ((2048:Rat)+256)/2^18 < 1/64 ∧
    (1:Rat)/64 - 1/512 - (1/8)*(1/64) > 1/128 ∧
    (128:Rat)*4 = 512 ∧
    (1:Rat)/256 + 1/24 <= 1 ∧
    16*(1:Rat)/256 + (4/3)*(128/256+16/3+2048) < 2^14 ∧
    (2:Nat)^14 * 2^8 * 2^18 = 2^40 := by decide +kernel

#print axioms local_mask_budget
#print axioms opposite_height_identity
#print axioms local_band_padding
#print axioms combined_mask_constants
end Whitney44
