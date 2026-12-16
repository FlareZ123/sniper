import Std
namespace Fisk84ShiftFour

theorem elimination (a b R0 R1 R2 u : Rat) (h : a+u*b=0) :
  R0*b^2-R1*a*b+R2*a^2 = b^2*(R0+u*R1+u^2*R2) := by grind

theorem quadraticBernstein (R0 R1 R2 l h t : Rat) :
  R0+R1*((1-t)*l+t*h)+R2*((1-t)*l+t*h)^2 =
  (1-t)^2*(R0+R1*l+R2*l^2) +
  t*(1-t)*(2*R0+R1*(l+h)+2*R2*l*h) +
  t^2*(R0+R1*h+R2*h^2) := by grind

theorem eliminatedDiscriminant (r p u a b : Rat) (h : a+u*b=0) :
  b^2*(-4*r*u^2+(p^2+18*p*r-27*r^2)*u-4*p^3) =
  -4*r*a^2-(p^2+18*p*r-27*r^2)*a*b-4*p^3*b^2 := by grind

theorem deviationIdentity (r p u w v : Rat) (h1 : p=9*r+w) (h2 : u=3*p+v) :
  p^2-3*r*u = p*w-3*r*v := by grind

theorem cramer (a b d e f g h j dc dr w v : Rat)
  (h1 : a*dc+b*dr+d*w+e*v=0)
  (h2 : f*dc+g*dr+h*w+j*v=0) :
  (a*g-b*f)*dc = -((d*g-b*h)*w+(e*g-b*j)*v) := by grind

theorem localMargins :
  (62098*514392-137181*90043 : Int)=19590525633 ∧
  (29196*514392+70223*24704 : Int)=16752977824 ∧
  (1726*537729+137181*497 : Int)=996299211 ∧
  (0 : Int)<19590525633 ∧ (0 : Int)<16752977824-4*996299211 := by decide

theorem localShapeBound : (471 : Int)<4*3*51 ∧ 471-9*51=12 ∧ 4*12=48 := by decide

#print axioms elimination
#print axioms quadraticBernstein
#print axioms eliminatedDiscriminant
#print axioms deviationIdentity
#print axioms cramer
#print axioms localMargins
#print axioms localShapeBound
end Fisk84ShiftFour
