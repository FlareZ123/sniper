import Std

set_option warningAsError true

namespace LeafSaddle66

-- Algebraic identities for the exact moving saddle; real analysis is prose.
theorem discriminant (a b d n : Rat) :
    (n*d+a+b)^2 + 4*n*(b-a*d) =
      (n*d+b-a)^2 + 4*n*b + 4*a*b := by
  grind

theorem saddle_polynomial (a b d n v : Rat) :
    (n*v-a)*(v-d)-b*(1+v) =
      n*v^2-(n*d+a+b)*v+(a*d-b) := by
  grind

theorem derivative_numerator (a d n v : Rat) :
    (2*n*v-n*d-a)*(1+v)-(n*v-a)*(v-d) =
      n*(v-d)*(1+v)+(n*v-a)*(1+d) := by
  grind

theorem curvature_numerator (a b d n v : Rat)
    (h : (n*v-a)*(v-d)=b*(1+v)) :
    (2*n*v-n*d-a)*(1+v)-(n*v-a)*(v-d) =
      (2*n*v-n*d-a-b)*(1+v) := by
  grind

theorem subcritical_saddle_shift (a b h n v : Rat)
    (ha : a=1-h) (hs : (n*v-a)*(v+h)=b*(1+v)) :
    h*(n*v-a)*(v+h)-b*(v+h) = -b*a*v := by
  grind

theorem supercritical_saddle_shift (a b h n u : Rat)
    (ha : a=1+h) (hs : (n*(h+u)-a)*u=b*(a+u)) :
    (n*h-a-b)*u+n*u^2=b*a := by
  grind

#print axioms discriminant
#print axioms saddle_polynomial
#print axioms derivative_numerator
#print axioms curvature_numerator
#print axioms subcritical_saddle_shift
#print axioms supercritical_saddle_shift
end LeafSaddle66
