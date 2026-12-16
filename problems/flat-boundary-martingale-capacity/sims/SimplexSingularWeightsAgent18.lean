import Std

/- Scalar algebra of the singular-weight simplex proof; not an encoding of
   convex order, integration, or the full multidimensional kernel. -/
namespace SimplexSingularWeightsAgent18

example (d t : Rat) :
    (1+t-(d+2)*t*t/2)*(1-t) + t*t*((d+4)/2-(d+2)*t/2) = 1 := by
  grind

example (d t : Rat) :
    1+t-(d+2)*t*t/2-(1+2*t)*(1-t)+(d-2)*t*t/2 = 0 := by
  grind

example (d t : Rat) :
    d*(d+1)*(1+2*t)+(d+4)-3*(d+2)*t+(d-2)-(6+4*d)*(d-2)*t/2
      = (d+1)*(d+2) := by
  grind

example (d t : Rat) :
    -d*(d-1)*(1+t)+2*(1-t)-4*d*t = -2*d*(d+1)+(d+1)*(d+2)*(1-t) := by
  grind

example (d : Rat) :
    d*(d-1)+(d+2)*(d+1)-2*d*(d+1) = 2 := by grind

example (h B : Rat) :
    (1-h)*(1-B*h) - (1-(1+B)*h) = B*h*h := by grind

example (d : Rat) :
    (d+2)*(d+2)- (d+2)*2 - d*(d+2) = 0 := by grind

end SimplexSingularWeightsAgent18
