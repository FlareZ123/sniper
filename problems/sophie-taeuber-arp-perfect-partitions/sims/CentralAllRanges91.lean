import Std
namespace Agent91

theorem second_residual (r p t S Q K J L : Int)
 (hK : K = 8*p*t - 2*t*t - 2*t*S - Q)
 (hJ : J = (16*r-3)*t - 12*p - 3*S)
 (hL : L = 16*J*r-9*t-18*S-6*J) :
 L*t=(3*S+J)*(3*S+J)+24*(r*K-6*p*p+r*Q) := by
 subst L
 subst K
 subst J
 grind

theorem line_quadratic (r p q w v S C j : Int) :
 (8*r*(p+q*j)*(w+v*j)-r*(w+v*j)*(w+v*j)-2*r*S*(w+v*j)-r*C-12*(p+q*j)*(p+q*j))
 = (8*r*q*v-r*v*v-12*q*q)*j*j+(8*r*(p*v+q*w)-2*r*w*v-2*r*S*v-24*p*q)*j+
   (8*r*p*w-r*w*w-2*r*S*w-r*C-12*p*p) := by
 grind

theorem discriminant_between (r : Int) (hr : 2 <= r) :
 (2*r-1)*(2*r-1)<r*(4*r-3) ∧ r*(4*r-3)<(2*r)*(2*r) := by
 constructor <;> grind

theorem square_completion (r q v : Int) :
 (4*r*q-r*v)*(4*r*q-r*v) - 4*r*(4*r-3)*q*q =
 -r*(8*r*q*v-r*v*v-12*q*q) := by
 grind

#print axioms second_residual
#print axioms line_quadratic
#print axioms discriminant_between
#print axioms square_completion
end Agent91
