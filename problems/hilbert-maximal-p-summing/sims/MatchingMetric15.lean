import Std

theorem pairSum (a b q t : Rat) :
  a^2+b^2+2*a*b*(q+t)=(a+b)^2-2*a*b*(1-q-t) := by grind

theorem pairSplit (a b q t : Rat) :
  a^2+b^2+2*a*b*(q-t)=(a-b)^2+2*a*b*(1+q-t) := by grind

theorem lossDerivative (r delta : Rat) :
  (1+r)^2-2*r*delta-(1+r-delta)^2=delta*(2-delta) := by grind

theorem subadditiveNumerator (s x y : Rat) :
  x*(s+y)*(s+x+y)+y*(s+x)*(s+x+y)-(x+y)*(s+x)*(s+y)=x*y*(2*s+x+y) := by grind

theorem scaleRatio (s t u : Rat) :
  2*(t+u)=2*t+2*u ∧ s+2*u=s+2*u := by grind

theorem interiorLimit (x : Rat) :
  (1+x^2)^2-x*(1+x)^2=(x-1)*(x^3-1) := by grind

theorem noGo8 : (338975:Rat)/18612224 > (260729:Rat)/100820*((399971:Rat)/60817408) := by grind

theorem noGo9 : (9289497:Rat)/532676608 > (4065147:Rat)/1612900*((810407:Rat)/150339584) := by grind

#print axioms pairSum
#print axioms pairSplit
#print axioms lossDerivative
#print axioms subadditiveNumerator
#print axioms scaleRatio
#print axioms interiorLimit
#print axioms noGo8
#print axioms noGo9
