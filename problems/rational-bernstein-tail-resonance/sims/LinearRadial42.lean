import Std

namespace LinearRadial42

-- The exact exponents of the reciprocal radial measure.
theorem radialWeight (alpha beta p d : Rat) (hd : beta * p = d) :
    alpha * p - d = (alpha - beta) * p := by grind

-- After Holder and scaling the kernel, the exponent of L in the
-- p'-power integral is a/(p-1), not an additional degree loss.
-- q = p' and e = (1-a)/(p-1), written without divisions.
theorem kernelExponent (p q a e : Rat) (hpq : (p - 1) * q = p)
    (he : (p - 1) * e = 1 - a) :
    (p - 1) * (q - 1 - e) = a := by grind

theorem normalizingExponent (alpha beta ell gamma : Rat)
    (hg : gamma = alpha - beta) :
    alpha + ell - beta = gamma + ell := by grind

-- Fractional Riesz-source multipoles: all terms of order ell < h
-- have genuine Riesz exponent h - 2k > 0 and are killed off-center.
theorem rieszIndex (h : Rat) (ell j k : Nat) (hl : (ell : Rat) < h)
    (he : j + 2*k = ell) : 0 < h - 2 * (k : Rat) := by
  have hk : 2*k <= ell := by omega
  have hkr : (2*k : Nat) <= ell := hk
  have hle : ((2*k : Nat) : Rat) <= (ell : Rat) := by exact_mod_cast hkr
  grind

-- Radial scale estimates for Fejer bump profiles. These are exponent
-- identities only; the analytic localization theorem is in the note.
theorem outerBump (alpha0 beta d p K : Rat) (hd : beta*p=d)
    (hK : alpha0-beta<2*K) (hp : 0<p) :
    0 < d + (2*K-alpha0)*p := by
  have h : 0 < 2*K-alpha0+beta := by grind
  have hm := Rat.mul_pos hp h
  grind
theorem innerBump (d p K : Rat) (hK : d < 2*K*p) :
    d-2*K*p<0 := by grind
theorem sourceTailScale (alpha beta d h : Rat) (hh : alpha+h=d) :
    alpha+h-beta=d-beta ∧ alpha+2*h=d+h := by grind

#print axioms radialWeight
#print axioms kernelExponent
#print axioms normalizingExponent
#print axioms rieszIndex
#print axioms outerBump
#print axioms innerBump
#print axioms sourceTailScale
end LinearRadial42
