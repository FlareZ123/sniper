import Std

namespace IsolatedBand4

-- All area variables are in triangular units.  The integer residual
-- j is zero in the large-population/small-band regime.
theorem residual_zero (k z w a : Int)
    (hk : k > 0) (hj : (2*a-3*k)*w-6*k*z=0) :
    2*(6*k*z*z-a*(w*(2*z-w))) = 3*k*w*w := by
  have h : 6*k*(6*k*z*z-a*(w*(2*z-w))) = 9*k*k*w*w := by grind
  have h2 : (3*k)*(2*(6*k*z*z-a*(w*(2*z-w)))-3*k*w*w)=0 := by grind
  have hp : 3*k > 0 := by omega
  have h3 := (Int.mul_eq_zero.mp h2).resolve_left (by omega)
  omega

-- If the width residual vanishes, a positive band has a square factor
-- in its area, after clearing the population denominator.
theorem area_factor (k z w q : Int)
    (hj : (2*q+3*k)*w=6*k*z) :
    3*k*(w*(2*z-w)) = 2*q*w*w := by grind

-- The two bounds on E may now be used without absolute values.
theorem critical_width (k w E r D : Int) (hk : 0<k)
    (hE : 2*E=3*k*w*w) (hb : E<=4*r*k*D) :
    3*w*w<=8*r*D := by
  have h1 := Int.mul_le_mul_of_nonneg_left hb (show (0:Int)<=2 by omega)
  have h2 : k*(3*w*w)<=k*(8*r*D) := by grind
  exact Int.le_of_mul_le_mul_left h2 hk

-- Exact arithmetic family.  We clear denominators of r and m,
-- so the polynomial identities apply before the congruence gate.
def n (t : Int) : Int := t*t*t+2
def w (t : Int) : Int := 2*t
def q (t : Int) : Int := 3*(t*t-2*t+3)
def z (t : Int) : Int := 2*t*t*t-4*t*t+7*t
def T (t : Int) : Int := 8*t*t*(t*t-2*t+3)

theorem family_residual (t : Int) : (2*q t+3)*w t = 6*z t := by
  unfold q w z
  grind

theorem family_band (t : Int) : T t = w t*(2*z t-w t) := by
  unfold T w z
  grind

theorem family_global (t r : Int) (hr : 4*r=3*(t+1)*(t+1)) :
    r*T t-6*n t*n t=18*t*t-24 := by
  unfold T n
  have h : 4*(r*(8*t*t*(t*t-2*t+3))-6*(t*t*t+2)*(t*t*t+2))=
      4*(18*t*t-24) := by grind
  omega

theorem family_cap (t m : Int) (hm : 8*m=3*t*t-10*t+15) :
    z t*z t-n t*n t-m*T t=4*(t*t-1) := by
  unfold z n T
  have h : 8*((2*t*t*t-4*t*t+7*t)*(2*t*t*t-4*t*t+7*t)-
      (t*t*t+2)*(t*t*t+2)-m*(8*t*t*(t*t-2*t+3)))=8*(4*(t*t-1)) := by grind
  omega

theorem family_counts (t r m : Int) (hr : 4*r=3*(t+1)*(t+1))
    (hm : 8*m=3*t*t-10*t+15) : q t = r+6*m-3 := by
  unfold q
  grind

theorem family_outer_bound (t m : Int) (ht : 29<=t)
    (hm : 8*m=3*t*t-10*t+15) : 4*(t*t-1)<=12*(m-1) := by
  have hp : 0<=(t-1)*(t-29) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem family_inner_bound (t r m : Int) (ht : 29<=t)
    (hr : 4*r=3*(t+1)*(t+1)) (hm : 8*m=3*t*t-10*t+15) :
    22*t*t-28 <= 59*(r-m) := by
  have hp : 0<=t*t := Int.mul_nonneg (by omega) (by omega)
  grind

theorem coprime_identity (t : Int) : n t = (t+1)*(t*t-t+1)+1 := by
  unfold n
  grind

#print axioms residual_zero
#print axioms area_factor
#print axioms critical_width
#print axioms family_residual
#print axioms family_band
#print axioms family_global
#print axioms family_cap
#print axioms family_counts
#print axioms family_outer_bound
#print axioms family_inner_bound
#print axioms coprime_identity
end IsolatedBand4
