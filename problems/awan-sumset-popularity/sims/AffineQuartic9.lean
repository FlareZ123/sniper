import Lean

set_option maxHeartbeats 2000000

namespace AffineQuartic9

def f (h x : Int) : Int := x^4 - 2*h*x^2

/-- Odd part of a translated shifted fourth power. -/
theorem odd_part (h l c : Int) :
    f h (l+c) - f h (c-l) = 8*c*l*(l^2+c^2-h) := by
  unfold f
  grind

/-- Factorization of the homogeneous cubic after the linear root is found. -/
theorem cubic_factor (l m r : Int) :
    l^3+r^3*m^3 = (l+r*m)*(l^2-r*l*m+r^2*m^2) := by
  grind

/-- Sharp elementary positivity obstruction for translated independent forms. -/
theorem translation_square (h l m r c : Int)
    (hh : h = c^2+l^2-r*l*m+r^2*m^2) :
    4*(7*h-3*(l+c)^2) = 7*(2*r*m-l)^2+(3*l-4*c)^2 := by
  rw [hh]
  grind

/-- Square-root coefficient obstructions for a binary quartic. -/
theorem square_cubic_relation (u v w : Int) :
    8*(u^2)^2*(2*v*w) =
      (2*u*v)*(4*u^2*(v^2+2*u*w)-(2*u*v)^2) := by
  grind

theorem square_quartic_relation (u v w : Int) :
    64*(u^2)^3*w^2 =
      (4*u^2*(v^2+2*u*w)-(2*u*v)^2)^2 := by
  grind

/-- Norm identity used when every complex phase were a square. -/
theorem generic_square_norm (u v h w : Int) (huv : u*v=h*w^2) :
    u^2*v^2=h^2*w^4 := by
  calc
    u^2*v^2=(u*v)^2 := by grind
    _=(h*w^2)^2 := by rw [huv]
    _=h^2*w^4 := by grind

/-- The binomial embedding, before division by 24. -/
theorem binomial_embedding (a : Int) :
    ((2*a+5)^4-10*(2*a+5)^2+9) = 16*(a+1)*(a+2)*(a+3)*(a+4) := by
  grind

#print axioms odd_part
#print axioms cubic_factor
#print axioms translation_square
#print axioms square_cubic_relation
#print axioms square_quartic_relation
#print axioms generic_square_norm
#print axioms binomial_embedding
end AffineQuartic9
