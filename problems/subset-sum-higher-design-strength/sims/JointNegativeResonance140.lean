import Lean

namespace JointNegativeResonance140

theorem leading_J_residual (e l : Int) :
    -(22*e+2*l)*(e+6*l)+2*(32*e*e+28*e*l)
      = 2*(21*e*e-39*e*l-6*l*l) := by
  grind

theorem offset_J_residual (l m : Int) :
    21*(l+m)^2-39*(l+m)*l-6*l*l = -24*l*l+3*l*m+21*m*m := by
  grind

theorem joint_polynomial (s l m h e C B G R B2 P H : Int)
    (he : e=l+m) (hc : C=4*e-2*s)
    (hb : B=-12*l*s*s+s*(24*e*l+18*l*l-12*h)-12*e*l*l+16*h*l)
    (hg : G=12*s*s*l*l+s*(-30*e*l*l-2*l^3+24*h*l)+e*l^3-32*e*h*l+12*h*h-2*h*l*l)
    (hr : R=-B-12*h*l-15*h*m)
    (hb2 : B2=7*s*l-2*s*s+8*e*s+8*h)
    (hp : P=(4*s-24*l-58*m)*(8*R-12*h*(l+2*s))-12*(-12*h+8*C*l)*B2)
    (hh : H=12*G-(12*l+15*m)*R) :
    5*P-112*H =
       s*(15744*l*l*m-11008*l*h+2640*m*h)
       +3264*l^4-4416*l^3*m-7680*l*l*m*m
       +21024*l*l*h+43288*l*m*h+9600*m*m*h-10368*h*h := by
  grind

#print axioms leading_J_residual
#print axioms offset_J_residual
#print axioms joint_polynomial

end JointNegativeResonance140
