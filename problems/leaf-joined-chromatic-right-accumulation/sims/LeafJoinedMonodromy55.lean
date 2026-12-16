import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace LeafJoinedMonodromy55

theorem defect_difference (Y y v : Rat) :
    Y*(1+y)-Y*(1+v) = -Y*(v-y) := by grind

def Tnum (p : Rat) := p*(1+p)
def Tden (v : Rat) := 1+v

theorem mobius_fixed_numerator (p v : Rat) :
    Tnum p-p*Tden v = -p*(v-p) := by
  unfold Tnum Tden; grind

theorem mobius_fixed_denominator (p v : Rat) :
    Tnum p+(1+p)*Tden v = (1+p)*(v+1+p) := by
  unfold Tnum Tden; grind

theorem critical_factor (d p : Rat) (h : (d-1)*p=1) : d*p=1+p := by
  grind

theorem bias_inversion (p v s : Rat) (h : v-p = -s*(v+1+p)) :
    (v-p)*(1+s)=-(1+2*p)*s := by
  grind

theorem cubic_composition (a b : Rat) :
    -b+a*(-2*a)-b = -2*(b+a*a) := by grind

theorem quadratic_cancellation (a : Rat) : -a+a=0 := by grind

theorem cubic_sign_numerator (d : Rat) :
    -2*(d+1)*(d+2)+3*(d+1)*(d+1)=d*d-1 := by grind

theorem cubic_critical (A B eta xi : Rat)
    (hP : -1+A*eta*xi+B*xi*xi*xi=0)
    (hd : A*eta+3*B*xi*xi=0) :
    2*B*xi*xi*xi = -1 := by grind

theorem critical_ray (r v : Rat) :
    2*(-1+(3/2)*r*v-(1/2)*v*v*v) = -(v*v*v-3*r*v+2) := by grind

theorem double_root_factor (v : Rat) :
    v*v*v-3*v+2=(v-1)*(v-1)*(v+2) := by grind

theorem branch_denominator (q A B r : Rat) (h : A=(q-2)*B*r) :
    A+(q-2)*B=(q-2)*B*(1+r) := by grind

#print axioms defect_difference
#print axioms mobius_fixed_numerator
#print axioms mobius_fixed_denominator
#print axioms critical_factor
#print axioms bias_inversion
#print axioms cubic_composition
#print axioms quadratic_cancellation
#print axioms cubic_sign_numerator
#print axioms cubic_critical
#print axioms critical_ray
#print axioms double_root_factor
#print axioms branch_denominator

end LeafJoinedMonodromy55
