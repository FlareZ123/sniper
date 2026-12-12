import Std
namespace NullPoisson85
theorem null_quadratic_real (w z u2 t : Rat) :
    (w+t)^2+z^2-t^2+u2 = w^2+z^2+u2+2*w*t := by grind
theorem affine_pole_denominator (w z q t h2 : Rat)
    (h : h2=w*w+z*z) :
    (2*t*h2+q*w)^2+(q*z)^2 = h2*(q*q+4*t*w*q+4*t*t*h2) := by grind
theorem cayley_depth (t a b : Rat) :
    (t+a)^2+b^2-((a-t)^2+b^2) = 4*t*a := by grind
theorem cayley_distance (t a : Rat) : (a+t)-(a-t)=2*t := by grind
theorem quadratic_margin (q t h : Rat) :
    0 <= q*q+t*t*h*h-2*t*q*h := by
  rcases (Rat.le_total : 0 ≤ q-t*h ∨ q-t*h ≤ 0) with hp | hn
  · have hs := Rat.mul_nonneg hp hp
    grind
  · have hp : 0 ≤ t*h-q := by grind
    have hs := Rat.mul_nonneg hp hp
    grind
theorem exponent_budget (d s theta e : Rat) (hd : d≠0)
    (h : d*e=s*(d+1)-d*theta) : e=s+s/d-theta := by
  grind [Rat.div_def, Rat.inv_mul_cancel, Rat.mul_assoc, Rat.mul_comm]
#print axioms null_quadratic_real
#print axioms affine_pole_denominator
#print axioms cayley_depth
#print axioms cayley_distance
#print axioms quadratic_margin
#print axioms exponent_budget
end NullPoisson85
