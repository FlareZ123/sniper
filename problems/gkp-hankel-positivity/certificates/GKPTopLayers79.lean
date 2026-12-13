import Std.Tactic

set_option maxHeartbeats 0

namespace GKPTopLayers79

def det3 (a b c d : Int) : Int := b*d-c*c-a*a*d+2*a*b*c-b*b*b

theorem centered_three (y k2 k3 k4 : Int) :
  det3 0 (y*k2) (y*k3) (y*k4+3*y*y*k2*k2) =
    2*y*y*y*k2*k2*k2+y*y*(k2*k4-k3*k3) := by
  unfold det3
  grind

def lin3 (m1 m2 m3 m4 d2 d3 d4 : Int) : Int :=
  d2*(m4+2*m1*m3-3*m2*m2)+d3*(2*m1*m2-2*m3)+d4*(m2-m1*m1)

theorem substitution_linear_obstruction (a b c d q : Int) :
  let m1 := a
  let m2 := a*(a+b)
  let m3 := a*((a+b)*(a+b)+b*c)
  let m4 := a*((a+b)*(a+b)*(a+b)+2*b*c*(a+b)+b*c*(c+d))
  lin3 m1 m2 m3 m4 (q*m1) (3*q*m2) (6*q*m3) =
    q*a*a*b*(a*a+2*a*b-2*a*c+b*b+2*b*c+c*c+c*d) := by
  dsimp
  unfold lin3
  grind

theorem rank_one_variance_obstruction (a b c d : Int) :
  a*a*d-c*c-a*a*d+2*a*b*c-a*a*b*b = -(c-a*b)*(c-a*b) := by
  grind

theorem two_state_covariance (p q a b c d : Int) :
  (p+q)*(p*a*c+q*b*d)-(p*a+q*b)*(p*c+q*d) = p*q*(b-a)*(d-c) := by
  grind

theorem hermite_trace_cancellation (r : Int) :
  3*(3*r-5)*r*(r-1)*(r-2)+r*(r-1)*(r-2)*(r-3)
  -10*r*(r-1)*(r-2)*(r-3) = 12*r*(r-1)*(r-2) := by
  grind

#print axioms centered_three
#print axioms substitution_linear_obstruction
#print axioms rank_one_variance_obstruction
#print axioms two_state_covariance
#print axioms hermite_trace_cancellation

end GKPTopLayers79
