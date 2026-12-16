import Std
open Lean.Grind Std
namespace SymmetricFiveSquare107
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Norm equations in the rotated plane coordinates and the one-dimensional complement.
-- This is the scalar algebraic core, not a formalization of the Euclidean dimension reduction.
theorem rotated_impossible (a b c11 c12 c21 c22 D : R)
    (hD : 0 < D)
    (h22 : c22*c22 = D)
    (h12 : c12*c22 = 0)
    (h21 : c21*c22 = 0)
    (hA : a*a + c12*c12 = D)
    (hB : b*b + c21*c21 = D)
    (h11 : a*a + b*b + c11*c11 = D) : False := by
  have hz : c22 ≠ 0 := by grind
  have ha : c12 = 0 := by grind
  have hb : c21 = 0 := by grind
  have hc : 0 <= c11*c11 := by
    rcases (Std.le_total (a := (0 : R)) (b := c11)) with h | h
    · exact OrderedRing.mul_nonneg h h
    · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
  have he : c11*c11 = -D := by grind
  rw [he] at hc
  grind

-- The two complex-product components in the six-square certificate.
theorem complex_norm (x y z w : R) :
  (x*z-y*w)*(x*z-y*w)+(x*w+y*z)*(x*w+y*z) =
  (x*x+y*y)*(z*z+w*w) := by grind

-- For A D >= B C, choose coefficients p,q,r,s,t satisfying
-- p^2=B, q^2=C, r^2=D, r*s=p*q, A=s^2+t^2.
-- The five terms are a real square and two complex squares.
theorem five_squares_identity (u v x y z w p q r s t : R)
    (h : r*s = p*q) :
    (p*u*z+q*v*x)*(p*u*z+q*v*x) +
    (p*u*w+q*v*y)*(p*u*w+q*v*y) +
    (r*(x*z+y*w)-s*u*v)*(r*(x*z+y*w)-s*u*v) +
    (r*(y*z-x*w))*(r*(y*z-x*w)) + (t*u*v)*(t*u*v) =
    (s*s+t*t)*u*u*v*v + p*p*u*u*(z*z+w*w) +
    q*q*v*v*(x*x+y*y) + r*r*(x*x+y*y)*(z*z+w*w) := by
  grind

-- For A D <= B C, choose p^2=B, q^2+t^2=C, r^2=D, s^2=A,
-- p*q=r*s. Three complex squares suffice.
theorem six_squares_identity (u v x y z w p q r s t : R)
    (h : r*s = p*q) :
    (p*u*z-q*v*x)*(p*u*z-q*v*x) +
    (p*u*w-q*v*y)*(p*u*w-q*v*y) +
    (t*v*x)*(t*v*x) + (t*v*y)*(t*v*y) +
    (r*(x*z+y*w)+s*u*v)*(r*(x*z+y*w)+s*u*v) +
    (r*(y*z-x*w))*(r*(y*z-x*w)) =
    s*s*u*u*v*v + p*p*u*u*(z*z+w*w) +
    (q*q+t*t)*v*v*(x*x+y*y) + r*r*(x*x+y*y)*(z*z+w*w) := by
  grind

#print axioms rotated_impossible
#print axioms complex_norm
#print axioms five_squares_identity
#print axioms six_squares_identity
end SymmetricFiveSquare107
