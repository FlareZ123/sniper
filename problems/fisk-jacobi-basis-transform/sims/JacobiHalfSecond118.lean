import Std

namespace JacobiHalfSecond118

-- The coefficient shift after differentiating U_(n+1).
theorem coefficient_ratio (n h1 h2 : Rat)
    (h : h2*(n+2)*(n+2)*(n+4)=h1*(n+5/2)) :
    (2*(n+2)*(n+2)*h2)*(n+1)*(n+1)*(n+4) =
    (2*(n+1)*(n+1)*h1)*(n+5/2) := by grind

-- The Bessel quadratic form after substituting J1' = J0-J1/s.
-- Multiplication by s^2 avoids all rational denominator assumptions.
theorem bessel_quadratic (s u v w : Rat) (h : s*w=s*u-v) :
    -4*s*s*w*w + (-4*s*s*s+8*s)*v*w + (2*s*s-4)*v*v =
    -4*s*s*u*u + (-4*s*s*s+16*s)*u*v + (6*s*s-16)*v*v := by
  have hw : (s*w)*(s*w) = (s*u-v)*(s*u-v) := by rw [h]
  grind

-- Scaled determinant of 2I-M, where M is the envelope matrix.
theorem upper_minor (z : Rat) :
    (6*z)*(16-4*z) - 4*z*(z-4)*(z-4) = z*(32+8*z-4*z*z) := by grind

theorem determinant (z : Rat) :
    (-4*z)*(6*z-16)-4*z*(z-4)*(z-4) = -4*z*z*(z-2) := by grind

theorem small_upper_minor (z : Rat) (hz : 0<=z) (h4 : z<=4) :
    0 <= 32+8*z-4*z*z := by
  have h := Rat.mul_nonneg (show 0<=4-z by grind) (show 0<=z+2 by grind)
  grind

-- B = 2(z-4)/sqrt(z), so B <= z-4 for z >= 4.
theorem eigen_shift_bound (s : Rat) (hs : 2<=s) :
    2*(s*s-4)<=s*(s*s-4) := by
  have h1 := Rat.mul_nonneg (show 0<=s-2 by grind) (show 0<=s+2 by grind)
  have h2 := Rat.mul_nonneg (show 0<=s-2 by grind) (show 0<=s*s-4 by grind)
  grind

-- The numerator controlling the derivative of the negative eigenvalue.
theorem eigen_monotone_numerator (z r : Rat) (hz : 4<=z) (hr : r<=z-4) :
    0<=z*z-16-4*r := by
  have h := Rat.mul_nonneg (show 0<=z-4 by grind) (show 0<=z by grind)
  grind

-- The small-argument lower envelope follows from the first alternating
-- Bessel bounds and this strict algebraic comparison.
theorem small_negative_margin (z : Rat) :
    0 < 4*(4-z)*(4-z)-2*(16-10*z) := by
  have h : 0<=(z-3/2)*(z-3/2) := by
    by_cases h : 0<=z-3/2
    · exact Rat.mul_nonneg h h
    · have h' : 0<=-(z-3/2) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- d/ds of s^2 (J0^2+J1^2) = 2s J0^2.
theorem energy (s u v up vp : Rat) (hu : up = -v) (hv : s*vp=s*u-v) :
    2*s*(u*u+v*v)+2*s*s*(u*up+v*vp)=2*s*u*u := by grind

-- First two homogenized Chebyshev forms.
theorem chebyshev_second (u v : Rat) :
    4*(u+v)*(u+v)-(v-u)*(v-u)=3*u*u+10*u*v+3*v*v := by grind

theorem anti_diagonal (u v : Rat) (h : u+v=0) (hn : u ≠ 0) :
    4*(u+v)*(u+v)-(v-u)*(v-u)<0 := by
  have hsq : 0<u*u := by
    by_cases hu : 0<u
    · exact Rat.mul_pos hu hu
    · have hu' : 0< -u := by grind
      have hh := Rat.mul_pos hu' hu'
      grind
  have hv : v = -u := by grind
  rw [hv]
  grind

#print axioms coefficient_ratio
#print axioms bessel_quadratic
#print axioms upper_minor
#print axioms determinant
#print axioms small_upper_minor
#print axioms eigen_shift_bound
#print axioms eigen_monotone_numerator
#print axioms small_negative_margin
#print axioms energy
#print axioms chebyshev_second
#print axioms anti_diagonal
end JacobiHalfSecond118
