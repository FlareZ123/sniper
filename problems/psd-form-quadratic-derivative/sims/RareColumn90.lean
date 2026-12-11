import Std

/- Exact scalar core for the ratio-40 balanced binary-grid lift.
   Normalized variables are rational here; the manuscript proves the real
   normalization and the moment construction. No native_decide. -/
namespace RareColumn90

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The exact endpoint and monotonicity bound imply e>0 after multiplying
-- e = 7 - 3*h/8 - 2/h by positive h.
theorem rare_positive (h : Rat) (hlo : 73/250 ≤ h) (hhi : h ≤ 2) :
    0 < 7*h - 3*h*h/8 - 2 := by
  have h1 : 0 ≤ h - 73/250 := by grind
  have h2 : 0 ≤ 7 - 3*(h+73/250)/8 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

-- Boundary-adjusted s has rho*h>1/4; this simple polynomial condition
-- gives a strictly positive rare row, without a division operation.
theorem boundary_positive (l r : Rat) (hl : 0 ≤ l) (hl1 : l ≤ 1)
    (hr : 1/4 ≤ r) : 0 < (5+l)*r-l*l := by
  have h0 : 0 ≤ r := by grind
  have hl2 : l*l ≤ 1 := by
    have h := Rat.mul_le_mul_of_nonneg_right hl1 hl
    grind
  have h3 := Rat.mul_nonneg hl h0
  grind

-- A uniform strict central reserve, in units of k^3.
-- G is W_main/k^2, F is W_rare/k^2, j is singleton cost/k^3.
theorem central_reserve (G F j : Rat) (hG : 93 ≤ G)
    (hF : 0 ≤ F) (hF1 : F ≤ 1/4) (hj : 0 ≤ j) (hj1 : j ≤ 25/8) :
    (14+29/3)*G+14*F - ((20+9/4)*G+(24+9/4)*F+j) > 125 := by
  grind

-- These are squared radical bounds, the two positive endpoint comparisons,
-- the strict cap, and the central cost coefficient used in the proof.
theorem exact_constants :
    (8*(1/58 : Rat)^2/(1-1/58) < (1/20)^2) ∧
    ((1/40 : Rat)^2*(4*29/9)*(32/3) > (73/250)^2) ∧
    ((1/4 : Rat)^2 < (7/80)^2*(32/3)) ∧
    ((3/32 : Rat)/(7/40)^2 < 25/8) ∧
    ((57/8 : Rat) < 49/(8*(3/4))-7/8) ∧
    ((29/3 : Rat)^2 > 93) ∧
    ((3/32 : Rat)/4 < (1/6)^2) ∧
    ((108 : Rat)/(5*(29/3)) < 9/4) ∧
    ((7*73/250 : Rat)-3*(73/250)^2/8-2 > 0) := by decide +kernel

#print axioms rare_positive
#print axioms boundary_positive
#print axioms central_reserve
#print axioms exact_constants
end RareColumn90
