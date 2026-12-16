import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace FourCubic126

-- All declarations below are algebraic/rational, not a formalization of plane geometry.
theorem chord_cubic (B m D b2 Delta : Rat)
    (hB : B = 1-m) (hD : D ≠ 0)
    (h1 : b2*D = B^2*(D-4*m))
    (h2 : Delta*D = B*(D-2*m*(1+m))) :
    B^3-(b2+2*Delta)*B+2*b2=0 := by
  have hh : D*(B^3-(b2+2*Delta)*B+2*b2)=0 := by grind
  grind

theorem stable_bound (B m D b2 : Rat)
    (hB : B=1-m) (hm : 0<m) (hBp : 0<B) (hD : D<4) (hDp : 0<D)
    (h1 : b2*D = B^2*(D-4*m)) : b2 < B^3 := by
  have hz : (B^3-b2)*D = B^2*m*(4-D) := by grind
  have h4 : 0 < 4-D := by grind
  have hp : 0 < B^2*m*(4-D) := Rat.mul_pos (Rat.mul_pos (Rat.pow_pos hBp) hm) h4
  have hc : (0 : Rat)*D < (B^3-b2)*D := by grind
  have h := Rat.lt_of_mul_lt_mul_right hc (by grind)
  grind

-- Derivative of the cubic at a root, with the denominator cleared.
theorem stable_derivative (B b2 Delta : Rat)
    (h : B^3-(b2+2*Delta)*B+2*b2=0) :
    B*(3*B^2-b2-2*Delta) = 2*(B^3-b2) := by grind

-- The actual mean-height expression, after substitution of the root equation.
theorem height_identity (B b2 Delta Q : Rat)
    (hQ : Q=B^2-b2)
    (h : B^3-(b2+2*Delta)*B+2*b2=0) :
    4*B^2*(b2-Delta^2)+16*(1-B)^2*Q =
      (2-B)^2*Q*(4-4*B-Q) := by grind

-- The partial-B derivative of the height-square expression vanishes at the cubic.
-- Its numerator is -B^3+B*b2+2*B*Delta-2*b2.
theorem inverse_shape (B b2 Delta Q : Rat)
    (hQ : Q=B^2-b2)
    (h : B^3-(b2+2*Delta)*B+2*b2=0) :
    4*(1-B)*B^2*Q = (2-B)^2*Q^2+4*B^2*(b2-Delta^2) := by grind

theorem height_envelope (B b2 Delta : Rat)
    (h : B^3-(b2+2*Delta)*B+2*b2=0) :
    -B^3+B*b2+2*B*Delta-2*b2=0 := by grind

-- The b-direction derivative numerator is computed with Delta=b cos(delta).
-- Set G = 4 B^2 H^2, so the negative logarithmic derivative is N/G.
theorem elasticity_identity (B b2 Delta Q G N : Rat)
    (hQ : Q=B^2-b2)
    (h : B^3-(b2+2*Delta)*B+2*b2=0)
    (hG : G=4*(1-B)*(B-Delta)^2+(b2-Delta^2)*(2-B)^2)
    (hN : N=4*(1-B)*Delta*(B-Delta)-(b2-Delta^2)*(2-B)^2) :
    N*(2-B)*(4-4*B-Q)=G*(4*(1-B)*B+(2-B)*Q) := by grind

theorem elasticity_pos (B m Q : Rat)
    (hB : B=1-m) (hBp : 0<B) (hm : 0<m) (hQ : 0<Q) :
    0 < 4*m*B+(2-B)*Q := by
  have h2 : 0 < 2-B := by grind
  have hp := Rat.mul_pos (Rat.mul_pos (show (0:Rat)<4 by decide) hm) hBp
  have hq := Rat.mul_pos h2 hQ
  grind

#print axioms chord_cubic
#print axioms stable_bound
#print axioms stable_derivative
#print axioms height_identity
#print axioms inverse_shape
#print axioms height_envelope
#print axioms elasticity_identity
#print axioms elasticity_pos

end FourCubic126
