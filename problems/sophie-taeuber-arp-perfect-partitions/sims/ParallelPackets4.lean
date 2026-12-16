import Std

namespace ParallelPackets4

-- K is the area of a full band. a=r+6*m and q=a-3*k.
-- These identities generalize the one-tile bridge elimination to any k.
theorem band_elimination (k z w a : Int) :
    (6*k*z-a*w)*(6*k*z-a*w)-a*(a-6*k)*w*w =
      6*k*(6*k*z*z-a*(w*(2*z-w))) := by
  grind

theorem positive_factor (k z w a : Int) :
    (6*k*z-a*w)*(2*z-w) =
      6*k*z*(z-w)+(6*k*z*z-a*(w*(2*z-w))) := by
  grind

theorem residual_identity (k z w a : Int) :
    let q := a-3*k
    let j := (2*a-3*k)*w-6*k*z
    9*k*k*w*w-2*q*w*j+j*j =
      6*k*(6*k*z*z-a*(w*(2*z-w))) := by
  dsimp
  grind

theorem residual_factor (k w q j : Int) :
    w*(9*k*k*w-2*q*j)+j*j = 9*k*k*w*w-2*q*w*j+j*j := by
  grind

theorem positive_residual (u v e : Int) (hu : 0<=u) (hv : 0<v)
    (he : u*u-v*v = e) (h : e<0) : u<v := by
  by_cases ht : u<v
  · exact ht
  · have hvu : v<=u := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hvu (show 0<=v by omega)
    have hh' := Int.mul_le_mul_of_nonneg_left hvu hu
    grind

-- Exact cross determinant of rational widths. If the cleared error is <1,
-- the two widths per leaf are identical, regardless of their denominators.
theorem rational_width_gate (w1 w2 k1 k2 : Int)
    (lo : -1<w1*k2-w2*k1) (hi : w1*k2-w2*k1<1) :
    w1*k2=w2*k1 := by omega

-- Algebraic relation between the two average band areas, with denominators
-- cleared. Here g>=0 is the extra gap beyond the first band's width.
theorem equal_width_gap (z g t k1 k2 : Int) :
    (2*z*t-k1*t*t) - (2*(z-k1*t-g)*t-k2*t*t) =
       (k1+k2)*t*t+2*g*t := by grind

-- Integer version, avoiding any divisibility assumption on rational t=w1/k1.
-- A1 and A2 are *total* triangular-unit areas.
theorem cleared_equal_width_gap (z g w1 w2 k1 k2 : Int)
    (heq : w1*k2=w2*k1) :
    k1*k1*(k2*(w1*(2*z-w1))-k1*(w2*(2*(z-w1-g)-w2))) =
      k1*k2*((k1+k2)*w1*w1+2*g*k1*w1) := by
  grind

theorem cleared_gap_lower (z g w1 w2 k1 k2 : Int)
    (hg : 0<=g) (hw : 0<=w1) (hk1 : 0<k1) (hk2 : 0<k2)
    (heq : w1*k2=w2*k1) :
    k1*k1*(k2*(w1*(2*z-w1))-k1*(w2*(2*(z-w1-g)-w2))) >=
      k1*k2*(k1+k2)*w1*w1 := by
  rw [cleared_equal_width_gap z g w1 w2 k1 k2 heq]
  have hp := Int.mul_nonneg (Int.mul_nonneg (by omega : 0<=k1) (by omega : 0<=k2))
    (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show (0:Int)<=2 by omega) hg) (by omega : 0<=k1)) hw)
  grind

#print axioms band_elimination
#print axioms positive_factor
#print axioms residual_identity
#print axioms residual_factor
#print axioms positive_residual
#print axioms rational_width_gate
#print axioms equal_width_gap
#print axioms cleared_equal_width_gap
#print axioms cleared_gap_lower
end ParallelPackets4
