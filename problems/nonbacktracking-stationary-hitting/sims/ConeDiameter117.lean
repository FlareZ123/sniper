import Std
namespace ConeDiameter117
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem lastNumerator (r a b : Rat) :
  (r-a-b)*(r-b)-(r-2*b)*(r-a)=b*(b-a) := by grind

theorem strictMargin (w t : Rat) (hw : w<=1/3) (ht : 0<=t) :
  (1-2*w)*(1/3-t)<(2/3-w)*(2/3-t) := by
  have h:=Rat.mul_nonneg ht (show 0<=1/3-w by grind)
  grind

theorem marginIdentity (w t : Rat) :
  (2/3-w)*(2/3-t)-(1-2*w)*(1/3-t)=1/9+t*(1/3-w) := by grind

theorem jensenCorrection (t a u : Rat) :
  (t+a)-(1-2*t-u)*t=a+t*(2*t+u) := by grind

theorem scalarMargin (a b : Rat) (ha : 0<a) (hab : a<=b) : 0<a*b := by
  exact Rat.mul_pos ha (by grind)

#print axioms lastNumerator
#print axioms strictMargin
#print axioms marginIdentity
#print axioms jensenCorrection
#print axioms scalarMargin
end ConeDiameter117
