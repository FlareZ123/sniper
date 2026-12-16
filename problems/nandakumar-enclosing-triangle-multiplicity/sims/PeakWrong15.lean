import Std
set_option warningAsError true
set_option maxHeartbeats 1500000

namespace PeakWrong15

-- High-high with min(v,w) < 1/(2u) cannot have u^2 <= 13/5.
-- We clear positive denominators; z is the squared smaller half tangent.
theorem high_high_lower (t z : Rat)
    (ht : 1 < t) (_hz : 0 < z) (hsmall : 4*t*z < 1)
    (hhigh : 4 < (1+t)*(1+z)) : 13/5 < t := by
  by_cases h : 13/5 < t
  · exact h
  have htpos : 0 < t := by grind
  have h1 := Rat.mul_lt_mul_of_pos_left hsmall (show 0 < 1+t by grind)
  have h2 := Rat.mul_lt_mul_of_pos_left hhigh (show 0 < 4*t by grind)
  have h3 : 16*t < (1+t)*(4*t+1) := by grind
  have hp : 0 <= 13/5-t := by grind
  have h4 := Rat.mul_nonneg hp (show 0 <= 4*t-3/5 by grind)
  grind

--  t*(-cos gamma)*(1-1/(4t)) > 1 for t>13/5.
-- q=(t-1)/(t+1) and 4*t*V < 1 (V=v*w).
theorem far_endpoint_bound (t q V : Rat)
    (ht : 13/5 < t) (_hV : 0 <= V) (hsmall : 4*t*V < 1)
    (hq : q*(t+1)=t-1) : 1 < t*q*(1-V) := by
  have ht1 : 0 < t+1 := by grind
  have hqp : 0 < q := by
    by_cases hn : 0 < q
    · exact hn
    have hmul := Rat.mul_le_mul_of_nonneg_right (show q <= 0 by grind) (show 0 <= t+1 by grind)
    grind
  have h1 := Rat.mul_lt_mul_of_pos_left hsmall hqp
  have h2 := Rat.mul_lt_mul_of_pos_left (show 0 < t-13/5 by grind) (show 0 < 4*t+7/5 by grind)
  have h3 : 0 < 4*t*t-9*t-3 := by grind
  have hid : (t+1)*(4*t*q-q-4)=4*t*t-9*t-3 := by grind
  have h4 : 0 < 4*t*q-q-4 := by
    by_cases hn : 0 < 4*t*q-q-4
    · exact hn
    have hmul := Rat.mul_le_mul_of_nonneg_right (show 4*t*q-q-4 <= 0 by grind) (show 0 <= t+1 by grind)
    grind
  grind

-- Concave quadratic interpolation: f(z)>=linear chord f(0),f(M).
-- We use z=theta*M, 0<=theta<=1, and retain strict endpoints.
theorem concave_cut (t a q lam M z theta R : Rat)
    (ht : 0 < t) (hq : 0 < q) (hl : 0 < lam)
    (hM : 0 <= M) (h0 : 0 <= theta) (h1 : theta <= 1)
    (hz : z=theta*M) (hend0 : R<t*a)
    (hend1 : R<t*(a+q*M)*(1-lam*M)) : R<t*(a+q*z)*(1-lam*z) := by
  have h0' := Rat.mul_nonneg (show 0 <= 1-theta by grind) (show 0 <= t*a-R by grind)
  have h1' := Rat.mul_nonneg h0 (show 0 <= t*(a+q*M)*(1-lam*M)-R by grind)
  have hgap : 0 < (1-theta)*(t*a-R)+theta*(t*(a+q*M)*(1-lam*M)-R) := by
    by_cases h : theta=0
    · rw [h]
      have hp : 0 < t*a-R := by grind
      grind
    · have hp : 0 < theta := by grind
      have hh := Rat.mul_pos hp (show 0 < t*(a+q*M)*(1-lam*M)-R by grind)
      grind
  have hM2 : 0 <= M*M := Rat.mul_nonneg hM hM
  have htql : 0 <= t*q*lam := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have hth : 0 <= theta*(1-theta) := Rat.mul_nonneg h0 (by grind)
  have hnon := Rat.mul_nonneg (Rat.mul_nonneg htql hM2) hth
  have hid : t*(a+q*z)*(1-lam*z)-R = (1-theta)*(t*a-R)+theta*(t*(a+q*M)*(1-lam*M)-R)+t*q*lam*(M*M)*(theta*(1-theta)) := by grind
  grind

-- Endpoint bound at b0=M from the positive height and t*(a+q*M)>1.
theorem endpoint_product (t a q M lam b R : Rat)
    (hR : 0 < R) (hdef : R=1-lam*b)
    (hl : 0 < lam) (hMb : M<=b)
    (hlarge : 1<t*(a+q*M)) : R<t*(a+q*M)*(1-lam*M) := by
  have hh := Rat.mul_le_mul_of_nonneg_left hMb (show 0 <= lam by grind)
  have hP : 0 < 1-lam*M := by grind
  have h := Rat.mul_lt_mul_of_pos_right hlarge hP
  grind

#print axioms high_high_lower
#print axioms far_endpoint_bound
#print axioms concave_cut
#print axioms endpoint_product
end PeakWrong15
