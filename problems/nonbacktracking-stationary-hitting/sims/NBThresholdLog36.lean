import Std
namespace NBThresholdLog36
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- A light stub budget forces a cut proportional to the small-side order.
theorem light_cut (D t k b : Rat) (ht : 0 <= t) (hD : 4*t <= D)
    (hb : 4*b <= D*t) (hc : k+b >= t*(D+1-t)) : D*t <= 2*k := by
  have h := Rat.mul_le_mul_of_nonneg_right hD ht
  grind

-- Full chain chunks of size at least D/16, at the new upper cut threshold.
theorem full_chain (D t L b : Rat) (hD : 0 < D) (ht : D <= 16*t)
    (hL : 128*L <= D) (hc : 7*D*t <= 16*L*D+8*b) : D*t <= 2*b := by
  have h1 : 8*L <= t := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (by grind : 0 <= D)
  have h3 := Rat.mul_nonneg (by grind : 0 <= D) (by grind : 0 <= t)
  have h4 : 16*L*D <= 2*D*t := by grind
  grind

-- All analytic numerical estimates are rounded outward by these rationals.
theorem endpoint_constants :
    (5/1024 + (3+16/7*(113/10))*(4/1024+16/1048576)+218/1048576 : Rat) < 3/25 ∧
    (80/1024+108/1048576 : Rat) < 3/25 ∧
    (21/100+31/40 : Rat) < 1 ∧
    (2/3*(3/25)+20/(3*1048576)+8/1048576 : Rat) < 81/1000 := by grind

theorem coarse_margin (w : Rat) (hw : 4/3 <= w) :
    1/3+(2/3+81/1000)*w <= (998/1000)*w := by grind

-- Widened dense range q+k<4D/3, retain cancellation of 1/q.
theorem dense_square (q D m z a : Rat)
    (hq : 0 < q) (hD : 0 < D) (hz : z*D=1) (ha : a*q=1)
    (hm : 0 <= m+1) (hqm : 3*q <= 4*D) (hmD : 3*(m+1) <= D) :
    q*(a+30*(m+1)*z*z)*(a+30*(m+1)*z*z)-a <= 460*(m+1)*z*z := by
  have hz0 : 0 <= z := by
    by_cases h : 0 <= z
    · exact h
    · have h' := Rat.mul_nonneg (by grind : 0 <= -z) (by grind : 0 <= D)
      grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hqm (by grind : 0 <= m+1)
  have h2 := Rat.mul_le_mul_of_nonneg_left hmD (by grind : 0 <= 4*D)
  have h3 : 9*q*(m+1) <= 4*D*D := by grind
  have hzsq := Rat.mul_nonneg hz0 hz0
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hzsq
  have h5 : 9*q*(m+1)*z*z <= 4 := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_right h5 (Rat.mul_nonneg hm hzsq)
  have he : q*(a+30*(m+1)*z*z)*(a+30*(m+1)*z*z)-a =
      60*(m+1)*z*z+900*q*(m+1)*z*z*((m+1)*(z*z)) := by grind
  rw [he]
  grind

-- The strict dense dual has a quantitative margin (m+1)/(4D).
theorem dense_margin (D z m : Rat)
    (hz : z*D=1) (hz0 : 0 <= z) (hz1 : z <= 1/1048576)
    (hm : 2 <= m) :
    1+462*(m+1)*z*z+(m+1)*z/4 <= 1-4*z*z+(1-4*z*z)*(m-1)*z := by
  have hs := Rat.mul_nonneg hz0 hz0
  have h1 := Rat.mul_le_mul_of_nonneg_right hz1 hz0
  have h2 := Rat.mul_le_mul_of_nonneg_left hz1 (by grind : 0 <= (1/1048576 : Rat))
  have h3 : z*z <= 1/(1048576*1048576) := by grind
  have h4 : 0 <= (1-4*z*z)*z := Rat.mul_nonneg (by grind) hz0
  have h5 := Rat.mul_le_mul_of_nonneg_left (by grind : m+1 <= 3*(m-1)) h4
  have h6 := Rat.mul_le_mul_of_nonneg_right (by grind : 3 <= m+1) hs
  have h7 : (462+4/3)*z+1/4 <= (1-4*z*z)/3 := by grind
  have h8 := Rat.mul_le_mul_of_nonneg_right h7 (Rat.mul_nonneg (by grind : 0 <= m+1) hz0)
  grind

-- Margin for each excess singleton hub degree, normalized by q+k.
theorem hub_margin (D k : Rat) (hD : 2 <= D) (hk : D+1 <= k) :
    k+1 <= 2*D*(k-D) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hD (by grind : 0 <= k-D-1)
  have h2 : 0 <= D-2 := by grind
  grind

-- Summing the local margins and the exact bridge correction.
theorem stationary_sandwich (rho n B w beta C E delta b N : Rat)
    (hE : E <= rho*n-2*b-beta*B+C)
    (hd : delta=E-1-w+N) (hb : 0 <= b) (hN : N <= 1) :
    delta <= rho*n-w-beta*B+C := by grind

#print axioms light_cut
#print axioms full_chain
#print axioms endpoint_constants
#print axioms coarse_margin
#print axioms dense_square
#print axioms dense_margin
#print axioms hub_margin
#print axioms stationary_sandwich
end NBThresholdLog36
